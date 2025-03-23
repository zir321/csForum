package com.mvnforum.ws;

import com.mvnforum.db.CategoryBean;
import com.mvnforum.db.DAOFactory;

import javax.jws.WebService;
import javax.jws.soap.SOAPBinding;
import javax.jws.soap.SOAPBinding.Style;
import java.util.Collection;

@WebService
@SOAPBinding(style = Style.RPC)
public class CategoryWs {
	public String getBeans() {
		Collection categoryBeans = null;
		try {
			categoryBeans = DAOFactory.getCategoryDAO().getBeans();
		} catch (Exception e) {
			return e.getMessage();
		}
		if (categoryBeans != null && categoryBeans.size() > 0) {
			return CategoryBean.getXML(categoryBeans);
		} else {
			return "No CategoryBeans";
		}
	}

}
