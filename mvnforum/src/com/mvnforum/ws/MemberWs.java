package com.mvnforum.ws;

import com.mvnforum.db.DAOFactory;
import com.mvnforum.db.MemberBean;

import javax.jws.WebParam;
import javax.jws.WebService;
import javax.jws.soap.SOAPBinding;
import javax.jws.soap.SOAPBinding.Style;
import java.util.Collection;

@WebService
@SOAPBinding(style = Style.RPC)
public class MemberWs {
	public String getMembers_withSortSupport_limit(
			@WebParam(name = "offset") int offset,
			@WebParam(name = "rowsToReturn") int rowsToReturn,
			@WebParam(name = "sort") String sort,
			@WebParam(name = "order") String order) {
		Collection memberBeans = null;
		try {
			memberBeans = DAOFactory.getMemberDAO()
					.getMembers_withSortSupport_limit(offset, rowsToReturn,
							sort, order);
		} catch (Exception e) {
			return e.getMessage();
		}
		if (memberBeans != null && memberBeans.size() > 0) {
			return MemberBean.getXML(memberBeans);
		} else {
			return "No MemberBeans";
		}
	}

}
