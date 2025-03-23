/*
 * $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/src/com/mvnforum/MyUtil.java,v 1.8 2004/11/19 17:10:16 Ziska Exp $
 * $Author: Ziska $
 * $Revision: 1.8 $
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
package com.mvnforum;

import com.mvnforum.auth.AuthenticationException;
import com.mvnforum.auth.MVNForumPermission;
import com.mvnforum.auth.OnlineUser;
import com.mvnforum.auth.OnlineUserManager;
import com.mvnforum.db.*;
import net.myvietnam.mvncore.MVNCoreInfo;
import net.myvietnam.mvncore.exception.AssertionException;
import net.myvietnam.mvncore.exception.BadInputException;
import net.myvietnam.mvncore.exception.DatabaseException;
import net.myvietnam.mvncore.exception.ObjectNotFoundException;
import net.myvietnam.mvncore.filter.*;
import net.myvietnam.mvncore.util.ParamUtil;
import net.myvietnam.mvncore.util.StringUtil;
import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;

import javax.imageio.ImageIO;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.awt.image.BufferedImage;
import java.io.File;
import java.io.IOException;
import java.io.OutputStream;
import java.io.Writer;
import java.sql.Clob;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.*;

public class MyUtil {

	private static Log log = LogFactory.getLog(MyUtil.class);

	private static RankCache rankCache = RankCache.getInstance();

	public static String filter(String input, boolean enableHTML,
			boolean enableEmotion, boolean enableMVNCode,
			boolean enableNewLine, boolean enableURL, OnlineUser onlineUser) {
		String output = input;

		output = filter(output, enableHTML, enableEmotion, enableMVNCode,
				enableNewLine, enableURL, onlineUser, 0, 0);
		return output;
	}

	public static String filter(String input, boolean enableHTML,
			boolean enableEmotion, boolean enableMVNCode,
			boolean enableNewLine, boolean enableURL, OnlineUser onlineUser,
			int postId) {
		String output = input;

		output = filter(output, enableHTML, enableEmotion, enableMVNCode,
				enableNewLine, enableURL, onlineUser, postId, 0);
		return output;
	}

	public static String filter(String input, boolean enableHTML,
			boolean enableEmotion, boolean enableMVNCode,
			boolean enableNewLine, boolean enableURL, OnlineUser onlineUser,
			int postId, int categoryParentID) {
		String output = input;

		output = LanguageFilter.filter(output, onlineUser.getLocaleName(),
				MVNForumConfig.getDefaultLocaleName(),
				MVNForumConfig.getSupportedLocales());
		if (enableHTML) {
			output = EnableHtmlTagFilter.filter(output);
		} else {
			output = DisableHtmlTagFilter.filter(output);
		}

		if (enableEmotion) {
			output = EnableEmotionFilter.filter(output,
					ParamUtil.getContextPath() + MVNForumGlobal.EMOTION_DIR);
		}

		if (enableMVNCode) {
			output = EnableMVNCodeFilter.filter(output);
		}

		if (enableNewLine) {
			output = HtmlNewLineFilter.filter(output);
		}

		if (enableURL) {
			output = URLFilter.filter(output, postId, categoryParentID);
		}
		return output;
	}

	public static String filterCategoryName(CategoryBean categoryBean,
			OnlineUser onlineUser) {

		if (onlineUser.isMember()) {
			String categoryName = categoryBean.getCategoryName();
			try {
				if (categoryBean.getParentCategoryID() != 0)
					categoryName = DAOFactory.getCategoryDAO()
							.getBean(categoryBean.getParentCategoryID())
							.getCategoryName()
							+ " > " + categoryName;
			} catch (Exception e) {
			}
			return categoryName;
		}
		String output = categoryBean.getCategoryDesc();
		if (output == null || output.equals(""))
			output = categoryBean.getCategoryName();
		else
			output = LanguageFilter.filter(output, onlineUser.getLocaleName(),
					MVNForumConfig.getDefaultLocaleName(),
					MVNForumConfig.getSupportedLocales());

		return output;
	}

	public static String filterCategoryName(CategoryBean categoryBean,
			OnlineUser onlineUser, int parentCategoryID) {

		String categoryName = categoryBean.getCategoryName();
		try {
			if (onlineUser.isMember()) {
				if (categoryBean.getParentCategoryID() != 0)
					categoryName = DAOFactory.getCategoryDAO()
							.getBean(categoryBean.getParentCategoryID())
							.getCategoryName()
							+ " > " + categoryName;
				return categoryName;
			}

			String output = categoryBean.getCategoryDesc();
			if (output == null || output.equals(""))
				categoryName = categoryBean.getCategoryName();
			else
				categoryName = LanguageFilter.filter(output,
						onlineUser.getLocaleName(),
						MVNForumConfig.getDefaultLocaleName(),
						MVNForumConfig.getSupportedLocales());

			if (parentCategoryID != 0
					|| categoryBean.getParentCategoryID() == 0)
				return categoryName;
			CategoryBean parentCategoryBean = DAOFactory.getCategoryDAO()
					.getBean(categoryBean.getParentCategoryID());
			output = parentCategoryBean.getCategoryDesc();
			if (output == null || output.equals(""))
				categoryName = parentCategoryBean.getCategoryName() + " > "
						+ categoryName;
			else
				categoryName = LanguageFilter.filter(output,
						onlineUser.getLocaleName(),
						MVNForumConfig.getDefaultLocaleName(),
						MVNForumConfig.getSupportedLocales())
						+ " > " + categoryName;
			;
		} catch (Exception e) {
		}
		return categoryName;
	}

	public static String filterForumName(ForumBean forumBean,
			OnlineUser onlineUser) {

		if (onlineUser.isMember())
			return forumBean.getForumName();
		String output = forumBean.getForumDesc();
		if (output == null || output.equals(""))
			output = forumBean.getForumName();
		else
			output = LanguageFilter.filter(output, onlineUser.getLocaleName(),
					MVNForumConfig.getDefaultLocaleName(),
					MVNForumConfig.getSupportedLocales());

		return output;
	}

	public static String getTopicClass(CategoryBean categoryBean) {

		String topicClass = "theader";
		if (categoryBean.getParentCategoryID() == 0)
			return topicClass + "0";
		try {
			CategoryBean parentCategoryBean = DAOFactory.getCategoryDAO()
					.getBean(categoryBean.getParentCategoryID());
			topicClass += parentCategoryBean.getCategoryOrder();
		} catch (Exception e) {
		}
		return topicClass;
	}

	public static String filterTopic(PostBean postBean, OnlineUser onlineUser) {

		if (onlineUser.isMember())
			return postBean.getPostTopic();
		String output = getFormField(postBean.getFormFields(), "TopicDesc");
		if (output == null || output.equals(""))
			output = postBean.getPostTopic();
		else
			output = LanguageFilter.filter(output, onlineUser.getLocaleName(),
					MVNForumConfig.getDefaultLocaleName(),
					MVNForumConfig.getSupportedLocales());
		return output;
	}

	public static String getMemberTitle(int postCount) {
		String title = "";
		try {
			ArrayList rankBeans = rankCache.getBeans();
			for (int i = 0; i < rankBeans.size(); i++) {
				RankBean rankBean = (RankBean) rankBeans.get(i);
				if (rankBean.getRankMinPosts() <= postCount) {
					title = rankBean.getRankTitle();
				} else {
					break;
				}
			}// for
		} catch (Exception ex) {
			log.error("Exception in getMemberTitile", ex);
		}
		return title;
	}

	public static int getReferenceThreadID(int threadID, int postID)
			throws ObjectNotFoundException, DatabaseException {

		int threadDestID = 0;
		try {
			ThreadBean threadBean = DAOFactory.getThreadDAO().getBean(threadID);
			PostBean postBean = DAOFactory.getPostDAO().getFirstPost_inThread(
					threadID);
			if (threadBean.getReferenceThreadID() == 0) {
				return 0;
			}
			threadDestID = threadBean.getReferenceThreadID();
			boolean found = false;
			postBean = DAOFactory.getPostDAO().getPost(postID);
			if (postBean.getParentPostID() == 0)
				return 0;
			ThreadBean threadDestBean = DAOFactory.getThreadDAO().getBean(
					threadDestID);
			if (threadDestBean.getThreadReplyCount() == 0)
				return threadDestID;
			Collection postDestBeans = DAOFactory.getPostDAO()
					.getEnablePosts_inThread_limit(threadDestID, 1,
							threadDestBean.getThreadReplyCount());
			Iterator it = postDestBeans.iterator();
			while (it.hasNext()) {
				PostBean postDestBean = (PostBean) it.next();
				if (postBean.getPostBody().equals(postDestBean.getPostBody())
						&& postBean.getPostTopic().equals(
								postDestBean.getPostTopic())
						&& postBean.getParentPostID() == postDestBean
								.getParentPostID()
						&& postBean.getPostAttachCount() == postDestBean
								.getPostAttachCount()) {
					found = true;
					break;
				}
			}
			if (found)
				return 0;
		} catch (Exception ex) {
			return 0;
		}
		return threadDestID;
	}

	public static String getForumIconName(long lastLogon, long lastPost) {
		String forumIcon = null;
		if (lastLogon > lastPost) {// no new post
			forumIcon = "f_norm_no.gif";
		} else {// new post
			forumIcon = "f_norm_new.gif";
		}
		return forumIcon;
	}

	public static String getFormField(String formFields, String fieldName) {
		String formField = "";
		if (formFields == null || formFields.equals("") || fieldName == null
				|| fieldName.equals(""))
			return formField;
		int pos = formFields.indexOf(fieldName + "=");
		if (pos == -1) {
			return formField;
		}
		formField = formFields.substring(pos + fieldName.length() + 1);
		if (formField.indexOf("&") != -1)
			formField = formField.substring(0, formField.indexOf("&"));
		return formField;
	}

	public static boolean canReadThread(int threadID, String memberName) {

		boolean result = true;
		try {
			PostBean postBean = DAOFactory.getPostDAO().getFirstPost_inThread(
					threadID);
			String formFields = postBean.getFormFields();
			if (MyUtil.getFormField(formFields, "Client").equals(""))
				return result;
			if (!MyUtil.getFormField(formFields, "Client").equals(memberName))
				result = false;
			return result;
		} catch (Exception e) {
			return result;
		}
	}

	public static Map getFormFields(String formFields) {

		Map mapFields = new HashMap();
		if (formFields == null || formFields.equals(""))
			return mapFields;
		String fieldName = "";
		String fieldValue = "";
		String formField = "";
		int pos = 0;
		int pos1 = 0;
		while (pos != -1) {
			pos = formFields.indexOf("&");
			formField = formFields;
			if (pos != -1) {
				formField = formFields.substring(0, pos);
				formFields = formFields.substring(pos + 1);
			}
			pos1 = formField.indexOf("=");
			fieldValue = formField.substring(pos1 + 1);
			fieldName = formField.substring(0, pos1);
			if (!fieldValue.equals("")) {
				mapFields.put(fieldName, fieldValue);
			}
		}
		return mapFields;
	}

	public static String getFormTemplate(int form) {
		String template = "/mvnplugin/mvnforum/template/Form.jsp";
		if (form == 1) {
			template = "/mvnplugin/mvnforum/template/Form.jsp";
		} else if (form == 2) {
			template = "/mvnplugin/mvnforum/template/Plan.jsp";
		} else if (form == 3) {
			template = "/mvnplugin/mvnforum/template/Proz.jsp";
		} else if (form == 4) {
			template = "/mvnplugin/mvnforum/template/Prot.jsp";
		} else if (form == 5) {
			template = "/mvnplugin/mvnforum/template/Acti.jsp";
		} else if (form == 6) {
			template = "/mvnplugin/mvnforum/template/Arch.jsp";
		} else if (form == 7) {
			template = "/mvnplugin/mvnforum/template/Coll.jsp";
		} else if (form == 8) {
			template = "/mvnplugin/mvnforum/template/Task.jsp";
		} else if (form == 9) {
			template = "/mvnplugin/mvnforum/template/Flow.jsp";
		} else if (form == 10) {
			template = "/mvnplugin/mvnforum/template/Tick.jsp";
		} else if (form == 11) {
			template = "/mvnplugin/mvnforum/template/Adre.jsp";
		} else if (form == 12) {
			template = "/mvnplugin/mvnforum/template/Advo.jsp";
		}
		return template;
	}

	public static String replaceForumName(String forumName) {
		String contextPath = ParamUtil.getContextPath();
		String replace = contextPath.substring(1, contextPath.indexOf("forum"))
				+ "Forum";
		String result = forumName.replaceAll("csForum", replace);
		return result;
	}

	public static Collection getAllFormFields(String formFields) {
		Collection colFormFields = null;
		String str = formFields;
		while (str.indexOf("&") != -1) {
			colFormFields.add(str.substring(0, str.indexOf("&")));
			str = str.substring(str.indexOf("&") + 1);
		}
		if (str == null || str.equals(""))
			return colFormFields;
		colFormFields.add(str);
		return colFormFields;
	}

	public static Collection getTokens(String body, String delimiter) {

		Collection colTokens = new ArrayList();
		if (body == null || body.equals(""))
			return colTokens;
		body = body.trim();
		StringTokenizer t = new StringTokenizer(body, delimiter);
		while (t.hasMoreTokens()) {
			colTokens.add(t.nextToken().trim());
		}

		return colTokens;
	}

	public static String getHighlightText(String body, String search) {

		String searchText = search.replaceAll("\"", " ");
		searchText = searchText.replace('*', ' ');
		Collection colSearchTokens = getTokens(searchText, " ");
		Collection colBodyTokens = getTokens(body.replaceAll("\r", " "), " ");
		String str = "";
		if (searchText == null || searchText.equals(""))
			return body;
		for (Iterator itb = colBodyTokens.iterator(); itb.hasNext();) {
			String bodyToken = (String) itb.next();
			int pos = 0;
			for (Iterator iter = colSearchTokens.iterator(); iter.hasNext();) {
				String searchToken = (String) iter.next();
				pos = bodyToken.toLowerCase()
						.indexOf(searchToken.toLowerCase());
				if (pos == 0) {
					if (search.indexOf(searchToken + '*') != -1
							|| bodyToken.length() == searchToken.length()) {
						str = str + "<b>" + bodyToken + "</b> ";
						break;
					}
				}
			}
			if (pos != 0)
				str = str + bodyToken + " ";
		}
		return str.trim();
	}

	public static Collection getForumMembers(int forumID) {
		Collection forumMembers = new ArrayList();
		try {
			Collection memberBeans = DAOFactory.getMemberDAO()
					.getMembers_inActivationStatus("all");
			for (Iterator iterator = memberBeans.iterator(); iterator.hasNext();) {
				MemberBean memberBean = (MemberBean) iterator.next();
				Collection memberGroupBeans = DAOFactory.getMemberGroupDAO()
						.getGroups_forMember(memberBean.getMemberID());
				for (Iterator itGroup = memberGroupBeans.iterator(); itGroup
						.hasNext();) {
					MemberGroupBean memberGroupBean = (MemberGroupBean) itGroup
							.next();
					boolean found = false;
					Collection groupForumBeans = DAOFactory.getGroupForumDAO()
							.getBeans_inGroupForum(
									memberGroupBean.getGroupID(), forumID);
					for (Iterator itForum = groupForumBeans.iterator(); itForum
							.hasNext();) {
						GroupForumBean groupForumBean = (GroupForumBean) itForum
								.next();
						if (groupForumBean.getPermission() == MVNForumPermission.PERMISSION_EDIT_POST
								|| groupForumBean.getPermission() == MVNForumPermission.PERMISSION_FORUM_MODERATOR) {
							forumMembers.add(memberBean);
							found = true;
							break;
						}
					}
					if (found)
						break;
				}
			}
		} catch (Exception e) {
			return forumMembers;

		}
		return forumMembers;
	}

	public static Collection getMemberLOP(String memberName) {
		Collection memberLOP = new ArrayList();
		try {
			Calendar now = Calendar.getInstance();
			now.set(1955, 10, 7);
			Timestamp timestamp = new Timestamp(now.getTime().getTime());
			Collection threadBeans = DAOFactory.getThreadDAO()
					.getEnableThreads_inGlobal(timestamp);
			for (Iterator iterator = threadBeans.iterator(); iterator.hasNext();) {
				ThreadBean threadBean = (ThreadBean) iterator.next();
				PostBean postBean = DAOFactory.getPostDAO()
						.getFirstPost_inThread(threadBean.getThreadID());
				String formFields = postBean.getFormFields();
				if (memberName.equals(MyUtil.getFormField(formFields,
						"Successor"))
						&& MyUtil.getFormField(formFields, "DateDone").equals(
								"")) {
					memberLOP.add(threadBean);
				}

			}
		} catch (Exception e) {
			return memberLOP;

		}
		return memberLOP;
	}

	public static String getForumDir(int forumID) {
		String forumDir = null;
		try {
			forumDir = MVNForumConfig.getFormDir() + File.separatorChar
					+ "forum_" + forumID;
		} catch (Exception e) {
			return null;

		}
		return forumDir;
	}

	public static String getThreadIconName(long lastLogon, long lastPost,
			int postCount) {
		String threadIcon = null;
		if (postCount < MVNForumConfig.getHotTopicThreshold()) {// not hot topic
			if (lastLogon > lastPost) {// no new post
				threadIcon = "f_norm_no.gif";
			} else {// new post
				threadIcon = "f_norm_new.gif";
			}
		} else {// hot topic
			if (lastLogon > lastPost) {// no new post
				threadIcon = "f_hot_no.gif";
			} else {// new post
				threadIcon = "f_hot_new.gif";
			}
		}
		return threadIcon;
	}

	/**
	 * Get the String with a slash character '/' before the locale name
	 * 
	 * @param localeName
	 *            the user's preferred locale
	 * @return the String with a slash character '/' before the locale name if
	 *         this locale is configed to support it. Otherwise, an empty String
	 *         will be return
	 */
	public static String getLocaleNameAndSlash(String localeName) {
		if ((localeName == null) || (localeName.length() == 0)) {
			return "/" + MVNForumConfig.getDefaultLocaleName();
		}

		String retValue = "";
		String[] supportedLocales = MVNForumConfig.getSupportedLocaleNames();

		if (supportedLocales == null) {
			log.error("Assertion in MyUtil.getLocaleNameAndSlash. Please check your configuration.");
			return "";
		}

		for (int i = 0; i < supportedLocales.length; i++) {
			if (localeName.equals(supportedLocales[i])) {
				retValue = "/" + localeName;
				break;
			}
		}
		return retValue;
	}

	/**
	 * Get the locale from locale name
	 * 
	 * @param localeName
	 *            : in this format la_CO_VA, eg. en_US
	 * @return the locale instance of the localeName
	 */
	public static Locale getLocale(String localeName) {
		// now, find out the 3 elements of a locale: language, country, variant
		String[] localeElement = StringUtil.getStringArray(localeName, "_");
		String language = "";
		String country = "";
		String variant = "";
		if (localeElement.length >= 1) {
			language = localeElement[0];
		}
		if (localeElement.length >= 2) {
			country = localeElement[1];
		}
		if (localeElement.length >= 3) {
			variant = localeElement[2];
		}
		return new Locale(language, country, variant);
	}

	public static void ensureCorrectCurrentPassword(HttpServletRequest request)
			throws BadInputException, AssertionException, DatabaseException,
			AuthenticationException {

		OnlineUser onlineUser = OnlineUserManager.getInstance().getOnlineUser(
				request);
		String memberPassword = "";
		String memberPasswordMD5 = ParamUtil.getParameter(request, "md5pw",
				false);
		if (memberPasswordMD5.length() == 0
				|| (memberPasswordMD5.endsWith("==") == false)) {
			// md5 is not valid, try to use unencoded password method
			memberPassword = ParamUtil.getParameterPassword(request,
					"MemberMatkhau", 3, 0);
		}

		try {
			if (memberPassword.length() > 0) {
				// that is we cannot find the md5 password
				ManagerFactory.getOnlineUserFactory().ensureCorrectPassword(
						onlineUser.getMemberName(), memberPassword, false);
			} else {
				// have the md5, go ahead
				ManagerFactory.getOnlineUserFactory().ensureCorrectPassword(
						onlineUser.getMemberName(), memberPasswordMD5, true);
			}
		} catch (AuthenticationException e) {
			throw new BadInputException(
					"You have typed the wrong password. Cannot proceed.");
		}
	}

	public static void writeMvnForumImage(HttpServletRequest request,
			HttpServletResponse response) throws IOException {

		BufferedImage image = MVNForumInfo.getImage();
		OutputStream outputStream = null;
		try {
			outputStream = response.getOutputStream();
			response.setContentType("image/jpeg");

//			JPEGImageEncoder encoder = JPEGCodec.createJPEGEncoder(outputStream);
//			encoder.encode(image);
			File output = new File("output.jpg");
			ImageIO.write(image, "jpg", output);

			outputStream.flush();
		} catch (IOException ex) {
			throw ex;
		} finally {
			if (outputStream != null) {
				try {
					outputStream.close();
				} catch (IOException ex) {
				}
			}
		}
	}

	public static void writeMvnCoreImage(HttpServletRequest request,
			HttpServletResponse response) throws IOException {

		BufferedImage image = MVNCoreInfo.getImage();
		OutputStream outputStream = null;
		try {
			outputStream = response.getOutputStream();
			response.setContentType("image/jpeg");

//			JPEGImageEncoder encoder = JPEGCodec.createJPEGEncoder(outputStream);
//			encoder.encode(image);
			File output = new File("output.jpg");
			ImageIO.write(image, "jpg", output);
			outputStream.flush();
		} catch (IOException ex) {
			throw ex;
		} finally {
			if (outputStream != null) {
				try {
					outputStream.close();
				} catch (IOException ex) {
				}
			}
		}
	}

	public static String getClobString(Clob clob) throws SQLException {
		String body = "";
		if (clob == null)
			return body;
		try {
			body = clob.getSubString(1, (int) clob.length());
		} catch (SQLException ex) {
			throw ex;
		}
		return body;
	}

	public static Clob writeToClob(Clob clob, String value) throws SQLException {

		Writer outstream = null;
		try {
			outstream = clob.setCharacterStream(0);

			if (value != null) {
				outstream.write(value);
			}
			outstream.close();
		} catch (SQLException ex) {
			throw ex;
		} catch (IOException e) {
		} finally {
			if (outstream != null) {
				try {
					outstream.close();
				} catch (IOException ex) {
				}
			}
		}
		return clob;

	}

	public static boolean isThread(ThreadBean threadBean, int threadType) {
		boolean result = ((threadBean.getThreadType() & threadType) == threadType);
		return result;
	}

	public static boolean collectionContains(Collection beans, int threadID) {

		boolean contains = false;
		for (Iterator threadIterator = beans.iterator(); threadIterator
				.hasNext();) {
			ThreadBean threadBean = (ThreadBean) (threadIterator.next());
			if (threadID == threadBean.getThreadID()) {
				contains = true;
				break;
			}
		}
		return contains;
	}

	public static void collectionRemove(Collection beans, int threadID) {

		for (Iterator threadIterator = beans.iterator(); threadIterator
				.hasNext();) {
			ThreadBean threadBean = (ThreadBean) (threadIterator.next());
			if (threadID == threadBean.getThreadID()) {
				threadIterator.remove();
				break;
			}
		}
	}
}
