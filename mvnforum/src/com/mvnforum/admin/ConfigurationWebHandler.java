/*
 * $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/src/com/mvnforum/admin/ConfigurationWebHandler.java,v 1.2 2004/09/24 11:13:34 Ziska Exp $
 * $Author: Ziska $
 * $Revision: 1.2 $
 * $Date: 2004/09/24 11:13:34 $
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

import net.myvietnam.mvncore.exception.BadInputException;
import net.myvietnam.mvncore.util.FileUtil;
import net.myvietnam.mvncore.util.ParamUtil;
import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;
import org.dom4j.Document;
import org.dom4j.DocumentException;
import org.dom4j.Element;
import org.dom4j.Node;
import org.dom4j.io.SAXReader;
import org.dom4j.io.XMLWriter;

import javax.servlet.http.HttpServletRequest;
import java.io.FileWriter;
import java.io.IOException;
import java.util.Calendar;
import java.util.Iterator;

public class ConfigurationWebHandler
{
    private static Log log = LogFactory.getLog(ConfigurationWebHandler.class);

    public ConfigurationWebHandler() {
    }

    public void updateConfigStepOne(HttpServletRequest request)
        throws BadInputException, DocumentException, IOException {

        String MvnforumHome, WebmasterEmail, LogoUrl, SupportedLocales, DefaultLocaleName, DefaultGuestName, DisablePasswordlessAuth,
            RequireActivation, EnableLoginInfoInCookie, EnableLoginInfoInSession, EnableLoginInfoInRealm, EnableLoginInfoInCustomization,
            EnableNewMember, EnableRss, EnableWatch, EnableNewPost, EnableAttachment, EnableAvatar, EnableEmoticon, EnablePassword, EnableFormSearch, EnableModeration;

        MvnforumHome = ParamUtil.getParameter(request, "MvnforumHome");
        WebmasterEmail = ParamUtil.getParameter(request, "WebmasterEmail");
        LogoUrl = ParamUtil.getParameter(request, "LogoUrl");
        SupportedLocales = ParamUtil.getParameter(request, "SupportedLocales");
        DefaultLocaleName = ParamUtil.getParameter(request, "DefaultLocaleName");
        DefaultGuestName = ParamUtil.getParameter(request, "DefaultGuestName");
        DisablePasswordlessAuth = ParamUtil.getParameter(request, "DisablePasswordlessAuth");
        RequireActivation = ParamUtil.getParameter(request, "RequireActivation");
        EnableLoginInfoInCookie = ParamUtil.getParameter(request, "EnableLoginInfoInCookie");
        EnableLoginInfoInSession = ParamUtil.getParameter(request, "EnableLoginInfoInSession");
        EnableLoginInfoInRealm = ParamUtil.getParameter(request, "EnableLoginInfoInRealm");
        EnableLoginInfoInCustomization = ParamUtil.getParameter(request, "EnableLoginInfoInCustomization");
        EnableNewMember = ParamUtil.getParameter(request, "EnableNewMember");
        EnableNewPost = ParamUtil.getParameter(request, "EnableNewPost");
        EnableAttachment = ParamUtil.getParameter(request, "EnableAttachment");
        EnableAvatar = ParamUtil.getParameter(request, "EnableAvatar");
        EnableEmoticon = ParamUtil.getParameter(request, "EnableEmoticon");
        EnablePassword = ParamUtil.getParameter(request, "EnablePassword");
        EnableFormSearch = ParamUtil.getParameter(request, "EnableFormSearch");
        EnableModeration = ParamUtil.getParameter(request, "EnableModeration");
        EnableRss = ParamUtil.getParameter(request, "EnableRss");
        EnableWatch = ParamUtil.getParameter(request, "EnableWatch");

        String strPathName = FileUtil.getServletClassesPath();
        SAXReader reader = new SAXReader();
        Document document = reader.read(strPathName + "mvnforum.xml");

        Element root = document.getRootElement();
        // iterate through child elements of root
        for (Iterator i = root.elementIterator("mvnforumconfig"); i.hasNext(); ) {
            Element element = (Element) i.next();
            for (int j = 0, size = element.nodeCount(); j < size; j++) {
                Node node = element.node(j);
                if (node.getNodeTypeName().equals("Element")) {
                    //System.out.println(node.getName() +"=" + node.getText());
                    if (node.getName().equals("mvnforum_home")) {
                        node.setText(MvnforumHome);
                    } else if (node.getName().equals("webmaster_email")) {
                        node.setText(WebmasterEmail);
                    } else if (node.getName().equals("logo_url")) {
                        node.setText(LogoUrl);
                    } else if (node.getName().equals("supported_locales")) {
                        node.setText(SupportedLocales);
                    } else if (node.getName().equals("default_locale_name")) {
                        node.setText(DefaultLocaleName);
                    } else if (node.getName().equals("default_guest_name")) {
                        node.setText(DefaultGuestName);
                    } else if (node.getName().equals("disable_passwordless_auth")) {
                        node.setText(DisablePasswordlessAuth);
                    } else if (node.getName().equals("enable_login_info_in_cookie")) {
                        node.setText(EnableLoginInfoInCookie);
                    } else if (node.getName().equals("enable_login_info_in_session")) {
                        node.setText(EnableLoginInfoInSession);
                    } else if (node.getName().equals("enable_login_info_in_realm")) {
                        node.setText(EnableLoginInfoInRealm);
                    } else if (node.getName().equals("enable_login_info_in_customization")) {
                        node.setText(EnableLoginInfoInCustomization);
                    } else if (node.getName().equals("require_activation")) {
                        node.setText(RequireActivation);
                    } else if (node.getName().equals("enable_new_member")) {
                        node.setText(EnableNewMember);
                    } else if (node.getName().equals("enable_new_post")) {
                        node.setText(EnableNewPost);
                    } else if (node.getName().equals("enable_rss")) {
                        node.setText(EnableRss);
                    } else if (node.getName().equals("enable_watch")) {
                        node.setText(EnableWatch);
                    } else if (node.getName().equals("enable_attachment")) {
                        node.setText(EnableAttachment);
                    } else if (node.getName().equals("enable_avatar")) {
                        node.setText(EnableAvatar);
                    } else if (node.getName().equals("enable_emoticon")) {
                        node.setText(EnableEmoticon);
                    } else if (node.getName().equals("enable_password")) {
                        node.setText(EnablePassword);
                    } else if (node.getName().equals("enable_formsearch")) {
                        node.setText(EnableFormSearch);
                    } else if (node.getName().equals("enable_moderation")) {
                        node.setText(EnableModeration);
                    }
                }
            }
        }
        saveDocument(document, strPathName + "mvnforum.xml");
    }

    public void updateConfigStepTwo(HttpServletRequest request)
        throws BadInputException, DocumentException, IOException {

        String maxAttachmentSize, maxFavoriteThread, maxEditDays, maxAttachDays, maxDeleteDays, rowsPerPage, rowsPerRSS,
            hotTopicThreshold, maxPostsPerHour, maxMembersPerHour, enableBackupOnServer, maxImportSize;

        maxAttachmentSize = ParamUtil.getParameter(request, "MaxAttachmentSize");
        maxFavoriteThread = ParamUtil.getParameter(request, "MaxFavoriteThread");
        maxEditDays = ParamUtil.getParameter(request, "MaxEditDays");
        maxAttachDays = ParamUtil.getParameter(request, "MaxAttachDays");
        maxDeleteDays = ParamUtil.getParameter(request, "MaxDeleteDays");
        rowsPerRSS = ParamUtil.getParameter(request, "MaxDeleteDays");
        rowsPerPage = ParamUtil.getParameter(request, "RowsPerPage");
        hotTopicThreshold = ParamUtil.getParameter(request, "HotTopicThreshold");
        maxPostsPerHour = ParamUtil.getParameter(request, "MaxPostsPerHour");
        maxMembersPerHour = ParamUtil.getParameter(request, "MaxMembersPerHour");
        enableBackupOnServer = ParamUtil.getParameter(request, "EnableBackupOnServer");
        maxImportSize = ParamUtil.getParameter(request, "MaxImportSize");

        String strPathName = FileUtil.getServletClassesPath();
        SAXReader reader = new SAXReader();
        Document document = reader.read(strPathName + "mvnforum.xml");
        Element root = document.getRootElement();

        // iterate through child elements of root
        for (Iterator i = root.elementIterator("mvnforumconfig"); i.hasNext(); ) {
            Element element = (Element) i.next();
            for (int j = 0, size = element.nodeCount(); j < size; j++) {
                Node node = element.node(j);
                if (node.getNodeTypeName().equals("Element")) {
                    //System.out.println(node.getName() +"=" + node.getText());
                    if (node.getName().equals("max_attachment_size")) {
                        node.setText(maxAttachmentSize);
                    } else if (node.getName().equals("max_favorite_thread")) {
                        node.setText(maxFavoriteThread);
                    } else if (node.getName().equals("max_edit_days")) {
                        node.setText(maxEditDays);
                    } else if (node.getName().equals("max_attach_days")) {
                        node.setText(maxAttachDays);
                    } else if (node.getName().equals("max_delete_days")) {
                        node.setText(maxDeleteDays);
                    } else if (node.getName().equals("rows_per_page")) {
                        node.setText(rowsPerPage);
                    } else if (node.getName().equals("rows_per_rss")) {
                        node.setText(rowsPerRSS);
                    } else if (node.getName().equals("hot_topic_threshold")) {
                        node.setText(hotTopicThreshold);
                    } else if (node.getName().equals("max_posts_per_hour")) {
                        node.setText(maxPostsPerHour);
                    } else if (node.getName().equals("max_members_per_hour")) {
                        node.setText(maxMembersPerHour);
                    } else if (node.getName().equals("enable_backup_on_server")) {
                        node.setText(enableBackupOnServer);
                    } else if (node.getName().equals("max_import_size")) {
                        node.setText(maxImportSize);
                    }
                }
            }
        }
        saveDocument(document, strPathName + "mvnforum.xml");
    }

    public void updateConfigStepThree(HttpServletRequest request)
        throws BadInputException, DocumentException, IOException {

        String useDatasource, databaseType, driverClassName, databaseUrl, databaseUser, databasePassword, maxConnection,
            maxTimeToWait, minutesBetweenRefresh, datasourceName, blockedIP, mailServer, defaultMailFrom, userName, password,
            port, contextPath, serverPath, serverHourOffset, blockedUserAgent;

        useDatasource = ParamUtil.getParameter(request, "UseDatasource");
        databaseType = ParamUtil.getParameter(request, "DatabaseType");
        driverClassName = ParamUtil.getParameter(request, "DriverClassName", true);
        databaseUrl = ParamUtil.getParameter(request, "DatabaseUrl", true);
        databaseUser = ParamUtil.getParameter(request, "DatabaseUser", true);
        databasePassword = ParamUtil.getParameter(request, "DatabasePassword");

        maxConnection = ParamUtil.getParameter(request, "MaxConnection");
        maxTimeToWait = ParamUtil.getParameter(request, "MaxTimeToWait");
        minutesBetweenRefresh = ParamUtil.getParameter(request, "MinutesBetweenRefresh");
        datasourceName = ParamUtil.getParameter(request, "DatasourceName");
        blockedIP = ParamUtil.getParameter(request, "BlockedIP");
        mailServer = ParamUtil.getParameter(request, "MailServer");
        defaultMailFrom = ParamUtil.getParameter(request, "DefaultMailFrom");
        userName = ParamUtil.getParameter(request, "UserName");
        password = ParamUtil.getParameter(request, "Password");
        port = ParamUtil.getParameter(request, "Port");
        blockedIP = ParamUtil.getParameter(request, "BlockedIP");
        contextPath = ParamUtil.getParameter(request, "ContextPath", true);
        serverPath = ParamUtil.getParameter(request, "ServerPath", true);
        serverHourOffset = ParamUtil.getParameter(request, "ServerHourOffset");
        blockedUserAgent = ParamUtil.getParameter(request, "BlockedUserAgent");

        String strPathName = FileUtil.getServletClassesPath();
        SAXReader reader = new SAXReader();
        Document document = reader.read(strPathName + "mvncore.xml");
        Element root = document.getRootElement();

        // iterate through child elements of root
        for (Iterator i = root.elementIterator(); i.hasNext(); ) {
            Element element = (Element) i.next();
            for (int j = 0, size = element.nodeCount(); j < size; j++) {
                Node node = element.node(j);
                if (node.getNodeTypeName().equals("Element")) {
                    if (node.getName().equals("use_datasource")) {
                        node.setText(useDatasource);
                    } else if (node.getName().equals("database_type")) {
                        node.setText(databaseType);
                    } else if (node.getName().equals("driver_class_name")) {
                        node.setText(driverClassName);
                    } else if (node.getName().equals("database_url")) {
                        node.setText(databaseUrl);
                    } else if (node.getName().equals("database_user")) {
                        node.setText(databaseUser);
                    } else if (node.getName().equals("database_password")) {
                        node.setText(databasePassword);
                    } else if (node.getName().equals("max_connection")) {
                        node.setText(maxConnection);
                    } else if (node.getName().equals("max_time_to_wait")) {
                        node.setText(maxTimeToWait);
                    } else if (node.getName().equals("minutes_between_refresh")) {
                        node.setText(minutesBetweenRefresh);
                    } else if (node.getName().equals("datasource_name")) {
                        node.setText(datasourceName);
                    } else if (node.getName().equals("username")) {
                        node.setText(userName);
                    } else if (node.getName().equals("mail_server")) {
                        node.setText(mailServer);
                    } else if (node.getName().equals("default_mail_from")) {
                        node.setText(defaultMailFrom);
                    } else if (node.getName().equals("password")) {
                        node.setText(password);
                    } else if (node.getName().equals("port")) {
                        node.setText(port);
                    } else if (node.getName().equals("blocked_ip")) {
                        node.setText(blockedIP);
                    } else if (node.getName().equals("context_path")) {
                        node.setText(contextPath);
                    } else if (node.getName().equals("server_path")) {
                        node.setText(serverPath);
                    } else if (node.getName().equals("server_hour_offset")) {
                        node.setText(serverHourOffset);
                    } else if (node.getName().equals("blocked_user_agent")) {
                        node.setText(blockedUserAgent);
                    }
                }
            }
        }
        saveDocument(document, strPathName + "mvncore.xml");
    }

    public void configBackupProcess() throws DocumentException, IOException {
        String strPathName = FileUtil.getServletClassesPath();
        SAXReader reader = new SAXReader();
        Calendar rightNow = Calendar.getInstance();
        Document document = reader.read(strPathName + "mvncore.xml"); // Backup at classes folder, bad code
//      Element root = document.getRootElement();
        saveDocument(document, strPathName + rightNow.get(Calendar.YEAR) + (rightNow.get(Calendar.MONTH) + 1) + rightNow.get(Calendar.DATE) + "_mvncore.xml"); //Xem lai ve thoi gian
    }

    private void saveDocument(Document doc, String fileName) throws IOException {
        XMLWriter writer;
        writer = new XMLWriter(new FileWriter(fileName));
        writer.write(doc);
        writer.close();
    }

    public void create() {
    }
}
