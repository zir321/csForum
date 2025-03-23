package com.mvnforum;

import net.myvietnam.mvncore.util.FileUtil;
import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;

import javax.servlet.ServletContext;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;

public class MVNForumContextListener implements ServletContextListener {

    private static Log log = LogFactory.getLog(MVNForumContextListener.class);

    /**
     * The servlet context with which we are associated.
     */
    private ServletContext context = null;

    public MVNForumContextListener() {
    }


    /**
     * Notification that the web application is ready to process requests.
     *
     * @param event ServletContextEvent
     */
    public void contextInitialized(ServletContextEvent event) {
        log.debug("contextInitialized");

        this.context = event.getServletContext();

        String realPath = context.getRealPath("/WEB-INF/classes");// Add '/' before WEB-INF to fix the Oracle 10G bug
        FileUtil.setServletClassesPath(realPath);
    }


    /**
     * Notification that the servlet context is about to be shut down.
     *
     * @param event ServletContextEvent
     */
    public void contextDestroyed(ServletContextEvent event) {
        log.debug("contextDestroyed");

        this.context = null;
    }

}
