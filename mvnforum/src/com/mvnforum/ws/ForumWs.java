package com.mvnforum.ws;

import com.mvnforum.db.DAOFactory;
import com.mvnforum.db.ForumBean;

import javax.jws.WebParam;
import javax.jws.WebService;
import javax.jws.soap.SOAPBinding;
import javax.jws.soap.SOAPBinding.Style;
import java.util.Collection;

@WebService
@SOAPBinding(style = Style.RPC)
public class ForumWs {
	public String getBeans() {
		Collection forumBeans = null;
		try {
			forumBeans = DAOFactory.getForumDAO().getBeans();
		} catch (Exception e) {
			return e.getMessage();
		}
		if (forumBeans != null && forumBeans.size() > 0) {
			return ForumBean.getXML(forumBeans);
		} else {
			return "No ForumBeans";
		}
	}

	public String getBeans_inCategory(
			@WebParam(name = "categoryID") int categoryID) {
		Collection forumBeans = null;
		try {
			forumBeans = DAOFactory.getForumDAO().getBeans_inCategory(
					categoryID);
		} catch (Exception e) {
			return e.getMessage();
		}
		if (forumBeans != null && forumBeans.size() > 0) {
			return ForumBean.getXML(forumBeans);
		} else {
			return "No ForumBeans in Category";
		}
	}

}
