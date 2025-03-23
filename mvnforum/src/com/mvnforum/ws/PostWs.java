package com.mvnforum.ws;

import com.mvnforum.db.DAOFactory;
import com.mvnforum.db.PostBean;

import javax.jws.WebParam;
import javax.jws.WebService;
import javax.jws.soap.SOAPBinding;
import javax.jws.soap.SOAPBinding.Style;
import java.util.Collection;

@WebService
@SOAPBinding(style = Style.RPC)
public class PostWs {
	public String getEnablePosts_inThread_limit(
			@WebParam(name = "threadID") int threadID,
			@WebParam(name = "offset") int offset,
			@WebParam(name = "rowsToReturn") int rowsToReturn) {
		Collection postBeans = null;
		try {
			postBeans = DAOFactory.getPostDAO().getEnablePosts_inThread_limit(
					threadID, offset, rowsToReturn);
		} catch (Exception e) {
			return e.getMessage();
		}
		if (postBeans != null && postBeans.size() > 0) {
			return PostBean.getXML(postBeans);
		} else {
			return "No PostBeans in Thread";
		}
	}
}
