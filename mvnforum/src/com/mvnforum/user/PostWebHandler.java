/*
 * $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/src/com/mvnforum/user/PostWebHandler.java,v 1.10 2004/11/09 11:21:04 Ziska Exp $
 * $Author: Ziska $
 * $Revision: 1.10 $
 * $Date: 2004/11/09 11:21:04 $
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
import com.mvnforum.common.StatisticsUtil;
import com.mvnforum.db.*;
import com.mvnforum.search.DeletePostIndexTask;
import com.mvnforum.search.PostIndexer;
import com.mvnforum.search.SearchQuery;
import net.myvietnam.mvncore.exception.*;
import net.myvietnam.mvncore.filter.DisableHtmlTagFilter;
import net.myvietnam.mvncore.interceptor.InterceptorService;
import net.myvietnam.mvncore.security.FloodControl;
import net.myvietnam.mvncore.util.DateUtil;
import net.myvietnam.mvncore.util.ParamUtil;
import net.myvietnam.mvncore.util.StringUtil;
import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;

import javax.servlet.http.HttpServletRequest;
import java.io.IOException;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.*;

class PostWebHandler {

	private static Log log = LogFactory.getLog(PostWebHandler.class);

	private OnlineUserManager onlineUserManager = OnlineUserManager
			.getInstance();
	private AttachmentWebHandler attachmentWebHandler = new AttachmentWebHandler();

	PostWebHandler() {
	}

	/**
	 * This method is for addpost page
	 */
	void prepareAdd(HttpServletRequest request) throws ObjectNotFoundException,
			DatabaseException, BadInputException, AuthenticationException,
			AssertionException {

		if (MVNForumConfig.getEnableNewPost() == false) {
			throw new AssertionException(
					"Cannot create new post because NEW_POST feature is disabled by administrator.");
		}
		OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
		MVNForumPermission permission = onlineUser.getPermission();

		if (MVNForumConfig.isGuestUserInDatabase() == false) {
			permission.ensureIsAuthenticated();
		}

		// we set this action attribute first because the return below can make
		// method return prematurely
		request.setAttribute("action", "addnew");

		int parentPostID = 0;
		try {
			// neu co parent thi` khong co forum !!!
			parentPostID = ParamUtil.getParameterInt(request, "parent");
		} catch (Exception ex) {
			// do nothing
			// NOTE: we cannot return here since user can have a parameter
			// parent = 0
		}

		if (parentPostID == 0) {// new thread
			int forumID = ParamUtil.getParameterInt(request, "forum");

			ForumBean forumBean = ForumCache.getInstance().getBean(forumID);
			forumBean.ensureNotDisabledForum();
			forumBean.ensureNotClosedForum();
			forumBean.ensureNotLockedForum();

			permission.ensureCanAddThread(forumID);
		} else {// reply to a post
			// this is a parent post
			PostBean postBean = DAOFactory.getPostDAO().getPost(parentPostID);// can
																				// throw
																				// DatabaseException

			// check permission
			int forumID = postBean.getForumID();

			ForumBean forumBean = ForumCache.getInstance().getBean(forumID);
			forumBean.ensureNotDisabledForum();
			forumBean.ensureNotClosedForum();
			forumBean.ensureNotLockedForum();

			permission.ensureCanAddPost(forumID);

			// now we prepare to list lastest post in the thread
			int threadID = postBean.getThreadID();

			// now check if thread is closed or locked, if it is, then cannot
			// reply to a post
			ThreadBean threadBean = DAOFactory.getThreadDAO().getBean(threadID);

			threadBean.ensureStatusCanReply();

			Collection postBeans = DAOFactory.getPostDAO()
					.getLastEnablePosts_inThread_limit(threadID,
							MVNForumConfig.ROWS_IN_LAST_REPLIES);
			request.setAttribute("ParentPostBean", postBean);
			request.setAttribute("PostBeans", postBeans);
		}

		boolean isPreviewing = ParamUtil
				.getParameterBoolean(request, "preview");
		if (isPreviewing) {
			// Check if user enter some text or not
			ParamUtil.getParameter(request, "PostTopic", true);
			ParamUtil.getParameter(request, "message", true);// use message
																// instead of
																// MessageBody

			MemberBean memberBean = DAOFactory.getMemberDAO()
					.getMember_forPublic(onlineUser.getMemberID());
			request.setAttribute("MemberBean", memberBean);
		}
	}

	void processAdd(HttpServletRequest request) throws ObjectNotFoundException,
			AssertionException, DatabaseException, CreateException,
			IOException, BadInputException, ForeignKeyNotFoundException,
			AuthenticationException, FloodException, InterceptorException {

		if (MVNForumConfig.getEnableNewPost() == false) {
			throw new AssertionException(
					"Cannot create new post because NEW_POST feature is disabled by administrator.");
		}

		String currentIP = request.getRemoteAddr();
		FloodControl.ensureNotReachMaximum(MVNForumGlobal.FLOOD_ID_NEW_POST,
				currentIP);

		OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
		MVNForumPermission permission = onlineUser.getPermission();

		int memberID = onlineUser.getMemberID();
		String memberName = onlineUser.getMemberName();

		Timestamp now = DateUtil.getCurrentGMTTimestamp();

		int parentPostID = ParamUtil.getParameterInt(request, "parent");
		boolean attachMore = ParamUtil.getParameterBoolean(request,
				"AttachMore");
		boolean voteThread = ParamUtil.getParameterBoolean(request,
				"VoteThread");
		boolean titleThread = ParamUtil.getParameterBoolean(request,
				"TitleThread");
		boolean listThread = ParamUtil.getParameterBoolean(request,
				"ListThread");
		boolean addFavoriteThread = ParamUtil.getParameterBoolean(request,
				"AddFavoriteParentThread");
		boolean addWatchThread = ParamUtil.getParameterBoolean(request,
				"AddWatchParentThread");

		String postTopic = ParamUtil.getParameter(request, "PostTopic", true);
		postTopic = DisableHtmlTagFilter.filter(postTopic);// always disable
															// HTML
		InterceptorService.getInstance().validateContent(postTopic);

		String postBody = ParamUtil.getParameter(request, "message", true);// use
																			// message
																			// instead
																			// of
																			// MessageBody
		postBody = DisableHtmlTagFilter.filter(postBody);// always disable HTML
		InterceptorService.getInstance().validateContent(postBody);
		String formFields = ParamUtil
				.getParameter(request, "FormFields", false);

		String postIcon = ParamUtil.getParameter(request, "PostIcon");
		postIcon = DisableHtmlTagFilter.filter(postIcon);// always disable HTML

		int forumID = 0;
		int threadID = 0;
		boolean isPendingThread = false;
		if (parentPostID == 0) {// new thread
			forumID = ParamUtil.getParameterInt(request, "forum");

			ForumBean forumBean = ForumCache.getInstance().getBean(forumID);
			forumBean.ensureNotDisabledForum();
			forumBean.ensureNotClosedForum();
			forumBean.ensureNotLockedForum();

			// check permission
			permission.ensureCanAddThread(forumID);

			String lastPostMemberName = memberName;
			int threadType = 0;
			if (voteThread)
				threadType |= ThreadBean.THREAD_TYPE_COMPETITION;
			if (titleThread)
				threadType |= ThreadBean.THREAD_TYPE_TITLE;
			if (listThread)
				threadType |= ThreadBean.THREAD_TYPE_LIST;
			int threadOption = 0;// @todo review and support it later
			int threadStatus = ThreadBean.THREAD_STATUS_DEFAULT;
			if (forumBean.shouldModerateThread()) {
				threadStatus = ThreadBean.THREAD_STATUS_DISABLED;
				isPendingThread = true;
			}
			int threadHasPoll = 0;// @todo review and support it later
			int threadDuration = 0;// @todo review and support it later
			int referenceThreadID = 0;// @todo review and support it later
			threadID = DAOFactory.getThreadDAO().createThread(forumID,
					memberName, lastPostMemberName, postTopic, postBody,
					0/* threadVoteCount */, 0/* threadVoteTotalStars */,
					now/* threadCreationDate */, now/* threadLastPostDate */,
					threadType, threadOption, threadStatus, threadHasPoll,
					0/* threadViewCount */, 0/* threadReplyCount */, postIcon,
					threadDuration, referenceThreadID);
		} else {// reply to a post
			PostBean parentPostBean = DAOFactory.getPostDAO().getPost(
					parentPostID);
			forumID = parentPostBean.getForumID();
			threadID = parentPostBean.getThreadID();

			ForumBean forumBean = ForumCache.getInstance().getBean(forumID);
			forumBean.ensureNotDisabledForum();
			forumBean.ensureNotClosedForum();
			forumBean.ensureNotLockedForum();

			// check permission
			permission.ensureCanAddPost(forumID);

			// now check if thread is closed or locked, if it is, then cannot
			// reply to a post
			ThreadBean threadBean = DAOFactory.getThreadDAO().getBean(threadID);
			threadBean.ensureStatusCanReply();
		}

		// Timestamp postLastEditDate = now;
		String postCreationIP = currentIP;
		String postLastEditIP = "";// should we init it to postCreationIP ???
		int postFormatOption = 0;
		int postOption = 0;
		int postStatus = 0;
		if (ForumCache.getInstance().getBean(forumID).shouldModeratePost()) {
			// we will not disble post that is a thread (parentPostID == 0)
			if (parentPostID != 0) {// replied post
				postStatus = PostBean.POST_STATUS_DISABLED;
			}
		}
		int postAttachCount = 0;
		int referencePostID = 0;

		int postID = DAOFactory.getPostDAO().createPost(parentPostID, forumID,
				threadID, memberID, memberName, ""/* lastEditMemberName */,
				postTopic, postBody, formFields, now/* postCreationDate */,
				now/* postLastEditDate */, postCreationIP, postLastEditIP,
				0/* postEditCount */, postFormatOption, postOption, postStatus,
				postIcon, postAttachCount, referencePostID);

		if (parentPostID == 0) {
			String form = MyUtil.getFormField(formFields, "Form");
			if (!form.equals(""))
				attachmentWebHandler.addWork_inThread(request, threadID,
						postID, form);
		}

		StatisticsUtil.updateMemberStatistics(memberID);

		StatisticsUtil.updateForumStatistics(forumID);
		StatisticsUtil.updateThreadStatistics(threadID);

		/** @todo Update PostEditLog table here */

		// add favorite thread if user checked it
		if (addFavoriteThread) {
			permission.ensureIsAuthenticated();
			// @todo: add checking of MVNForumConfig.getEnableFavoriteThread()
			// check to make sure that this user doesnt exceed his favorite max
			int currentFavoriteCount = DAOFactory.getFavoriteThreadDAO()
					.getNumberOfBeans_inMember(memberID);
			int maxFavorites = MVNForumConfig.getMaxFavoriteThread();
			if (currentFavoriteCount < maxFavorites) {
				Timestamp favoriteCreationDate = now;
				int favoriteType = 0; // @todo implement it later
				int favoriteOption = 0; // @todo implement it later
				int favoriteStatus = 0; // @todo implement it later

				// now check permission the this user have the readPost
				// permission
				permission.ensureCanReadPost(forumID);

				// has the permission now, then insert to database
				try {
					DAOFactory.getFavoriteThreadDAO().create(memberID,
							threadID, forumID, favoriteCreationDate,
							favoriteType, favoriteOption, favoriteStatus);
				} catch (DuplicateKeyException ex) {
					// already add favorite thread, just ignore
				}
			}
		}

		// add watch if user checked it
		if (addWatchThread) {
			permission.ensureIsAuthenticated();
			permission.ensureIsActivated();
			if (MVNForumConfig.getEnableWatch() == false) {
				// should never happen, because if it happen, then the whole
				// process is broken
				throw new AssertionException(
						"Cannot add Watch because Watch feature is disabled by administrator.");
			}

			int watchType = 0;// ParamUtil.getParameterInt(request,
								// "WatchType");
			int watchOption = 0;// ParamUtil.getParameterInt(request,
								// "WatchOption");
			int watchStatus = 0;// ParamUtil.getParameterInt(request,
								// "WatchStatus");
			Timestamp watchCreationDate = now;
			Timestamp watchLastSentDate = now;
			Timestamp watchEndDate = now;// @todo: check it !!!

			try {
				DAOFactory.getWatchDAO().create(memberID,
						0/* watchCategoryID */, 0/* watchForumID */, threadID,
						watchType, watchOption, watchStatus, watchCreationDate,
						watchLastSentDate, watchEndDate);
			} catch (DuplicateKeyException ex) {
				// User try to create a duplicate watch, just ignore
			}
		}

		// now, update the Search Index
		// @todo check the performance here
		PostBean justAddedPostBean = DAOFactory.getPostDAO().getPost(postID);
		PostIndexer.scheduleAddPostTask(justAddedPostBean);

		request.setAttribute("PostBean", justAddedPostBean);
		request.setAttribute("ForumID", String.valueOf(forumID));
		request.setAttribute("ThreadID", String.valueOf(threadID));
		request.setAttribute("PostID", String.valueOf(postID));
		request.setAttribute("AttachMore", new Boolean(attachMore));
		request.setAttribute("VoteThread", new Boolean(voteThread));
		request.setAttribute("TitleThread", new Boolean(titleThread));
		request.setAttribute("ListThread", new Boolean(listThread));
		request.setAttribute("AddFavoriteParentThread", new Boolean(
				addFavoriteThread));
		request.setAttribute("AddWatchParentThread",
				new Boolean(addWatchThread));
		request.setAttribute("IsPendingThread", new Boolean(isPendingThread));
		/** @todo: review, this variable is still reserved */
		// request.setAttribute("ParentPostID", String.valueOf(parentPostID));

		FloodControl.increaseCount(MVNForumGlobal.FLOOD_ID_NEW_POST, currentIP);
	}

	void preparePrintPost(HttpServletRequest request)
			throws ObjectNotFoundException, DatabaseException,
			BadInputException, AuthenticationException, AssertionException {

		OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
		MVNForumPermission permission = onlineUser.getPermission();

		int postID = ParamUtil.getParameterInt(request, "post");

		PostBean postBean = DAOFactory.getPostDAO().getPost(postID);
		int threadID = postBean.getThreadID();
		int forumID = postBean.getForumID();

		ForumCache.getInstance().getBean(forumID).ensureNotDisabledForum();
		permission.ensureCanReadPost(forumID);

		// to show the thread topic
		ThreadBean threadBean = DAOFactory.getThreadDAO().getBean(threadID);

		if (onlineUser.isMember()
				&& !MyUtil.canReadThread(threadBean.getThreadID(),
						onlineUser.getMemberName())
				&& !onlineUser.getMemberName().equals(
						threadBean.getMemberName())) {
			throw new AuthenticationException(
					NotLoginException.NOT_ENOUGH_RIGHTS);
		}

		MemberBean memberBean = null;
		if (postBean.getMemberID() > 0) {
			memberBean = DAOFactory.getMemberDAO().getMember_forPublic(
					postBean.getMemberID());
		}
		postBean.setMemberBean(memberBean);

		int postAttachCount = postBean.getPostAttachCount();
		if ((postAttachCount > 0) && MVNForumConfig.getEnableAttachment()) {
			Collection attachBeans = DAOFactory.getAttachmentDAO()
					.getBeans_inPost(postID);
			int actualAttachCount = attachBeans.size();

			// now check if the attachCount in talbe Post equals to the actual
			// attachCount in table Attachment
			if (postAttachCount != actualAttachCount) {
				if (actualAttachCount != DAOFactory.getAttachmentDAO()
						.getNumberOfBeans_inPost(postID)) {
					throw new AssertionException(
							"AssertionException: Serious error: cannot process Attachment Count in table Attachment");
				}
				log.warn("The attachment count in table Post and Attachment are not synchronized. In table Post = "
						+ postAttachCount
						+ " and in table Attachment = "
						+ actualAttachCount
						+ ". Synchronize to "
						+ actualAttachCount);
				DAOFactory.getPostDAO().updateAttachCount(postID,
						actualAttachCount);
			}
			if (actualAttachCount > 0) {
				postBean.setAttachmentBeans(attachBeans);
			}
		}

		request.setAttribute("PostBean", postBean);
		request.setAttribute("ThreadBean", threadBean);
	}

	/**
	 * then, it will be forward to addpost.jsp NOTE: This method MUST NOT use
	 * parameter MessageParent (need some process to figure out)
	 */
	void prepareEdit(HttpServletRequest request)
			throws ObjectNotFoundException, DatabaseException,
			BadInputException, AuthenticationException, AssertionException {

		OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
		MVNForumPermission permission = onlineUser.getPermission();

		// a guest CANNOT edit a post, because it need Authenticated Permission
		permission.ensureIsAuthenticated();

		int postID = ParamUtil.getParameterInt(request, "post");
		PostBean postBean = DAOFactory.getPostDAO().getPost(postID);
		int forumID = postBean.getForumID();

		ForumBean forumBean = ForumCache.getInstance().getBean(forumID);
		forumBean.ensureNotDisabledForum();
		forumBean.ensureNotLockedForum();

		// now check if thread is closed or locked, if it is, then cannot reply
		// to a post
		int threadID = postBean.getThreadID();
		ThreadBean threadBean = DAOFactory.getThreadDAO().getBean(threadID);
		threadBean.ensureStatusCanEdit();

		if (onlineUser.isMember()
				&& !MyUtil.canReadThread(threadBean.getThreadID(),
						onlineUser.getMemberName())
				&& !onlineUser.getMemberName().equals(
						threadBean.getMemberName())) {
			throw new AuthenticationException(
					NotLoginException.NOT_ENOUGH_RIGHTS);
		}

		int logonMemberID = onlineUser.getMemberID();
		int authorID = postBean.getMemberID();

		// check constraint
		if (permission.canEditPost(forumID)) {
			// have permission, just do nothing, that is dont check the max day
			// contraint
		} else if (logonMemberID == authorID) {// same author
			// check date here, usually must not older than 7 days
			Timestamp now = DateUtil.getCurrentGMTTimestamp();
			Timestamp postDate = postBean.getPostCreationDate();
			int maxDays = MVNForumConfig.getMaxEditDays();
			if ((now.getTime() - postDate.getTime()) > (DateUtil.DAY * maxDays)) {
				/** @todo choose a better Exception here */
				throw new BadInputException(
						"You cannot edit a post which is older than " + maxDays
								+ " days.");
			}
			/** @todo check status of this post */
			/*
			 * if (postBean.getPostStatus() == ?) { throw new
			 * BadInputException("Cannot edit message which is disable."); }
			 */
		} else {// not an author, so this user must have Edit Permission
			permission.ensureCanEditPost(forumID);// this method ALWAYS throws
													// AuthenticationException
		}

		request.setAttribute("PostToEdit", postBean);
		request.setAttribute("action", "update");
		request.setAttribute(
				"VoteThread",
				new Boolean(MyUtil.isThread(threadBean,
						ThreadBean.THREAD_TYPE_COMPETITION)));
		request.setAttribute(
				"TitleThread",
				new Boolean(MyUtil.isThread(threadBean,
						ThreadBean.THREAD_TYPE_TITLE)));
		request.setAttribute(
				"ListThread",
				new Boolean(MyUtil.isThread(threadBean,
						ThreadBean.THREAD_TYPE_LIST)));

		boolean isPreviewing = ParamUtil
				.getParameterBoolean(request, "preview");
		if (isPreviewing) {
			// Check if user enter some text or not
			ParamUtil.getParameter(request, "PostTopic", true);
			ParamUtil.getParameter(request, "message", true);// use message
																// instead of
																// MessageBody

			MemberBean memberBean = DAOFactory.getMemberDAO()
					.getMember_forPublic(onlineUser.getMemberID());
			request.setAttribute("MemberBean", memberBean);
		}
	}

	/**
	 * @todo: log the modification
	 * @todo: check the comment below, it's obsolete now :(
	 * @todo: check coi messageTopic co the la optional khi reply NOTE: This
	 *        method MUST NOT get parameter MessageParent (need some process to
	 *        figure out) so it needs to call setAttribute with messageParent
	 *        for page updatepostsuccess.jsp
	 */
	void processUpdate(HttpServletRequest request)
			throws ObjectNotFoundException, BadInputException,
			DatabaseException, CreateException, IOException,
			ForeignKeyNotFoundException, AuthenticationException,
			AssertionException, InterceptorException {

		OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
		MVNForumPermission permission = onlineUser.getPermission();

		// a guest CANNOT edit a post, because it need Authenticated Permission
		permission.ensureIsAuthenticated();

		Timestamp now = DateUtil.getCurrentGMTTimestamp();

		int postID = ParamUtil.getParameterInt(request, "post");// dont change

		// check constraint
		PostBean postBean = DAOFactory.getPostDAO().getPost(postID);
		int forumID = postBean.getForumID();
		int threadID = postBean.getThreadID();

		ForumBean forumBean = ForumCache.getInstance().getBean(forumID);
		forumBean.ensureNotDisabledForum();
		forumBean.ensureNotLockedForum();

		// now check if thread is locked, if it is, then cannot reply to a post
		// Please note that if the threadStatus is closed, post can still be
		// edited
		ThreadBean threadBean = DAOFactory.getThreadDAO().getBean(threadID);
		threadBean.ensureStatusCanEdit();

		String postTopic = ParamUtil.getParameter(request, "PostTopic", true);
		postTopic = DisableHtmlTagFilter.filter(postTopic);// always disable
															// HTML
		InterceptorService.getInstance().validateContent(postTopic);

		String postBody = ParamUtil.getParameter(request, "message", true);// use
																			// message
																			// instead
																			// of
																			// PostBody
		postBody = DisableHtmlTagFilter.filter(postBody);// always disable HTML
		InterceptorService.getInstance().validateContent(postBody);
		String formFields = ParamUtil
				.getParameter(request, "FormFields", false);

		int logonMemberID = onlineUser.getMemberID();
		String logonMemberName = onlineUser.getMemberName();
		int authorID = postBean.getMemberID();

		// check constraint
		if (permission.canEditPost(forumID)) {
			// have permission, just do nothing, that is dont check the max day
			// contraint
		} else if (logonMemberID == authorID) {// same author
			// check date here, usually must not older than 7 days
			Timestamp postDate = postBean.getPostCreationDate();
			/** @todo config maxDays */
			int maxDays = 7;
			if ((now.getTime() - postDate.getTime()) > (DateUtil.DAY * maxDays)) {
				/** @todo choose a better Exception here */
				throw new BadInputException(
						"You cannot edit a post which is older than " + maxDays
								+ " days.");
			}
			/** @todo check status of this post */
			/*
			 * if (postBean.getPostStatus() == ?) { throw new
			 * BadInputException("Cannot edit a post which is disable."); }
			 */
		} else {// not an author, so this user must have Edit Permission
			permission.ensureCanEditPost(forumID);// this method ALWAYS throws
													// AuthenticationException
		}

		String postLastEditIP = request.getRemoteAddr();
		int postFormatOption = 0;// @todo review and support it later
		int postOption = 0;// @todo review and support it later
		int postStatus = postBean.getPostStatus();// use old post status
		String postIcon = ParamUtil.getParameter(request, "PostIcon");
		postIcon = DisableHtmlTagFilter.filter(postIcon);// always disable HTML

		/*
		 * Note that although the 2 methods below can be combined, I dont do
		 * that for clearness
		 */
		/** @todo log the modification here */
		DAOFactory.getPostDAO().update(
				postID, // primary key
				logonMemberName, postTopic, postBody, formFields,
				now/* postLastEditDate */, postLastEditIP, postFormatOption,
				postOption, postStatus, postIcon);
		DAOFactory.getPostDAO().increaseEditCount(postID);

		boolean voteThread = ParamUtil.getParameterBoolean(request,
				"VoteThread");
		boolean titleThread = ParamUtil.getParameterBoolean(request,
				"TitleThread");
		boolean listThread = ParamUtil.getParameterBoolean(request,
				"ListThread");
		if (postBean.getParentPostID() == 0) {// edit a top post ( thread )
			String form = MyUtil.getFormField(formFields, "Form");
			if (!form.equals(""))
				attachmentWebHandler.addWork_inThread(request, threadID,
						postID, form);
			String threadIcon = postIcon;
			DAOFactory.getThreadDAO().updateTopic_Body_Icon(threadID,
					postTopic, postBody, threadIcon);
			int threadType = threadBean.getThreadType();
			if (voteThread)
				threadType |= ThreadBean.THREAD_TYPE_COMPETITION;
			else
				threadType &= 255 - ThreadBean.THREAD_TYPE_COMPETITION;
			if (titleThread)
				threadType |= ThreadBean.THREAD_TYPE_TITLE;
			else
				threadType &= 255 - ThreadBean.THREAD_TYPE_TITLE;
			if (listThread)
				threadType |= ThreadBean.THREAD_TYPE_LIST;
			else
				threadType &= 255 - ThreadBean.THREAD_TYPE_LIST;
			DAOFactory.getThreadDAO().update_Type(threadID, threadType);
		}

		boolean attachMore = ParamUtil.getParameterBoolean(request,
				"AttachMore");
		boolean addFavoriteThread = ParamUtil.getParameterBoolean(request,
				"AddFavoriteParentThread");
		boolean addWatchThread = ParamUtil.getParameterBoolean(request,
				"AddWatchParentThread");
		// add favorite thread if user checked it
		if (addFavoriteThread) {
			permission.ensureIsAuthenticated();
			// @todo: add checking of MVNForumConfig.getEnableFavoriteThread()
			// check to make sure that this user doesnt exceed his favorite max
			int currentFavoriteCount = DAOFactory.getFavoriteThreadDAO()
					.getNumberOfBeans_inMember(logonMemberID);
			int maxFavorites = MVNForumConfig.getMaxFavoriteThread();
			if (currentFavoriteCount < maxFavorites) {
				Timestamp favoriteCreationDate = now;
				int favoriteType = 0; // @todo implement it later
				int favoriteOption = 0; // @todo implement it later
				int favoriteStatus = 0; // @todo implement it later

				// now check permission the this user have the readPost
				// permission
				permission.ensureCanReadPost(forumID);

				// has the permission now, then insert to database
				try {
					DAOFactory.getFavoriteThreadDAO().create(logonMemberID,
							threadID, forumID, favoriteCreationDate,
							favoriteType, favoriteOption, favoriteStatus);
				} catch (DuplicateKeyException ex) {
					// already add favorite thread, just ignore
				}
			}
		}

		// add watch if user checked it
		if (addWatchThread) {
			permission.ensureIsAuthenticated();
			permission.ensureIsActivated();
			if (MVNForumConfig.getEnableWatch() == false) {
				// should never happen, because if it happen, then the whole
				// process is broken
				throw new AssertionException(
						"Cannot add Watch because Watch feature is disabled by administrator.");
			}

			int watchType = 0;// ParamUtil.getParameterInt(request,
								// "WatchType");
			int watchOption = 0;// ParamUtil.getParameterInt(request,
								// "WatchOption");
			int watchStatus = 0;// ParamUtil.getParameterInt(request,
								// "WatchStatus");
			Timestamp watchCreationDate = now;
			Timestamp watchLastSentDate = now;
			Timestamp watchEndDate = now;// @todo: check it !!!

			try {
				DAOFactory.getWatchDAO().create(logonMemberID,
						0/* watchCategoryID */, 0/* watchForumID */, threadID,
						watchType, watchOption, watchStatus, watchCreationDate,
						watchLastSentDate, watchEndDate);
			} catch (DuplicateKeyException ex) {
				// User try to create a duplicate watch, just ignore
			}
		}

		request.setAttribute("ForumID", String.valueOf(forumID));
		request.setAttribute("ThreadID", String.valueOf(threadID));
		request.setAttribute("AttachMore", new Boolean(attachMore));
		request.setAttribute("VoteThread", new Boolean(voteThread));
		request.setAttribute("TitleThread", new Boolean(titleThread));
		request.setAttribute("ListThread", new Boolean(listThread));
		request.setAttribute("PostBean", postBean);

		// now update the search index
		// @todo : modify for better performance here
		PostIndexer.scheduleUpdatePostTask(DAOFactory.getPostDAO().getPost(
				postID));
	}

	void prepareDelete(HttpServletRequest request)
			throws ObjectNotFoundException, BadInputException,
			DatabaseException, AuthenticationException, AssertionException {

		OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
		MVNForumPermission permission = onlineUser.getPermission();

		// user must have been authenticated before he can delete
		permission.ensureIsAuthenticated();

		// primary key column(s)
		int postID = ParamUtil.getParameterInt(request, "post");

		PostBean postBean = DAOFactory.getPostDAO().getPost(postID);
		int forumID = postBean.getForumID();

		ForumCache.getInstance().getBean(forumID).ensureNotDisabledForum();

		if (postBean.getParentPostID() == 0) {
			throw new BadInputException(
					"Cannot delete a root post. Use delete thread instead.");
		}

		// check constraint
		int logonMemberID = onlineUser.getMemberID();
		int authorID = postBean.getMemberID();
		if (permission.canDeletePost(forumID)) {
			// have permission, just do nothing, that is dont check the max day
			// contraint
		} else if (logonMemberID == authorID) {// same author
			// check date here, usually must not older than 7 days
			Timestamp now = DateUtil.getCurrentGMTTimestamp();
			Timestamp postDate = postBean.getPostCreationDate();
			int maxDays = MVNForumConfig.getMaxDeleteDays();
			if ((now.getTime() - postDate.getTime()) > (DateUtil.DAY * maxDays)) {
				/** @todo choose a better Exception here */
				throw new BadInputException(
						"You cannot delete a post which is older than "
								+ maxDays + " days.");
			}

			// Check to make sure that "no reply" for this post
			int threadID = postBean.getThreadID();
			Collection postBeans = DAOFactory.getPostDAO()
					.getEnablePosts_inThread_limit(threadID, 0, 10000);
			boolean foundReply = false;
			for (Iterator ite = postBeans.iterator(); ite.hasNext();) {
				PostBean tPostBean = (PostBean) ite.next();
				if (tPostBean.getParentPostID() == postBean.getPostID()) {
					foundReply = true;
					break;
				}
			}
			if (foundReply) {
				throw new BadInputException(
						"Cannot delete a post that has reply!");
			}

			if (postBean.getPostStatus() == PostBean.POST_STATUS_DISABLED) {
				throw new BadInputException(
						"Cannot delete your own post in pending status.");
			}
		} else {// not an author, so this user must have Edit Permission
			permission.ensureCanDeletePost(forumID);// this method ALWAYS throws
													// AuthenticationException
		}

		request.setAttribute("PostBean", postBean);
	}

	void processDelete(HttpServletRequest request) throws BadInputException,
			DatabaseException, AuthenticationException, AssertionException,
			ObjectNotFoundException {

		// primary key column(s)
		int postID = ParamUtil.getParameterInt(request, "post");
		PostBean postBean = DAOFactory.getPostDAO().getPost(postID);

		// now check the password
		if (MVNForumConfig.getEnablePassword())
			MyUtil.ensureCorrectCurrentPassword(request);

		ForumCache.getInstance().getBean(postBean.getForumID())
				.ensureNotDisabledForum();

		// delete the post and children attachments
		deletePost(request, postBean);

		int threadID = postBean.getThreadID();
		int forumID = postBean.getForumID();

		// now update the forum and thread statistics
		StatisticsUtil.updateForumStatistics(forumID);
		StatisticsUtil.updateThreadStatistics(threadID);

		request.setAttribute("ForumID", String.valueOf(forumID));
		request.setAttribute("ThreadID", String.valueOf(threadID));
	}

	// Note that this method does not update the forum statistics and thread
	// statistics
	private void deletePost(HttpServletRequest request, PostBean postBean)
			throws AssertionException, DatabaseException,
			AuthenticationException, BadInputException, ObjectNotFoundException {

		OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
		MVNForumPermission permission = onlineUser.getPermission();

		// user must have been authenticated before he can delete
		permission.ensureIsAuthenticated();

		int parentPostID = postBean.getParentPostID();
		if (parentPostID == 0) {
			throw new BadInputException(
					"Cannot delete a root post. Use delete thread instead.");
		}

		int forumID = postBean.getForumID();

		// check constraint
		int logonMemberID = onlineUser.getMemberID();
		int authorID = postBean.getMemberID();
		if (permission.canDeletePost(forumID)) {
			// have permission, just do nothing, that is dont check the max day
			// contraint
		} else if (logonMemberID == authorID) {// same author
			// check date here, usually must not older than 7 days
			Timestamp now = DateUtil.getCurrentGMTTimestamp();
			Timestamp postDate = postBean.getPostCreationDate();
			int maxDays = MVNForumConfig.getMaxDeleteDays();
			if ((now.getTime() - postDate.getTime()) > (DateUtil.DAY * maxDays)) {
				/** @todo choose a better Exception here */
				throw new BadInputException(
						"You cannot delete a post which is older than "
								+ maxDays + " days.");
			}

			// Check to make sure that "no reply" for this post
			int threadID = postBean.getThreadID();
			Collection postBeans = DAOFactory.getPostDAO()
					.getEnablePosts_inThread_limit(threadID, 0, 10000);
			boolean foundReply = false;
			for (Iterator ite = postBeans.iterator(); ite.hasNext();) {
				PostBean tPostBean = (PostBean) ite.next();
				if (tPostBean.getParentPostID() == postBean.getPostID()) {
					foundReply = true;
					break;
				}
			}
			if (foundReply) {
				throw new BadInputException(
						"Cannot delete a post that has reply!");
			}

			if (postBean.getPostStatus() == PostBean.POST_STATUS_DISABLED) {
				throw new BadInputException(
						"Cannot delete your own disabled post.");
			}
		} else {// not an author, so this user must have Edit Permission
			permission.ensureCanDeletePost(forumID);// this method ALWAYS throws
													// AuthenticationException
		}

		int postID = postBean.getPostID();

		// Delete all attachments in this post,
		// we must call this before any attempt to delete the post
		AttachmentWebHandler.deleteAttachments_inPost(postID);

		// now delete the post, note that we delete it after delete all child
		// objects (attachment)
		DAOFactory.getPostDAO().delete(postID);

		try {
			DAOFactory.getPostDAO().updateParentPostID(postID, parentPostID);
		} catch (ObjectNotFoundException ex) {
			// we just ignore if no post is affect by this method
		}

		int memberID = postBean.getMemberID();
		StatisticsUtil.updateMemberStatistics(memberID);

		// now update the search index
		PostIndexer.scheduleDeletePostTask(postID,
				DeletePostIndexTask.OBJECT_TYPE_POST);
	}

	void prepareModeratePendingPosts_limit(HttpServletRequest request)
			throws AssertionException, DatabaseException,
			AuthenticationException, BadInputException, DatabaseException,
			ObjectNotFoundException {

		OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
		MVNForumPermission permission = onlineUser.getPermission();

		int threadID = ParamUtil.getParameterInt(request, "thread");
		ThreadBean threadBean = DAOFactory.getThreadDAO().getBean(threadID);
		int forumID = threadBean.getForumID();

		ForumCache.getInstance().getBean(forumID).ensureNotDisabledForum();

		int numberOfPosts = DAOFactory.getPostDAO()
				.getNumberOfDisablePosts_inThread(threadID);

		// user must have been authenticated before he can view pending/disabled
		// threads
		permission.ensureIsAuthenticated();

		// check normal permission
		permission.ensureCanModerateThread(forumID);

		int postsPerPage = 10000;
		int offset = 0;

		Collection postBeans = DAOFactory.getPostDAO()
				.getDisablePosts_inThread_limit(threadID, offset, postsPerPage);

		Iterator iterator = postBeans.iterator();
		while (iterator.hasNext()) {
			PostBean postBean = (PostBean) iterator.next();
			// very slow here
			/** @todo find a better solution */
			MemberBean memberBean = null;
			if (postBean.getMemberID() != 0
					&& postBean.getMemberID() != MVNForumConstant.MEMBER_ID_OF_GUEST) {
				memberBean = DAOFactory.getMemberDAO().getMember_forPublic(
						postBean.getMemberID());
			}
			postBean.setMemberBean(memberBean);

			int postAttachCount = postBean.getPostAttachCount();
			if ((postAttachCount > 0) && MVNForumConfig.getEnableAttachment()) {
				int postID = postBean.getPostID();
				Collection attachBeans = DAOFactory.getAttachmentDAO()
						.getBeans_inPost(postID);
				int actualAttachCount = attachBeans.size();

				// now check if the attachCount in talbe Post equals to the
				// actual attachCount in table Attachment
				if (postAttachCount != actualAttachCount) {
					if (actualAttachCount != DAOFactory.getAttachmentDAO()
							.getNumberOfBeans_inPost(postID)) {
						throw new AssertionException(
								"AssertionException: Serious error: cannot process Attachment Count in table Attachment");
					}
					log.warn("The attachment count in table Post and Attachment are not synchronized. In table Post = "
							+ postAttachCount
							+ " and in table Attachment = "
							+ actualAttachCount
							+ ". Synchronize to "
							+ actualAttachCount);
					DAOFactory.getPostDAO().updateAttachCount(postID,
							actualAttachCount);
				}
				if (actualAttachCount > 0) {
					postBean.setAttachmentBeans(attachBeans);
				}
			}
		}

		PostBean firstPostBean = DAOFactory.getPostDAO().getFirstPost_inThread(
				threadID);
		if (firstPostBean.getMemberID() != 0
				&& firstPostBean.getMemberID() != MVNForumConstant.MEMBER_ID_OF_GUEST) {
			MemberBean memberBean = DAOFactory.getMemberDAO()
					.getMember_forPublic(firstPostBean.getMemberID());
			firstPostBean.setMemberBean(memberBean);
		}

		request.setAttribute("ThreadBean", threadBean);
		request.setAttribute("FirstPostBean", firstPostBean);
		request.setAttribute("PostBeans", postBeans);
		request.setAttribute("NumberOfPosts", new Integer(numberOfPosts));
	}

	void processModeratePendingPosts(HttpServletRequest request)
			throws AssertionException, DatabaseException,
			AuthenticationException, BadInputException, DatabaseException,
			ObjectNotFoundException {

		OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
		MVNForumPermission permission = onlineUser.getPermission();

		// user must have been authenticated before he can moderate
		// pending/disabled posts
		permission.ensureIsAuthenticated();

		// check normal permission, note that we dont check
		// permission on a forumID because we allow moderate posts
		// in multiple forums even if the web interface does not support it
		int threadID = -1;
		int forumID = -1;
		try {
			threadID = ParamUtil.getParameterInt(request, "thread");
			ThreadBean threadBean = DAOFactory.getThreadDAO().getBean(threadID);
			forumID = threadBean.getForumID();
			permission.ensureCanModerateThread(forumID);
			ForumCache.getInstance().getBean(forumID).ensureNotDisabledForum();
		} catch (BadInputException ex) {
			// just ignore, in case of use customized client
		}
		permission.ensureCanModerateThreadInAnyForum();

		try {
			String prefix = "modpostaction_";
			for (Enumeration enum1 = request.getParameterNames(); enum1
					.hasMoreElements();) {
				String param = (String) enum1.nextElement();
				if (param.startsWith(prefix)) {
					String modValue = ParamUtil.getParameter(request, param,
							true);
					String strPostID = param.substring(prefix.length());
					int postID = Integer.parseInt(strPostID);
					if (modValue.equals("approve")) {
						PostBean postBean = DAOFactory.getPostDAO().getPost(
								postID);
						int currentForumID = postBean.getForumID();
						permission.ensureCanModerateThread(currentForumID);
						DAOFactory.getPostDAO().updateStatus(postID,
								PostBean.POST_STATUS_DEFAULT);
					} else if (modValue.equals("delete")) {
						PostBean postBean = DAOFactory.getPostDAO().getPost(
								postID);
						deletePost(request, postBean);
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

			// now update the thread statistics
			if (threadID != -1) {
				StatisticsUtil.updateThreadStatistics(threadID);
			}
		}

		request.setAttribute("ForumID", String.valueOf(forumID));
		request.setAttribute("ThreadID", String.valueOf(threadID));
	}

	/**
	 * This method is for viewthread page and printthread page
	 */
	void prepareViewThread(HttpServletRequest request)
			throws DatabaseException, ObjectNotFoundException,
			BadInputException, AuthenticationException, AssertionException {

		OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
		MVNForumPermission permission = onlineUser.getPermission();

		int threadID = ParamUtil.getParameterInt(request, "thread");
		boolean vote = ParamUtil.getParameterBoolean(request, "vote");
		int rating = ParamUtil.getParameterInt(request, "rating", 0);
		boolean printAll = ParamUtil.getParameterBoolean(request, "printall");
		ThreadBean threadBean = DAOFactory.getThreadDAO().getBean(threadID);
		int forumID = threadBean.getForumID();
		int numberOfPosts = DAOFactory.getPostDAO()
				.getNumberOfEnablePosts_inThread(threadID);

		// check normal permission
		permission.ensureCanReadPost(forumID);

		ForumCache.getInstance().getBean(forumID).ensureNotDisabledForum();

		// Only moderator can view disable threads
		if (threadBean.getThreadStatus() == ThreadBean.THREAD_STATUS_DISABLED
				|| threadBean.getThreadStatus() == ThreadBean.THREAD_STATUS_DELETE) {
			permission.ensureCanModerateThread(forumID);
		}
		if (onlineUser.isMember()
				&& !MyUtil.canReadThread(threadBean.getThreadID(),
						onlineUser.getMemberName())
				&& !onlineUser.getMemberName().equals(
						threadBean.getMemberName())) {
			throw new AuthenticationException(
					NotLoginException.NOT_ENOUGH_RIGHTS);
		}

		int postsPerPage = onlineUser.getPostsPerPage();
		int offset = 0;
		boolean lastPage = ParamUtil.getParameterBoolean(request, "lastpage");
		if (lastPage) {
			// note that in the worst case, numberOfPosts could equals 0 (bad
			// database)
			int pageCount = numberOfPosts / postsPerPage;
			int odd = numberOfPosts % postsPerPage;
			if (odd > 0) {
				pageCount++;
			}
			if (pageCount < 1) {
				pageCount = 1;// at least, there is one page
			}
			offset = (pageCount - 1) * postsPerPage;
		} else {
			try {
				offset = ParamUtil.getParameterInt(request, "offset");
			} catch (BadInputException e) {
				// do nothing
			}
		}
		if (printAll) {
			postsPerPage = 10000; // We assume that big number
			offset = 0;
		}
		if (vote && rating > 0) {
			int actualVoteCount = threadBean.getThreadVoteCount() + 1;
			int threadVoteTotalStars = threadBean.getThreadVoteTotalStars()
					+ rating;
			DAOFactory.getThreadDAO().updateVoteCount(threadID,
					actualVoteCount, threadVoteTotalStars);
		}

		Collection postBeans = DAOFactory.getPostDAO()
				.getEnablePosts_inThread_limit(threadID, offset, postsPerPage);

		Iterator iterator = postBeans.iterator();
		while (iterator.hasNext()) {
			PostBean postBean = (PostBean) iterator.next();
			// very slow here
			/** @todo find a better solution */
			MemberBean memberBean = null;
			if (postBean.getMemberID() != 0
					&& postBean.getMemberID() != MVNForumConstant.MEMBER_ID_OF_GUEST) {
				memberBean = DAOFactory.getMemberDAO().getMember_forPublic(
						postBean.getMemberID());
			}
			postBean.setMemberBean(memberBean);

			int postAttachCount = postBean.getPostAttachCount();
			if ((postAttachCount > 0) && MVNForumConfig.getEnableAttachment()) {
				int postID = postBean.getPostID();
				Collection attachBeans = DAOFactory.getAttachmentDAO()
						.getBeans_inPost(postID);
				int actualAttachCount = attachBeans.size();

				// now check if the attachCount in talbe Post equals to the
				// actual attachCount in table Attachment
				if (postAttachCount != actualAttachCount) {
					if (actualAttachCount != DAOFactory.getAttachmentDAO()
							.getNumberOfBeans_inPost(postID)) {
						throw new AssertionException(
								"AssertionException: Serious error: cannot process Attachment Count in table Attachment");
					}
					log.warn("The attachment count in table Post and Attachment are not synchronized. In table Post = "
							+ postAttachCount
							+ " and in table Attachment = "
							+ actualAttachCount
							+ ". Synchronize to "
							+ actualAttachCount);
					DAOFactory.getPostDAO().updateAttachCount(postID,
							actualAttachCount);
				}
				if (actualAttachCount > 0) {
					postBean.setAttachmentBeans(attachBeans);
				}
			}
		}

		int previousTopic = DAOFactory.getThreadDAO().getPreviousEnableThread(
				forumID, threadID);// can throw AssertionException
		int nextTopic = DAOFactory.getThreadDAO().getNextEnableThread(forumID,
				threadID);// can throw AssertionException

		int pendingPostCount = 0;
		if (permission.canModerateThread(forumID)) {
			pendingPostCount = DAOFactory.getPostDAO()
					.getNumberOfDisablePosts_inThread(threadID);
		}

		DAOFactory.getThreadDAO().increaseViewCount(threadID);

		request.setAttribute("ThreadBean", threadBean);
		request.setAttribute("PostBeans", postBeans);
		request.setAttribute("NumberOfPosts", new Integer(numberOfPosts));
		request.setAttribute("PreviousTopic", new Integer(previousTopic));
		request.setAttribute("NextTopic", new Integer(nextTopic));
		request.setAttribute("PendingPostCount", new Integer(pendingPostCount));
	}

	void processSearch(HttpServletRequest request) throws BadInputException,
			IOException, DatabaseException, ObjectNotFoundException,
			AuthenticationException, AssertionException {

		OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
		MVNForumPermission permission = onlineUser.getPermission();

		String memberName = ParamUtil.getParameter(request, "member");
		StringUtil.checkGoodName(memberName);

		String formFields = ParamUtil
				.getParameter(request, "FormFields", false);
		Map mapSearchFields = MyUtil.getFormFields(formFields);

		int forumID = ParamUtil.getParameterInt(request, "forum", 0);
		int offset = ParamUtil.getParameterInt(request, "offset", 0);
		int rows = ParamUtil.getParameterInt(request, "rows", 20);
		int threadID = ParamUtil.getParameterInt(request, "threadID", 0);
		int threadStatus = ParamUtil.getParameterInt(request, "threadStatus",
				-1);
		String searchArchive = ParamUtil.getParameter(request, "searchArchive",
				false);

		// offset should be even when divide with rowsToReturn
		offset = (offset / rows) * rows;
		if (offset < 0) {
			throw new BadInputException("Cannot search with offset < 0");
		}

		SearchQuery query = new SearchQuery();

		String fromDate = "";
		String toDate = "";
		if (!ParamUtil.getParameter(request, "fromDate", false).equals("")) {
			Date date = ParamUtil.getParameterDate(request, "fromDate");
			query.setFromDate(new Timestamp(date.getTime()));
			fromDate = DateUtil.getDateDDMMYYYY(date);
		}
		if (!ParamUtil.getParameter(request, "toDate", false).equals("")) {
			Date date = ParamUtil.getParameterDate(request, "toDate");
			query.setToDate(new Timestamp(date.getTime()));
			toDate = DateUtil.getDateDDMMYYYY(date);
		}

		// if user does not enter MemberName, then user must enter "key"
		boolean requireKey = memberName.length() == 0
				&& mapSearchFields.size() == 0 && toDate.length() == 0
				&& fromDate.length() == 0 && threadID == 0
				&& threadStatus == -1;
		String key = ParamUtil.getParameter(request, "key", requireKey);

		if (key.length() > 0) {
			query.setSearchString(key);
		}
		if (memberName.length() > 0) {
			int memberID = DAOFactory.getMemberDAO().getMemberIDFromMemberName(
					memberName);
			query.setMemberId(memberID);
		}

		if (mapSearchFields.size() > 0) {
			query.setMapSearchFields(mapSearchFields);
		}

		if (threadID > 0) {
			query.setThreadID(threadID);
		}

		if (threadStatus > -1) {
			query.setThreadStatus(threadStatus);
		}

		if (searchArchive.length() > 0) {
			query.setSearchArchive(searchArchive);
		}

		query.setPermission(permission);
		query.setForumId(forumID);

		query.searchDocuments(offset, rows);
		Collection result = query.getPostResult();
		int hitCount = query.getHitCount();

		// Remove postd that current user dont have permission
		// NOTE: these below code does not remove the enable posts in
		// a disabled thread. This is not usually the case because
		// normally we will delete the thread instead of change it
		// from Enable to Disabled
		for (Iterator iter = result.iterator(); iter.hasNext();) {
			boolean remove = false;
			PostBean postBean = (PostBean) iter.next();
			int currentForumID = postBean.getForumID();
			ThreadBean threadBean = DAOFactory.getThreadDAO().getBean(
					postBean.getThreadID());
			if (ForumCache.getInstance().getBean(currentForumID)
					.getForumStatus() == ForumBean.FORUM_STATUS_DISABLED) {
				iter.remove();
				hitCount -= 1;
			} else if (onlineUser.isMember()
					&& !MyUtil.canReadThread(threadBean.getThreadID(),
							onlineUser.getMemberName())
					&& !onlineUser.getMemberName().equals(
							threadBean.getMemberName())) {
				iter.remove();
				hitCount -= 1;
			} else if ((permission.canReadPost(currentForumID) == false)
					|| (postBean.getPostStatus() == PostBean.POST_STATUS_DISABLED)) {
				iter.remove();
				hitCount -= 1;
			} else if (postBean.getParentPostID() >= 0) {// first post
				// Please note that the first post is always Enable even if
				// the thread is Disable. In this case always show result
				// if the current user is moderator
				if (threadBean.getThreadStatus() == ThreadBean.THREAD_STATUS_DISABLED
						|| threadBean.getThreadStatus() == ThreadBean.THREAD_STATUS_DELETE) {
					if (permission.canModerateThread(currentForumID) == false) {
						iter.remove();
						hitCount -= 1;
					}
				}
			}
		}

		if (offset > hitCount) {
			throw new BadInputException(
					"Cannot search with offset > total posts");
		}

		request.setAttribute("key", key);
		request.setAttribute("member", memberName);
		request.setAttribute("forum", new Integer(forumID));
		request.setAttribute("offset", new Integer(offset));
		request.setAttribute("rows", new Integer(rows));
		request.setAttribute("TotalPosts", new Integer(hitCount));
		request.setAttribute("FormFields", formFields);
		request.setAttribute("threadID", new Integer(threadID));
		request.setAttribute("fromDate", fromDate);
		request.setAttribute("toDate", toDate);
		request.setAttribute("threadStatus", new Integer(threadStatus));
		request.setAttribute("threadStatus", new Integer(threadStatus));
		request.setAttribute("searchArchive", searchArchive);
		request.setAttribute("PostBeans", result);
	}

	void processReport(HttpServletRequest request) throws BadInputException,
			IOException, DatabaseException, ObjectNotFoundException,
			AuthenticationException, AssertionException, SQLException {

		OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
		Locale locale = onlineUser.getLocale();
		String member = onlineUser.getMemberName();
		MVNForumPermission permission = onlineUser.getPermission();

		int forumID = ParamUtil.getParameterInt(request, "forum", 0);
		int offset = ParamUtil.getParameterInt(request, "offset", 0);
		int rows = ParamUtil.getParameterInt(request, "rows", 20);

		ResourceBundle resourceBundle = ResourceBundle.getBundle(
				MVNForumGlobal.RESOURCE_BUNDLE_NAME, locale, getClass()
						.getClassLoader());

		// offset should be even when divide with rowsToReturn
		offset = (offset / rows) * rows;
		if (offset < 0) {
			throw new BadInputException("Cannot search with offset < 0");
		}

		SearchQuery query = new SearchQuery();

		query.setPermission(permission);

		String fromDate = "01.01.2000";
		String toDate = "01.01.2100";
		if (!ParamUtil.getParameter(request, "fromDate", false).equals("")) {
			Date date = ParamUtil.getParameterDate(request, "fromDate");
			fromDate = DateUtil.getDateDDMMYYYY(date);
		}
		if (!ParamUtil.getParameter(request, "toDate", false).equals("")) {
			Date date = ParamUtil.getParameterDate(request, "toDate");
			toDate = DateUtil.getDateDDMMYYYY(date);
		}

		int hitCount = 0;

		// Reporting Part

		Collection reports = new ArrayList();

		// Number of inquiries at all
		int inquiries = DAOFactory.getThreadDAO().getNumberOfInquiries_inForum(
				forumID, fromDate, toDate, permission);
		Map report = new LinkedHashMap();
		report.put("number", new Integer(inquiries));
		report.put("type", "Anzahl der Anfragen gesamt");
		report.put("type",
				resourceBundle.getString("mvnforum.user.report.requests"));
		report.put("thread", new Integer(0));
		report.put("member", "");
		report.put("time", "");
		report.put("priority", "");
		reports.add(report);

		// Number of back inquiries at all
		int backInquiries = DAOFactory.getThreadDAO()
				.getNumberOfBackInquiries_inForum(forumID, fromDate, toDate,
						permission);
		report = new LinkedHashMap();
		report.put("number", new Integer(backInquiries));
		report.put("type",
				resourceBundle.getString("mvnforum.user.report.questions"));
		report.put("thread", new Integer(0));
		report.put("member", "");
		report.put("time", "");
		report.put("priority", "");
		reports.add(report);

		// Number of open inquiries at all
		int openInquiries = DAOFactory.getThreadDAO()
				.getNumberOfOpenInquiries_inForum(forumID, fromDate, toDate,
						permission);
		report = new LinkedHashMap();
		report.put("number", new Integer(openInquiries));
		report.put("type", resourceBundle
				.getString("mvnforum.user.report.active_requests"));
		report.put("thread", new Integer(0));
		report.put("member", "");
		report.put("time", "");
		report.put("priority", "");
		reports.add(report);

		hitCount = +3;

		// Number of open inquiries per contactperson

		Map openInquiriesMemberMap = DAOFactory.getThreadDAO()
				.getNumberOfOpenInquiries_perMember_inForum(forumID, fromDate,
						toDate, permission);
		for (Iterator its = openInquiriesMemberMap.keySet().iterator(); its
				.hasNext();) {
			String contactName = (String) its.next();
			report = new LinkedHashMap();
			report.put("number",
					(Integer) openInquiriesMemberMap.get(contactName));
			report.put(
					"type",
					resourceBundle
							.getString("mvnforum.user.report.active_requests_per_contact"));
			report.put("thread", new Integer(0));
			report.put("member", contactName);
			report.put("time", "");
			report.put("priority", "");
			reports.add(report);
			hitCount++;
		}

		// Number of open inquiries per priority

		Map openInquiriesPriorityMap = DAOFactory.getThreadDAO()
				.getNumberOfOpenInquiries_perPriority_inForum(forumID,
						fromDate, toDate, permission);
		for (Iterator its = openInquiriesPriorityMap.keySet().iterator(); its
				.hasNext();) {
			String priority = (String) its.next();
			if (priority.equals(""))
				continue;
			report = new LinkedHashMap();
			report.put("number",
					(Integer) openInquiriesPriorityMap.get(priority));
			report.put(
					"type",
					resourceBundle
							.getString("mvnforum.user.report.open_request_for_priority"));
			report.put("thread", new Integer(0));
			report.put("member", "");
			report.put("time", "");
			report.put("priority", priority);
			reports.add(report);
			hitCount++;
		}

		// Solved inquiries with time

		Map solvedInquiriesMap = DAOFactory.getThreadDAO()
				.getNumberOfSolvedInquiries_perPriority_inForum(forumID,
						fromDate, toDate, permission);
		for (Iterator its = solvedInquiriesMap.keySet().iterator(); its
				.hasNext();) {
			Integer thread = (Integer) its.next();
			report = new LinkedHashMap();
			ThreadBean threadBean = DAOFactory.getThreadDAO().getBean(
					thread.intValue());
			Collection lastPosts = DAOFactory.getPostDAO()
					.getLastEnablePosts_inThread_limit(thread.intValue(), 1);
			Iterator iter = lastPosts.iterator();
			if (iter.hasNext()) {
				PostBean postBean = (PostBean) iter.next();

				String time = DateUtil.getDateDDMMYYYY((Date) threadBean
						.getThreadCreationDate())
						+ " - "
						+ DateUtil.getDateDDMMYYYY((Date) postBean
								.getPostLastEditDate());
				report.put("number", new Integer(1));
				report.put(
						"type",
						resourceBundle
								.getString("mvnforum.user.report.request_time_to_solution"));
				report.put("thread", thread);
				report.put("member", threadBean.getLastPostMemberName());
				report.put("time", time);
				report.put("priority", (String) solvedInquiriesMap.get(thread));
				reports.add(report);
				hitCount++;
			}
		}

		if (offset > hitCount) {
			throw new BadInputException(
					"Cannot search with offset > total reports");
		}

		// remove reports if offset

		Iterator iter = reports.iterator();
		for (int i = 0; i < offset; i++) {
			iter.next();
			iter.remove();
		}

		request.setAttribute("reports", reports);
		request.setAttribute("forum", new Integer(forumID));
		request.setAttribute("offset", new Integer(offset));
		request.setAttribute("rows", new Integer(rows));
		request.setAttribute("TotalReports", new Integer(hitCount));
		request.setAttribute("fromDate", fromDate);
		request.setAttribute("toDate", toDate);
	}

	void processCompetition(HttpServletRequest request)
			throws BadInputException, IOException, DatabaseException,
			ObjectNotFoundException, AuthenticationException,
			AssertionException, SQLException {

		OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
		String member = onlineUser.getMemberName();
		MVNForumPermission permission = onlineUser.getPermission();

		int forumID = ParamUtil.getParameterInt(request, "forum", 0);
		int offset = ParamUtil.getParameterInt(request, "offset", 0);
		int rows = ParamUtil.getParameterInt(request, "rows", 20);
		boolean classEval = ParamUtil.getParameterBoolean(request, "Class");

		// offset should be even when divide with rowsToReturn
		offset = (offset / rows) * rows;
		if (offset < 0) {
			throw new BadInputException("Cannot search with offset < 0");
		}

		SearchQuery query = new SearchQuery();

		query.setPermission(permission);

		String fromDate = "01.01.2000";
		String toDate = "01.01.2100";
		if (!ParamUtil.getParameter(request, "fromDate", false).equals("")) {
			Date date = ParamUtil.getParameterDate(request, "fromDate");
			fromDate = DateUtil.getDateDDMMYYYY(date);
		}
		if (!ParamUtil.getParameter(request, "toDate", false).equals("")) {
			Date date = ParamUtil.getParameterDate(request, "toDate");
			toDate = DateUtil.getDateDDMMYYYY(date);
		}

		int hitCount = 0;
		Map report = new LinkedHashMap();

		// Reporting Part

		Collection reports = new ArrayList();
		// Competition with time

		Map competitionMap = DAOFactory.getThreadDAO()
				.getCompetitionThreads_perReferences_inForum(forumID, fromDate,
						toDate, permission, classEval);
		int position = 1;
		String references = "";
		for (Iterator its = competitionMap.keySet().iterator(); its.hasNext();) {
			Integer thread = (Integer) its.next();
			report = new LinkedHashMap();
			ThreadBean threadBean = DAOFactory.getThreadDAO().getBean(
					thread.intValue());
			Collection lastPosts = DAOFactory.getPostDAO()
					.getLastEnablePosts_inThread_limit(thread.intValue(), 1);
			Iterator iter = lastPosts.iterator();
			if (iter.hasNext()) {
				PostBean postBean = (PostBean) iter.next();
				if (classEval
						&& !references.equals((String) competitionMap
								.get(thread)))
					position = 1;
				String time = DateUtil.getDateDDMMYYYY((Date) threadBean
						.getThreadCreationDate())
						+ " - "
						+ DateUtil.getDateDDMMYYYY((Date) postBean
								.getPostLastEditDate());

				report.put("number", new Integer(position));
				if (threadBean.getThreadVoteCount() == 0)
					report.put("index", "0");
				else {
					String index = threadBean.getThreadVoteTotalStars() * 10
							/ threadBean.getThreadVoteCount() + "";
					if (index.length() == 2)
						index = index.substring(0, 1) + ","
								+ index.substring(1);
					report.put("index", index);
				}
				report.put("type", threadBean.getThreadVoteCount() + "");
				report.put("thread", thread);
				report.put("member", threadBean.getLastPostMemberName());
				report.put("time", time);
				references = (String) competitionMap.get(thread);
				report.put("references", references);
				reports.add(report);
				position++;
				hitCount++;
			}
		}

		if (offset > hitCount) {
			throw new BadInputException(
					"Cannot search with offset > total reports");
		}

		// remove reports if offset

		Iterator iter = reports.iterator();
		for (int i = 0; i < offset; i++) {
			iter.next();
			iter.remove();
		}

		request.setAttribute("reports", reports);
		request.setAttribute("forum", new Integer(forumID));
		request.setAttribute("offset", new Integer(offset));
		request.setAttribute("rows", new Integer(rows));
		request.setAttribute("TotalReports", new Integer(hitCount));
	}

}
