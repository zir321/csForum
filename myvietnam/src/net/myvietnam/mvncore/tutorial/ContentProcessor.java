package net.myvietnam.mvncore.tutorial;

/**
 * <p>Title: </p>
 * <p>Description: </p>
 * <p>Copyright: Copyright (c) 2003</p>
 * <p>Company: </p>
 * @author MyVietnam's Developer
 * @version 1.0
 */

import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

public class ContentProcessor {
    private HttpServlet     mainServlet     = null;
    private ServletContext  servletContext  = null;

    public ContentProcessor(HttpServlet servlet) {
        mainServlet     = servlet;
        servletContext  = servlet.getServletContext();
    }

    public void process(HttpServletRequest request, HttpServletResponse response)
        throws IOException, ServletException {
    }

}