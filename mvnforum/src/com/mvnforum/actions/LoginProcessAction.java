/*
 * $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/src/com/mvnforum/actions/LoginProcessAction.java,v 1.1 2004/09/13 10:03:46 Behravan Exp $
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
 * @author: Aaron Roberts
 */
package com.mvnforum.actions;

import com.mvnforum.MVNForumConfig;
import com.mvnforum.auth.AuthenticationException;
import com.mvnforum.auth.OnlineUserManager;
import net.myvietnam.mvncore.exception.NotLoginException;
import net.myvietnam.mvncore.util.ParamUtil;
import org.apache.struts.action.Action;
import org.apache.struts.action.ActionForm;
import org.apache.struts.action.ActionForward;
import org.apache.struts.action.ActionMapping;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Implementation of <strong>Action</strong> that displays the login page
 *
 * @author Aaron Roberts
 * @version $Revision: 1.1 $ $Date: 2004/09/13 10:03:46 $
 */

public final class LoginProcessAction extends Action
{

    private static final String ORIGINAL_REQUEST = "mvnforum.user.OriginalRequest";

    /**
     * Process the specified HTTP request, and create the corresponding HTTP
     * response (or forward to another web component that will create it).
     * Return an <code>ActionForward</code> instance describing where and how
     * control should be forwarded, or <code>null</code> if the response has
     * already been completed.
     *
     * @param mapping The ActionMapping used to select this instance
     * @param form The optional ActionForm bean for this request (if any)
     * @param request The HTTP request we are processing
     * @param response The HTTP response we are creating
     *
     * @exception Exception if business logic throws an exception
     */
    public ActionForward execute(ActionMapping mapping,
                                 ActionForm form,
                                 HttpServletRequest request,
                                 HttpServletResponse response) throws Exception {

        OnlineUserManager onlineUserManager = OnlineUserManager.getInstance();

        if (MVNForumConfig.getEnableLogin() == false) {
            throw new AuthenticationException(NotLoginException.LOGIN_DISABLED);
        }

        try {
            onlineUserManager.processLogin(request, response);
        } catch (AuthenticationException aex) {
            return (mapping.findForward("userlogin"));
        }

        // Check on this portion. It looks like it was supposed to redirect the user
        // to wherever they were before they hit the login screen.  If so, I'm not sure
        // of a clean way to handle the dynamic redirection without mixing business and
        // presentation logic. - AR
        String originalRequest = ParamUtil.getAttribute(request.getSession(), ORIGINAL_REQUEST);
        if (originalRequest.length() > 0) {
            request.getSession().setAttribute(ORIGINAL_REQUEST, "");
            //responseURI = originalRequest;
        }

        // After a succesful login, send us to the logged in page
        return (mapping.findForward("loggedin"));

    }

}
