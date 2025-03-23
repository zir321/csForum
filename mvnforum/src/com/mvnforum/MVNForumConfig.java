/*
 * $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/src/com/mvnforum/MVNForumConfig.java,v 1.2 2004/09/24 11:13:34 Ziska Exp $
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
 * @author: Igor Manic   imanic@users.sourceforge.net
 */
package com.mvnforum;

import com.mvnforum.db.DAOFactory;
import com.mvnforum.db.ForumBean;
import com.mvnforum.db.ForumCache;
import freemarker.cache.FileTemplateLoader;
import freemarker.template.Configuration;
import net.myvietnam.mvncore.configuration.DOM4JConfiguration;
import net.myvietnam.mvncore.exception.DatabaseException;
import net.myvietnam.mvncore.exception.ObjectNotFoundException;
import net.myvietnam.mvncore.info.DatabaseInfo;
import net.myvietnam.mvncore.security.FloodControl;
import net.myvietnam.mvncore.util.DateUtil;
import net.myvietnam.mvncore.util.FileUtil;
import net.myvietnam.mvncore.util.StringUtil;
import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.Collection;
import java.util.Iterator;
import java.util.Locale;


public final class MVNForumConfig {

    private static Log log = LogFactory.getLog(MVNForumConfig.class);
    private MVNForumConfig() {
    }

    private static final String OPTION_FILE_NAME = "mvnforum.xml";

    private static boolean m_shouldRun = true;
    public static boolean isShouldRun() {
        return m_shouldRun;
    }

    private static String  m_reason = "Normal System";
    public static String getReason() {
        return m_reason;
    }

    /**
     * This method could be use to stop run the forum in some condition.
     * Some use could be a page that immediately stop the forum for security.
     * Other usage is to check to run on some environment such as Servlet 2.3 or later
     *
     * @param shouldRun boolean the new shouldRun
     * @param reason String the reason of the action, this reason will
     *               be shown in the error page
     */
    public static void setShouldRun(boolean shouldRun, String reason) {
        m_shouldRun = shouldRun;
        m_reason = reason;
    }

    private static boolean m_guestUserInDatabase = false;
    public static boolean isGuestUserInDatabase() {
        return m_guestUserInDatabase;
    }

    private static String tempDir = "";
    private static String searchIndexDir = "";
    private static String attachmentDir = "";
    private static String formDir = "";
    private static String workDir = "";
    private static String workUrl = "";
    private static String backupDir = "";
    private static String templateDir = "";
    private static void setMVNForumHome(String home, String webdav) {
        // now check the read/write permission by writing a temp file
        try {
            // always create a dir, if the dir already exitsted, nothing happen
            FileUtil.createDirs(home, true);
            FileUtil.createDirs(webdav, true);
            //create all forum forums directories



            String tempFilename = home + File.separatorChar + "mvnforum_tempfile.tmp";
            File tempFile = new File(tempFilename);
            if (log.isDebugEnabled()) {
                log.debug("Temp file = " + tempFilename);
                log.debug("Absolute filename of temp file = " + tempFile.getAbsolutePath());
            }

            FileOutputStream fos = new FileOutputStream(tempFilename);
            fos.write(tempFilename.getBytes());
            fos.close();

            tempFile.delete();

            // now create the dirs if not exitst
            tempDir = MVNFORUM_HOME + File.separatorChar + "temp";
            FileUtil.createDirs(tempDir, true);

            searchIndexDir = MVNFORUM_HOME + File.separatorChar + "search";
            FileUtil.createDirs(searchIndexDir, true);

            attachmentDir = MVNFORUM_HOME + File.separatorChar + "attachment";
            FileUtil.createDirs(attachmentDir, true);

            formDir = MVNFORUM_HOME + File.separatorChar + "form";
            FileUtil.createDirs(formDir, true);

             ForumCache forumCache = ForumCache.getInstance();
             Collection forumBeans = forumCache.getBeans();
             for (Iterator forumIter = forumBeans.iterator(); forumIter.hasNext(); ) {
                 ForumBean forumBean = (ForumBean)forumIter.next();
                 String forumDir = formDir  + File.separatorChar + "forum_" + forumBean.getForumID();
                 FileUtil.createDirs(forumDir, true);
             }

            workDir = WEBDAV_WORKDIR;
            workUrl = "/" + workDir.substring(workDir.indexOf("webdav")).replaceAll("\\\\","/");
            FileUtil.createDirs(workDir, true);

            backupDir = MVNFORUM_HOME + File.separatorChar + "backup";
            FileUtil.createDirs(backupDir, true);

            // this dir is created as a recommended folder to store the log files
            String logDir = MVNFORUM_HOME + File.separatorChar + "log";
            FileUtil.createDirs(logDir, true);

            // this dir is created as a recommended folder to store the template files
            templateDir = MVNFORUM_HOME + File.separatorChar + "template";
            FileUtil.createDirs(templateDir, true);

            // now check the database
            DatabaseInfo databaseInfo = new DatabaseInfo();
            if (databaseInfo.getErrorMessage() != null) {
                log.fatal("Cannot get database connection. Please correct it first.");
                m_shouldRun = false;
                m_reason = "Check your database configuration. Detail : " + databaseInfo.getErrorMessage();
            }
        } catch (DatabaseException ex) {
            log.fatal("Cannot setup the csForumHome folder. Please correct it first.", ex);
            m_shouldRun = false;
            m_reason = "Check your csForumHome. Detail : " + ex.getMessage();
        } catch (IOException ex) {
            log.fatal("Cannot setup the csForumHome folder. Please correct it first.", ex);
            m_shouldRun = false;
            m_reason = "Check your csForumHome. Detail : " + ex.getMessage();
        }
    }

    private static Configuration freeMarkerConfiguration;
    public static Configuration getFreeMarkerConfiguration() {
        return freeMarkerConfiguration;
    }

    private static String MVNFORUM_HOME     = "csForumHome";

    public static String getMVNForumHome() {
        return MVNFORUM_HOME;
    }
    public static String getTempDir() {
        return tempDir;
    }
    public static String getSearchIndexDir() {
        return searchIndexDir;
    }
    public static String getAttachmentDir() {
        return attachmentDir;
    }

    public static String getFormDir() {
        return formDir;
    }

    public static void setFormDir(String formDir) {
        MVNForumConfig.formDir = formDir;
    }

    public static String getWorkDir() {
        return workDir;
    }

    public static void setWorkDir(String workDir) {
        MVNForumConfig.workDir = workDir;
    }

    public static String getTemplateDir() {
        return templateDir;
    }

    public static String getWorkUrl() {
        return workUrl;
    }

    public static void setWorkUrl(String workUrl) {
        MVNForumConfig.workUrl = workUrl;
    }

    public static String getBackupDir() {
        return backupDir;
    }

    private static String WEBDAV_WORKDIR  = "webdav";
     public static String getWebdavWorkDir() {
         return WEBDAV_WORKDIR;
     }

    private static String WEBMASTER_EMAIL  = "youremail@yourdomain.com";
    public static String getWebMasterEmail() {
        return WEBMASTER_EMAIL;
    }

    private static String LOGO_URL         = "http://www.mvnForum.com";
    public static String getLogoUrl() {
        return LOGO_URL;
    }

    private static String[] SUPPORTED_LOCALE_NAMES = new String[0];
    private static Locale[] SUPPORTED_LOCALES = new Locale[0];
    public static String[] getSupportedLocaleNames() {
        return SUPPORTED_LOCALE_NAMES;
    }
    public static Locale[] getSupportedLocales() {
        return SUPPORTED_LOCALES;
    }

    private static String DEFAULT_LOCALE_NAME = "en";
    private static Locale DEFAULT_LOCALE      = null;
    public static String getDefaultLocaleName() {
        return DEFAULT_LOCALE_NAME;
    }
    public static Locale getDefaultLocale() {
        return DEFAULT_LOCALE;
    }

    /**
     * Default username of a virtual Guest user. Will be overriden with the data
     * from the database, if it exists (for the Guest user).
     * Admin can give him a name he wants, like "Guest", "Anonymous", "Surfer",
     * or even use a language different than English.
     */
    private static String DEFAULT_GUEST_NAME   = "Guest";
    public static String getDefaultGuestName() {
        return DEFAULT_GUEST_NAME;
    }

    //public final static boolean PRINT_STACK_TRACE = false;

    /**
     * By default, mvnForum disable passwordless authentication
     * If you want to authenticate user from realm or customized methods,
     * then set the variable to false (AT YOUR OWN RISK, authough I have not
     * found any security issues until now)
     */
    private static boolean DISABLE_PASSWORDLESS_AUTH = true;
    public static boolean getDisablePasswordlessAuth() {
        return DISABLE_PASSWORDLESS_AUTH;
    }

    private static boolean REQUIRE_ACTIVATION = false;
    public static boolean getRequireActivation() {
        return REQUIRE_ACTIVATION;
    }

    private static boolean ENABLE_LOGIN_INFO_IN_COOKIE = true;
    public static boolean getEnableLoginInfoInCookie() {
        return ENABLE_LOGIN_INFO_IN_COOKIE;
    }

    private static boolean ENABLE_LOGIN_INFO_IN_SESSION = true;
    public static boolean getEnableLoginInfoInSession() {
        return ENABLE_LOGIN_INFO_IN_SESSION;
    }

    private static boolean ENABLE_LOGIN_INFO_IN_REALM = false;
    public static boolean getEnableLoginInfoInRealm() {
        return ENABLE_LOGIN_INFO_IN_REALM;
    }

    private static boolean ENABLE_LOGIN_INFO_IN_CUSTOMIZATION = false;
    public static boolean getEnableLoginInfoInCustomization() {
        return ENABLE_LOGIN_INFO_IN_CUSTOMIZATION;
    }

    private static boolean ENABLE_LOGIN = true;
    public static boolean getEnableLogin() {
        return ENABLE_LOGIN;
    }

    private static boolean ENABLE_NEW_MEMBER = true;
    public static boolean getEnableNewMember() {
        return ENABLE_NEW_MEMBER;
    }

    private static boolean ENABLE_NEW_POST = true;
    public static boolean getEnableNewPost() {
        return ENABLE_NEW_POST;
    }

    private static boolean ENABLE_AVATAR = true;
    public static boolean getEnableAvatar() {
        return ENABLE_AVATAR;
    }

    private static boolean ENABLE_EMOTICON = true;
    public static boolean getEnableEmoticon() {
        return ENABLE_EMOTICON;
    }

    private static boolean ENABLE_MODERATION = true;
    public static boolean getEnableModeration() {
        return ENABLE_MODERATION;
    }

    private static boolean ENABLE_PASSWORD = true;
    public static boolean getEnablePassword() {
        return ENABLE_PASSWORD;
    }

    private static boolean ENABLE_FORMSEARCH = true;
    public static boolean getEnableFormSearch() {
        return ENABLE_FORMSEARCH;
    }

    private static boolean ENABLE_RSS = true;
    public static boolean getEnableRSS() {
        return ENABLE_RSS;
    }

    private static boolean ENABLE_WATCH = true;
    public static boolean getEnableWatch() {
        return ENABLE_WATCH;
    }

    private static boolean ENABLE_ATTACHMENT = true;
    public static boolean getEnableAttachment() {
        return ENABLE_ATTACHMENT;
    }

    private static int MAX_ATTACHMENT_SIZE = 1024;
    public static int getMaxAttachmentSize() {
        return MAX_ATTACHMENT_SIZE;
    }

    // Default is false, but in KG it should be true
    private static boolean ENABLE_AUTO_FORUM_OWNER = false;
    public static boolean getEnableAutoForumOwner() {
        return ENABLE_AUTO_FORUM_OWNER;
    }

    private static boolean ENABLE_CAPTCHA = false;
    public static boolean getEnableCaptcha() {
        return ENABLE_CAPTCHA;
    }

    private static boolean ENABLE_NEW_INDEX_PAGE = true;
    public static boolean getEnableNewIndexPage() {
        return ENABLE_NEW_INDEX_PAGE;
    }

    /**
     * This is the maximum number of favorite threads that a user can add
     */
    private static int MAX_FAVORITE_THREAD = 128;
    public static int getMaxFavoriteThread() {
        return MAX_FAVORITE_THREAD;
    }

    private static int HOT_TOPIC_THRESHOLD = 10;
    public static int getHotTopicThreshold() {
        return HOT_TOPIC_THRESHOLD;
    }

    private static int MAX_POSTS_PER_HOUR = 20;
    public static int getMaxPostsPerHour() {
        return MAX_POSTS_PER_HOUR;
    }

    private static int MAX_MEMBERS_PER_HOUR = 2;
    public static int getMaxMembersPerHour() {
        return MAX_MEMBERS_PER_HOUR;
    }

    private static int MAX_LOGINS_PER_HOUR = 5;
    public static int getMaxLoginsPerHour() {
        return MAX_LOGINS_PER_HOUR;
    }

    /** Do we allow storing backup files on the server? Currently not used. */
    static boolean ENABLE_BACKUP_ON_SERVER = true;
    public static final String BACKUP_FILE_PREFIX = "mvnForum-";
    public static final String BACKUP_FILE_MainXmlFileNameInZip = "IMPORT.xml";
    public static final String BACKUP_FILE_AvatarsDirNameInZip = "AVATARS/"; //must end with '/'
    public static final String BACKUP_FILE_AttachsDirNameInZip = "ATTACHMENTS/"; //must end with '/'

    /**
     * Maximum size of the import file (in bytes) we will allow to be uploaded
     * to server before processing.
     */
    private static int MAX_IMPORT_SIZE = 4096000;
    /**
     * Maximum size of the import file (in bytes) we will allow to be uploaded
     * to server before processing.
     */
    public static int getMaxImportSize() {
        return MAX_IMPORT_SIZE;
    }

    /**
     * Type of import/export file: mvnForum XML.
     * Import only database info, no attachments, message folders, avatars, ...
     */
    public static final int IMPORTEXPORT_TYPE_MVN_XML  = 0;

    /**
     * Type of import file: mvnForum ZIP.
     * Also import attachments, avatars, message folders
     */
    public static final int IMPORTEXPORT_TYPE_MVN_ZIP  = 1;

    /**
     * Type of import file: Jive XML.
     * Using <code>http://www.jivesoftware.com/jive.dtd</code>, xmlversion="1.0".
     */
    public static final int IMPORTEXPORT_TYPE_JIVE_XML = 2;

    /**
     * Output all messages, including errors, important messages and
     * informational/status messages. This constant is used for specifing
     * the level of output in various processess throughout the application.
     */
    public static final int MESSAGE_LEVEL_ALL_MESSAGES       = 0;

    /**
     * Output only error messages and important messages (no
     * informational/status messages). This constant is used for specifing
     * the level of output in various processess throughout the application.
     */
    public static final int MESSAGE_LEVEL_IMPORTANT_MESSAGES = 1;

    /**
     * Output only error messages (no important messages, no
     * informational/status messages). This constant is used for specifing
     * the level of output in various processess throughout the application.
     */
    public static final int MESSAGE_LEVEL_ONLY_ERRORS        = 2;

    public final static int SESSION_DURATION    = 30 * DateUtil.MINUTE;// SHOULD NOT less than 15 minutes

    //public static final boolean DEFAULT_MESSAGE_ENABLE  = true;
    //public static final boolean DEFAULT_MEMBER_ENABLE   = true;

    /**
     * Configurable number of days that a user can edit a post
     */
    private static int MAX_EDIT_DAYS   = 7;
    public static int getMaxEditDays() {
        return MAX_EDIT_DAYS;
    }

    /**
     * Configurable number of days that a user can attach file to a post
     */
    private static int MAX_ATTACH_DAYS = 1;
    public static int getMaxAttachDays() {
        return MAX_ATTACH_DAYS;
    }

    /**
     * Configurable number of days that a user can delete a post
     */
    private static int MAX_DELETE_DAYS = 1;
    public static int getMaxDeleteDays() {
        return MAX_DELETE_DAYS;
    }

    /**
     * Default number of rows (of Guest user) shown per page
     */
    private static int ROWS_PER_PAGE = 10;
    public static int getRowsPerPage() {
        return ROWS_PER_PAGE;
    }

    /**
     * This is the number of rows returned when list threads for RSS
     */
    private static int ROWS_PER_RSS = 15;//RSS 0.91
    public static int getRowsPerRSS() {
        return ROWS_PER_RSS;
    }

    /**
     * This is the default value of watch option
     * @see com.mvnforum.db.WatchBean for the constant values
     */
    private static int DEFAULT_WATCH_OPTION = 0;
    public static int getDefaultWatchOption() {
        return DEFAULT_WATCH_OPTION;
    }

    private static int DEFAULT_MODERATION_OPTION = 0;
    public static int getDefaultModerationOption() {
        return DEFAULT_MODERATION_OPTION;
    }

    /**
     * This is the number of reply rows returned when addpost (reply to a topic)
     * /forum/addpost
     */
    public static final int ROWS_IN_LAST_REPLIES = 5;

    private static boolean parseBooleanValue(String propertyValue, boolean defaultValue) {
        String result = "true";
        try {
            result = propertyValue.trim();
            if ((result.equalsIgnoreCase("false")) || (result.equalsIgnoreCase("no"))) {
                return false;
            } else if ((result.equalsIgnoreCase("true")) || (result.equalsIgnoreCase("yes"))) {
                return true;
            } else {
                log.warn("Invalid boolean value in properties file. Should be \"true\", \"false\", \"yes\" or \"no\".");
                return defaultValue;
            }
        } catch (Exception e) {
            log.warn(e.getMessage());
            return defaultValue;
        }
    }

    private static int parseIntValue(String propertyValue, int defaultValue) {
        try {
            return Integer.parseInt(propertyValue.trim());
        } catch (Exception e) {
            log.warn(e.getMessage());
            return defaultValue;
        }
    }

    private static int parseIntSizeValue(String propertyValue, int defaultValue) {
        try {
            String temp = propertyValue.trim();
            if (temp.endsWith("B")) temp=temp.substring(0, temp.length()-1);
            switch (temp.charAt(temp.length()-1)) {
                case 'K': case 'k':
                    //examples (ending 'B' was cut before): "1K", "1KB", "1k", "1kB", "1 K", "1 KB", "1 k", "1 kB"
                    return 1024*Integer.parseInt( temp.substring(0, temp.length()-1).trim() );
                case 'M': case 'm':
                    //examples (ending 'B' was cut before): "1M", "1MB", "1m", "1mB", "1 M", "1 MB", "1 m", "1 mB"
                    return 1024*1024*Integer.parseInt( temp.substring(0, temp.length()-1).trim() );
                default:
                    //examples (ending 'B' was cut before): "1", "1B", "1 B"
                    return Integer.parseInt(temp.trim());
            }
        } catch (Exception e) {
            log.warn(e.getMessage());
            return defaultValue;
        }
    }

    static {
        try {
            String strPathName = FileUtil.getServletClassesPath();
            String configFilename = strPathName + OPTION_FILE_NAME;
            DOM4JConfiguration conf = new DOM4JConfiguration(new File(configFilename));

            MVNFORUM_HOME       = conf.getString("mvnforumconfig.mvnforum_home", "");
            WEBDAV_WORKDIR       = conf.getString("mvnforumconfig.webdav_workdir", "");
            setMVNForumHome(MVNFORUM_HOME, WEBDAV_WORKDIR);


            WEBMASTER_EMAIL     = conf.getString("mvnforumconfig.webmaster_email", "");

            LOGO_URL            = conf.getString("mvnforumconfig.logo_url", LOGO_URL);

            String supportedLocales = conf.getString("mvnforumconfig.supported_locales", "");
            SUPPORTED_LOCALE_NAMES = StringUtil.getStringArray(supportedLocales, ";");

            SUPPORTED_LOCALES = new Locale[SUPPORTED_LOCALE_NAMES.length];
            for (int i = 0; i < SUPPORTED_LOCALE_NAMES.length; i++) {
                String localeName = SUPPORTED_LOCALE_NAMES[i];
                SUPPORTED_LOCALES[i] = MyUtil.getLocale(localeName);
            }

            try {
                DEFAULT_LOCALE_NAME = conf.getString("mvnforumconfig.default_locale_name", "");
            } catch (Exception ex) {
                log.warn(ex.getMessage());
            }
            DEFAULT_LOCALE = MyUtil.getLocale(DEFAULT_LOCALE_NAME);

            try {
                DEFAULT_GUEST_NAME = conf.getString("mvnforumconfig.default_guest_name", DEFAULT_GUEST_NAME);
            } catch (Exception ex) {
                log.warn(ex.getMessage());
            }

            DISABLE_PASSWORDLESS_AUTH = conf.getBoolean("mvnforumconfig.disable_passwordless_auth", true);
            REQUIRE_ACTIVATION = conf.getBoolean("mvnforumconfig.require_activation", false);
            ENABLE_LOGIN_INFO_IN_COOKIE = conf.getBoolean("mvnforumconfig.enable_login_info_in_cookie", true);
            ENABLE_LOGIN_INFO_IN_SESSION = conf.getBoolean("mvnforumconfig.enable_login_info_in_session", true);
            ENABLE_LOGIN_INFO_IN_REALM = conf.getBoolean("mvnforumconfig.enable_login_info_in_realm", false);
            ENABLE_LOGIN_INFO_IN_CUSTOMIZATION = conf.getBoolean("mvnforumconfig.enable_login_info_in_customization", false);

            ENABLE_LOGIN = conf.getBoolean("mvnforumconfig.enable_login", true);
            ENABLE_NEW_MEMBER = conf.getBoolean("mvnforumconfig.enable_new_member", true);
            ENABLE_NEW_POST = conf.getBoolean("mvnforumconfig.enable_new_post", true);
            ENABLE_AVATAR = conf.getBoolean("mvnforumconfig.enable_avatar", true);
            ENABLE_EMOTICON = conf.getBoolean("mvnforumconfig.enable_emoticon", true);
            ENABLE_MODERATION = conf.getBoolean("mvnforumconfig.enable_moderation", true);
            ENABLE_PASSWORD = conf.getBoolean("mvnforumconfig.enable_password", true);
            ENABLE_FORMSEARCH = conf.getBoolean("mvnforumconfig.enable_formsearch", true);
            ENABLE_RSS = conf.getBoolean("mvnforumconfig.enable_rss", true);
            ENABLE_WATCH = conf.getBoolean("mvnforumconfig.enable_watch", true);
            ENABLE_ATTACHMENT = conf.getBoolean("mvnforumconfig.enable_attachment", true);
            ENABLE_CAPTCHA = conf.getBoolean("mvnforumconfig.enable_captcha", false);
            ENABLE_NEW_INDEX_PAGE = conf.getBoolean("mvnforumconfig.enable_new_index_page", true);

            MAX_ATTACHMENT_SIZE = parseIntSizeValue(conf.getString("mvnforumconfig.max_attachment_size"), 1024);
            if (MAX_ATTACHMENT_SIZE < 0) MAX_ATTACHMENT_SIZE = 0;

            MAX_FAVORITE_THREAD = conf.getInt("mvnforumconfig.max_favorite_thread", 128);
            if (MAX_FAVORITE_THREAD < 0) MAX_FAVORITE_THREAD = 0;

            MAX_EDIT_DAYS = conf.getInt("mvnforumconfig.max_edit_days", 7);
            if (MAX_EDIT_DAYS < 0) MAX_EDIT_DAYS = 0;

            MAX_ATTACH_DAYS = conf.getInt("mvnforumconfig.max_attach_days", 1);
            if (MAX_ATTACH_DAYS < 0) MAX_ATTACH_DAYS = 0;

            MAX_DELETE_DAYS = conf.getInt("mvnforumconfig.max_delete_days", 1);
            if (MAX_DELETE_DAYS < 0) MAX_DELETE_DAYS = 0;

            ROWS_PER_PAGE = conf.getInt("mvnforumconfig.rows_per_page", 10);
            if (ROWS_PER_PAGE < 5) ROWS_PER_PAGE = 5;

            ROWS_PER_RSS = conf.getInt("mvnforumconfig.rows_per_rss", 15);
            if (ROWS_PER_RSS < 5) ROWS_PER_RSS = 5;

            HOT_TOPIC_THRESHOLD = conf.getInt("mvnforumconfig.hot_topic_threshold", 10);
            if (HOT_TOPIC_THRESHOLD < 5) HOT_TOPIC_THRESHOLD = 5;

            MAX_POSTS_PER_HOUR = conf.getInt("mvnforumconfig.max_posts_per_hour", MAX_POSTS_PER_HOUR);
            if (MAX_POSTS_PER_HOUR < 0) MAX_POSTS_PER_HOUR = 0;

            MAX_MEMBERS_PER_HOUR = conf.getInt("mvnforumconfig.max_members_per_hour", MAX_MEMBERS_PER_HOUR);
            if (MAX_MEMBERS_PER_HOUR < 0) MAX_MEMBERS_PER_HOUR = 0;

            MAX_LOGINS_PER_HOUR = conf.getInt("mvnforumconfig.max_logins_per_hour", MAX_LOGINS_PER_HOUR);
            if (MAX_LOGINS_PER_HOUR < 0) MAX_LOGINS_PER_HOUR = 0;

            ENABLE_BACKUP_ON_SERVER = conf.getBoolean("mvnforumconfig.enable_backup_on_server", true);
            MAX_IMPORT_SIZE = parseIntSizeValue(conf.getString("mvnforumconfig.max_import_size", "4096000"), 4096000 );

            DEFAULT_WATCH_OPTION = conf.getInt("mvnforumconfig.default_watch_option", 0);
            if (DEFAULT_WATCH_OPTION < 0 || DEFAULT_WATCH_OPTION > 4) DEFAULT_WATCH_OPTION = 0;

            DEFAULT_MODERATION_OPTION = conf.getInt("mvnforumconfig.default_moderation_option", 0);
            if (DEFAULT_MODERATION_OPTION < 0 || DEFAULT_MODERATION_OPTION > 4) DEFAULT_MODERATION_OPTION = 0;

            // now check if Guest user is in database or not
            try {
                DAOFactory.getMemberDAO().getMember_forPublic(MVNForumConstant.MEMBER_ID_OF_GUEST);
                m_guestUserInDatabase = true;
            } catch (ObjectNotFoundException ex) {
                // dont have Guest user in database, just ignore
            } catch (Exception ex) {
                log.info("Error occured when get Guest user.", ex);
            }

            FloodControl.setOption(MVNForumGlobal.FLOOD_ID_NEW_MEMBER, MAX_MEMBERS_PER_HOUR);
            FloodControl.setOption(MVNForumGlobal.FLOOD_ID_NEW_POST, MAX_POSTS_PER_HOUR);
            FloodControl.setOption(MVNForumGlobal.FLOOD_ID_LOGIN, MAX_LOGINS_PER_HOUR);

            // Load FreeMarker configuration
            freeMarkerConfiguration = Configuration.getDefaultConfiguration();
            FileTemplateLoader templateLoader = new FileTemplateLoader(new File(MVNForumConfig.getTemplateDir()));
            freeMarkerConfiguration.setTemplateLoader(templateLoader);
        } catch (Exception e) {
            String message = "com.mvnforum.MVNForumConfig: Can't read the configuration file: '" + OPTION_FILE_NAME + "'. Make sure the file is in your CLASSPATH";
            log.error(message, e);
            m_shouldRun = false;
            m_reason = message;
        }
    }
}
