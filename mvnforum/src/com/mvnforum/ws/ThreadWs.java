package com.mvnforum.ws;

import com.mvnforum.db.DAOFactory;
import com.mvnforum.db.ThreadBean;

import javax.jws.WebParam;
import javax.jws.WebService;
import javax.jws.soap.SOAPBinding;
import javax.jws.soap.SOAPBinding.Style;
import java.util.Collection;

@WebService
@SOAPBinding(style = Style.RPC)
public class ThreadWs {
	public String getEnableBeans_withSortSupport_limit(
			@WebParam(name = "offset") int offset,
			@WebParam(name = "rowsToReturn") int rowsToReturn,
			@WebParam(name = "sort") String sort,
			@WebParam(name = "order") String order) {
		Collection threadBeans = null;
		try {
			threadBeans = DAOFactory.getThreadDAO()
					.getEnableBeans_withSortSupport_limit(offset, rowsToReturn,
							sort, order);
		} catch (Exception e) {
			return e.getMessage();
		}
		if (threadBeans != null && threadBeans.size() > 0) {
			return ThreadBean.getXML(threadBeans);
		} else {
			return "No TreadBeans";
		}
	}

	public String getEnableBeans_inForum_withSortSupport_limit(
			@WebParam(name = "forumID") int forumID,
			@WebParam(name = "offset") int offset,
			@WebParam(name = "rowsToReturn") int rowsToReturn,
			@WebParam(name = "sort") String sort,
			@WebParam(name = "order") String order) {
		Collection threadBeans = null;
		try {
			threadBeans = DAOFactory.getThreadDAO()
					.getEnableBeans_inForum_withSortSupport_limit(forumID,
							offset, rowsToReturn, sort, order);
		} catch (Exception e) {
			return e.getMessage();
		}
		if (threadBeans != null && threadBeans.size() > 0) {
			return ThreadBean.getXML(threadBeans);
		} else {
			return "No TreadBeans in Forum";
		}
	}
}
