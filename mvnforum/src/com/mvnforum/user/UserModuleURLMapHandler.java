/*
 * $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/src/com/mvnforum/user/UserModuleURLMapHandler.java,v 1.6 2004/11/26 09:54:57 Ziska Exp $
 * $Author: Ziska $
 * $Revision: 1.6 $
 * $Date: 2004/11/26 09:54:57 $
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
import com.mvnforum.MyUtil;
import com.mvnforum.URLMap;
import net.myvietnam.mvncore.exception.BadInputException;
import net.myvietnam.mvncore.exception.MissingURLMapEntryException;
import net.myvietnam.mvncore.util.ParamUtil;

import javax.servlet.http.HttpServletRequest;

class UserModuleURLMapHandler {

    UserModuleURLMapHandler() {
    }

    /**
     * We must pass the requestURI to this method, instead of from request,
     * because requestURI may be changed from Processor before call this method
     * NOTE: Currently we dont use the param request
     */
    public URLMap getMap(String requestURI, HttpServletRequest request, String localeName)
        throws MissingURLMapEntryException,BadInputException {

        String reqLocaleName = ParamUtil.getParameter(request,"localeName",false);
        if (reqLocaleName == null || reqLocaleName.equals("")) {
            localeName = MyUtil.getLocaleNameAndSlash(localeName);
        } else {
            localeName = MyUtil.getLocaleNameAndSlash(reqLocaleName);
        }


        URLMap map = new URLMap();

        if (requestURI.equals("/error")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/error.jsp");
        } else if (requestURI.equals("") || requestURI.equals("/")) {
            map.setResponse(UserModuleConfig.getUrlPattern() + "/index");
        } else if (requestURI.equals("/index")) {
            if (MVNForumConfig.getEnableNewIndexPage()) {
                map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/index.jsp");//index.jsp
            } else {
                map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/listforums.jsp");//index.jsp
            }
        } else if (requestURI.equals("/listonlineusers")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/listonlineusers.jsp");

        } else if (requestURI.equals("/listforums")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/listforums.jsp");
        } else if (requestURI.equals("/listthreads")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/listthreads.jsp");
        } else if (requestURI.equals("/listrecentthreads")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/listrecentthreads.jsp");
        } else if (requestURI.equals("/listrecenttasks")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/listrecenttasks.jsp");

        } else if (requestURI.equals("/addpost")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/addpost.jsp");
        } else if (requestURI.equals("/addpostprocess")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/addpostsuccess.jsp");
        } else if (requestURI.equals("/editpost")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/addpost.jsp");//editpost.jsp
        } else if (requestURI.equals("/updatepost")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/updatepostsuccess.jsp");
        } else if (requestURI.equals("/printpost")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/printpost.jsp");
        } else if (requestURI.equals("/deletepost")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/deletepost.jsp");
        } else if (requestURI.equals("/deletepostprocess")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/deletepostsuccess.jsp");

        } else if (requestURI.equals("/addattachment")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/addattachment.jsp");
        } else if (requestURI.equals("/addattachmentprocess")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/addattachmentsuccess.jsp");
        } else if (requestURI.equals("/deleteattachment")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/deleteattachment.jsp");
        } else if (requestURI.equals("/deleteattachmentprocess")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/deleteattachmentsuccess.jsp");

        } else if (requestURI.equals("/viewthread")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/viewthread.jsp");
        } else if (requestURI.equals("/printthread")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/printthread.jsp");

        } else if (requestURI.equals("/modcp")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/modcp.jsp");
        } else if (requestURI.equals("/listpendingthreads")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/listpendingthreads.jsp");
        } else if (requestURI.equals("/listrecentpendingthreads")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/listrecentpendingthreads.jsp");
        } else if (requestURI.equals("/listthreadswithpendingposts")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/listthreadswithpendingposts.jsp");
        } else if (requestURI.equals("/listrecentthreadswithpendingposts")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/listrecentthreadswithpendingposts.jsp");
        } else if (requestURI.equals("/moderatependingthreads")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/moderatependingthreads.jsp");
        } else if (requestURI.equals("/moderatependingthreadsprocess")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/moderatependingthreadssuccess.jsp");
        } else if (requestURI.equals("/moderatependingposts")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/moderatependingposts.jsp");
        } else if (requestURI.equals("/moderatependingpostsprocess")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/moderatependingpostssuccess.jsp");

        } else if (requestURI.equals("/listpendingthreadsxml")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/listpendingthreadsxml.jsp");

        } else if (requestURI.equals("/deletethread")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/deletethread.jsp");
        } else if (requestURI.equals("/deletethreadprocess")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/deletethreadsuccess.jsp");

        } else if (requestURI.equals("/editthreadstatus")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/editthreadstatus.jsp");
        } else if (requestURI.equals("/editthreadstatusprocess")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/editthreadstatussuccess.jsp");

        } else if (requestURI.equals("/movethread")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/movethread.jsp");
        } else if (requestURI.equals("/movethreadprocess")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/movethreadsuccess.jsp");

        } else if (requestURI.equals("/copythread")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/copythread.jsp");
        } else if (requestURI.equals("/copythreadprocess")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/copythreadsuccess.jsp");

        } else if (requestURI.equals("/transferpost")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/transferpost.jsp");
        } else if (requestURI.equals("/transferpostprocess")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/transferpostsuccess.jsp");

        } else if (requestURI.equals("/mergepost")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/mergepost.jsp");
        } else if (requestURI.equals("/mergepostprocess")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/mergepostsuccess.jsp");

        } else if (requestURI.equals("/viewmember")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/viewmember.jsp");
        } else if (requestURI.equals("/listmembers")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/listmembers.jsp");
        } else if (requestURI.equals("/editmember")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/editmember.jsp");
        } else if (requestURI.equals("/updatemember")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/updatemembersuccess.jsp");

        } else if (requestURI.equals("/login")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/login.jsp");
        } else if (requestURI.equals("/loginprocess")) {
            //map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/loginsuccess.jsp");
            map.setResponse(UserModuleConfig.getUrlPattern() + "/index");
        } else if (requestURI.equals("/logout")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/login.jsp");
        } else if (requestURI.equals("/deletecookieprocess")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/deletecookiesuccess.jsp");

        } else if (requestURI.equals("/rss")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/rss.jsp");
        /*
        } else if (requestURI.equals("/help")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/help.jsp");
        } else if (requestURI.equals("/helpintro")) {
            map.setResponse("/mvnplugin/mvnforum/docs/intro.html");
        } else if (requestURI.equals("/helpinstall")) {
            map.setResponse("/mvnplugin/mvnforum/docs/install.html");
        */

        } else if (requestURI.equals("/helpuser")) {
            if (localeName.equals("")) {
                map.setResponse("/mvnplugin/mvnforum/docs/user_" + MVNForumConfig.getDefaultLocale() + ".html");
            } else {
                map.setResponse("/mvnplugin/mvnforum/docs/user_" + localeName.substring(1) + ".html");
            }
        } else if (requestURI.equals("/helpadmin")) {
            map.setResponse("/mvnplugin/mvnforum/docs/admin.html");

        /*
        } else if (requestURI.equals("/helpdeveloper")) {
            map.setResponse("/mvnplugin/mvnforum/docs/developer.html");
        } else if (requestURI.equals("/faq")) {
            map.setResponse("/mvnplugin/mvnforum/docs/faq.html");
        */

        } else if (requestURI.equals("/search")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/search.jsp");
        } else if (requestURI.equals("/searchprocess")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/searchresult.jsp");
        } else if (requestURI.equals("/report")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/report.jsp");
        } else if (requestURI.equals("/reportprocess")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/reportresult.jsp");
        } else if (requestURI.equals("/competition")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/competition.jsp");
        } else if (requestURI.equals("/competitionprocess")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/competitionresult.jsp");
        } else if (requestURI.equals("/registermember")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/addmember.jsp");
        } else if (requestURI.equals("/registermemberprocess")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/addmembersuccess.jsp");

        } else if (requestURI.equals("/myprofile")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/myprofile.jsp");
        } else if (requestURI.equals("/changepassword")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/changepassword.jsp");
        } else if (requestURI.equals("/changepasswordprocess")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/changepasswordsuccess.jsp");
        } else if (requestURI.equals("/changeemail")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/changeemail.jsp");
        } else if (requestURI.equals("/changeemailprocess")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/changeemailsuccess.jsp");
        } else if (requestURI.equals("/changesignature")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/changesignature.jsp");
        } else if (requestURI.equals("/changesignatureprocess")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/changesignaturesuccess.jsp");

        } else if (requestURI.equals("/changeavatar")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/changeavatar.jsp");
        } else if (requestURI.equals("/uploadavatar")) {
            map.setResponse(UserModuleConfig.getUrlPattern() + "/myprofile");
        } else if (requestURI.equals("/updateavatar")) {
            map.setResponse(UserModuleConfig.getUrlPattern() + "/myprofile");
        } else if (requestURI.equals("/mywatch")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/mywatch.jsp");
        } else if (requestURI.equals("/addwatch")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/addwatch.jsp");
        } else if (requestURI.equals("/addwatchprocess")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/addwatchsuccess.jsp");
        } else if (requestURI.equals("/deletewatchprocess")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/deletewatchsuccess.jsp");

        } else if (requestURI.equals("/myfavoritethread")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/myfavoritethread.jsp");
        } else if (requestURI.equals("/addfavoritethreadprocess")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/addfavoritethreadsuccess.jsp");
        } else if (requestURI.equals("/deletefavoritethreadprocess")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/deletefavoritethreadsuccess.jsp");

        } else if (requestURI.equals("/iforgotpasswords")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/forgotpassword.jsp");
        } else if (requestURI.equals("/forgotpasswordprocess")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/forgotpasswordsuccess.jsp");
        } else if (requestURI.equals("/resetpassword")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/resetpassword.jsp");
        } else if (requestURI.equals("/resetpasswordprocess")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/resetpasswordsuccess.jsp");

        } else if (requestURI.equals("/sendactivationcode")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/sendactivationcode.jsp");
        } else if (requestURI.equals("/sendactivationcodeprocess")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/sendactivationcodesuccess.jsp");
        } else if (requestURI.equals("/activatemember")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/activatemember.jsp");
        } else if (requestURI.equals("/activatememberprocess")) {
            map.setResponse("/mvnplugin/mvnforum/user" + localeName + "/activatemembersuccess.jsp");
        }

        // unknown module, we throw an exception
        if (map.getResponse() == null) {
            String errorMessage = "Cannot find matching entry in URLMap for '" + requestURI + "'. Please contact the administrator.";
            throw new MissingURLMapEntryException(errorMessage);
        }
        return map;
    }
}
