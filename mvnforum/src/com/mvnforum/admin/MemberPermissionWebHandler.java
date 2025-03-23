/*
 * $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/src/com/mvnforum/admin/MemberPermissionWebHandler.java,v 1.1 2004/09/13 10:03:46 Behravan Exp $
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
 * @author: Minh Nguyen  minhnn@MyVietnam.net
 * @author: Mai  Nguyen  mai.nh@MyVietnam.net
 */
package com.mvnforum.admin;

import com.mvnforum.auth.AuthenticationException;
import com.mvnforum.auth.MVNForumPermission;
import com.mvnforum.auth.OnlineUser;
import com.mvnforum.auth.OnlineUserManager;
import com.mvnforum.db.DAOFactory;
import com.mvnforum.db.MemberBean;
import com.mvnforum.db.MemberPermissionBean;
import net.myvietnam.mvncore.exception.*;
import net.myvietnam.mvncore.util.ParamUtil;
import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;

import javax.servlet.http.HttpServletRequest;
import java.util.ArrayList;

class MemberPermissionWebHandler
{
    private OnlineUserManager onlineUserManager = OnlineUserManager.getInstance();

    private static Log log = LogFactory.getLog(MemberPermissionWebHandler.class);

    MemberPermissionWebHandler() {
    }

    void prepareListPermission(HttpServletRequest request) throws
            DatabaseException, BadInputException, ObjectNotFoundException,
            AuthenticationException, AssertionException {

        OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
        MVNForumPermission permission = onlineUser.getPermission();
        permission.ensureCanAdminSystem();

        int memberID = ParamUtil.getParameterInt(request, "memberid");

        MemberBean memberBean = DAOFactory.getMemberDAO().getMember_forPublic(memberID);
        ArrayList beans = (ArrayList)DAOFactory.getMemberPermissionDAO().getBeans_inMember(memberID);

        int currentSize = beans.size();
        int[] currentPermissions = new int[currentSize];

        for (int i = 0; i < currentSize; i++) {
            MemberPermissionBean bean = (MemberPermissionBean) beans.get(i);
            currentPermissions[i] = bean.getPermission();
        }

        request.setAttribute("MemberBean", memberBean);
        request.setAttribute("CurrentPermissions", currentPermissions);
    }

    void processUpdate(HttpServletRequest request) throws CreateException,
            ObjectNotFoundException, BadInputException, DatabaseException,
            DuplicateKeyException, ForeignKeyNotFoundException,
            AuthenticationException, AssertionException {

        OnlineUser onlineUser = onlineUserManager.getOnlineUser(request);
        MVNForumPermission permission = onlineUser.getPermission();
        permission.ensureCanAdminSystem();

        String btnAdd = request.getParameter("btnAdd");
        String btnRemove = request.getParameter("btnRemove");
        boolean addAction = false;
        if ((btnAdd != null) && btnAdd.equals("Add")) {
            addAction = true;
        } else if ((btnRemove != null) && btnRemove.equals("Remove")) {
            addAction = false;
        } else {
            throw new BadInputException("No Add or Remove has been specified. Cannot process!");
        }

        int memberID = ParamUtil.getParameterInt(request, "memberid");

        if (addAction) {
            log.debug("Add List:" + btnAdd);
            String[] addList = request.getParameterValues("add");
            for (int i = 0; (addList != null) && (i < addList.length); i++) {
                int perm = Integer.parseInt(addList[i]);
                log.debug("perm = " + perm);
                DAOFactory.getMemberPermissionDAO().create(memberID, perm);
            }
        } else {
            log.debug("Remove List:" + btnRemove);
            String[] removeList = request.getParameterValues("remove");
            for (int i = 0; (removeList != null) && (i < removeList.length); i++) {
                int perm = Integer.parseInt(removeList[i]);
                log.debug("perm = " + removeList[i]);
                if ( (memberID == 1) && (perm == MVNForumPermission.PERMISSION_SYSTEM_ADMIN) ) {
                    // We dont remove the SystemAdmin permission from the administator with id = 1
                } else {
                    DAOFactory.getMemberPermissionDAO().delete(memberID, perm);
                }
            }
        } //else
    }

}
