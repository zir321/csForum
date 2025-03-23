package com.mvnforum.auth;

import com.mvnforum.MVNForumConfig;
import com.mvnforum.MVNForumConstant;
import com.mvnforum.db.DAOFactory;
import net.myvietnam.mvncore.exception.*;
import net.myvietnam.mvncore.security.Encoder;
import net.myvietnam.mvncore.util.DateUtil;
import net.myvietnam.mvncore.util.ParamUtil;
import net.myvietnam.mvncore.util.StringUtil;
import org.apache.commons.digester.Digester;
import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;

import javax.naming.Context;
import javax.naming.NamingEnumeration;
import javax.naming.directory.*;
import javax.servlet.http.HttpServletRequest;
import java.sql.Date;
import java.sql.Timestamp;
import java.util.Hashtable;


/**
 * <p>Titre : </p>
 * <p>Description : </p>
 * <p>Copyright : Copyright (c) 2003</p>
 * <p>Soci : </p>
 * @author avelin@univ-valenciennes.fr
 * @version 1.0
 */

public class AuthLdap  implements Authenticator {

    private static Log mLogger = LogFactory.getLog(AuthLdap.class);
    private static  LdapConfig  LdapConf = null ;
    private final static String USER_LDAP_IN_DB = "org.mvnforum.userindb";

    public AuthLdap() {

    }


    public boolean authenticate(HttpServletRequest request)
    {
        createLdapConf( request );

        java.util.HashMap LdapValues;

        mLogger.info("auth demandee dans AuthLdap");
        String memberName= null;
        String memberPassword= null;
        try {
          memberName      = ParamUtil.getParameter(request, "MemberName", false);
          memberPassword = ParamUtil.getParameter(request, "MemberMatkhau", false);
      }
      catch (Exception ex) {
          mLogger.error("error reading memberName and pass", ex);
       }

       LdapValues = LdapAuthenticate( LdapConf, memberName, memberPassword);

        if ( LdapValues == null)
            return false;

        if ( isUserInDB(memberName ) )
            return true;

        try {
            createInDB( request, memberName, memberPassword, LdapValues );
        }
        catch (Exception ex) {
            mLogger.info("error createinDB ",ex);
        }



        return true;
    }

    private java.util.HashMap LdapAuthenticate(LdapConfig Ldap, String login, String pass)
    {
        String attribs[] = new String[ LdapConf.NB_ATTRIBUTES ];
        java.util.HashMap values = new java.util.HashMap(3);

        if ( login == null)
            return null;

        Hashtable env = new Hashtable(5);
        DirContext ctx = null;

        env.put(Context.INITIAL_CONTEXT_FACTORY,"com.sun.jndi.ldap.LdapCtxFactory");
        env.put(Context.PROVIDER_URL, Ldap.url);
        env.put("com.sun.jndi.ldap.connect.pool", "true");
        env.put(Context.SECURITY_AUTHENTICATION,"simple");


       if (LdapConf.user!=null)
       {
           env.put(Context.SECURITY_PRINCIPAL,LdapConf.user);

           if (LdapConf.password!=null)
               env.put(Context.SECURITY_CREDENTIALS, LdapConf.password);
        }

        try {
            ctx = new InitialDirContext(env);
        }
        catch (Exception e)
        {
            mLogger.error("Error LDAP AUTH 1 connect : "+Ldap.url, e);
            return null;

        }
        SearchControls ctls = new SearchControls();
        ctls. setReturningObjFlag (true);
        ctls.setSearchScope(SearchControls.SUBTREE_SCOPE);

        NamingEnumeration answer = null;

        String recherche = null;
        try {
            recherche = Ldap.searchFilter;
            mLogger.debug(" Recherche LDAP  : "+recherche);
            String [] vals = new String [] { login } ;


            Hashtable AttrNom = new Hashtable();
            // todo : cleaner code ...
            attribs[0] = LdapConf.mailAttribute;
            attribs[1] = LdapConf.fullNameAttribute;
            attribs[2] = LdapConf.firstNameAttribute;
            attribs[3] = LdapConf.lastNameAttribute;

            ctls.setReturningAttributes( attribs );

            answer = ctx.search(LdapConf.base,
                       Ldap.searchFilter,
                       vals,
                       ctls );

            // no record found in ldap
            if (! answer.hasMore() )
                return null;

            SearchResult sr = (SearchResult)answer.next();
            // now get the DN
            String DN = sr.getName()+ "," + LdapConf.base;
            mLogger.debug("LDAP  Dn = *"+DN+"***" );

            // get all attribute values
            NamingEnumeration ae = sr.getAttributes().getAll();
               while ( ae.hasMore() )
               {
                   Attribute attr = (Attribute)ae.next();

                   mLogger.debug("reading attribute: " + attr.getID());
                   // value of the attribute.
                   // in case of a multivalued attribute, all values
                   // are concatenated to this string
                   String AttrValues="";
                   if (attr.size() ==1)
                       AttrValues =  (String) attr.get();
                   else
                   {
                       NamingEnumeration e = attr.getAll();
                       while ( e.hasMore() )
                       {
                           String val =  (String) e.next();
                           if ( val != null ) // useful ?
                               AttrValues += (val+",");
                       }
                       // dealing with the last ,
                       AttrValues = AttrValues.substring(0,AttrValues.length()-1);
                   }


                   mLogger.debug("attribute value : " + AttrValues);

                   values.put(attr.getID(), AttrValues);

               } // while ae.hasMore

                ae.close();
                mLogger.info("trying ldap conn with "+DN+" and "+pass);
            if ( ctx != null ) ctx.close();

            // try an authenticated connection to ldap
            env.put(Context.INITIAL_CONTEXT_FACTORY,"com.sun.jndi.ldap.LdapCtxFactory");
            env.put(Context.PROVIDER_URL, Ldap.url);
            env.put(Context.SECURITY_AUTHENTICATION,"simple");
            env.put("com.sun.jndi.ldap.connect.pool", "true");
            env.put( Context.SECURITY_PRINCIPAL, DN);   // le dn
            env.put( Context.SECURITY_CREDENTIALS, pass);  // le mdp

            try {
                ctx = new InitialDirContext(env);
                if (ctx != null) ctx.close();
            }
            catch( javax.naming.AuthenticationException econn)
            {
                mLogger.info("LDAP  auth error conn non allowed with "+DN+"/"+pass, econn);
                return null;
            }
        }
        catch( Exception e)
        {
            mLogger.error( "Auth LDAP pb search "+login+" "+recherche, e);
            return null;
        }

        return values;
    }

    private void init(javax.servlet.ServletContext  SCtxt) {

        String LdapFileName  = "";

        mLogger.info("LdapAuthenticator instancied .......");

        try {
            LdapFileName = SCtxt.getResource("/WEB-INF/ldap.xml").toString() ;
            mLogger.info("LdapAuthenticator reading ldap configuration from "+ LdapFileName);
        }
        catch (Exception ex) {
            mLogger.info("LdapAuthenticator error on ServletContext.getResource ");
        }

        try
        {
            Digester dig = new Digester();
// mLogger.debug("instanciation de "+this.getClass().getName()+"$LdapConfig");

            dig.addObjectCreate("ldap", this.getClass().getName()+"$LdapConfig");

            dig.addBeanPropertySetter("ldap/sync", "sync");
            dig.addBeanPropertySetter("ldap/url", "url");
            dig.addBeanPropertySetter("ldap/searchfilter", "searchFilter");
            dig.addBeanPropertySetter("ldap/base", "base");
            dig.addBeanPropertySetter("ldap/user", "user");
            dig.addBeanPropertySetter("ldap/password", "password");
            dig.addBeanPropertySetter("ldap/mail", "mailAttribute");
            dig.addBeanPropertySetter("ldap/fullname", "fullNameAttribute");
            dig.addBeanPropertySetter("ldap/firstname", "firstNameAttribute");
            dig.addBeanPropertySetter("ldap/lastname", "lastNameAttribute");

            LdapConf = (LdapConfig) dig.parse(  SCtxt.getResourceAsStream( "/WEB-INF/ldap.xml" ) );
        }
        catch(Exception e)
        {
            mLogger.error(" Digester : problem processing file  :"+LdapFileName, e);

        }
        mLogger.info("***** LdapAuthenticator init. ldap params :");
        mLogger.info("    sync "+LdapConf.Ldap2Db_Sync);
        mLogger.info("     url "+LdapConf.url);
        mLogger.info("    base "+LdapConf.base);
        mLogger.info("  search "+LdapConf.searchFilter);
        mLogger.info("    user "+LdapConf.user);
        mLogger.info("password "+LdapConf.password);
        mLogger.info("    mail "+LdapConf.mailAttribute);
        mLogger.info("fullname "+LdapConf.fullNameAttribute);
        mLogger.info("***** end of LdapAuthenticator init");
    }

    private void createLdapConf(HttpServletRequest request)
    {
        if ( this.LdapConf == null)
       {
           javax.servlet.http.HttpSession s = request.getSession( false );
           if ( s != null)
               this.init( s.getServletContext() );
       }
    }

    public String getRemoteUser(HttpServletRequest request) {
       return null ;
    }

    private boolean isLdapAuth(String username, String pass)
    {

        return false;
    }

    private boolean isUserInDB(String username)
    {
        int result = -1;
        try
        {
         result = DAOFactory.getMemberDAO().getMemberIDFromMemberName(username);;
        }
        catch(Exception e)
        {
            mLogger.info("isUserInDB Exception :",e);
            return false;
        }
        mLogger.info("isUserInDB :"+result);

        // still exist
        if (result >0 ) return true;

        return false;
    }
    private boolean createInDB(HttpServletRequest request, String username,String pass, java.util.HashMap values)
            throws BadInputException, ObjectNotFoundException, CreateException, DatabaseException, DuplicateKeyException,
            ForeignKeyNotFoundException, AuthenticationException, AssertionException
    {
        Timestamp now = DateUtil.getCurrentGMTTimestamp();

               String memberName           = username;
               /** @todo move to a name filter */
               if ( memberName.equalsIgnoreCase(MVNForumConfig.getDefaultGuestName()) ||
                    memberName.equalsIgnoreCase("Moderator") ) {
                   mLogger.error("Cannot register member with a reserved name : " + memberName);
                   return false;
               }
               StringUtil.checkGoodName(memberName);

               String memberPassword       = Encoder.getMD5_Base64( pass );

               String memberEmail          = (String) values.get( LdapConf.mailAttribute) ;

               String memberFirstEmail     = memberEmail;

               int memberEmailVisible      = ParamUtil.getParameterBoolean(request, "MemberEmailVisible")? 1 : 0;
               int memberNameVisible       = 1; //ParamUtil.getParameterBoolean(request, "MemberNameVisible") ? 1 : 0;
               String memberFirstIP        = request.getRemoteAddr();
               String memberLastIP         = memberFirstIP;
               Timestamp memberCreationDate= now;
               Timestamp memberModifiedDate= now;
               Timestamp memberLastLogon   = now;// xem lai
               int memberOption            = 0;//xem lai
               int memberStatus            = 0;// xem lai, ex: co can active khong?
               String memberActivateCode   = "";// not activated
               int memberMessageOption     = 0;// xem lai
               int memberPostsPerPage      = 10;//xem lai
               String memberTitle          = "";
               int memberTimeZone          = ParamUtil.getParameterTimeZone(request, "MemberTimeZone");
               String memberSkin           = "";
               String memberLanguage       = ParamUtil.getParameterSafe(request, "MemberLanguage", false);
               String memberFirstname      = (String) values.get( LdapConf.firstNameAttribute);
               String memberLastname       = (String) values.get( LdapConf.lastNameAttribute);
               int memberGender            = ParamUtil.getParameterBoolean(request, "MemberGender") ? 1 : 0;

               //Date memberBirthday         = ParamUtil.getParameterDate(request, "MemberBirthday");
               Date memberBirthday         = new Date( 0);//  ParamUtil.getParameterDate(request, "day", "month", "year");

               String memberAddress        = ParamUtil.getParameterSafe(request, "MemberAddress", false);
               String memberCity           = ParamUtil.getParameterSafe(request, "MemberCity", false);
               String memberState          = ParamUtil.getParameterSafe(request, "MemberState", false);
               String memberCountry        = ParamUtil.getParameterSafe(request, "MemberCountry", false);
               String memberPhone          = ParamUtil.getParameterSafe(request, "MemberPhone", false);
               String memberMobile         = ParamUtil.getParameterSafe(request, "MemberMobile", false);
               String memberFax            = ParamUtil.getParameterSafe(request, "MemberFax", false);
               String memberCareer         = ParamUtil.getParameterSafe(request, "MemberCareer", false);
               String memberHomepage       = ParamUtil.getParameterSafe(request, "MemberHomepage", false);
               String memberYahoo          = ParamUtil.getParameterSafe(request, "MemberYahoo", false);
               String memberAol            = ParamUtil.getParameterSafe(request, "MemberAol", false);
               String memberIcq            = ParamUtil.getParameterSafe(request, "MemberIcq", false);
               String memberMsn            = ParamUtil.getParameterSafe(request, "MemberMsn", false);
               String memberCoolLink1      = ParamUtil.getParameterSafe(request, "MemberCoolLink1", false);
               String memberCoolLink2      = ParamUtil.getParameterSafe(request, "MemberCoolLink2", false);

               // class com.mvnforum.user.MemberWebHelper
               // modified to public
               DAOFactory.getMemberDAO().create(memberName, memberPassword, memberFirstEmail,
                                   memberEmail, memberEmailVisible, memberNameVisible,
                                   memberFirstIP, memberLastIP, 0/*memberViewCount*/,
                                   0/*memberPostCount*/, now/*memberCreationDate*/, now/*memberModifiedDate*/,
                                   now/*memberLastLogon*/, memberOption, memberStatus,
                                   memberActivateCode, ""/*memberTempPassword*/, 0/*memberMessageCount*/,
                                   memberMessageOption, memberPostsPerPage, 0/*memberWarnCount*/,
                                   0/*memberVoteCount*/, 0/*memberVoteTotalStars*/, 0/*memberRewardPoints*/,
                                   ""/*memberTitle*/, 0/*memberTimeZone*/, ""/*memberSignature*/,
                                   ""/*memberAvatar*/, ""/*memberSkin*/, ""/*memberLanguage*/,
                                   (String) values.get( LdapConf.firstNameAttribute)/*memberFirstname*/,
                                   (String) values.get( LdapConf.lastNameAttribute)/*memberLastname*/,
                                   1/*memberGender*/,
                                   memberBirthday, ""/*memberAddress*/, ""/*memberCity*/,
                                   ""/*memberState*/, ""/*memberCountry*/, ""/*memberPhone*/,
                                   ""/*memberMobile*/, ""/*memberFax*/, ""/*memberCareer*/,
                                   ""/*memberHomepage*/, ""/*memberYahoo*/, ""/*memberAol*/,
                                   ""/*memberIcq*/, ""/*memberMsn*/, ""/*memberCoolLink1*/,
                                   ""/*memberCoolLink2*/);




               // Now, create 2 default folders for each member
               int memberID = DAOFactory.getMemberDAO().getMemberIDFromMemberName(memberName);
               DAOFactory.getMessageFolderDAO().create(MVNForumConstant.MESSAGE_FOLDER_INBOX, memberID, 0, now, now);
               DAOFactory.getMessageFolderDAO().create(MVNForumConstant.MESSAGE_FOLDER_SENT, memberID, 0, now, now);



        return true;
    }

    public static class LdapConfig
    {
        private static final int NB_ATTRIBUTES  = 4;
        private String url="";
        private String base="";

        // in case Ldap access need authentification
        private String user=null;
        private String password=null;

        // in general case uid={0}
        private String searchFilter="uid={0}";

        private String mailAttribute="mail";
        private String fullNameAttribute="cn";
        private String firstNameAttribute="givenName";
        private String lastNameAttribute="sn";

        private boolean Ldap2Db_Sync = false;

        public LdapConfig()
        {

        }
        public void setUrl(String c)
        {
            this.url = c;
        }
        public void setBase(String c)
        {
            this.base = c;
        }
        public void setUser(String c)
        {
            this.user = c;
        }
        public void setPassword(String c)
        {
            this.password = c;
        }
        public void setSearchFilter(String c)
        {
            mLogger.debug("search filter = "+c);
            this.searchFilter = c;
        }
        public void setMailAttribute(String c)
        {
            this.mailAttribute = c;
        }
        public void setFullNameAttribute(String c)
        {
            this.fullNameAttribute = c;
        }
        public void setFirstNameAttribute(String c)
        {
            this.firstNameAttribute = c;
        }
        public void setLastNameAttribute(String c)
        {
                    this.lastNameAttribute = c;
        }
        public void setSync(String c)
        {
            if ( ("1".equals(c)) || ("true".equals(c)))
            {
                Ldap2Db_Sync = true;
            }
        }
    }


}