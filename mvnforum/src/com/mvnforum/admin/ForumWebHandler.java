/*
 * $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/src/com/mvnforum/admin/ForumWebHandler.java,v 1.1 2004/09/13 10:03:46 Behravan Exp $
 * $Author: Behravan $
 * $Revision: 1.1 $
 * $Date: 2004/09/13 10:03:46 $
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
package com.mvnforum.admin;

import com.mvnforum.MVNForumConfig;
import com.mvnforum.MyUtil;
import com.mvnforum.auth.AuthenticationException;
import com.mvnforum.auth.MVNForumPermission;
import com.mvnforum.auth.OnlineUser;
import com.mvnforum.auth.OnlineUserManager;
import com.mvnforum.db.DAOFactory;
import com.mvnforum.db.ForumBean;
import com.mvnforum.search.DeletePostIndexTask;
import com.mvnforum.search.PostIndexer;
import net.myvietnam.mvncore.exception.*;
import net.myvietnam.mvncore.util.DateUtil;
import net.myvietnam.mvncore.util.FileUtil;
import net.myvietnam.mvncore.util.ParamUtil;

import javax.servlet.http.HttpServletRequest;
import java.io.File;
import java.io.IOException;
import java.sql.Timestamp;

class ForumWebHandler {

    private OnlineUserManager onlineUserManager = OnlineUserManager.getInstance();

    ForumWebHandler() {
    }

    void processAdd(HttpServletRequest request)
            throws BadInputException, CreateException, DatabaseException, DuplicateKeyException,
            ForeignKeyNotFoundException, AuthenticationException, AssertionException, IOException {

        OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
        MVNForumPermission permission = onlineUser.getPermission();
        permission.ensureCanAddForum();

        Timestamp now = DateUtil.getCurrentGMTTimestamp();

        int categoryID = ParamUtil.getParameterInt(request, "CategoryID");
        String forumName = ParamUtil.getParameterSafe(request, "ForumName", true);
        String forumDesc = ParamUtil.getParameterSafe(request, "ForumDesc", false);
        int forumType = ParamUtil.getParameterInt(request, "ForumType");
        int forumForm = ParamUtil.getParameterInt(request, "ForumForm");
        int forumFormatOption = 0;//@todo review and support it later
        int forumOption = 0;//@todo review and support it later
        int forumStatus = ParamUtil.getParameterInt(request, "ForumStatus");
        int forumModerationMode = ParamUtil.getParameterInt(request, "ForumModerationMode");
        String forumPassword = "";//@todo review and support it later

        // check valid
        ForumBean.validateForumType(forumType);
        ForumBean.validateForumForm(forumForm);
        ForumBean.validateForumFormatOption(forumFormatOption);
        ForumBean.validateForumOption(forumOption);
        ForumBean.validateForumStatus(forumStatus);
        ForumBean.validateForumModerationMode(forumModerationMode);

        int forumID = DAOFactory.getForumDAO().createForum(categoryID, ""/*lastPostMemberName*/, forumName,
                forumDesc, now/*forumCreationDate*/, now/*forumModifiedDate*/,
                now/*forumLastPostDate*/, 0/*forumOrder*/, forumType, forumForm,
                forumFormatOption, forumOption, forumStatus,
                forumModerationMode, forumPassword, 0/*forumThreadCount*/,
                0/*forumPostCount*/);

        String forumDir = MVNForumConfig.getFormDir() + File.separatorChar + "forum_" + forumID;
        FileUtil.createDirs(forumDir, true);

        // Check if the user created forum should be the owner (ForumAdmin) of that forum
        if (MVNForumConfig.getEnableAutoForumOwner()) {
            int memberID = onlineUser.getMemberID();
            DAOFactory.getMemberForumDAO().create(memberID, forumID, MVNForumPermission.PERMISSION_FORUM_ADMIN);
            onlineUser.reloadPermission();
        }

        request.setAttribute("ForumName", forumName);
    }

    void prepareDelete(HttpServletRequest request)
            throws BadInputException, ObjectNotFoundException, DatabaseException, AuthenticationException, AssertionException {

        OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
        MVNForumPermission permission = onlineUser.getPermission();

        // primary key column(s)
        int forumID = ParamUtil.getParameterInt(request, "forum");

        permission.ensureCanDeleteForum(forumID);

        ForumBean forumBean = DAOFactory.getForumDAO().getBean(forumID);
        int numberOfThreads = DAOFactory.getThreadDAO().getNumberOfEnableBeans_inForum(forumID);
        int numberOfPosts = DAOFactory.getPostDAO().getNumberOfEnablePosts_inForum(forumID);

        int numberOfPendingThreads = DAOFactory.getThreadDAO().getNumberOfDisableBeans_inForum(forumID);
        int numberOfPendingPosts = DAOFactory.getPostDAO().getNumberOfDisablePosts_inForum(forumID);

        request.setAttribute("ForumBean", forumBean);
        request.setAttribute("NumberOfThreads", new Integer(numberOfThreads));
        request.setAttribute("NumberOfPosts", new Integer(numberOfPosts));
        request.setAttribute("NumberOfPendingThreads", new Integer(numberOfPendingThreads));
        request.setAttribute("NumberOfPendingPosts", new Integer(numberOfPendingPosts));
    }

    void processDelete(HttpServletRequest request)
            throws BadInputException, ObjectNotFoundException, DatabaseException, AuthenticationException, AssertionException {

        OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
        MVNForumPermission permission = onlineUser.getPermission();

        // primary key column(s)
        int forumID = ParamUtil.getParameterInt(request, "forum");

        // user must have been authenticated before he can delete
        permission.ensureIsAuthenticated();

        permission.ensureCanDeleteForum(forumID);

        // now check the password
        MyUtil.ensureCorrectCurrentPassword(request);

        // Delete all attachments in this forum,
        // we must call this before any attempt to delete the post/thread/forum
        // That is, the order when delete is VERY IMPORTANT
        AttachmentWebHandler.deleteAttachments_inForum(forumID);

        DAOFactory.getGroupForumDAO().delete_inForum(forumID);
        DAOFactory.getMemberForumDAO().delete_inForum(forumID);

        DAOFactory.getFavoriteThreadDAO().delete_inForum(forumID);

        DAOFactory.getWatchDAO().delete_inForum(forumID);

        DAOFactory.getPostDAO().delete_inForum(forumID);
        DAOFactory.getThreadDAO().delete_inForum(forumID);

        // now delete the forum, note that we delete it after delete all child objects
        DAOFactory.getForumDAO().delete(forumID);

        // now update the search index
        PostIndexer.scheduleDeletePostTask(forumID, DeletePostIndexTask.OBJECT_TYPE_FORUM);
    }

    void prepareEdit(HttpServletRequest request)
            throws BadInputException, ObjectNotFoundException, DatabaseException, AuthenticationException, AssertionException {

        OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
        MVNForumPermission permission = onlineUser.getPermission();

        // primary key column(s)
        int forumID = ParamUtil.getParameterInt(request, "forum");

        permission.ensureCanEditForum(forumID);

        ForumBean bean = DAOFactory.getForumDAO().getBean(forumID);

        request.setAttribute("ForumBean", bean);
    }

    void processUpdate(HttpServletRequest request)
            throws BadInputException, ObjectNotFoundException, DatabaseException, DuplicateKeyException,
            ForeignKeyNotFoundException, AuthenticationException, AssertionException {

        OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
        MVNForumPermission permission = onlineUser.getPermission();

        // primary key column(s)
        int forumID = ParamUtil.getParameterInt(request, "ForumID");

        permission.ensureCanEditForum(forumID);

        Timestamp now = DateUtil.getCurrentGMTTimestamp();


        // column(s) to update
        int categoryID = ParamUtil.getParameterInt(request, "CategoryID");
        String forumName = ParamUtil.getParameterSafe(request, "ForumName", true);
        String forumDesc = ParamUtil.getParameterSafe(request, "ForumDesc", false);
        boolean deleteVotes = ParamUtil.getParameterBoolean(request, "DeleteVotes");
        Timestamp forumModifiedDate = now;
        int forumOrder = ParamUtil.getParameterInt(request, "ForumOrder");
        if (forumOrder < 0) {
            throw new BadInputException("ForumOrder cannot be negative");
        }
        int forumType = ParamUtil.getParameterInt(request, "ForumType");
        int forumForm = ParamUtil.getParameterInt(request, "ForumForm");
        int forumFormatOption = 0;//ParamUtil.getParameterInt(request, "ForumFormatOption");
        int forumOption = 0;//ParamUtil.getParameterInt(request, "ForumOption");
        int forumStatus = ParamUtil.getParameterInt(request, "ForumStatus");
        int forumModerationMode = ParamUtil.getParameterInt(request, "ForumModerationMode");

        // check valid
        ForumBean.validateForumType(forumType);
        ForumBean.validateForumForm(forumForm);
        ForumBean.validateForumFormatOption(forumFormatOption);
        ForumBean.validateForumOption(forumOption);
        ForumBean.validateForumStatus(forumStatus);
        ForumBean.validateForumModerationMode(forumModerationMode);

        if (deleteVotes) {
          DAOFactory.getThreadDAO().deleteVotes_inForum(forumID);
        }
        DAOFactory.getForumDAO().update(forumID, // primary key
                categoryID, forumName, forumDesc,
                forumModifiedDate, forumOrder, forumType, forumForm,
                forumFormatOption, forumOption, forumStatus,
                forumModerationMode);
    }

    /*
     * @todo: check permission
     */
    void processUpdateForumOrder(HttpServletRequest request)
            throws BadInputException, DatabaseException, DuplicateKeyException,
            ObjectNotFoundException, AuthenticationException, AssertionException {

        OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
        MVNForumPermission permission = onlineUser.getPermission();

        // primary key column(s)
        int forumID = ParamUtil.getParameterInt(request, "forum");

        permission.ensureCanEditForum(forumID);

        Timestamp now = DateUtil.getCurrentGMTTimestamp();

        String action = ParamUtil.getParameterSafe(request, "action", true);
        if (action.equals("up")) {
            DAOFactory.getForumDAO().decreaseForumOrder(forumID, now);
        } else if (action.equals("down")) {
            DAOFactory.getForumDAO().increaseForumOrder(forumID, now);
        } else {
            throw new BadInputException("Cannot update ForumOrder: unknown action: " + action);
        }
    }

    void prepareForumManagement(HttpServletRequest request)
            throws AssertionException, DatabaseException, AuthenticationException {
        OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
        MVNForumPermission permission = onlineUser.getPermission();
        if ((permission.canEditAnyForum() == false) && (permission.canAddForum() == false)) {
            permission.ensureCanEditAnyForum(); // is this the correct permission
            permission.ensureCanAddForum();
        }
    }
}
