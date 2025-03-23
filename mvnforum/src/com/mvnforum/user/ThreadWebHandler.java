/*
 * $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/src/com/mvnforum/user/ThreadWebHandler.java,v 1.4 2004/11/19 17:10:16 Ziska Exp $
 * $Author: Ziska $
 * $Revision: 1.4 $
 * $Date: 2004/11/19 17:10:16 $
 *
 * ====================================================================
 *
 * Copyright (C) 2002-2004 by MyVietnam.net
 *
 * This program is free software; you can redistribute it and/or
 * modify it under the terms of the GNU General Public License
 * as published by the Free Software Foundation; either version 2
 * of the License, or any later version.
 *
 * All copyright notices regarding mvnForum MUST remain intact
 * in the scripts and in the outputted HTML.
 * The "powered by" text/logo with a link back to
 * http://www.mvnForum.com and http://www.MyVietnam.net in the
 * footer of the pages MUST remain visible when the pages
 * are viewed on the internet or intranet.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program; if not, write to the Free Software
 * Foundation, Inc., 59 Temple Place - Suite 330, Boston, MA  02111-1307, USA.
 *
 * Support can be obtained from support forums at:
 * http://www.mvnForum.com/mvnforum/index
 *
 * Correspondence and Marketing Questions can be sent to:
 * info@MyVietnam.net
 *
 * @author: Minh Nguyen  minhnn@MyVietnam.net
 * @author: Mai  Nguyen  mai.nh@MyVietnam.net
 */
package com.mvnforum.user;

import com.mvnforum.MVNForumConfig;
import com.mvnforum.MVNForumConstant;
import com.mvnforum.MVNForumGlobal;
import com.mvnforum.MyUtil;
import com.mvnforum.auth.AuthenticationException;
import com.mvnforum.auth.MVNForumPermission;
import com.mvnforum.auth.OnlineUser;
import com.mvnforum.auth.OnlineUserManager;
import com.mvnforum.common.AttachmentUtil;
import com.mvnforum.common.StatisticsUtil;
import com.mvnforum.db.*;
import com.mvnforum.search.DeletePostIndexTask;
import com.mvnforum.search.PostIndexer;
import net.myvietnam.mvncore.exception.*;
import net.myvietnam.mvncore.security.FloodControl;
import net.myvietnam.mvncore.util.DateUtil;
import net.myvietnam.mvncore.util.FileUtil;
import net.myvietnam.mvncore.util.ParamUtil;
import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;

import javax.servlet.http.HttpServletRequest;
import java.io.IOException;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Enumeration;
import java.util.Iterator;

public class ThreadWebHandler {

    private static Log log = LogFactory.getLog(ThreadWebHandler.class);

    private OnlineUserManager onlineUserManager = OnlineUserManager.getInstance();

    public ThreadWebHandler() {
    }

    void prepareDelete(HttpServletRequest request)
            throws BadInputException, ObjectNotFoundException, DatabaseException,
            AuthenticationException, AssertionException {

        OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
        MVNForumPermission permission = onlineUser.getPermission();

        // primary key column(s)
        int threadID = ParamUtil.getParameterInt(request, "thread");

        ThreadBean threadBean = DAOFactory.getThreadDAO().getBean(threadID);
        int numberOfPosts = DAOFactory.getPostDAO().getNumberOfEnablePosts_inThread(threadID);

        // check constraint
        int forumID = threadBean.getForumID();
        ForumCache.getInstance().getBean(forumID).ensureNotDisabledForum();

        int logonMemberID = onlineUser.getMemberID();
        String authorName = threadBean.getMemberName();
        int authorID = DAOFactory.getMemberDAO().getMemberIDFromMemberName(authorName);
        if (permission.canDeletePost(forumID)) {
            // have permission, just do nothing, that is dont check the max day contraint
        } else if (logonMemberID == authorID) {// same author
            // check date here, usually must not older than 7 days
            Timestamp now = DateUtil.getCurrentGMTTimestamp();
            Timestamp postDate = threadBean.getThreadCreationDate();
            int maxDays = MVNForumConfig.getMaxDeleteDays();
            if ((now.getTime() - postDate.getTime()) > (DateUtil.DAY * maxDays)) {
                /** @todo choose a better Exception here */
                throw new BadInputException("You cannot delete a post which is older than " + maxDays + " days.");
            }

            //Check to make sure that "no reply" for this post
            if (numberOfPosts > 1) {
                throw new BadInputException("Cannot delete a thread that has reply!");
            }

            /** @todo check status of this thread */
            /*
            if (postBean.getPostStatus() == ?) {
                throw new BadInputException("Cannot delete message which is disable.");
            }*/
        } else {//not an author, so this user must have Edit Permission
            permission.ensureCanDeletePost(forumID);// this method ALWAYS throws AuthenticationException
        }

        int numberOfPendingPosts = DAOFactory.getPostDAO().getNumberOfDisablePosts_inThread(threadID);

        request.setAttribute("ThreadBean", threadBean);
        request.setAttribute("NumberOfPosts", new Integer(numberOfPosts));
        request.setAttribute("NumberOfPendingPosts", new Integer(numberOfPendingPosts));
    }

    void processDelete(HttpServletRequest request)
            throws BadInputException, ObjectNotFoundException, DatabaseException,
            AuthenticationException, AssertionException {

        // primary key column(s)
        int threadID = ParamUtil.getParameterInt(request, "thread");
        ThreadBean threadBean = DAOFactory.getThreadDAO().getBean(threadID);

        ForumCache.getInstance().getBean(threadBean.getForumID()).ensureNotDisabledForum();

        // now check the password
        if (MVNForumConfig.getEnablePassword()) MyUtil.ensureCorrectCurrentPassword(request);

        deleteThread(request, threadBean);

        //now, update the statistics in the forum and member
        int forumID = threadBean.getForumID();
        StatisticsUtil.updateForumStatistics(forumID);

        request.setAttribute("ForumID", String.valueOf(forumID));
    }

    // Note that this method does not update the forum statistics
    // The caller must call method to update the forum statistics
    void deleteThread(HttpServletRequest request, ThreadBean threadBean)
            throws BadInputException, ObjectNotFoundException, DatabaseException,
            AuthenticationException, AssertionException {

        OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
        MVNForumPermission permission = onlineUser.getPermission();

        // user must have been authenticated before he can delete
        permission.ensureIsAuthenticated();

        // primary key column(s)
        int threadID = threadBean.getThreadID();

        // now, check the permission
        int forumID = threadBean.getForumID();
        int logonMemberID = onlineUser.getMemberID();
        String authorName = threadBean.getMemberName();
        int authorID = DAOFactory.getMemberDAO().getMemberIDFromMemberName(authorName);
        if (permission.canDeletePost(forumID)) {
            // have permission, just do nothing, that is dont check the max day contraint
        } else if (logonMemberID == authorID) {// same author
            // check date here, usually must not older than 7 days
            Timestamp now = DateUtil.getCurrentGMTTimestamp();
            Timestamp postDate = threadBean.getThreadCreationDate();
            int maxDays = MVNForumConfig.getMaxDeleteDays();
            if ((now.getTime() - postDate.getTime()) > (DateUtil.DAY * maxDays)) {
                /** @todo choose a better Exception here */
                throw new BadInputException("You cannot delete a post which is older than " + maxDays + " days.");
            }

            //Check to make sure that "no reply" for this post
            int numberOfPosts = DAOFactory.getPostDAO().getNumberOfEnablePosts_inThread(threadID);
            if (numberOfPosts > 1) {
                throw new BadInputException("Cannot delete a thread that has reply!");
            }

            if (threadBean.getThreadStatus() == ThreadBean.THREAD_STATUS_DISABLED) {
                throw new BadInputException("Cannot delete your own disabled thread.");
            }
        } else {//not an author, so this user must have Edit Permission
            permission.ensureCanDeletePost(forumID);// this method ALWAYS throws AuthenticationException
        }

        // Delete all attachments in this thread,
        // we must call this before any attempt to delete the thread
        // That is, the order when delete is VERY IMPORTANT
        AttachmentWebHandler.deleteAttachments_inThread(threadID);

        DAOFactory.getFavoriteThreadDAO().delete_inThread(threadID);

        DAOFactory.getWatchDAO().delete_inThread(threadID);

        DAOFactory.getPostDAO().delete_inThread(threadID);

        // now delete the thread, note that we delete it after delete all child objects
        DAOFactory.getThreadDAO().delete(threadID);

        // now update the search index
        // @todo : what if the above methods throw exception, then no thread is deleted from index ???
        PostIndexer.scheduleDeletePostTask(threadID, DeletePostIndexTask.OBJECT_TYPE_THREAD);

        //now, update the statistics in the member
        StatisticsUtil.updateMemberStatistics(authorID);
    }

    void prepareMoveThread(HttpServletRequest request)
            throws BadInputException, ObjectNotFoundException, DatabaseException,
            AuthenticationException, AssertionException {

        OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
        MVNForumPermission permission = onlineUser.getPermission();

        // primary key column(s)
        int threadID = ParamUtil.getParameterInt(request, "thread");

        ThreadBean threadBean = DAOFactory.getThreadDAO().getBean(threadID);

        ForumCache.getInstance().getBean(threadBean.getForumID()).ensureNotDisabledForum();

        // now, check the permission
        // @todo: is it the correct permission ???
        permission.ensureCanDeletePost(threadBean.getForumID());

        int numberOfPosts = DAOFactory.getPostDAO().getNumberOfEnablePosts_inThread(threadID);

        request.setAttribute("ThreadBean", threadBean);
        request.setAttribute("NumberOfPosts", new Integer(numberOfPosts));
    }

    void prepareCopyThread(HttpServletRequest request)
            throws BadInputException, ObjectNotFoundException, DatabaseException,
            AuthenticationException, AssertionException {

        OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
        MVNForumPermission permission = onlineUser.getPermission();

        // primary key column(s)
        int threadID = ParamUtil.getParameterInt(request, "thread");

        ThreadBean threadBean = DAOFactory.getThreadDAO().getBean(threadID);

        ForumCache.getInstance().getBean(threadBean.getForumID()).ensureNotDisabledForum();

        // now, check the permission
        // @todo: is it the correct permission ???
        //permission.ensureCanDeletePost(threadBean.getForumID());

        int numberOfPosts = DAOFactory.getPostDAO().getNumberOfEnablePosts_inThread(threadID);

        request.setAttribute("ThreadBean", threadBean);
        request.setAttribute("NumberOfPosts", new Integer(numberOfPosts));
    }

    void prepareTransferPost(HttpServletRequest request)
            throws BadInputException, ObjectNotFoundException, DatabaseException,
            AuthenticationException, AssertionException {

        OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
        MVNForumPermission permission = onlineUser.getPermission();

        // primary key column(s)
        int threadID = ParamUtil.getParameterInt(request, "thread");
        int postID = ParamUtil.getParameterInt(request, "parent");

        ThreadBean threadBean = DAOFactory.getThreadDAO().getBean(threadID);
        PostBean postBean = DAOFactory.getPostDAO().getPost(postID);

        ForumCache.getInstance().getBean(threadBean.getForumID()).ensureNotDisabledForum();

        // now, check the permission
        // @todo: is it the correct permission ???
        //permission.ensureCanDeletePost(threadBean.getForumID());

        int numberOfPosts = DAOFactory.getPostDAO().getNumberOfEnablePosts_inThread(threadID);

        request.setAttribute("ThreadBean", threadBean);
        request.setAttribute("PostBean", postBean);
        request.setAttribute("NumberOfPosts", new Integer(numberOfPosts));
    }

    void prepareMergePost(HttpServletRequest request)
            throws BadInputException, ObjectNotFoundException, DatabaseException,
            AuthenticationException, AssertionException {

        OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
        MVNForumPermission permission = onlineUser.getPermission();

        // primary key column(s)
        int threadID = ParamUtil.getParameterInt(request, "thread");
        int postID = ParamUtil.getParameterInt(request, "parent");
        int forumID = ParamUtil.getParameterInt(request, "forum");

        Collection threadBeans = DAOFactory.getThreadDAO().getEnableBeans_inForum_withSortSupport_limit(forumID, 0, 1000, "ThreadLastPostDate", "ASC");

        //remove threads that current user dont have permission
        for (Iterator iter = threadBeans.iterator(); iter.hasNext();) {
            ThreadBean threadBean = (ThreadBean) iter.next();
            int currentForumID = threadBean.getForumID();

            ForumBean currentForumBean = DAOFactory.getForumDAO().getBean(threadBean.getForumID());
            /*
            if ((threadBean.getThreadStatus()!=ThreadBean.THREAD_STATUS_LOCKED)
                    && (currentForumBean.getForumStatus()!=ForumBean.FORUM_STATUS_LOCKED)
                    && (threadBean.getThreadStatus()!=ThreadBean.THREAD_STATUS_DELETE)
                    && (threadBean.getThreadStatus()!=ThreadBean.THREAD_STATUS_ACCEPTED || permission.canModerateThread(currentForumID))
                    && (threadBean.getThreadStatus()!=ThreadBean.THREAD_STATUS_CLOSED)
                    && (currentForumBean.getForumStatus()!=ForumBean.FORUM_STATUS_CLOSED) ) {
            } else {
                    iter.remove();
            }
            */
            if (threadID != threadBean.getThreadID()) {
            } else {
                iter.remove();
            }
        }

        ThreadBean threadBean = DAOFactory.getThreadDAO().getBean(threadID);
        PostBean postBean = DAOFactory.getPostDAO().getPost(postID);

        ForumCache.getInstance().getBean(threadBean.getForumID()).ensureNotDisabledForum();

        // now, check the permission
        // @todo: is it the correct permission ???
        //permission.ensureCanDeletePost(threadBean.getForumID());


        request.setAttribute("ThreadBeans", threadBeans);
        request.setAttribute("ThreadBean", threadBean);
        request.setAttribute("PostBean", postBean);
    }

    void processMoveThread(HttpServletRequest request)
            throws BadInputException, ObjectNotFoundException, DatabaseException,
            ForeignKeyNotFoundException, AuthenticationException, AssertionException {

        OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
        MVNForumPermission permission = onlineUser.getPermission();

        // user must have been authenticated before he can delete
        permission.ensureIsAuthenticated();

        // primary key column(s)
        int threadID = ParamUtil.getParameterInt(request, "thread");

        // now, check the permission
        ThreadBean threadBean = DAOFactory.getThreadDAO().getBean(threadID);
        int forumID = threadBean.getForumID();
        permission.ensureCanDeletePost(forumID);

        ForumCache.getInstance().getBean(forumID).ensureNotDisabledForum();

        // now check the password
        if (MVNForumConfig.getEnablePassword()) MyUtil.ensureCorrectCurrentPassword(request);

        int destForumID = ParamUtil.getParameterInt(request, "destforum");

        // make sure that we dont move to the same forum (meaningless)
        if (destForumID == forumID) {
            throw new AssertionException("Cannot move thread to the same forum.");
        }

        // now make sure that the dest forum is existed
        ForumCache.getInstance().getBean(destForumID);

        DAOFactory.getThreadDAO().update_ForumID(threadID, destForumID);
        DAOFactory.getPostDAO().update_ForumID_inThread(threadID, destForumID);
        DAOFactory.getFavoriteThreadDAO().update_ForumID_inThread(threadID, destForumID);

        //now, update the statistics in the source forum and dest forum
        StatisticsUtil.updateForumStatistics(forumID);
        StatisticsUtil.updateForumStatistics(destForumID);

        // now update the search index
        // @todo : what if the above methods throw exception, then no thread is deleted from index ???
        PostIndexer.scheduleUpdateThreadTask(threadID);

        request.setAttribute("ForumID", String.valueOf(forumID));
    }

    void processCopyThread(HttpServletRequest request)
            throws BadInputException, ObjectNotFoundException, DatabaseException,
            ForeignKeyNotFoundException, AuthenticationException, AssertionException, FloodException,
            InterceptorException, CreateException, IOException {

        OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
        MVNForumPermission permission = onlineUser.getPermission();

        // user must have been authenticated before he can delete
        permission.ensureIsAuthenticated();

        // primary key column(s)
        int threadID = ParamUtil.getParameterInt(request, "thread");

        // now, check the permission
        ThreadBean threadBean = DAOFactory.getThreadDAO().getBean(threadID);
        int forumID = threadBean.getForumID();
        //permission.ensureCanDeletePost(forumID);

        ForumCache.getInstance().getBean(forumID).ensureNotDisabledForum();

        // now check the password
        if (MVNForumConfig.getEnablePassword()) MyUtil.ensureCorrectCurrentPassword(request);

        int forumDestID = ParamUtil.getParameterInt(request, "destforum");

        // now make sure that the dest forum is existed
        ForumCache.getInstance().getBean(forumDestID);

        String currentIP = request.getRemoteAddr();
        FloodControl.ensureNotReachMaximum(MVNForumGlobal.FLOOD_ID_NEW_POST, currentIP);

        int memberID = onlineUser.getMemberID();
        String memberName = onlineUser.getMemberName();

        Timestamp now = DateUtil.getCurrentGMTTimestamp();


        ForumBean forumBean = ForumCache.getInstance().getBean(forumID);
        forumBean.ensureNotDisabledForum();
        forumBean.ensureNotClosedForum();
        forumBean.ensureNotLockedForum();

        // check permission
        permission.ensureCanAddThread(forumDestID);

        PostBean postBean = DAOFactory.getPostDAO().getFirstPost_inThread(threadID);
        String lastPostMemberName = threadBean.getLastPostMemberName();
        int threadType = threadBean.getThreadType();
        int threadOption = threadBean.getThreadOption();
        int threadStatus = ThreadBean.THREAD_STATUS_DEFAULT;
        if (forumBean.shouldModerateThread()) {
            threadStatus = ThreadBean.THREAD_STATUS_DISABLED;
        }

        int threadHasPoll = threadBean.getThreadHasPoll();
        int threadDuration = threadBean.getThreadDuration();
        int threadDestID = 0;
        DAOFactory.getThreadDAO().update_ThreadStatus(threadID, ThreadBean.THREAD_STATUS_LOCKED);
        threadDestID = DAOFactory.getThreadDAO().createThread(forumDestID, threadBean.getMemberName(), lastPostMemberName,
                threadBean.getThreadTopic(), threadBean.getThreadBody(), threadBean.getThreadVoteCount(),
                threadBean.getThreadVoteTotalStars(), now, now,
                threadType, threadOption, threadStatus,
                threadHasPoll, threadBean.getThreadViewCount(), threadBean.getThreadReplyCount(),
                postBean.getPostIcon(), threadDuration, threadID);

        int actualPostCount = DAOFactory.getPostDAO().getNumberOfEnablePosts_inThread(threadID);
        Collection postBeans = DAOFactory.getPostDAO().getEnablePosts_inThread_limit(threadID, 0, actualPostCount);
        int postCount = 0;
        if (actualPostCount > 0) {
            Iterator itp = (Iterator) postBeans.iterator();
            while (itp.hasNext()) {
                postBean = (PostBean) itp.next();
                postCount++;
                String postCreationIP = postBean.getPostCreationIP();
                String postLastEditIP = postBean.getPostLastEditIP();
                int postFormatOption = postBean.getPostFormatOption();
                int postOption = postBean.getPostOption();
                int postStatus = postBean.getPostStatus();
                int postAttachCount = postBean.getPostAttachCount();
                int referencePostID = postBean.getReferencePostID();
                now = DateUtil.getCurrentGMTTimestamp();
                String postBody = postBean.getPostBody();
                String formFields = postBean.getFormFields();
                int postDestID = DAOFactory.getPostDAO().createPost(postBean.getParentPostID(), forumDestID, threadDestID,
                        postBean.getMemberID(), postBean.getMemberName(), postBean.getLastEditMemberName(),
                        postBean.getPostTopic(), postBody, formFields, now,
                        now, postCreationIP, postLastEditIP,
                        postBean.getPostEditCount(), postFormatOption, postOption,
                        postStatus, postBean.getPostIcon(), postAttachCount, referencePostID);

                if ((postAttachCount > 0) && MVNForumConfig.getEnableAttachment()) {
                    int postID = postBean.getPostID();
                    Collection attachBeans = DAOFactory.getAttachmentDAO().getBeans_inPost(postID);
                    int actualAttachCount = attachBeans.size();

                    // now check if the attachCount in talbe Post equals to the actual attachCount in table Attachment
                    if (postAttachCount != actualAttachCount) {
                        if (actualAttachCount != DAOFactory.getAttachmentDAO().getNumberOfBeans_inPost(postID)) {
                            throw new AssertionException("AssertionException: Serious error: cannot process Attachment Count in table Attachment");
                        }
                        log.warn("The attachment count in table Post and Attachment are not synchronized. In table Post = " + postAttachCount + " and in table Attachment = " + actualAttachCount + ". Synchronize to " + actualAttachCount);
                        DAOFactory.getPostDAO().updateAttachCount(postID, actualAttachCount);
                    }
                    if (actualAttachCount > 0) {
                        Iterator it = (Iterator) attachBeans.iterator();
                        while (it.hasNext()) {
                            AttachmentBean attachBean = (AttachmentBean) it.next();
                            now = DateUtil.getCurrentGMTTimestamp();
                            int attachDestID = DAOFactory.getAttachmentDAO().createAttachment(postDestID, attachBean.getMemberID(), attachBean.getAttachFilename(),
                                    attachBean.getAttachFileSize(), attachBean.getAttachMimeType(), attachBean.getAttachDesc(),
                                    attachBean.getAttachCreationIP(), now, now,
                                    attachBean.getAttachDownloadCount(), attachBean.getAttachOption(), attachBean.getAttachStatus());
                            try {
                                String filenameSource;
                                String filenameDest;
                                if (attachBean.getAttachOption() == 1) {
                                    filenameSource = AttachmentUtil.getWorkFilenameOnDisk(attachBean.getAttachFilename(), threadID);
                                    filenameDest = AttachmentUtil.getWorkFilenameOnDisk(attachBean.getAttachFilename(), threadDestID);
                                    log.debug("Work filename to save to file system = " + filenameDest);
                                } else {
                                    filenameSource = AttachmentUtil.getAttachFilenameOnDisk(attachBean.getAttachID());
                                    filenameDest = AttachmentUtil.getAttachFilenameOnDisk(attachDestID);
                                    log.debug("Attach filename to save to file system = " + filenameDest);
                                }
                                FileUtil.copyFile(filenameSource, filenameDest);
                            } catch (Exception ex) {
                                log.error("Cannot save the attachment file", ex);
                                DAOFactory.getAttachmentDAO().delete(attachDestID);
                                throw new IOException("Cannot save the attachment file to the file system.");
                            }
                        }
                    }
                }
            }
        }

        StatisticsUtil.updateMemberStatistics(memberID);

        StatisticsUtil.updateForumStatistics(forumDestID);
        StatisticsUtil.updateThreadStatistics(threadDestID);

        // now update the search index
        // @todo : what if the above methods throw exception, then no thread is deleted from index ???
        PostIndexer.scheduleUpdateThreadTask(threadDestID);

        request.setAttribute("ForumID", String.valueOf(forumDestID));
        if (MVNForumConfig.getEnableNewPost() == false) {
            throw new AssertionException("Cannot create new post because NEW_POST feature is disabled by administrator.");
        }
    }

    void processTransferPost(HttpServletRequest request)
            throws BadInputException, ObjectNotFoundException, DatabaseException,
            ForeignKeyNotFoundException, AuthenticationException, AssertionException, FloodException,
            InterceptorException, CreateException, IOException {

        OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
        MVNForumPermission permission = onlineUser.getPermission();

        // user must have been authenticated before he can delete
        permission.ensureIsAuthenticated();

        // primary key column(s)
        int threadID = ParamUtil.getParameterInt(request, "thread");
        int postID = ParamUtil.getParameterInt(request, "parent");

        // now, check the permission
        ThreadBean threadBean = DAOFactory.getThreadDAO().getBean(threadID);

        int forumID = threadBean.getForumID();
        //permission.ensureCanDeletePost(forumID);

        ForumCache.getInstance().getBean(forumID).ensureNotDisabledForum();

        // now check the password
        if (MVNForumConfig.getEnablePassword()) MyUtil.ensureCorrectCurrentPassword(request);

        // now get the destination thread and forum

        PostBean postBean = DAOFactory.getPostDAO().getFirstPost_inThread(threadID);
        String postBody = postBean.getPostBody();
        if (threadBean.getReferenceThreadID() == 0) {
            throw new AssertionException("Cannot transfer post. No reference defined");
        }
        String formFields = postBean.getFormFields();
        int threadDestID = threadBean.getReferenceThreadID();
        ThreadBean threadDestBean = DAOFactory.getThreadDAO().getBean(threadDestID);
        int forumDestID = threadDestBean.getForumID();

        // now make sure that the dest forum is existed
        ForumCache.getInstance().getBean(forumDestID);

        String currentIP = request.getRemoteAddr();
        FloodControl.ensureNotReachMaximum(MVNForumGlobal.FLOOD_ID_NEW_POST, currentIP);

        int memberID = onlineUser.getMemberID();
        String memberName = onlineUser.getMemberName();

        Timestamp now = DateUtil.getCurrentGMTTimestamp();


        ForumBean forumDestBean = ForumCache.getInstance().getBean(forumDestID);
        forumDestBean.ensureNotDisabledForum();
        forumDestBean.ensureNotClosedForum();
        forumDestBean.ensureNotLockedForum();

        // check permission
        permission.ensureCanAddThread(forumDestID);

        postBean = DAOFactory.getPostDAO().getPost(postID);

        String postCreationIP = postBean.getPostCreationIP();
        String postLastEditIP = postBean.getPostLastEditIP();
        int postFormatOption = postBean.getPostFormatOption();
        int postOption = postBean.getPostOption();
        int postStatus = postBean.getPostStatus();
        int postAttachCount = postBean.getPostAttachCount();
        int referencePostID = postBean.getReferencePostID();
        now = DateUtil.getCurrentGMTTimestamp();
        postBody = postBean.getPostBody();
        int postDestID = DAOFactory.getPostDAO().createPost(postBean.getParentPostID(), forumDestID, threadDestID,
                postBean.getMemberID(), postBean.getMemberName(), postBean.getLastEditMemberName(),
                postBean.getPostTopic(), postBody, formFields, now,
                now, postCreationIP, postLastEditIP,
                postBean.getPostEditCount(), postFormatOption, postOption,
                postStatus, postBean.getPostIcon(), postAttachCount, referencePostID);

        if ((postAttachCount > 0) && MVNForumConfig.getEnableAttachment()) {
            Collection attachBeans = DAOFactory.getAttachmentDAO().getBeans_inPost(postID);
            int actualAttachCount = attachBeans.size();

            // now check if the attachCount in talbe Post equals to the actual attachCount in table Attachment
            if (postAttachCount != actualAttachCount) {
                if (actualAttachCount != DAOFactory.getAttachmentDAO().getNumberOfBeans_inPost(postID)) {
                    throw new AssertionException("AssertionException: Serious error: cannot process Attachment Count in table Attachment");
                }
                log.warn("The attachment count in table Post and Attachment are not synchronized. In table Post = " + postAttachCount + " and in table Attachment = " + actualAttachCount + ". Synchronize to " + actualAttachCount);
                DAOFactory.getPostDAO().updateAttachCount(postID, actualAttachCount);
            }
            if (actualAttachCount > 0) {
                Iterator it = (Iterator) attachBeans.iterator();
                while (it.hasNext()) {
                    AttachmentBean attachBean = (AttachmentBean) it.next();
                    now = DateUtil.getCurrentGMTTimestamp();
                    int attachDestID = DAOFactory.getAttachmentDAO().createAttachment(postDestID, attachBean.getMemberID(), attachBean.getAttachFilename(),
                            attachBean.getAttachFileSize(), attachBean.getAttachMimeType(), attachBean.getAttachDesc(),
                            attachBean.getAttachCreationIP(), now, now,
                            attachBean.getAttachDownloadCount(), attachBean.getAttachOption(), attachBean.getAttachStatus());
                    try {
                        String filenameSource = AttachmentUtil.getAttachFilenameOnDisk(attachBean.getAttachID());
                        String filenameDest = AttachmentUtil.getAttachFilenameOnDisk(attachDestID);
                        log.debug("Attach filename to save to file system = " + filenameDest);
                        FileUtil.copyFile(filenameSource, filenameDest);
                    } catch (Exception ex) {
                        log.error("Cannot save the attachment file", ex);
                        DAOFactory.getAttachmentDAO().delete(attachDestID);
                        throw new IOException("Cannot save the attachment file to the file system.");
                    }
                }
            }
        }


        StatisticsUtil.updateMemberStatistics(memberID);

        StatisticsUtil.updateForumStatistics(forumDestID);
        StatisticsUtil.updateThreadStatistics(threadDestID);

        // now update the search index
        // @todo : what if the above methods throw exception, then no thread is deleted from index ???
        PostIndexer.scheduleUpdateThreadTask(threadDestID);

        request.setAttribute("ForumID", String.valueOf(forumID));
        request.setAttribute("ThreadID", String.valueOf(threadID));

        if (MVNForumConfig.getEnableNewPost() == false) {
            throw new AssertionException("Cannot create new post because NEW_POST feature is disabled by administrator.");
        }
    }

    void processMergePost(HttpServletRequest request)
            throws BadInputException, ObjectNotFoundException, DatabaseException,
            ForeignKeyNotFoundException, AuthenticationException, AssertionException, FloodException,
            InterceptorException, CreateException, IOException {

        OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
        MVNForumPermission permission = onlineUser.getPermission();

        // user must have been authenticated before he can delete
        permission.ensureIsAuthenticated();

        // primary key column(s)
        int threadID = ParamUtil.getParameterInt(request, "thread");
        int postID = ParamUtil.getParameterInt(request, "parent");
        int threadDestID = ParamUtil.getParameterInt(request, "destthread");

        // now, check the permission
        ThreadBean threadBean = DAOFactory.getThreadDAO().getBean(threadID);

        int forumID = threadBean.getForumID();
        //permission.ensureCanDeletePost(forumID);

        ForumCache.getInstance().getBean(forumID).ensureNotDisabledForum();

        // now check the password
        if (MVNForumConfig.getEnablePassword()) MyUtil.ensureCorrectCurrentPassword(request);

        // now get the destination thread and forum

        PostBean postBean = DAOFactory.getPostDAO().getFirstPost_inThread(threadID);
        String postBody = postBean.getPostBody();
        String formFields = postBean.getFormFields();
        ThreadBean threadDestBean = DAOFactory.getThreadDAO().getBean(threadDestID);
        int forumDestID = threadDestBean.getForumID();

        // now make sure that the dest forum is existed
        ForumCache.getInstance().getBean(forumDestID);

        String currentIP = request.getRemoteAddr();
        FloodControl.ensureNotReachMaximum(MVNForumGlobal.FLOOD_ID_NEW_POST, currentIP);

        int memberID = onlineUser.getMemberID();
        String memberName = onlineUser.getMemberName();

        Timestamp now = DateUtil.getCurrentGMTTimestamp();


        ForumBean forumDestBean = ForumCache.getInstance().getBean(forumDestID);
        forumDestBean.ensureNotDisabledForum();
        forumDestBean.ensureNotClosedForum();
        forumDestBean.ensureNotLockedForum();

        // check permission
        permission.ensureCanAddThread(forumDestID);

        postBean = DAOFactory.getPostDAO().getPost(postID);

        String postCreationIP = postBean.getPostCreationIP();
        String postLastEditIP = postBean.getPostLastEditIP();
        int postFormatOption = postBean.getPostFormatOption();
        int postOption = postBean.getPostOption();
        int postStatus = postBean.getPostStatus();
        int postAttachCount = postBean.getPostAttachCount();
        now = DateUtil.getCurrentGMTTimestamp();
        postBody = postBean.getPostBody();
        PostBean postDestBean = DAOFactory.getPostDAO().getFirstPost_inThread(threadDestID);
        int postDestID = DAOFactory.getPostDAO().createPost(postDestBean.getPostID(), forumDestID, threadDestID,
                postBean.getMemberID(), postBean.getMemberName(), postBean.getLastEditMemberName(),
                postBean.getPostTopic(), postBody, formFields, now,
                now, postCreationIP, postLastEditIP,
                postBean.getPostEditCount(), postFormatOption, postOption,
                postStatus, postBean.getPostIcon(), postAttachCount, postID);

        if ((postAttachCount > 0) && MVNForumConfig.getEnableAttachment()) {
            Collection attachBeans = DAOFactory.getAttachmentDAO().getBeans_inPost(postID);
            int actualAttachCount = attachBeans.size();

            // now check if the attachCount in talbe Post equals to the actual attachCount in table Attachment
            if (postAttachCount != actualAttachCount) {
                if (actualAttachCount != DAOFactory.getAttachmentDAO().getNumberOfBeans_inPost(postID)) {
                    throw new AssertionException("AssertionException: Serious error: cannot process Attachment Count in table Attachment");
                }
                log.warn("The attachment count in table Post and Attachment are not synchronized. In table Post = " + postAttachCount + " and in table Attachment = " + actualAttachCount + ". Synchronize to " + actualAttachCount);
                DAOFactory.getPostDAO().updateAttachCount(postID, actualAttachCount);
            }
            if (actualAttachCount > 0) {
                Iterator it = (Iterator) attachBeans.iterator();
                while (it.hasNext()) {
                    AttachmentBean attachBean = (AttachmentBean) it.next();
                    now = DateUtil.getCurrentGMTTimestamp();
                    int attachDestID = DAOFactory.getAttachmentDAO().createAttachment(postDestID, attachBean.getMemberID(), attachBean.getAttachFilename(),
                            attachBean.getAttachFileSize(), attachBean.getAttachMimeType(), attachBean.getAttachDesc(),
                            attachBean.getAttachCreationIP(), now, now,
                            attachBean.getAttachDownloadCount(), attachBean.getAttachOption(), attachBean.getAttachStatus());
                    try {
                        String filenameSource = AttachmentUtil.getAttachFilenameOnDisk(attachBean.getAttachID());
                        String filenameDest = AttachmentUtil.getAttachFilenameOnDisk(attachDestID);
                        log.debug("Attach filename to save to file system = " + filenameDest);
                        FileUtil.copyFile(filenameSource, filenameDest);
                    } catch (Exception ex) {
                        log.error("Cannot save the attachment file", ex);
                        DAOFactory.getAttachmentDAO().delete(attachDestID);
                        throw new IOException("Cannot save the attachment file to the file system.");
                    }
                }
            }
        }


        StatisticsUtil.updateMemberStatistics(memberID);

        StatisticsUtil.updateForumStatistics(forumDestID);
        StatisticsUtil.updateThreadStatistics(threadDestID);

        // now update the search index
        // @todo : what if the above methods throw exception, then no thread is deleted from index ???
        PostIndexer.scheduleUpdateThreadTask(threadDestID);

        request.setAttribute("ForumID", String.valueOf(forumID));
        request.setAttribute("ThreadID", String.valueOf(threadID));

        if (MVNForumConfig.getEnableNewPost() == false) {
            throw new AssertionException("Cannot create new post because NEW_POST feature is disabled by administrator.");
        }
    }

    void prepareEditThreadStatus(HttpServletRequest request)
            throws BadInputException, ObjectNotFoundException, DatabaseException,
            AuthenticationException, AssertionException, ForeignKeyNotFoundException {

        OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
        MVNForumPermission permission = onlineUser.getPermission();

        // primary key column(s)
        int threadID = ParamUtil.getParameterInt(request, "thread");

        ThreadBean threadBean = DAOFactory.getThreadDAO().getBean(threadID);

        ForumCache.getInstance().getBean(threadBean.getForumID()).ensureNotDisabledForum();

        // now, check the permission
        permission.ensureCanModerateThread(threadBean.getForumID());

        int numberOfPosts = DAOFactory.getPostDAO().getNumberOfEnablePosts_inThread(threadID);

        int numberOfPendingPosts = DAOFactory.getPostDAO().getNumberOfDisablePosts_inThread(threadID);

        request.setAttribute("ThreadBean", threadBean);
        request.setAttribute("NumberOfPosts", new Integer(numberOfPosts));
        request.setAttribute("NumberOfPendingPosts", new Integer(numberOfPendingPosts));
    }

    void processEditThreadStatus(HttpServletRequest request)
            throws BadInputException, ObjectNotFoundException, DatabaseException,
            ForeignKeyNotFoundException, AuthenticationException, AssertionException {

        OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
        MVNForumPermission permission = onlineUser.getPermission();

        // user must have been authenticated before he can edit thread status
        permission.ensureIsAuthenticated();

        // primary key column(s)
        int threadID = ParamUtil.getParameterInt(request, "thread");

        // now, check the permission
        ThreadBean threadBean = DAOFactory.getThreadDAO().getBean(threadID);
        int forumID = threadBean.getForumID();

        ForumCache.getInstance().getBean(forumID).ensureNotDisabledForum();

        permission.ensureCanModerateThread(forumID);

        // now check the password
        if (MVNForumConfig.getEnablePassword()) MyUtil.ensureCorrectCurrentPassword(request);

        int threadStatus = ParamUtil.getParameterInt(request, "ThreadStatus");

        ThreadBean.validateThreadStatus(threadStatus);

        // now if change from Disable to Enable, update the lastpostdate so
        // that the Watch will see this thread as a new thread
        if ((threadBean.getThreadStatus() == ThreadBean.THREAD_STATUS_DISABLED) &&
                (threadStatus != ThreadBean.THREAD_STATUS_DISABLED)) {
            Timestamp now = DateUtil.getCurrentGMTTimestamp();
            DAOFactory.getThreadDAO().updateLastPostDate(threadID, now);
        }

        DAOFactory.getThreadDAO().update_ThreadStatus(threadID, threadStatus);
        DAOFactory.getThreadDAO().updateLastPostMemberName(threadID, onlineUser.getMemberName());

        StatisticsUtil.updateForumStatistics(forumID);
        //@todo: should update other info ???

        request.setAttribute("ThreadID", String.valueOf(threadID));
        request.setAttribute("ForumID", String.valueOf(forumID));
    }

    void prepareList_limit(HttpServletRequest request)
            throws BadInputException, ObjectNotFoundException, DatabaseException,
            AssertionException, AuthenticationException, SQLException {

        OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
        MVNForumPermission permission = onlineUser.getPermission();

        int forumID = ParamUtil.getParameterInt(request, "forum");

        // make sure there is the forum
        // will throw an BadInputException if there is not this forum
        ForumBean forumBean = ForumCache.getInstance().getBean(forumID);

        forumBean.ensureNotDisabledForum();

        // make sure user can read post in this forum
        permission.ensureCanReadPost(forumID);

        // for sort and order stuff
        String sort = ParamUtil.getParameter(request, "sort");
        String order = ParamUtil.getParameter(request, "order");
        if (sort.length() == 0) sort = "ThreadLastPostDate";
        if (order.length() == 0) order = "DESC";

        int postsPerPage = onlineUser.getPostsPerPage();
        int offset = 0;
        try {
            offset = ParamUtil.getParameterInt(request, "offset");
        } catch (BadInputException e) {
            // do nothing
        }

        int totalThreads = DAOFactory.getThreadDAO().getNumberOfEnableBeans_inForum(forumID);
        if (offset > totalThreads) {
            throw new BadInputException("The offset is not allowed to be greater than total rows.");
        }

        Collection cTitle = new ArrayList();
        Collection cList = new ArrayList();
        if (!onlineUser.isMember()) {

            // Title threads
            Collection cThreadTemp = DAOFactory.getThreadDAO().getTitleThreads_perPriority_inForum(forumBean.getForumID(), onlineUser.getPermission());
            ThreadBean threadBean = null;
            for (Iterator threadIterator = cThreadTemp.iterator(); threadIterator.hasNext();) {
                int threadID = ((Integer) threadIterator.next()).intValue();
                threadBean = (ThreadBean) DAOFactory.getThreadDAO().getBean(threadID);
                if (threadBean.getThreadStatus() == ThreadBean.THREAD_STATUS_CLOSED && !MyUtil.isThread(threadBean,ThreadBean.THREAD_TYPE_LIST))
                    cTitle.add(threadBean);
            }

            // List threads
            cThreadTemp = DAOFactory.getThreadDAO().getListThreads_perPriority_inForum(forumBean.getForumID(), onlineUser.getPermission());
            threadBean = null;
            for (Iterator threadIterator = cThreadTemp.iterator(); threadIterator.hasNext();) {
                int threadID = ((Integer) threadIterator.next()).intValue();
                threadBean = (ThreadBean) DAOFactory.getThreadDAO().getBean(threadID);
                if (threadBean.getThreadStatus() == ThreadBean.THREAD_STATUS_CLOSED)
                    cList.add(threadBean);
            }
        }
        Collection threadBeans = DAOFactory.getThreadDAO().getEnableBeans_inForum_withSortSupport_limit(forumID, offset, postsPerPage, sort, order);

        //remove threads that current user dont have permission
        for (Iterator iter = threadBeans.iterator(); iter.hasNext();) {
            ThreadBean threadBean = (ThreadBean) iter.next();
            int currentForumID = threadBean.getForumID();
            if (threadBean.getThreadStatus() == ThreadBean.THREAD_STATUS_DISABLED || threadBean.getThreadStatus() == ThreadBean.THREAD_STATUS_DELETE) {
                if (permission.canModerateThread(currentForumID) == false) {
                    iter.remove();
                }
            } else if (!onlineUser.isMember() && threadBean.getThreadStatus() == ThreadBean.THREAD_STATUS_CLOSED && (MyUtil.collectionContains(cTitle, threadBean.getThreadID()) || MyUtil.collectionContains(cList, threadBean.getThreadID()))) {
                iter.remove();               
            } else if (onlineUser.isMember() && !MyUtil.canReadThread(threadBean.getThreadID(),onlineUser.getMemberName()) && !onlineUser.getMemberName().equals(threadBean.getMemberName())) {
                iter.remove();
            }
         }

        // the correct value is the enable posts - disable threads, so we could get directly from the ForumBean
        //int totalPosts = DAOFactory.getPostDAO().getNumberOfEnablePosts_inForum(forumID);
        int totalPosts = forumBean.getForumPostCount();

        int pendingThreadCount = 0;
        int threadsWithPendingPostsCount = 0;
        if (permission.canModerateThread(forumID)) {
            pendingThreadCount = DAOFactory.getThreadDAO().getNumberOfDisableBeans_inForum(forumID);
            threadsWithPendingPostsCount = DAOFactory.getThreadDAO().getNumberOfEnableThreadsWithPendingPosts_inForum(forumID);
        }

        request.setAttribute("ThreadBeans", threadBeans);
        request.setAttribute("TotalThreads", new Integer(totalThreads));
        request.setAttribute("TitleThreads", cTitle);
        request.setAttribute("ListThreads", cList);
        request.setAttribute("TotalPosts", new Integer(totalPosts));
        request.setAttribute("PendingThreadCount", new Integer(pendingThreadCount));
        request.setAttribute("ThreadsWithPendingPostsCount", new Integer(threadsWithPendingPostsCount));
    }

    public void prepareListRecentThreads_limit(HttpServletRequest request)
            throws DatabaseException, AssertionException, BadInputException,
            AuthenticationException, ObjectNotFoundException, DatabaseException {

        OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
        MVNForumPermission permission = onlineUser.getPermission();

        // for sort and order stuff
        String sort = ParamUtil.getParameter(request, "sort");
        String order = ParamUtil.getParameter(request, "order");
        if (sort.length() == 0) sort = "ThreadLastPostDate";
        if (order.length() == 0) order = "DESC";

        int postsPerPage = onlineUser.getPostsPerPage();
        int offset = 0;
        try {
            offset = ParamUtil.getParameterInt(request, "offset");
        } catch (BadInputException e) {
            // do nothing
        }

        int totalThreads = DAOFactory.getThreadDAO().getNumberOfEnableBeans();
        if (offset > totalThreads) {
            throw new BadInputException("The offset is not allowed to be greater than total rows.");
        }

        Collection threadBeans = DAOFactory.getThreadDAO().getEnableBeans_withSortSupport_limit(offset, postsPerPage, sort, order);

        // now remove thread that current user does not have permission
        for (Iterator iterator = threadBeans.iterator(); iterator.hasNext();) {
            ThreadBean threadBean = (ThreadBean) iterator.next();
            int currentForumID = threadBean.getForumID();
            if (permission.canReadPost(currentForumID) == false) {
                iterator.remove();
            } else if (ForumCache.getInstance().getBean(currentForumID).getForumStatus() == ForumBean.FORUM_STATUS_DISABLED) {
                iterator.remove();
            } else if (onlineUser.isMember() && !MyUtil.canReadThread(threadBean.getThreadID(),onlineUser.getMemberName()) && !onlineUser.getMemberName().equals(threadBean.getMemberName())) {
                iterator.remove();               
            }
        }

        request.setAttribute("ThreadBeans", threadBeans);
        request.setAttribute("TotalThreads", new Integer(totalThreads));
    }

    public void prepareListRecentTasks_limit(HttpServletRequest request)
            throws DatabaseException, AssertionException, BadInputException,
            AuthenticationException, ObjectNotFoundException, DatabaseException {

        OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
        MVNForumPermission permission = onlineUser.getPermission();

        // for sort and order stuff
        String sort = ParamUtil.getParameter(request, "sort");
        String order = ParamUtil.getParameter(request, "order");
        if (sort.length() == 0) sort = "ThreadLastPostDate";
        if (order.length() == 0) order = "DESC";

        int postsPerPage = onlineUser.getPostsPerPage();
        int offset = 0;
        try {
            offset = ParamUtil.getParameterInt(request, "offset");
        } catch (BadInputException e) {
            // do nothing
        }

        int totalThreads = DAOFactory.getThreadDAO().getNumberOfTaskBeans();
        if (offset > totalThreads) {
            throw new BadInputException("The offset is not allowed to be greater than total rows.");
        }

        Collection threadBeans = DAOFactory.getThreadDAO().getTaskBeans_withSortSupport_limit(offset, postsPerPage, sort, order);

        // now remove thread that current user does not have permission
        for (Iterator iterator = threadBeans.iterator(); iterator.hasNext();) {
            ThreadBean threadBean = (ThreadBean) iterator.next();
            int currentForumID = threadBean.getForumID();
            if (permission.canReadPost(currentForumID) == false) {
                iterator.remove();
            } else if (ForumCache.getInstance().getBean(currentForumID).getForumStatus() == ForumBean.FORUM_STATUS_DISABLED) {
                iterator.remove();
            } else if (onlineUser.isMember() && !MyUtil.canReadThread(threadBean.getThreadID(),onlineUser.getMemberName()) && !onlineUser.getMemberName().equals(threadBean.getMemberName())) {
                iterator.remove();
            }
        }

        request.setAttribute("ThreadBeans", threadBeans);
        request.setAttribute("TotalThreads", new Integer(totalThreads));
    }

    void prepareListDisabledThreads_inForum_limit(HttpServletRequest request)
            throws DatabaseException, AssertionException, BadInputException,
            AuthenticationException, ObjectNotFoundException, DatabaseException {

        OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
        MVNForumPermission permission = onlineUser.getPermission();

        // user must have been authenticated before he can view pending/disabled threads
        permission.ensureIsAuthenticated();

        int forumID = ParamUtil.getParameterInt(request, "forum");

        // make sure there is the forum
        // will throw an BadInputException if there is not this forum
        ForumCache.getInstance().getBean(forumID);

        ForumCache.getInstance().getBean(forumID).ensureNotDisabledForum();

        permission.ensureCanModerateThread(forumID);

        // for sort and order stuff
        String sort = ParamUtil.getParameter(request, "sort");
        String order = ParamUtil.getParameter(request, "order");
        if (sort.length() == 0) sort = "ThreadLastPostDate";
        if (order.length() == 0) order = "DESC";

        int postsPerPage = onlineUser.getPostsPerPage();
        int offset = 0;
        try {
            offset = ParamUtil.getParameterInt(request, "offset");
        } catch (BadInputException e) {
            // do nothing
        }

        int totalThreads = DAOFactory.getThreadDAO().getNumberOfDisableBeans_inForum(forumID);
        if (offset > totalThreads) {
            throw new BadInputException("The offset is not allowed to be greater than total rows.");
        }

        Collection threadBeans = DAOFactory.getThreadDAO().getDisableBeans_inForum_withSortSupport_limit(forumID, offset, postsPerPage, sort, order);

        request.setAttribute("ThreadBeans", threadBeans);
        request.setAttribute("TotalThreads", new Integer(totalThreads));
    }

    void prepareListRecentDisabledThreads_limit(HttpServletRequest request)
            throws DatabaseException, AssertionException, BadInputException, AuthenticationException, ObjectNotFoundException {

        OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
        MVNForumPermission permission = onlineUser.getPermission();

        // user must have been authenticated before he can view pending/disabled threads
        permission.ensureIsAuthenticated();
        permission.ensureCanModerateThreadInAnyForum();

        // for sort and order stuff
        String sort = ParamUtil.getParameter(request, "sort");
        String order = ParamUtil.getParameter(request, "order");
        if (sort.length() == 0) sort = "ThreadLastPostDate";
        if (order.length() == 0) order = "DESC";

        int postsPerPage = onlineUser.getPostsPerPage();
        int offset = 0;
        try {
            offset = ParamUtil.getParameterInt(request, "offset");
        } catch (BadInputException e) {
            // do nothing
        }

        int totalThreads = DAOFactory.getThreadDAO().getNumberOfDisableBeans();
        if (offset > totalThreads) {
            throw new BadInputException("The offset is not allowed to be greater than total rows.");
        }

        Collection threadBeans = DAOFactory.getThreadDAO().getDisableBeans_withSortSupport_limit(offset, postsPerPage, sort, order);

        // now remove thread that current user does not have permission
        for (Iterator iterator = threadBeans.iterator(); iterator.hasNext();) {
            ThreadBean threadBean = (ThreadBean) iterator.next();
            int currentForumID = threadBean.getForumID();
            if (permission.canModerateThread(currentForumID) == false) {
                iterator.remove();
            } else if (ForumCache.getInstance().getBean(currentForumID).getForumStatus() == ForumBean.FORUM_STATUS_DISABLED) {
                iterator.remove();
            }
        }

        request.setAttribute("ThreadBeans", threadBeans);
        request.setAttribute("TotalThreads", new Integer(totalThreads));
    }

    void prepareListDisabledThreads_limit_xml(HttpServletRequest request)
            throws DatabaseException, AssertionException, BadInputException, AuthenticationException, ObjectNotFoundException {

        OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
        MVNForumPermission permission = onlineUser.getPermission();

        // user must have been authenticated before he can view pending/disabled threads
        permission.ensureIsAuthenticated();
        permission.ensureCanModerateThreadInAnyForum();

        Collection pendingThreadBeans = DAOFactory.getThreadDAO().getDisableBeans_withSortSupport_limit(0, 10000, "ThreadLastPostDate", "DESC");
        // now remove thread that current user does not have permission
        for (Iterator iterator = pendingThreadBeans.iterator(); iterator.hasNext();) {
            ThreadBean threadBean = (ThreadBean) iterator.next();
            if (permission.canModerateThread(threadBean.getForumID()) == false) {
                iterator.remove();
            }
        }

        Collection threadWithPendingPostsBeans = DAOFactory.getThreadDAO().getEnableThreadsWithPendingPosts_withSortSupport_limit(0, 10000, "ForumID", "DESC");
        for (Iterator iterator = threadWithPendingPostsBeans.iterator(); iterator.hasNext();) {
            ThreadBean threadBean = (ThreadBean) iterator.next();
            if (permission.canModerateThread(threadBean.getForumID()) == false) {
                iterator.remove();
            } else {
                Collection pendingPosts = DAOFactory.getPostDAO().getDisablePosts_inThread_limit(threadBean.getThreadID(), 0, 10000);
                threadBean.setPendingPosts(pendingPosts);
            }
        }

        request.setAttribute("PendingThreadBeans", pendingThreadBeans);
        request.setAttribute("ThreadWithPendingPostsBeans", threadWithPendingPostsBeans);
    }

    void prepareListRecentEnableThreadsWithPendingPosts_limit(HttpServletRequest request)
            throws DatabaseException, AssertionException, BadInputException, AuthenticationException, ObjectNotFoundException {

        OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
        MVNForumPermission permission = onlineUser.getPermission();

        // user must have been authenticated before he can view enable threads with pending posts
        permission.ensureIsAuthenticated();
        permission.ensureCanModerateThreadInAnyForum();

        // for sort and order stuff
        String sort = ParamUtil.getParameter(request, "sort");
        String order = ParamUtil.getParameter(request, "order");
        if (sort.length() == 0) sort = "ThreadLastPostDate";
        if (order.length() == 0) order = "DESC";

        int postsPerPage = onlineUser.getPostsPerPage();
        int offset = 0;
        try {
            offset = ParamUtil.getParameterInt(request, "offset");
        } catch (BadInputException e) {
            // do nothing
        }

        int totalThreads = DAOFactory.getThreadDAO().getNumberOfEnableThreadsWithPendingPosts();
        if (offset > totalThreads) {
            throw new BadInputException("The offset is not allowed to be greater than total rows.");
        }

        Collection threadBeans = DAOFactory.getThreadDAO().getEnableThreadsWithPendingPosts_withSortSupport_limit(offset, postsPerPage, sort, order);

        // now remove thread that current user does not have permission
        for (Iterator iterator = threadBeans.iterator(); iterator.hasNext();) {
            ThreadBean threadBean = (ThreadBean) iterator.next();
            int currentForumID = threadBean.getForumID();
            if (permission.canModerateThread(currentForumID) == false) {
                iterator.remove();
            } else if (ForumCache.getInstance().getBean(currentForumID).getForumStatus() == ForumBean.FORUM_STATUS_DISABLED) {
                iterator.remove();
            } else if (onlineUser.isMember() && !MyUtil.canReadThread(threadBean.getThreadID(),onlineUser.getMemberName()) && !onlineUser.getMemberName().equals(threadBean.getMemberName())) {
                iterator.remove();
            }
        }

        request.setAttribute("ThreadBeans", threadBeans);
        request.setAttribute("TotalThreads", new Integer(totalThreads));
    }

    void prepareListEnableThreadsWithPendingPosts_inForum_limit(HttpServletRequest request)
            throws DatabaseException, AssertionException, BadInputException, AuthenticationException, ObjectNotFoundException {

        OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
        MVNForumPermission permission = onlineUser.getPermission();

        // user must have been authenticated before he can view enable threads with pending posts
        permission.ensureIsAuthenticated();

        int forumID = ParamUtil.getParameterInt(request, "forum");
        permission.ensureCanModerateThread(forumID);

        ForumCache.getInstance().getBean(forumID).ensureNotDisabledForum();

        // for sort and order stuff
        String sort = ParamUtil.getParameter(request, "sort");
        String order = ParamUtil.getParameter(request, "order");
        if (sort.length() == 0) sort = "ThreadLastPostDate";
        if (order.length() == 0) order = "DESC";

        int postsPerPage = onlineUser.getPostsPerPage();
        int offset = 0;
        try {
            offset = ParamUtil.getParameterInt(request, "offset");
        } catch (BadInputException e) {
            // do nothing
        }

        int totalThreads = DAOFactory.getThreadDAO().getNumberOfEnableThreadsWithPendingPosts_inForum(forumID);
        if (offset > totalThreads) {
            throw new BadInputException("The offset is not allowed to be greater than total rows.");
        }

        Collection threadBeans = DAOFactory.getThreadDAO().getEnableThreadsWithPendingPosts_inForum_withSortSupport_limit(forumID, offset, postsPerPage, sort, order);

        request.setAttribute("ThreadBeans", threadBeans);
        request.setAttribute("TotalThreads", new Integer(totalThreads));
    }

    void prepareModerationControlPanel(HttpServletRequest request)
            throws DatabaseException, DatabaseException, AssertionException, DatabaseException, AuthenticationException {

        OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
        MVNForumPermission permission = onlineUser.getPermission();

        // user must have been authenticated before he can view enable threads with pending posts
        permission.ensureIsAuthenticated();
        permission.ensureCanModerateThreadInAnyForum();

        Collection forumBeans = ForumCache.getInstance().getBeans();
        for (Iterator iter = forumBeans.iterator(); iter.hasNext();) {
            ForumBean forumBean = (ForumBean) iter.next();
            int forumID = forumBean.getForumID();

            int pendingThreadCount = 0;
            int threadsWithPendingPostsCount = 0;
            int pendingPostCount = 0;

            if (permission.canModerateThread(forumID) && (forumBean.getForumStatus() != ForumBean.FORUM_STATUS_DISABLED)) {
                pendingThreadCount = DAOFactory.getThreadDAO().getNumberOfDisableBeans_inForum(forumID);
                threadsWithPendingPostsCount = DAOFactory.getThreadDAO().getNumberOfEnableThreadsWithPendingPosts_inForum(forumID);
                pendingPostCount = DAOFactory.getPostDAO().getNumberOfDisablePosts_inForum(forumID);
            }

            // note that if user does not have permission on this forum, then the value is 0
            forumBean.setPendingThreadCount(pendingThreadCount);
            forumBean.setThreadsWithPendingPostsCount(threadsWithPendingPostsCount);
            forumBean.setPendingPostCount(pendingPostCount);
        }

        int pendingThreadCount = DAOFactory.getThreadDAO().getNumberOfDisableBeans();
        int threadsWithPendingPostsCount = DAOFactory.getThreadDAO().getNumberOfEnableThreadsWithPendingPosts();

        // Note that because this forumBeans is a new instance
        // we have to put it in session instead of get it again from the ForumCache
        request.setAttribute("ForumBeans", forumBeans);
        request.setAttribute("PendingThreadCount", new Integer(pendingThreadCount));
        request.setAttribute("ThreadsWithPendingPostsCount", new Integer(threadsWithPendingPostsCount));
    }

    void prepareModeratePendingThreads_inForum_limit(HttpServletRequest request)
            throws AssertionException, DatabaseException, AuthenticationException, BadInputException,
            DatabaseException, ObjectNotFoundException {

        OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
        MVNForumPermission permission = onlineUser.getPermission();

        // user must have been authenticated before he can view pending/disabled threads
        permission.ensureIsAuthenticated();

        int forumID = ParamUtil.getParameterInt(request, "forum");

        // make sure there is the forum
        // will throw an BadInputException if there is not this forum
        ForumCache.getInstance().getBean(forumID).ensureNotDisabledForum();
        permission.ensureCanModerateThread(forumID);

        // for sort and order stuff
        String sort = ParamUtil.getParameter(request, "sort");
        String order = ParamUtil.getParameter(request, "order");
        if (sort.length() == 0) sort = "ThreadLastPostDate";
        if (order.length() == 0) order = "DESC";

        int postsPerPage = onlineUser.getPostsPerPage();
        int offset = 0;
        try {
            offset = ParamUtil.getParameterInt(request, "offset");
        } catch (BadInputException e) {
            // do nothing
        }

        int totalThreads = DAOFactory.getThreadDAO().getNumberOfDisableBeans_inForum(forumID);
        if (offset > totalThreads) {
            throw new BadInputException("The offset is not allowed to be greater than total rows.");
        }

        Collection threadBeans = DAOFactory.getThreadDAO().getDisableBeans_inForum_withSortSupport_limit(forumID, offset, postsPerPage, sort, order);
        Collection firstPostBeans = new ArrayList();

        for (Iterator iterator = threadBeans.iterator(); iterator.hasNext();) {
            ThreadBean threadBean = (ThreadBean) iterator.next();
            PostBean postBean = DAOFactory.getPostDAO().getFirstPost_inThread(threadBean.getThreadID());
            firstPostBeans.add(postBean);
            // very slow here
            /** @todo find a better solution */
            MemberBean memberBean = null;
            if (postBean.getMemberID() != 0 && postBean.getMemberID() != MVNForumConstant.MEMBER_ID_OF_GUEST) {
                memberBean = DAOFactory.getMemberDAO().getMember_forPublic(postBean.getMemberID());
            }
            postBean.setMemberBean(memberBean);

            int postAttachCount = postBean.getPostAttachCount();
            if ((postAttachCount > 0) && MVNForumConfig.getEnableAttachment()) {
                int postID = postBean.getPostID();
                Collection attachBeans = DAOFactory.getAttachmentDAO().getBeans_inPost(postID);
                int actualAttachCount = attachBeans.size();

                // now check if the attachCount in talbe Post equals to the actual attachCount in table Attachment
                if (postAttachCount != actualAttachCount) {
                    if (actualAttachCount != DAOFactory.getAttachmentDAO().getNumberOfBeans_inPost(postID)) {
                        throw new AssertionException("AssertionException: Serious error: cannot process Attachment Count in table Attachment");
                    }
                    log.warn("The attachment count in table Post and Attachment are not synchronized. In table Post = " +
                            postAttachCount + " and in table Attachment = " + actualAttachCount + ". Synchronize to " + actualAttachCount);
                    DAOFactory.getPostDAO().updateAttachCount(postID, actualAttachCount);
                }
                if (actualAttachCount > 0) {
                    postBean.setAttachmentBeans(attachBeans);
                }
            }
        }

        request.setAttribute("FirstPostBeans", firstPostBeans);
        request.setAttribute("ThreadBeans", threadBeans);
        request.setAttribute("TotalThreads", new Integer(totalThreads));
    }

    void processModeratePendingThreads(HttpServletRequest request)
            throws AssertionException, DatabaseException, AuthenticationException,
            BadInputException, DatabaseException, ObjectNotFoundException, ForeignKeyNotFoundException {

        OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
        MVNForumPermission permission = onlineUser.getPermission();

        // user must have been authenticated before he can moderate pending/disabled threads
        permission.ensureIsAuthenticated();

        // check normal permission, note that we dont check
        // permission on a forumID because we allow moderate posts
        // in multiple forums even if the web interface does not support it
        int forumID = -1;
        try {
            forumID = ParamUtil.getParameterInt(request, "forum");
            ForumCache.getInstance().getBean(forumID);// check valid forumID
            permission.ensureCanModerateThread(forumID);

            ForumCache.getInstance().getBean(forumID).ensureNotDisabledForum();
        } catch (BadInputException ex) {
            // just ignore, in case of use customized client
        }
        permission.ensureCanModerateThreadInAnyForum();

        try {
            String prefix = "modthreadaction_";
            for (Enumeration enum1 = request.getParameterNames(); enum1.hasMoreElements();) {
                String param = (String) enum1.nextElement();
                if (param.startsWith(prefix)) {
                    String modValue = ParamUtil.getParameter(request, param, true);
                    String strThreadID = param.substring(prefix.length());
                    int threadID = Integer.parseInt(strThreadID);
                    if (modValue.equals("approve")) {
                        ThreadBean threadBean = DAOFactory.getThreadDAO().getBean(threadID);
                        int currentForumID = threadBean.getForumID();
                        permission.ensureCanModerateThread(currentForumID);
                        DAOFactory.getThreadDAO().update_ThreadStatus(threadID, ThreadBean.THREAD_STATUS_DEFAULT);
                        // now if change from Disable to Enable, update the lastpostdate so
                        // that the Watch will see this thread as a new thread
                        if (threadBean.getThreadStatus() == ThreadBean.THREAD_STATUS_DISABLED) {
                            Timestamp now = DateUtil.getCurrentGMTTimestamp();
                            DAOFactory.getThreadDAO().updateLastPostDate(threadID, now);
                        }
                    } else if (modValue.equals("accept")) {
                        ThreadBean threadBean = DAOFactory.getThreadDAO().getBean(threadID);
                        int currentForumID = threadBean.getForumID();
                        permission.ensureCanModerateThread(currentForumID);
                        DAOFactory.getThreadDAO().update_ThreadStatus(threadID, ThreadBean.THREAD_STATUS_ACCEPTED);
                        // now if change from Disable to Enable, update the lastpostdate so
                        // that the Watch will see this thread as a new thread
                        if (threadBean.getThreadStatus() == ThreadBean.THREAD_STATUS_DISABLED) {
                            Timestamp now = DateUtil.getCurrentGMTTimestamp();
                            DAOFactory.getThreadDAO().updateLastPostDate(threadID, now);
                        }
                        DAOFactory.getThreadDAO().updateLastPostMemberName(threadID, onlineUser.getMemberName());
                    } else if (modValue.equals("delete")) {
                        ThreadBean threadBean = DAOFactory.getThreadDAO().getBean(threadID);
                        deleteThread(request, threadBean);
                    } else {
                        // it means ignore, do nothing
                    }
                }
            }
        } finally {
            // now update the forum statistics
            if (forumID != -1) {
                StatisticsUtil.updateForumStatistics(forumID);
            }
        }

        request.setAttribute("ForumID", String.valueOf(forumID));
    }

    void prepareList_inFavorite(HttpServletRequest request)
            throws DatabaseException, AssertionException, BadInputException, AuthenticationException, ObjectNotFoundException {

        OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
        MVNForumPermission permission = onlineUser.getPermission();
        permission.ensureIsAuthenticated();

        int memberID = onlineUser.getMemberID();

        Collection threadBeans = DAOFactory.getThreadDAO().getBeans_inFavorite_inMember(memberID);

        //remove threads that current user dont have permission
        for (Iterator iter = threadBeans.iterator(); iter.hasNext();) {
            ThreadBean threadBean = (ThreadBean) iter.next();
            int currentForumID = threadBean.getForumID();
            if (permission.canReadPost(currentForumID) == false) {
                iter.remove();
            } else if (threadBean.getThreadStatus() == ThreadBean.THREAD_STATUS_DISABLED || threadBean.getThreadStatus() == ThreadBean.THREAD_STATUS_DELETE) {
                if (permission.canModerateThread(currentForumID) == false) {
                    iter.remove();
                }
            } else if (ForumCache.getInstance().getBean(currentForumID).getForumStatus() == ForumBean.FORUM_STATUS_DISABLED) {
                iter.remove();
            }
        }

        request.setAttribute("ThreadBeans", threadBeans);
    }

    void prepareListRSS(HttpServletRequest request)
            throws DatabaseException, AssertionException, BadInputException,
            AuthenticationException, ObjectNotFoundException {

        OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
        MVNForumPermission permission = onlineUser.getPermission();

        // for sort and order stuff
        String sort = ParamUtil.getParameter(request, "sort");
        String order = ParamUtil.getParameter(request, "order");
        if (sort.length() == 0) sort = "ThreadLastPostDate";
        if (order.length() == 0) order = "DESC";

        int offset = 0;
        try {
            offset = ParamUtil.getParameterInt(request, "offset");
        } catch (BadInputException e) {
            // do nothing
        }

        // now find that user want global/category/forum RSS
        int forumID = -1;
        int categoryID = -1;
        try {
            forumID = ParamUtil.getParameterInt(request, "forum");
        } catch (Exception ex) {
            try {
                //categoryID = ParamUtil.getParameterInt(request, "category");
            } catch (Exception ex1) {
            }
        }

        Collection threadBeans = null;
        if (forumID > 0) {
            int totalThreads = DAOFactory.getThreadDAO().getNumberOfEnableBeans_inForum(forumID);
            if (offset > totalThreads) {
                throw new BadInputException("The offset is not allowed to be greater than total rows.");
            }
            if (permission.canReadPost(forumID)) {
                threadBeans = DAOFactory.getThreadDAO().getEnableBeans_inForum_withSortSupport_limit(forumID, offset, MVNForumConfig.getRowsPerRSS(), sort, order);
            } else {
                // dont have permission on this forum, just create empty Collection
                threadBeans = new ArrayList();
            }
        } else if (categoryID > 0) {
            //@todo implement later
        } else {
            int totalThreads = DAOFactory.getThreadDAO().getNumberOfEnableBeans();
            if (offset > totalThreads) {
                throw new BadInputException("The offset is not allowed to be greater than total rows.");
            }
            threadBeans = DAOFactory.getThreadDAO().getEnableBeans_withSortSupport_limit(offset, MVNForumConfig.getRowsPerRSS(), sort, order);

            //remove threads that current user dont have permission
            for (Iterator iter = threadBeans.iterator(); iter.hasNext();) {
                ThreadBean threadBean = (ThreadBean) iter.next();
                int currentForumID = threadBean.getForumID();
                if (permission.canReadPost(currentForumID) == false) {
                    iter.remove();
                } else if (ForumCache.getInstance().getBean(currentForumID).getForumStatus() == ForumBean.FORUM_STATUS_DISABLED) {
                    iter.remove();
                }
            }
        }

        request.setAttribute("ThreadBeans", threadBeans);
        request.setAttribute("ForumID", new Integer(forumID));
        request.setAttribute("CategoryID", new Integer(categoryID));
    }

}
