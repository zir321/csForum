/*
 * $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/src/com/mvnforum/db/jdbc/ThreadDAOImplJDBC.java,v 1.5 2004/11/09 11:21:04 Ziska Exp $
 * $Author: Ziska $
 * $Revision: 1.5 $
 * $Date: 2004/11/09 11:21:04 $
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
package com.mvnforum.db.jdbc;

import com.mvnforum.auth.MVNForumPermission;
import com.mvnforum.db.*;
import net.myvietnam.mvncore.db.DBUtils;
import net.myvietnam.mvncore.exception.*;
import net.myvietnam.mvncore.util.DateUtil;
import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;

import java.io.StringReader;
import java.sql.*;
import java.util.*;

public class ThreadDAOImplJDBC implements ThreadDAO {

    private static Log log = LogFactory.getLog(ThreadDAOImplJDBC.class);

    // this variable will support caching if cache for this class is needed
    private static boolean m_dirty = true;

    // Prevent instantiation from classes other than derived classes
    public ThreadDAOImplJDBC() {
    }

    protected static boolean isDirty() {
        return m_dirty;
    }

    protected static void setDirty(boolean dirty) {
        m_dirty = dirty;
    }

    public void findByPrimaryKey(int threadID)
            throws ObjectNotFoundException, DatabaseException {

        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;
        StringBuffer sql = new StringBuffer(512);
        sql.append("SELECT ThreadID");
        sql.append(" FROM " + TABLE_NAME);
        sql.append(" WHERE ThreadID = ?");
        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString());
            statement.setInt(1, threadID);
            resultSet = statement.executeQuery();
            if (!resultSet.next()) {
                throw new ObjectNotFoundException("Cannot find the primary key (" + threadID + ") in table 'Thread'.");
            }
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.findByPrimaryKey.");
        } finally {
            DBUtils.closeResultSet(resultSet);
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }
    }

    /*
     * Included columns: ForumID, MemberName, LastPostMemberName, ThreadTopic, ThreadBody,
     *                   ThreadVoteCount, ThreadVoteTotalStars, ThreadCreationDate, ThreadLastPostDate, ThreadType,
     *                   ThreadOption, ThreadStatus, ThreadHasPoll, ThreadViewCount, ThreadReplyCount,
     *                   ThreadIcon, ThreadDuration, ReferenceThreadID
     * Excluded columns: ThreadID
     */
    private void create(int forumID, String memberName, String lastPostMemberName,
                        String threadTopic, String threadBody, int threadVoteCount,
                        int threadVoteTotalStars, Timestamp threadCreationDate, Timestamp threadLastPostDate,
                        int threadType, int threadOption, int threadStatus,
                        int threadHasPoll, int threadViewCount, int threadReplyCount,
                        String threadIcon, int threadDuration, int referenceThreadID)
            throws CreateException, DatabaseException, ForeignKeyNotFoundException {

        ThreadBean.validateThreadStatus(threadStatus);

        try {
            // @todo: modify the parameter list as needed
            // You may have to regenerate this method if the needed columns dont have attribute 'include'
            DAOFactory.getForumDAO().findByPrimaryKey(forumID);
        } catch (ObjectNotFoundException e) {
            throw new ForeignKeyNotFoundException("Foreign key refers to table 'Forum' does not exist. Cannot create new Thread.");
        }

        /* Here we allow memberName to be empty or null, which means
           unknown user or guest created the thread. */
        if ((memberName != null) && (memberName.length() > 0)) {
            try {
                // @todo: modify the parameter list as needed
                // You may have to regenerate this method if the needed columns dont have attribute 'include'
                DAOFactory.getMemberDAO().findByAlternateKey_MemberName(memberName);
            } catch (ObjectNotFoundException e) {
                throw new ForeignKeyNotFoundException("Foreign key refers to table 'Member' does not exist. Cannot create new Post.");
            }
        } else
            memberName = ""; /* This is needed, otherwise we will get 'null' in the
                                 sql query, instead of '' */

        Connection connection = null;
        PreparedStatement statement = null;
        StringBuffer sql = new StringBuffer(512);
        sql.append("INSERT INTO " + TABLE_NAME + " (ForumID, MemberName, LastPostMemberName, ThreadTopic, ThreadBody, ThreadVoteCount, ThreadVoteTotalStars, ThreadCreationDate, ThreadLastPostDate, ThreadType, ThreadOption, ThreadStatus, ThreadHasPoll, ThreadViewCount, ThreadReplyCount, ThreadIcon, ThreadDuration, ReferenceThreadID)");
        sql.append(" VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)");
        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString());

            statement.setInt(1, forumID);
            statement.setString(2, memberName);
            statement.setString(3, lastPostMemberName);
            statement.setString(4, threadTopic);
            if (DBUtils.getDatabaseType() == DBUtils.DATABASE_ORACLE) {
                statement.setCharacterStream(5, new StringReader(threadBody), threadBody.length());
            } else {
                statement.setString(5, threadBody);
            }
            statement.setInt(6, threadVoteCount);
            statement.setInt(7, threadVoteTotalStars);
            statement.setTimestamp(8, threadCreationDate);
            statement.setTimestamp(9, threadLastPostDate);
            statement.setInt(10, threadType);
            statement.setInt(11, threadOption);
            statement.setInt(12, threadStatus);
            statement.setInt(13, threadHasPoll);
            statement.setInt(14, threadViewCount);
            statement.setInt(15, threadReplyCount);
            statement.setString(16, threadIcon);
            statement.setInt(17, threadDuration);
            statement.setInt(18, referenceThreadID);

            if (statement.executeUpdate() != 1) {
                throw new CreateException("Error adding a row into table 'Thread'.");
            }
            m_dirty = true;
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.create.");
        } finally {
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }
    }

    public int createThread(int forumID, String memberName, String lastPostMemberName,
                            String threadTopic, String threadBody, int threadVoteCount,
                            int threadVoteTotalStars, Timestamp threadCreationDate, Timestamp threadLastPostDate,
                            int threadType, int threadOption, int threadStatus,
                            int threadHasPoll, int threadViewCount, int threadReplyCount,
                            String threadIcon, int threadDuration, int referenceThreadID)
            throws ObjectNotFoundException, CreateException, DatabaseException, ForeignKeyNotFoundException {

        create(forumID, memberName, lastPostMemberName, threadTopic, threadBody, threadVoteCount, threadVoteTotalStars, threadCreationDate, threadLastPostDate, threadType, threadOption, threadStatus, threadHasPoll, threadViewCount, threadReplyCount, threadIcon, threadDuration, referenceThreadID);
        int threadID = 0;
        try {
            threadID = findThreadID(forumID, memberName, threadCreationDate);
        } catch (ObjectNotFoundException ex) {
            // Hack the Oracle 9i problem
            Timestamp roundTimestamp = new Timestamp((threadCreationDate.getTime() / 1000) * 1000);
            threadID = findThreadID(forumID, memberName, roundTimestamp);
        }
        return threadID;
    }

    public void delete(int threadID)
            throws DatabaseException, ObjectNotFoundException {

        Connection connection = null;
        PreparedStatement statement = null;
        StringBuffer sql = new StringBuffer(512);
        sql.append("DELETE FROM " + TABLE_NAME);
        sql.append(" WHERE ThreadID = ?");

        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString());
            statement.setInt(1, threadID);
            if (statement.executeUpdate() != 1) {
                throw new ObjectNotFoundException("Cannot delete a row in table Thread where primary key = (" + threadID + ").");
            }
            m_dirty = true;
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.delete.");
        } finally {
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }
    }

    public void delete_inForum(int forumID)
            throws DatabaseException {

        Connection connection = null;
        PreparedStatement statement = null;
        StringBuffer sql = new StringBuffer(512);
        sql.append("DELETE FROM " + TABLE_NAME);
        sql.append(" WHERE ForumID = ?");

        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString());
            statement.setInt(1, forumID);

            statement.executeUpdate();
            m_dirty = true;
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.delete_inForum.");
        } finally {
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }
    }

  public void deleteVotes_inForum(int forumID)
          throws DatabaseException {

      Connection connection = null;
      PreparedStatement statement = null;
      StringBuffer sql = new StringBuffer(512);
      sql.append("UPDATE " + TABLE_NAME + " SET ThreadVoteCount = 0, ThreadVoteTotalStars = 0");
      sql.append(" WHERE ForumID = ?");

      try {
          connection = DBUtils.getConnection();
          statement = connection.prepareStatement(sql.toString());
          statement.setInt(1, forumID);

          statement.executeUpdate();
          m_dirty = true;
      } catch (SQLException sqle) {
          log.error("Sql Execution Error!", sqle);
          throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.deleteVotes_inForum.");
      } finally {
          DBUtils.closeStatement(statement);
          DBUtils.closeConnection(connection);
      }
  }
    /*
     * Included columns: ThreadTopic, ThreadBody, ThreadIcon
     * Excluded columns: ThreadID, ForumID, MemberName, LastPostMemberName, ThreadVoteCount,
     *                   ThreadVoteTotalStars, ThreadCreationDate, ThreadLastPostDate, ThreadType, ThreadOption,
     *                   ThreadStatus, ThreadHasPoll, ThreadViewCount, ThreadReplyCount,
     *                   ThreadDuration, ReferenceThreadID
     */
    public void updateTopic_Body_Icon(int threadID, // primary key
                                      String threadTopic, String threadBody, String threadIcon)
            throws ObjectNotFoundException, DatabaseException {

        Connection connection = null;
        PreparedStatement statement = null;
        StringBuffer sql = new StringBuffer(512);
        sql.append("UPDATE " + TABLE_NAME + " SET ThreadTopic = ?, ThreadBody = ?, ThreadIcon = ?");
        sql.append(" WHERE ThreadID = ?");
        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString());

            // // column(s) to update
            statement.setString(1, threadTopic);
            if (DBUtils.getDatabaseType() == DBUtils.DATABASE_ORACLE) {
                statement.setCharacterStream(2, new StringReader(threadBody), threadBody.length());
            } else {
                statement.setString(2, threadBody);
            }
            statement.setString(3, threadIcon);

            // primary key column(s)
            statement.setInt(4, threadID);

            if (statement.executeUpdate() != 1) {
                throw new ObjectNotFoundException("Cannot update table Thread where primary key = (" + threadID + ").");
            }
            m_dirty = true;
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.update.");
        } finally {
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }
    }

    /**
     * This method should be call only when we can make sure that threadID is in database
     */
    public void increaseReplyCount(int threadID)
            throws DatabaseException, ObjectNotFoundException {

        Connection connection = null;
        PreparedStatement statement = null;
        String sql = "UPDATE " + TABLE_NAME + " SET ThreadReplyCount = ThreadReplyCount + 1 WHERE ThreadID = ?";
        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql);
            statement.setInt(1, threadID);
            if (statement.executeUpdate() != 1) {
                throw new ObjectNotFoundException("Cannot update the ThreadReplyCount in table Thread. Please contact Web site Administrator.");
            }
            //@todo: coi lai cho nay
            // ATTENTION !!!
            setDirty(true);
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error occured when update Thread: column name = ThreadReplyCount.");
        } finally {
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }
    }

    /*
     * Included columns: LastPostMemberName
     * Excluded columns: ThreadID, ForumID, MemberName, ThreadTopic, ThreadBody,
     *                   ThreadVoteCount, ThreadVoteTotalStars, ThreadCreationDate, ThreadLastPostDate, ThreadType,
     *                   ThreadOption, ThreadStatus, ThreadHasPoll, ThreadViewCount, ThreadReplyCount,
     *                   ThreadIcon, ThreadDuration, ReferenceThreadID
     */
    public void updateLastPostMemberName(int threadID, // primary key
                                         String lastPostMemberName)
            throws ObjectNotFoundException, DatabaseException, ForeignKeyNotFoundException {

        //we also allow guests to send posts (if admin allows that)
        if ((lastPostMemberName != null) && (lastPostMemberName.length() > 0)) {
            try {
                // @todo: modify the parameter list as needed
                // If this method does not change the foreign key columns, you can comment this block of code.
                DAOFactory.getMemberDAO().findByAlternateKey_MemberName(lastPostMemberName);
            } catch (ObjectNotFoundException e) {
                throw new ForeignKeyNotFoundException("Foreign key refers to table 'Member' does not exist. Cannot update table 'Forum'.");
            }
        } else
            lastPostMemberName = ""; //so we don't get 'null' in sql query

        Connection connection = null;
        PreparedStatement statement = null;
        StringBuffer sql = new StringBuffer(512);
        sql.append("UPDATE " + TABLE_NAME + " SET LastPostMemberName = ?");
        sql.append(" WHERE ThreadID = ?");
        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString());

            // // column(s) to update
            statement.setString(1, lastPostMemberName);

            // primary key column(s)
            statement.setInt(2, threadID);

            if (statement.executeUpdate() != 1) {
                // Some drivers dont update database if it detect old and new data are the same
                // @todo: should check driver, not check database
                // Currently there is only one driver: Caucho MySql driver
                if (DBUtils.getDatabaseType() != DBUtils.DATABASE_MYSQL) {
                    throw new ObjectNotFoundException("Cannot update table Thread where primary key = (" + threadID + ").");
                } else {
                    log.warn("WARNING: By pass the check for Caucho MySql driver.");
                }
            }
            setDirty(true);
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.update.");
        } finally {
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }
    }

    /*
     * Included columns: ThreadLastPostDate
     * Excluded columns: ThreadID, ForumID, MemberName, LastPostMemberName, ThreadTopic,
     *                   ThreadBody, ThreadVoteCount, ThreadVoteTotalStars, ThreadCreationDate, ThreadType,
     *                   ThreadOption, ThreadStatus, ThreadHasPoll, ThreadViewCount, ThreadReplyCount,
     *                   ThreadIcon, ThreadDuration, ReferenceThreadID
     */
    public void updateLastPostDate(int threadID, // primary key
                                   Timestamp threadLastPostDate)
            throws ObjectNotFoundException, DatabaseException {

        Connection connection = null;
        PreparedStatement statement = null;
        StringBuffer sql = new StringBuffer(512);
        sql.append("UPDATE " + TABLE_NAME + " SET ThreadLastPostDate = ?");
        sql.append(" WHERE ThreadID = ?");
        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString());

            // // column(s) to update
            statement.setTimestamp(1, threadLastPostDate);

            // primary key column(s)
            statement.setInt(2, threadID);

            if (statement.executeUpdate() != 1) {
                throw new ObjectNotFoundException("Cannot update table Thread where primary key = (" + threadID + ").");
            }
            m_dirty = true;
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.update.");
        } finally {
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }
    }

    /*
     * Included columns: ForumID, MemberName, LastPostMemberName, ThreadTopic, ThreadBody,
     *                   ThreadVoteCount, ThreadVoteTotalStars, ThreadCreationDate, ThreadLastPostDate, ThreadType,
     *                   ThreadOption, ThreadStatus, ThreadHasPoll, ThreadViewCount, ThreadReplyCount,
     *                   ThreadIcon, ThreadDuration, ReferenceThreadID
     * Excluded columns: ThreadID
     */
    public ThreadBean getBean(int threadID)
            throws ObjectNotFoundException, DatabaseException {

        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;
        StringBuffer sql = new StringBuffer(512);
        sql.append("SELECT ForumID, MemberName, LastPostMemberName, ThreadTopic, ThreadBody, ThreadVoteCount, ThreadVoteTotalStars, ThreadCreationDate, ThreadLastPostDate, ThreadType, ThreadOption, ThreadStatus, ThreadHasPoll, ThreadViewCount, ThreadReplyCount, ThreadIcon, ThreadDuration, ReferenceThreadID");
        sql.append(" FROM " + TABLE_NAME);
        sql.append(" WHERE ThreadID = ?");
        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString());
            statement.setInt(1, threadID);
            resultSet = statement.executeQuery();
            if (!resultSet.next()) {
                throw new ObjectNotFoundException("Cannot find the row in table Thread where primary key = (" + threadID + ").");
            }

            ThreadBean bean = new ThreadBean();
            // @todo: uncomment the following line(s) as needed
            bean.setThreadID(threadID);
            bean.setForumID(resultSet.getInt("ForumID"));
            bean.setMemberName(resultSet.getString("MemberName"));
            bean.setLastPostMemberName(resultSet.getString("LastPostMemberName"));
            bean.setThreadTopic(resultSet.getString("ThreadTopic"));
            bean.setThreadBody(resultSet.getString("ThreadBody"));
            bean.setThreadVoteCount(resultSet.getInt("ThreadVoteCount"));
            bean.setThreadVoteTotalStars(resultSet.getInt("ThreadVoteTotalStars"));
            bean.setThreadCreationDate(resultSet.getTimestamp("ThreadCreationDate"));
            bean.setThreadLastPostDate(resultSet.getTimestamp("ThreadLastPostDate"));
            bean.setThreadType(resultSet.getInt("ThreadType"));
            bean.setThreadOption(resultSet.getInt("ThreadOption"));
            bean.setThreadStatus(resultSet.getInt("ThreadStatus"));
            bean.setThreadHasPoll(resultSet.getInt("ThreadHasPoll"));
            bean.setThreadViewCount(resultSet.getInt("ThreadViewCount"));
            bean.setThreadReplyCount(resultSet.getInt("ThreadReplyCount"));
            bean.setThreadIcon(resultSet.getString("ThreadIcon"));
            bean.setThreadDuration(resultSet.getInt("ThreadDuration"));
            bean.setReferenceThreadID(resultSet.getInt("ReferenceThreadID"));
            return bean;
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.getBean(pk).");
        } finally {
            DBUtils.closeResultSet(resultSet);
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }
    }

    /**
     * Note: this is a customized method
     */
    public int getNumberOfEnableBeans_inForum(int forumID)
            throws AssertionException, DatabaseException {

        return getNumberOfBeans_inForum(forumID, true);
    }

    public int getNumberOfDisableBeans_inForum(int forumID)
            throws AssertionException, DatabaseException {

        return getNumberOfBeans_inForum(forumID, false);
    }

    private int getNumberOfBeans_inForum(int forumID, boolean enable)
            throws AssertionException, DatabaseException {

        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;
        StringBuffer sql = new StringBuffer(512);
        sql.append("SELECT Count(*)");
        sql.append(" FROM " + TABLE_NAME);
        sql.append(" WHERE ForumID = ?");
        if (enable) {
            sql.append(" AND ThreadStatus <> 1 ");
        } else {//disable
            sql.append(" AND ThreadStatus = 1 ");
        }
        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString());
            statement.setInt(1, forumID);
            resultSet = statement.executeQuery();
            if (!resultSet.next()) {
                throw new AssertionException("Assertion in ThreadDAOImplJDBC.getNumberOfThreads.");
            }
            return resultSet.getInt(1);
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.getNumberOfThreads.");
        } finally {
            DBUtils.closeResultSet(resultSet);
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }
    }

    private Collection getForumIDs(int forumID, MVNForumPermission permission)
            throws AssertionException, DatabaseException {

        Collection colForumID = new ArrayList();
        if (forumID == 0) {
            // search all forum
            ForumCache forumCache = ForumCache.getInstance();
            Collection forumBeans = forumCache.getBeans();
            for (Iterator iter = forumBeans.iterator(); iter.hasNext();) {
                ForumBean forumBean = (ForumBean) iter.next();
                int currentForumID = forumBean.getForumID();
                if (permission.canReadPost(currentForumID)) {
                    colForumID.add(new Integer(currentForumID));
                }
            }
        } else if (forumID > 0) {
            // search in forum
            if (permission.canReadPost(forumID)) {
                colForumID.add(new Integer(forumID));
            }
        } else if (forumID < 0) {
            // search in category
            int categoryID = -forumID;
            ForumCache forumCache = ForumCache.getInstance();
            Collection forumBeans = forumCache.getBeans();
            for (Iterator iter = forumBeans.iterator(); iter.hasNext();) {
                ForumBean forumBean = (ForumBean) iter.next();
                if (forumBean.getCategoryID() == categoryID) {
                    int currentForumID = forumBean.getForumID();
                    if (permission.canReadPost(currentForumID)) {
                        colForumID.add(new Integer(currentForumID));
                    }
                }
            }
        }
        return colForumID;
    }


    public int getNumberOfInquiries_inForum(int forumID, String fromDate, String toDate, MVNForumPermission permission)
            throws AssertionException, DatabaseException {

        Collection colForumID = getForumIDs(forumID, permission);
        int count = 0;
        if (colForumID.size() == 0) return count;
        for (Iterator iter = colForumID.iterator(); iter.hasNext();) {
            Connection connection = null;
            PreparedStatement statement = null;
            ResultSet resultSet = null;
            StringBuffer sql = new StringBuffer(512);
            sql.append("SELECT Count(*)");
            sql.append(" FROM " + TABLE_NAME);
            sql.append(" WHERE ForumID = ?");
            sql.append(" AND ThreadStatus != " + ThreadBean.THREAD_STATUS_DISABLED);
            sql.append(" AND ThreadStatus != " + ThreadBean.THREAD_STATUS_DELETE);
            //sql.append(" AND ThreadCreationDate >= to_date('" + fromDate + "','dd.mm.yyyy')");
            //sql.append(" AND ThreadCreationDate <= to_date('" + toDate + "','dd.mm.yyyy')");
            sql.append(" AND ThreadCreationDate >= '" + DateUtil.getDateYYYYMMDD(fromDate) + "'");
            sql.append(" AND ThreadCreationDate <= '" + DateUtil.getDateYYYYMMDD(toDate) + "'");
            try {
                connection = DBUtils.getConnection();
                statement = connection.prepareStatement(sql.toString());
                statement.setInt(1, ((Integer) iter.next()).intValue());
                resultSet = statement.executeQuery();
                if (!resultSet.next()) {
                    throw new AssertionException("Assertion in ThreadDAOImplJDBC.getNumberOfInquiries_inForum.");
                }
                count = count + resultSet.getInt(1);
            } catch (SQLException sqle) {
                log.error("Sql Execution Error!", sqle);
                throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.getNumberOfInquiries_inForum.");
            } finally {
                DBUtils.closeResultSet(resultSet);
                DBUtils.closeStatement(statement);
                DBUtils.closeConnection(connection);
            }
        }
        return count;
    }

    public Map getNumberOfOpenInquiries_perMember_inForum(int forumID, String fromDate, String toDate, MVNForumPermission permission)
            throws AssertionException, DatabaseException, SQLException {

        Map openInquiriesMemberMap = new LinkedHashMap();
        Collection colForumID = getForumIDs(forumID, permission);
        if (colForumID.size() == 0) return openInquiriesMemberMap;
        for (Iterator iter = colForumID.iterator(); iter.hasNext();) {
            Connection connection = null;
            PreparedStatement statement = null;
            ResultSet resultSet = null;
            StringBuffer sql = new StringBuffer(512);
            sql.append("SELECT B.MemberCity");
            sql.append(" FROM " + TABLE_NAME + " A, " + MemberDAO.TABLE_NAME + " B");
            sql.append(" WHERE ForumID = ?");
            sql.append(" AND A.MemberName = B.MemberName");
            sql.append(" AND A.ThreadStatus != " + ThreadBean.THREAD_STATUS_DISABLED);
            sql.append(" AND A.ThreadStatus != " + ThreadBean.THREAD_STATUS_CLOSED);
            sql.append(" AND A.ThreadStatus != " + ThreadBean.THREAD_STATUS_DELETE);
            //sql.append(" AND A.ThreadCreationDate >= to_date('" + fromDate + "','dd.mm.yyyy')");
            //sql.append(" AND A.ThreadCreationDate <= to_date('" + toDate + "','dd.mm.yyyy')");
            sql.append(" AND A.ThreadCreationDate >= '" + DateUtil.getDateYYYYMMDD(fromDate) + "'");
            sql.append(" AND A.ThreadCreationDate <= '" + DateUtil.getDateYYYYMMDD(toDate) + "'");
            sql.append(" ORDER BY B.MemberCity");

            try {
                connection = DBUtils.getConnection();
                statement = connection.prepareStatement(sql.toString());
                statement.setInt(1, ((Integer) iter.next()).intValue());
                resultSet = statement.executeQuery();
                while (resultSet.next()) {
                    String memberCity = resultSet.getString(1);
                    if (memberCity == null) memberCity = "-";
                    if (openInquiriesMemberMap.containsKey(memberCity)) {
                        int count = ((Integer) openInquiriesMemberMap.get(memberCity)).intValue();
                        openInquiriesMemberMap.put(memberCity, new Integer(count + 1));
                    } else {
                        openInquiriesMemberMap.put(memberCity, new Integer(1));
                    }
                }
            } catch (SQLException sqle) {
                log.error("Sql Execution Error!", sqle);
                throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.getNumberOfOpenInquiries_perMember_inForum.");
            } finally {
                DBUtils.closeResultSet(resultSet);
                DBUtils.closeStatement(statement);
                DBUtils.closeConnection(connection);
            }
        }
        return openInquiriesMemberMap;
    }

    public Map getNumberOfOpenInquiries_perPriority_inForum(int forumID, String fromDate, String toDate, MVNForumPermission permission)
            throws AssertionException, DatabaseException, SQLException {

        Map openInquiriesPriorityMap = new LinkedHashMap();
        Collection colForumID = getForumIDs(forumID, permission);
        if (colForumID.size() == 0) return openInquiriesPriorityMap;
        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;
        StringBuffer sql = new StringBuffer(512);
        //sql.append(" SELECT substr(A.FormFields,instr(A.FormFields,'Priority=')+9,instr(A.FormFields,'&')-10)");         Priority=1&
        sql.append(" SELECT substring(A.FormFields,locate('Priority=',A.FormFields)+9,locate('&',concat(A.FormFields,'&'),locate('Priority=',A.FormFields))-locate('Priority=',A.FormFields)-9)");
        sql.append(" FROM " + TABLE_NAME + " B, " + PostDAO.TABLE_NAME + " A");
        sql.append(" WHERE B.ThreadStatus != " + ThreadBean.THREAD_STATUS_DISABLED);
        sql.append(" AND B.ThreadStatus != " + ThreadBean.THREAD_STATUS_CLOSED);
        sql.append(" AND B.ThreadStatus != " + ThreadBean.THREAD_STATUS_DELETE);
        sql.append(" AND B.ThreadID = A.ThreadID");
        //sql.append(" AND A.ParentPostID = 0");
        //sql.append(" AND A.ParentPostID = 0");
        //String inForumID = "";
        //for (Iterator iter = colForumID.iterator(); iter.hasNext(); ) {
        //inForumID = inForumID + iter.next();
        //if (iter.hasNext()) inForumID = inForumID + ",";
        //}
        //sql.append(" AND B.ForumID IN (" + inForumID + ")");
        Integer cForumID = null;
        int i = 0;
        if (colForumID.size() != 0) sql.append(" AND (");
        for (Iterator iter = colForumID.iterator(); iter.hasNext();) {
            cForumID = (Integer) iter.next();
            if (i == 0)
                sql.append("B.ForumID = " + cForumID.intValue());
            else
                sql.append(" OR B.ForumID = " + cForumID.intValue());
            i++;
        }
        if (colForumID.size() != 0) sql.append(")");
        //sql.append(" AND B.ForumID IN (" + inForumID + ")");
        //sql.append(" AND B.ThreadCreationDate >= to_date('" + fromDate + "','dd.mm.yyyy')");
        //sql.append(" AND B.ThreadCreationDate <= to_date('" + toDate + "','dd.mm.yyyy')");
        sql.append(" AND B.ThreadCreationDate >= '" + DateUtil.getDateYYYYMMDD(fromDate) + "'");
        sql.append(" AND B.ThreadCreationDate <= '" + DateUtil.getDateYYYYMMDD(toDate) + "'");
        //sql.append(" ORDER BY substr(A.FormFields,instr(A.FormFields,'Priority=')+9,instr(A.FormFields,'&')-10)");
        sql.append(" ORDER BY substring(A.FormFields,locate('Priority=',A.FormFields)+9,locate('&',concat(A.FormFields,'&'),locate('Priority=',A.FormFields))-locate('Priority=',A.FormFields)-9)");

        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString());
            resultSet = statement.executeQuery();
            while (resultSet.next()) {
                String priority = resultSet.getString(1);
                if (priority == null) priority = "-";
                if (openInquiriesPriorityMap.containsKey(priority)) {
                    int count = ((Integer) openInquiriesPriorityMap.get(priority)).intValue();
                    openInquiriesPriorityMap.put(priority, new Integer(count + 1));
                } else {
                    openInquiriesPriorityMap.put(priority, new Integer(1));
                }
            }
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.etNumberOfOpenInquiries_perPriority_inForum.");
        } finally {
            DBUtils.closeResultSet(resultSet);
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }

        return openInquiriesPriorityMap;
    }


    public Map getNumberOfSolvedInquiries_perPriority_inForum(int forumID, String fromDate, String toDate, MVNForumPermission permission)
            throws AssertionException, DatabaseException, SQLException {

        Map solvedInquiriesMap = new LinkedHashMap();
        Collection colForumID = getForumIDs(forumID, permission);
        if (colForumID.size() == 0) return solvedInquiriesMap;
        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;
        StringBuffer sql = new StringBuffer(512);
        //sql.append(" SELECT B.threadID, substr(A.FormFields,instr(A.FormFields,'Priority=')+9,instr(A.FormFields,'&')-10)");
        sql.append(" SELECT B.threadID, substring(A.FormFields,locate('Priority=',A.FormFields)+9,locate('&',concat(A.FormFields,'&'),locate('Priority=',A.FormFields))-locate('Priority=',A.FormFields)-9)");
        sql.append(" FROM " + TABLE_NAME + " B, " + PostDAO.TABLE_NAME + " A");
        sql.append(" WHERE B.ThreadStatus != " + ThreadBean.THREAD_STATUS_DISABLED);
        sql.append(" AND B.ThreadStatus = " + ThreadBean.THREAD_STATUS_CLOSED);
        sql.append(" AND B.ThreadStatus != " + ThreadBean.THREAD_STATUS_DELETE);
        sql.append(" AND B.ThreadID = A.ThreadID");
        sql.append(" AND A.ParentPostID = 0");
        //sql.append(" AND A.ParentPostID = 0");
        //sql.append(" AND A.ParentPostID = 0");
        //String inForumID = "";
        //for (Iterator iter = colForumID.iterator(); iter.hasNext(); ) {
        //inForumID = inForumID + iter.next();
        //if (iter.hasNext()) inForumID = inForumID + ",";
        //}
        //sql.append(" AND B.ForumID IN (" + inForumID + ")");
        Integer cForumID = null;
        int i = 0;
        if (colForumID.size() != 0) sql.append(" AND (");
        for (Iterator iter = colForumID.iterator(); iter.hasNext();) {
            cForumID = (Integer) iter.next();
            if (i == 0)
                sql.append("B.ForumID = " + cForumID.intValue());
            else
                sql.append(" OR B.ForumID = " + cForumID.intValue());
            i++;
        }
        if (colForumID.size() != 0) sql.append(")");
        //sql.append(" AND B.ThreadCreationDate >= to_date('" + fromDate + "','dd.mm.yyyy')");
        //sql.append(" AND B.ThreadCreationDate <= to_date('" + toDate + "','dd.mm.yyyy')");
        sql.append(" AND B.ThreadCreationDate >= '" + DateUtil.getDateYYYYMMDD(fromDate) + "'");
        sql.append(" AND B.ThreadCreationDate <= '" + DateUtil.getDateYYYYMMDD(toDate) + "'");
        //sql.append(" ORDER BY substr(A.FormFields,instr(A.FormFields,'Priority=')+9,instr(A.FormFields,'&')-10)");
        sql.append(" ORDER BY substring(A.FormFields,locate('Priority=',A.FormFields)+9,locate('&',concat(A.FormFields,'&'),locate('Priority=',A.FormFields))-locate('Priority=',A.FormFields)-9)");

        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString());
            resultSet = statement.executeQuery();
            while (resultSet.next()) {
                int threadID = resultSet.getInt(1);
                String priority = resultSet.getString(2);
                if (priority == null) priority = "no";
                solvedInquiriesMap.put(new Integer(threadID), priority);
            }
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.getNumberOfOpenInquiries_perPriority_inForum.");
        } finally {
            DBUtils.closeResultSet(resultSet);
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }

        return solvedInquiriesMap;
    }

    public int getNumberOfOpenInquiries_inForum(int forumID, String fromDate, String toDate, MVNForumPermission permission)
            throws AssertionException, DatabaseException {

        Collection colForumID = getForumIDs(forumID, permission);
        int count = 0;
        if (colForumID.size() == 0) return count;
        for (Iterator iter = colForumID.iterator(); iter.hasNext();) {
            Connection connection = null;
            PreparedStatement statement = null;
            ResultSet resultSet = null;
            StringBuffer sql = new StringBuffer(512);
            sql.append("SELECT Count(*)");
            sql.append(" FROM " + TABLE_NAME);
            sql.append(" WHERE ForumID = ?");
            sql.append(" AND ThreadStatus != " + ThreadBean.THREAD_STATUS_DISABLED);
            sql.append(" AND ThreadStatus != " + ThreadBean.THREAD_STATUS_CLOSED);
            sql.append(" AND ThreadStatus != " + ThreadBean.THREAD_STATUS_DELETE);
            //sql.append(" AND ThreadCreationDate >= to_date('" + fromDate + "','dd.mm.yyyy')");
            //sql.append(" AND ThreadCreationDate <= to_date('" + toDate + "','dd.mm.yyyy')");
            sql.append(" AND ThreadCreationDate >= '" + DateUtil.getDateYYYYMMDD(fromDate) + "'");
            sql.append(" AND ThreadCreationDate <= '" + DateUtil.getDateYYYYMMDD(toDate) + "'");

            try {
                connection = DBUtils.getConnection();
                statement = connection.prepareStatement(sql.toString());
                statement.setInt(1, ((Integer) iter.next()).intValue());
                resultSet = statement.executeQuery();
                if (!resultSet.next()) {
                    throw new AssertionException("Assertion in ThreadDAOImplJDBC.getNumberOfOpenInquiries_inForum.");
                }
                count = count + resultSet.getInt(1);
            } catch (SQLException sqle) {
                log.error("Sql Execution Error!", sqle);
                throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.getNumberOfOpenInquiries_inForum.");
            } finally {
                DBUtils.closeResultSet(resultSet);
                DBUtils.closeStatement(statement);
                DBUtils.closeConnection(connection);
            }
        }
        return count;
    }

    public int getNumberOfBackInquiries_inForum(int forumID, String fromDate, String toDate, MVNForumPermission permission)
            throws AssertionException, DatabaseException {

        Collection colForumID = getForumIDs(forumID, permission);
        int count = 0;
        if (colForumID.size() == 0) return count;
        for (Iterator iter = colForumID.iterator(); iter.hasNext();) {
            Connection connection = null;
            PreparedStatement statement = null;
            ResultSet resultSet = null;
            StringBuffer sql = new StringBuffer(512);
            sql.append("SELECT Count(*)");
            sql.append(" FROM " + TABLE_NAME);
            sql.append(" WHERE ForumID = ?");
            sql.append(" AND ThreadStatus != " + ThreadBean.THREAD_STATUS_DISABLED);
            sql.append(" AND ThreadStatus != " + ThreadBean.THREAD_STATUS_DELETE);
            sql.append(" AND ReferenceThreadID > 0");
            //sql.append(" AND ThreadCreationDate >= to_date('" + fromDate + "','dd.mm.yyyy')");
            //sql.append(" AND ThreadCreationDate <= to_date('" + toDate + "','dd.mm.yyyy')");
            sql.append(" AND ThreadCreationDate >= '" + DateUtil.getDateYYYYMMDD(fromDate) + "'");
            sql.append(" AND ThreadCreationDate <= '" + DateUtil.getDateYYYYMMDD(toDate) + "'");

            try {
                connection = DBUtils.getConnection();
                statement = connection.prepareStatement(sql.toString());
                statement.setInt(1, ((Integer) iter.next()).intValue());
                resultSet = statement.executeQuery();
                if (!resultSet.next()) {
                    throw new AssertionException("Assertion in ThreadDAOImplJDBC.getNumberOfBackInquiries_inForum.");
                }
                count = count + resultSet.getInt(1);
            } catch (SQLException sqle) {
                log.error("Sql Execution Error!", sqle);
                throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.getNumberOfBackInquiries_inForum.");
            } finally {
                DBUtils.closeResultSet(resultSet);
                DBUtils.closeStatement(statement);
                DBUtils.closeConnection(connection);
            }
        }
        return count;
    }

    public int getNumberOfEnableBeans()
            throws AssertionException, DatabaseException {

        return getNumberOfBeans(true);
    }

    public int getNumberOfTaskBeans()
            throws AssertionException, DatabaseException {

        return getNumberOfTasks(true);
    }

    public int getNumberOfDisableBeans()
            throws AssertionException, DatabaseException {

        return getNumberOfBeans(false);
    }

    private int getNumberOfBeans(boolean enable)
            throws AssertionException, DatabaseException {

        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;
        StringBuffer sql = new StringBuffer(512);
        sql.append("SELECT Count(*)");
        sql.append(" FROM " + TABLE_NAME);
        if (enable) {
            sql.append(" WHERE ThreadStatus <> 1 ");
        } else {//disable
            sql.append(" WHERE ThreadStatus = 1 ");
        }
        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString());
            resultSet = statement.executeQuery();
            if (!resultSet.next()) {
                throw new AssertionException("Assertion in ThreadDAOImplJDBC.getNumberOfBeans.");
            }
            return resultSet.getInt(1);
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.getNumberOfThreads.");
        } finally {
            DBUtils.closeResultSet(resultSet);
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }
    }


    private int getNumberOfTasks(boolean enable)
            throws AssertionException, DatabaseException {

        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;
        StringBuffer sql = new StringBuffer(512);
        sql.append("SELECT Count(*)");
        sql.append(" FROM " + TABLE_NAME + " A, " + PostDAO.TABLE_NAME + " B");
        if (enable) {
            sql.append(" WHERE A.ThreadStatus <> 1 ");
        } else {// disable
            sql.append(" WHERE A.ThreadStatus = 1 ");
        }
        sql.append(" AND A.ThreadID = B.ThreadID");
        sql.append(" AND instr(B.FormFields,'DateWV=') > 0");
        sql.append(" AND instr(B.FormFields,'DateTarget=') > 0");
        sql.append(" AND instr(B.FormFields,'Successor=') > 0");
        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString());
            resultSet = statement.executeQuery();
            if (!resultSet.next()) {
                throw new AssertionException("Assertion in ThreadDAOImplJDBC.getNumberOfTasks.");
            }
            return resultSet.getInt(1);
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.getNumberOfTasks.");
        } finally {
            DBUtils.closeResultSet(resultSet);
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }
    }
    /************************************************
     * Customized methods come below
     ************************************************/


    /**
     * This is a customized method
     */
    private int findThreadID(int forumID, String memberName, Timestamp threadCreationDate)
            throws ObjectNotFoundException, DatabaseException {

        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;
        StringBuffer sql = new StringBuffer(512);
        sql.append("SELECT ThreadID");
        sql.append(" FROM " + TABLE_NAME);
        sql.append(" WHERE ForumID = ? AND MemberName = ? AND ThreadCreationDate = ? ");
        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString());
            statement.setInt(1, forumID);
            statement.setString(2, memberName);
            statement.setTimestamp(3, threadCreationDate);
            resultSet = statement.executeQuery();
            if (!resultSet.next()) {
                throw new ObjectNotFoundException("Cannot find the ThreadID in table Thread.");
            }

            return resultSet.getInt("ThreadID");
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.findThreadID.");
        } finally {
            DBUtils.closeResultSet(resultSet);
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }
    }

    /*
     * Included columns: ThreadID, ForumID, MemberName, LastPostMemberName, ThreadTopic,
     *                   ThreadBody, ThreadVoteCount, ThreadVoteTotalStars, ThreadCreationDate, ThreadLastPostDate,
     *                   ThreadType, ThreadOption, ThreadStatus, ThreadHasPoll, ThreadViewCount,
     *                   ThreadReplyCount, ThreadIcon, ThreadDuration, ReferenceThreadID
     * Excluded columns:
     */
    public Collection getBeans_inFavorite_inMember(int memberID)
            throws DatabaseException {

        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;
        Collection retValue = new ArrayList();
        StringBuffer sql = new StringBuffer(512);
        sql.append("SELECT thread.ThreadID, thread.ForumID, MemberName, LastPostMemberName, ThreadTopic, ThreadBody, ThreadVoteCount, ThreadVoteTotalStars, ThreadCreationDate, ThreadLastPostDate, ThreadType, ThreadOption, ThreadStatus, ThreadHasPoll, ThreadViewCount, ThreadReplyCount, ThreadIcon, ThreadDuration, ReferenceThreadID");
        sql.append(" FROM " + TABLE_NAME + " thread, " + FavoriteThreadDAO.TABLE_NAME + " favorite ");
        sql.append(" WHERE thread.ThreadID = favorite.ThreadID AND favorite.MemberID = ? ");
        //sql.append(" ORDER BY " + sort + " " + order);// ColumnName, ASC|DESC
        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString());
            statement.setInt(1, memberID);
            resultSet = statement.executeQuery();
            while (resultSet.next()) {
                ThreadBean bean = new ThreadBean();
                bean.setThreadID(resultSet.getInt("ThreadID"));
                bean.setForumID(resultSet.getInt("ForumID"));
                bean.setMemberName(resultSet.getString("MemberName"));
                bean.setLastPostMemberName(resultSet.getString("LastPostMemberName"));
                bean.setThreadTopic(resultSet.getString("ThreadTopic"));
                bean.setThreadBody(resultSet.getString("ThreadBody"));
                bean.setThreadVoteCount(resultSet.getInt("ThreadVoteCount"));
                bean.setThreadVoteTotalStars(resultSet.getInt("ThreadVoteTotalStars"));
                bean.setThreadCreationDate(resultSet.getTimestamp("ThreadCreationDate"));
                bean.setThreadLastPostDate(resultSet.getTimestamp("ThreadLastPostDate"));
                bean.setThreadType(resultSet.getInt("ThreadType"));
                bean.setThreadOption(resultSet.getInt("ThreadOption"));
                bean.setThreadStatus(resultSet.getInt("ThreadStatus"));
                bean.setThreadHasPoll(resultSet.getInt("ThreadHasPoll"));
                bean.setThreadViewCount(resultSet.getInt("ThreadViewCount"));
                bean.setThreadReplyCount(resultSet.getInt("ThreadReplyCount"));
                bean.setThreadIcon(resultSet.getString("ThreadIcon"));
                bean.setThreadDuration(resultSet.getInt("ThreadDuration"));
                bean.setReferenceThreadID(resultSet.getInt("ReferenceThreadID"));
                retValue.add(bean);
            }
            return retValue;
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.getBeans_inFavorite_inMember.");
        } finally {
            DBUtils.closeResultSet(resultSet);
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }
    }

    public Collection getEnableBeans_withSortSupport_limit(int offset, int rowsToReturn, String sort, String order)
            throws IllegalArgumentException, DatabaseException {

        if (DBUtils.getDatabaseType() == DBUtils.DATABASE_MYSQL) {
            return getBeans_withSortSupport_limit_mysql(offset, rowsToReturn, sort, order, true);
        } else if (DBUtils.getDatabaseType() == DBUtils.DATABASE_NOSCROLL) {
            return getBeans_withSortSupport_limit_noscroll(offset, rowsToReturn, sort, order, true);
        }
        return getBeans_withSortSupport_limit_general(offset, rowsToReturn, sort, order, true);
    }

    public Collection getTaskBeans_withSortSupport_limit(int offset, int rowsToReturn, String sort, String order)
            throws IllegalArgumentException, DatabaseException {

        return getTasks_withSortSupport_limit_general(offset, rowsToReturn, sort, order, true);
    }

    public Collection getDisableBeans_withSortSupport_limit(int offset, int rowsToReturn, String sort, String order)
            throws IllegalArgumentException, DatabaseException {

        if (DBUtils.getDatabaseType() == DBUtils.DATABASE_MYSQL) {
            return getBeans_withSortSupport_limit_mysql(offset, rowsToReturn, sort, order, false);
        } else if (DBUtils.getDatabaseType() == DBUtils.DATABASE_NOSCROLL) {
            return getBeans_withSortSupport_limit_noscroll(offset, rowsToReturn, sort, order, false);
        }
        return getBeans_withSortSupport_limit_general(offset, rowsToReturn, sort, order, false);
    }

    /*
     * Included columns: ThreadID, ForumID, MemberName, LastPostMemberName, ThreadTopic,
     *                   ThreadBody, ThreadVoteCount, ThreadVoteTotalStars, ThreadCreationDate, ThreadLastPostDate,
     *                   ThreadType, ThreadOption, ThreadStatus, ThreadHasPoll, ThreadViewCount,
     *                   ThreadReplyCount, ThreadIcon, ThreadDuration, ReferenceThreadID
     * Excluded columns:
     */
    private Collection getBeans_withSortSupport_limit_mysql(int offset, int rowsToReturn, String sort, String order, boolean enable)
            throws IllegalArgumentException, DatabaseException {

        if (offset < 0) throw new IllegalArgumentException("The offset < 0 is not allowed.");
        if (rowsToReturn <= 0) throw new IllegalArgumentException("The rowsToReturn <= 0 is not allowed.");

        if ((!sort.equals("ThreadLastPostDate")) &&
                (!sort.equals("ThreadCreationDate")) &&
                (!sort.equals("MemberName")) &&
                (!sort.equals("ThreadTopic")) &&
                (!sort.equals("ThreadID")) &&
                (!sort.equals("ThreadReplyCount")) &&
                (!sort.equals("ForumID")) &&
                (!sort.equals("ThreadViewCount"))) {
            throw new IllegalArgumentException("Cannot sort, reason: dont understand the criteria '" + sort + "'.");
        }

        if ((!order.equals("ASC")) &&
                (!order.equals("DESC"))) {
            throw new IllegalArgumentException("Cannot sort, reason: dont understand the order '" + order + "'.");
        }

        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;
        Collection retValue = new ArrayList();
        StringBuffer sql = new StringBuffer(512);
        sql.append("SELECT ThreadID, ForumID, MemberName, LastPostMemberName, ThreadTopic, ThreadBody, ThreadVoteCount, ThreadVoteTotalStars, ThreadCreationDate, ThreadLastPostDate, ThreadType, ThreadOption, ThreadStatus, ThreadHasPoll, ThreadViewCount, ThreadReplyCount, ThreadIcon, ThreadDuration, ReferenceThreadID");
        sql.append(" FROM " + TABLE_NAME);
        if (enable) {
            sql.append(" WHERE ThreadStatus <> 1 ");
        } else {// disable
            sql.append(" WHERE ThreadStatus = 1 ");
        }
        sql.append(" ORDER BY " + sort + " " + order);// ColumnName, ASC|DESC
        sql.append(" LIMIT ?, ?");
        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString());
            statement.setInt(1, offset);
            statement.setInt(2, rowsToReturn);
            resultSet = statement.executeQuery();
            while (resultSet.next()) {
                ThreadBean bean = new ThreadBean();
                bean.setThreadID(resultSet.getInt("ThreadID"));
                bean.setForumID(resultSet.getInt("ForumID"));
                bean.setMemberName(resultSet.getString("MemberName"));
                bean.setLastPostMemberName(resultSet.getString("LastPostMemberName"));
                bean.setThreadTopic(resultSet.getString("ThreadTopic"));
                bean.setThreadBody(resultSet.getString("ThreadBody"));
                bean.setThreadVoteCount(resultSet.getInt("ThreadVoteCount"));
                bean.setThreadVoteTotalStars(resultSet.getInt("ThreadVoteTotalStars"));
                bean.setThreadCreationDate(resultSet.getTimestamp("ThreadCreationDate"));
                bean.setThreadLastPostDate(resultSet.getTimestamp("ThreadLastPostDate"));
                bean.setThreadType(resultSet.getInt("ThreadType"));
                bean.setThreadOption(resultSet.getInt("ThreadOption"));
                bean.setThreadStatus(resultSet.getInt("ThreadStatus"));
                bean.setThreadHasPoll(resultSet.getInt("ThreadHasPoll"));
                bean.setThreadViewCount(resultSet.getInt("ThreadViewCount"));
                bean.setThreadReplyCount(resultSet.getInt("ThreadReplyCount"));
                bean.setThreadIcon(resultSet.getString("ThreadIcon"));
                bean.setThreadDuration(resultSet.getInt("ThreadDuration"));
                bean.setReferenceThreadID(resultSet.getInt("ReferenceThreadID"));
                retValue.add(bean);
            }
            return retValue;
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.getBeans_withSortSupport_limit_mysql.");
        } finally {
            DBUtils.closeResultSet(resultSet);
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }
    }

    /*
     * Included columns: ThreadID, ForumID, MemberName, LastPostMemberName, ThreadTopic,
     *                   ThreadBody, ThreadVoteCount, ThreadVoteTotalStars, ThreadCreationDate, ThreadLastPostDate,
     *                   ThreadType, ThreadOption, ThreadStatus, ThreadHasPoll, ThreadViewCount,
     *                   ThreadReplyCount, ThreadIcon, ThreadDuration, ReferenceThreadID
     * Excluded columns:
     */
    private Collection getTasks_withSortSupport_limit_general(int offset, int rowsToReturn, String sort, String order, boolean enable)
            throws IllegalArgumentException, DatabaseException {

        if (offset < 0) throw new IllegalArgumentException("The offset < 0 is not allowed.");
        if (rowsToReturn <= 0) throw new IllegalArgumentException("The rowsToReturn <= 0 is not allowed.");

        if ((!sort.equals("ThreadLastPostDate")) &&
                (!sort.equals("ThreadCreationDate")) &&
                (!sort.equals("MemberName")) &&
                (!sort.equals("ThreadTopic")) &&
                (!sort.equals("ThreadID")) &&
                (!sort.equals("ThreadReplyCount")) &&
                (!sort.equals("ForumID")) &&
                (!sort.equals("DateTarget")) &&
                (!sort.equals("DateWV")) &&
                (!sort.equals("Successor")) &&
                (!sort.equals("ThreadViewCount"))) {
            throw new IllegalArgumentException("Cannot sort, reason: dont understand the criteria '" + sort + "'.");
        }

        if ((!order.equals("ASC")) &&
                (!order.equals("DESC"))) {
            throw new IllegalArgumentException("Cannot sort, reason: dont understand the order '" + order + "'.");
        }

        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;
        Collection retValue = new ArrayList();
        StringBuffer sql = new StringBuffer(512);

        sql.append("SELECT A.ThreadID, A.ForumID, A.MemberName, A.LastPostMemberName, A.ThreadTopic, A.ThreadBody, A.ThreadVoteCount, A.ThreadVoteTotalStars, A.ThreadCreationDate, A.ThreadLastPostDate, A.ThreadType, A.ThreadOption, A.ThreadStatus, A.ThreadHasPoll, A.ThreadViewCount, A.ThreadReplyCount, A.ThreadIcon, A.ThreadDuration, A.ReferenceThreadID");
        sql.append(" FROM " + TABLE_NAME + " A, " + PostDAO.TABLE_NAME + " B");
        if (enable) {
            sql.append(" WHERE ThreadStatus <> 1 ");
        } else {// disable
            sql.append(" WHERE ThreadStatus = 1 ");
        }
        sql.append(" AND A.ThreadID = B.ThreadID");
        sql.append(" AND instr(B.FormFields,'DateWV=') > 0");
        sql.append(" AND instr(B.FormFields,'DateTarget=') > 0");
        sql.append(" AND instr(B.FormFields,'Successor=') > 0");
        if (sort.equals("DateWV"))
            sql.append(" ORDER BY str_to_date(substring(B.FormFields,locate('DateWV=',B.FormFields)+7,locate('&',concat(B.FormFields,'&'),locate('DateWV=',B.FormFields))-locate('DateWV=',B.FormFields)-7),'%d.%m.%Y')" + " " + order);
        else if (sort.equals("DateTarget"))
            sql.append(" ORDER BY str_to_date(substring(B.FormFields,locate('DateTarget=',B.FormFields)+11,locate('&',concat(B.FormFields,'&'),locate('DateTarget=',B.FormFields))-locate('DateTarget=',B.FormFields)-11),'%d.%m.%Y')" + " " + order);
        else if (sort.equals("Successor"))
            sql.append(" ORDER BY substring(B.FormFields,locate('Successor=',B.FormFields)+10,locate('&',concat(B.FormFields,'&'),locate('Su8ccessor=',B.FormFields))-locate('Successor=',B.FormFields)-10)" + " " + order);
        else
            sql.append(" ORDER BY " + sort + " " + order);// ColumnName, ASC|DESC
        sql.append(" LIMIT ?, ?");
        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString());
            statement.setInt(1, offset);
            statement.setInt(2, rowsToReturn);
            resultSet = statement.executeQuery();
            while (resultSet.next()) {
                ThreadBean bean = new ThreadBean();
                bean.setThreadID(resultSet.getInt("ThreadID"));
                bean.setForumID(resultSet.getInt("ForumID"));
                bean.setMemberName(resultSet.getString("MemberName"));
                bean.setLastPostMemberName(resultSet.getString("LastPostMemberName"));
                bean.setThreadTopic(resultSet.getString("ThreadTopic"));
                bean.setThreadBody(resultSet.getString("ThreadBody"));
                bean.setThreadVoteCount(resultSet.getInt("ThreadVoteCount"));
                bean.setThreadVoteTotalStars(resultSet.getInt("ThreadVoteTotalStars"));
                bean.setThreadCreationDate(resultSet.getTimestamp("ThreadCreationDate"));
                bean.setThreadLastPostDate(resultSet.getTimestamp("ThreadLastPostDate"));
                bean.setThreadType(resultSet.getInt("ThreadType"));
                bean.setThreadOption(resultSet.getInt("ThreadOption"));
                bean.setThreadStatus(resultSet.getInt("ThreadStatus"));
                bean.setThreadHasPoll(resultSet.getInt("ThreadHasPoll"));
                bean.setThreadViewCount(resultSet.getInt("ThreadViewCount"));
                bean.setThreadReplyCount(resultSet.getInt("ThreadReplyCount"));
                bean.setThreadIcon(resultSet.getString("ThreadIcon"));
                bean.setThreadDuration(resultSet.getInt("ThreadDuration"));
                bean.setReferenceThreadID(resultSet.getInt("ReferenceThreadID"));
                retValue.add(bean);
            }
            return retValue;
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.getTasks_withSortSupport_limit_mysql.");
        } finally {
            DBUtils.closeResultSet(resultSet);
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }
    }

    /*
     * Included columns: ThreadID, ForumID, MemberName, LastPostMemberName, ThreadTopic,
     *                   ThreadBody, ThreadVoteCount, ThreadVoteTotalStars, ThreadCreationDate, ThreadLastPostDate,
     *                   ThreadType, ThreadOption, ThreadStatus, ThreadHasPoll, ThreadViewCount,
     *                   ThreadReplyCount, ThreadIcon, ThreadDuration, ReferenceThreadID
     * Excluded columns:
     */
    private Collection getBeans_withSortSupport_limit_noscroll(int offset, int rowsToReturn, String sort, String order, boolean enable)
            throws IllegalArgumentException, DatabaseException {

        if (offset < 0) throw new IllegalArgumentException("The offset < 0 is not allowed.");
        if (rowsToReturn <= 0) throw new IllegalArgumentException("The rowsToReturn <= 0 is not allowed.");

        if ((!sort.equals("ThreadLastPostDate")) &&
                (!sort.equals("ThreadCreationDate")) &&
                (!sort.equals("MemberName")) &&
                (!sort.equals("ThreadTopic")) &&
                (!sort.equals("ThreadID")) &&
                (!sort.equals("ThreadReplyCount")) &&
                (!sort.equals("ForumID")) &&
                (!sort.equals("ThreadViewCount"))) {
            throw new IllegalArgumentException("Cannot sort, reason: dont understand the criteria '" + sort + "'.");
        }

        if ((!order.equals("ASC")) &&
                (!order.equals("DESC"))) {
            throw new IllegalArgumentException("Cannot sort, reason: dont understand the order '" + order + "'.");
        }

        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;
        Collection retValue = new ArrayList();
        StringBuffer sql = new StringBuffer(512);
        sql.append("SELECT ThreadID, ForumID, MemberName, LastPostMemberName, ThreadTopic, ThreadBody, ThreadVoteCount, ThreadVoteTotalStars, ThreadCreationDate, ThreadLastPostDate, ThreadType, ThreadOption, ThreadStatus, ThreadHasPoll, ThreadViewCount, ThreadReplyCount, ThreadIcon, ThreadDuration, ReferenceThreadID");
        sql.append(" FROM " + TABLE_NAME);
        if (enable) {
            sql.append(" WHERE ThreadStatus <> 1 ");
        } else {// disable
            sql.append(" WHERE ThreadStatus = 1 ");
        }
        sql.append(" ORDER BY " + sort + " " + order);// ColumnName, ASC|DESC
        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString());
            statement.setMaxRows(offset + rowsToReturn);
            resultSet = statement.executeQuery();
            int rowIndex = -1;
            while (resultSet.next()) {
                rowIndex++;
                if (rowIndex < offset) continue;
                ThreadBean bean = new ThreadBean();
                bean.setThreadID(resultSet.getInt("ThreadID"));
                bean.setForumID(resultSet.getInt("ForumID"));
                bean.setMemberName(resultSet.getString("MemberName"));
                bean.setLastPostMemberName(resultSet.getString("LastPostMemberName"));
                bean.setThreadTopic(resultSet.getString("ThreadTopic"));
                bean.setThreadBody(resultSet.getString("ThreadBody"));
                bean.setThreadVoteCount(resultSet.getInt("ThreadVoteCount"));
                bean.setThreadVoteTotalStars(resultSet.getInt("ThreadVoteTotalStars"));
                bean.setThreadCreationDate(resultSet.getTimestamp("ThreadCreationDate"));
                bean.setThreadLastPostDate(resultSet.getTimestamp("ThreadLastPostDate"));
                bean.setThreadType(resultSet.getInt("ThreadType"));
                bean.setThreadOption(resultSet.getInt("ThreadOption"));
                bean.setThreadStatus(resultSet.getInt("ThreadStatus"));
                bean.setThreadHasPoll(resultSet.getInt("ThreadHasPoll"));
                bean.setThreadViewCount(resultSet.getInt("ThreadViewCount"));
                bean.setThreadReplyCount(resultSet.getInt("ThreadReplyCount"));
                bean.setThreadIcon(resultSet.getString("ThreadIcon"));
                bean.setThreadDuration(resultSet.getInt("ThreadDuration"));
                bean.setReferenceThreadID(resultSet.getInt("ReferenceThreadID"));
                retValue.add(bean);
            }
            return retValue;
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.getBeans_withSortSupport_limit_noscroll.");
        } finally {
            DBUtils.closeResultSet(resultSet);
            DBUtils.resetStatement(statement);
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }
    }

    /*
     * Included columns: ThreadID, ForumID, MemberName, LastPostMemberName, ThreadTopic,
     *                   ThreadBody, ThreadVoteCount, ThreadVoteTotalStars, ThreadCreationDate, ThreadLastPostDate,
     *                   ThreadType, ThreadOption, ThreadStatus, ThreadHasPoll, ThreadViewCount,
     *                   ThreadReplyCount, ThreadIcon, ThreadDuration, ReferenceThreadID
     * Excluded columns:
     */
    private Collection getBeans_withSortSupport_limit_general(int offset, int rowsToReturn, String sort, String order, boolean enable)
            throws IllegalArgumentException, DatabaseException {

        if (offset < 0) throw new IllegalArgumentException("The offset < 0 is not allowed.");
        if (rowsToReturn <= 0) throw new IllegalArgumentException("The rowsToReturn <= 0 is not allowed.");

        if ((!sort.equals("ThreadLastPostDate")) &&
                (!sort.equals("ThreadCreationDate")) &&
                (!sort.equals("MemberName")) &&
                (!sort.equals("ThreadTopic")) &&
                (!sort.equals("ThreadID")) &&
                (!sort.equals("ThreadReplyCount")) &&
                (!sort.equals("ForumID")) &&
                (!sort.equals("ThreadViewCount"))) {
            throw new IllegalArgumentException("Cannot sort, reason: dont understand the criteria '" + sort + "'.");
        }

        if ((!order.equals("ASC")) &&
                (!order.equals("DESC"))) {
            throw new IllegalArgumentException("Cannot sort, reason: dont understand the order '" + order + "'.");
        }

        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;
        Collection retValue = new ArrayList();
        StringBuffer sql = new StringBuffer(512);
        sql.append("SELECT ThreadID, ForumID, MemberName, LastPostMemberName, ThreadTopic, ThreadBody, ThreadVoteCount, ThreadVoteTotalStars, ThreadCreationDate, ThreadLastPostDate, ThreadType, ThreadOption, ThreadStatus, ThreadHasPoll, ThreadViewCount, ThreadReplyCount, ThreadIcon, ThreadDuration, ReferenceThreadID");
        sql.append(" FROM " + TABLE_NAME);
        if (enable) {
            sql.append(" WHERE ThreadStatus <> 1 ");
        } else {// disable
            sql.append(" WHERE ThreadStatus = 1 ");
        }
        sql.append(" ORDER BY " + sort + " " + order);// ColumnName, ASC|DESC
        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString(), ResultSet.TYPE_SCROLL_INSENSITIVE, ResultSet.CONCUR_READ_ONLY);
            statement.setMaxRows(offset + rowsToReturn);
            try {
                statement.setFetchSize(rowsToReturn);
            } catch (SQLException sqle) {
                //do nothing, postgreSQL doesnt support this method
            }
            resultSet = statement.executeQuery();
            boolean loop = resultSet.absolute(offset + 1);// the absolute method begin with 1 instead of 0 as in the LIMIT clause
            while (loop) {
                ThreadBean bean = new ThreadBean();
                bean.setThreadID(resultSet.getInt("ThreadID"));
                bean.setForumID(resultSet.getInt("ForumID"));
                bean.setMemberName(resultSet.getString("MemberName"));
                bean.setLastPostMemberName(resultSet.getString("LastPostMemberName"));
                bean.setThreadTopic(resultSet.getString("ThreadTopic"));
                bean.setThreadBody(resultSet.getString("ThreadBody"));
                bean.setThreadVoteCount(resultSet.getInt("ThreadVoteCount"));
                bean.setThreadVoteTotalStars(resultSet.getInt("ThreadVoteTotalStars"));
                bean.setThreadCreationDate(resultSet.getTimestamp("ThreadCreationDate"));
                bean.setThreadLastPostDate(resultSet.getTimestamp("ThreadLastPostDate"));
                bean.setThreadType(resultSet.getInt("ThreadType"));
                bean.setThreadOption(resultSet.getInt("ThreadOption"));
                bean.setThreadStatus(resultSet.getInt("ThreadStatus"));
                bean.setThreadHasPoll(resultSet.getInt("ThreadHasPoll"));
                bean.setThreadViewCount(resultSet.getInt("ThreadViewCount"));
                bean.setThreadReplyCount(resultSet.getInt("ThreadReplyCount"));
                bean.setThreadIcon(resultSet.getString("ThreadIcon"));
                bean.setThreadDuration(resultSet.getInt("ThreadDuration"));
                bean.setReferenceThreadID(resultSet.getInt("ReferenceThreadID"));
                retValue.add(bean);
                if (retValue.size() == rowsToReturn) break;// Fix the Sybase bug
                loop = resultSet.next();
            }//while
            return retValue;
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.getBeans_withSortSupport_limit_general.");
        } finally {
            DBUtils.closeResultSet(resultSet);
            DBUtils.resetStatement(statement);
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }
    }

    public Collection getEnableBeans_inForum_withSortSupport_limit(int forumID, int offset, int rowsToReturn, String sort, String order)
            throws IllegalArgumentException, DatabaseException {

        if (DBUtils.getDatabaseType() == DBUtils.DATABASE_MYSQL) {
            return getBeans_inForum_withSortSupport_limit_mysql(forumID, offset, rowsToReturn, sort, order, true);
        } else if (DBUtils.getDatabaseType() == DBUtils.DATABASE_NOSCROLL) {
            return getBeans_inForum_withSortSupport_limit_noscroll(forumID, offset, rowsToReturn, sort, order, true);
        }
        return getBeans_inForum_withSortSupport_limit_general(forumID, offset, rowsToReturn, sort, order, true);
    }

    public Collection getDisableBeans_inForum_withSortSupport_limit(int forumID, int offset, int rowsToReturn, String sort, String order)
            throws IllegalArgumentException, DatabaseException {

        if (DBUtils.getDatabaseType() == DBUtils.DATABASE_MYSQL) {
            return getBeans_inForum_withSortSupport_limit_mysql(forumID, offset, rowsToReturn, sort, order, false);
        } else if (DBUtils.getDatabaseType() == DBUtils.DATABASE_NOSCROLL) {
            return getBeans_inForum_withSortSupport_limit_noscroll(forumID, offset, rowsToReturn, sort, order, false);
        }
        return getBeans_inForum_withSortSupport_limit_general(forumID, offset, rowsToReturn, sort, order, false);
    }

    /*
     * Included columns: ThreadID, MemberName, LastPostMemberName, ThreadTopic, ThreadBody,
     *                   ThreadVoteCount, ThreadVoteTotalStars, ThreadCreationDate, ThreadLastPostDate, ThreadType,
     *                   ThreadOption, ThreadStatus, ThreadHasPoll, ThreadViewCount, ThreadReplyCount,
     *                   ThreadIcon, ThreadDuration, ReferenceThreadID
     * Excluded columns: ForumID
     */
    /**
     * Note: This is a customized method
     */
    private Collection getBeans_inForum_withSortSupport_limit_mysql(int forumID, int offset, int rowsToReturn, String sort, String order, boolean enable)
            throws IllegalArgumentException, DatabaseException {

        if (offset < 0) throw new IllegalArgumentException("The offset < 0 is not allowed.");
        if (rowsToReturn <= 0) throw new IllegalArgumentException("The rowsToReturn <= 0 is not allowed.");

        if ((!sort.equals("ThreadLastPostDate")) &&
                (!sort.equals("ThreadCreationDate")) &&
                (!sort.equals("MemberName")) &&
                (!sort.equals("ThreadTopic")) &&
                (!sort.equals("ThreadID")) &&
                (!sort.equals("ThreadReplyCount")) &&
                (!sort.equals("ThreadViewCount"))) {
            throw new IllegalArgumentException("Cannot sort, reason: dont understand the criteria '" + sort + "'.");
        }

        if ((!order.equals("ASC")) &&
                (!order.equals("DESC"))) {
            throw new IllegalArgumentException("Cannot sort, reason: dont understand the order '" + order + "'.");
        }

        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;
        Collection retValue = new ArrayList();
        StringBuffer sql = new StringBuffer(512);
        sql.append("SELECT ThreadID, MemberName, LastPostMemberName, ThreadTopic, ThreadBody, ThreadVoteCount, ThreadVoteTotalStars, ThreadCreationDate, ThreadLastPostDate, ThreadType, ThreadOption, ThreadStatus, ThreadHasPoll, ThreadViewCount, ThreadReplyCount, ThreadIcon, ThreadDuration, ReferenceThreadID");
        sql.append(" FROM " + TABLE_NAME);
        sql.append(" WHERE ForumID = ?");
        if (enable) {
            sql.append(" AND ThreadStatus <> 1 ");
        } else {//disable
            sql.append(" AND ThreadStatus = 1 ");
        }
        sql.append(" ORDER BY " + sort + " " + order);// ColumnName, ASC|DESC
        sql.append(" LIMIT ?, ?");
        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString());
            statement.setInt(1, forumID);
            statement.setInt(2, offset);
            statement.setInt(3, rowsToReturn);
            resultSet = statement.executeQuery();
            while (resultSet.next()) {
                ThreadBean bean = new ThreadBean();
                bean.setThreadID(resultSet.getInt("ThreadID"));
                bean.setForumID(forumID);
                bean.setMemberName(resultSet.getString("MemberName"));
                bean.setLastPostMemberName(resultSet.getString("LastPostMemberName"));
                bean.setThreadTopic(resultSet.getString("ThreadTopic"));
                bean.setThreadBody(resultSet.getString("ThreadBody"));
                bean.setThreadVoteCount(resultSet.getInt("ThreadVoteCount"));
                bean.setThreadVoteTotalStars(resultSet.getInt("ThreadVoteTotalStars"));
                bean.setThreadCreationDate(resultSet.getTimestamp("ThreadCreationDate"));
                bean.setThreadLastPostDate(resultSet.getTimestamp("ThreadLastPostDate"));
                bean.setThreadType(resultSet.getInt("ThreadType"));
                bean.setThreadOption(resultSet.getInt("ThreadOption"));
                bean.setThreadStatus(resultSet.getInt("ThreadStatus"));
                bean.setThreadHasPoll(resultSet.getInt("ThreadHasPoll"));
                bean.setThreadViewCount(resultSet.getInt("ThreadViewCount"));
                bean.setThreadReplyCount(resultSet.getInt("ThreadReplyCount"));
                bean.setThreadIcon(resultSet.getString("ThreadIcon"));
                bean.setThreadDuration(resultSet.getInt("ThreadDuration"));
                bean.setReferenceThreadID(resultSet.getInt("ReferenceThreadID"));
                retValue.add(bean);
            }
            return retValue;
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.getBeans_inForum_withSortSupport_limit_mysql.");
        } finally {
            DBUtils.closeResultSet(resultSet);
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }
    }

    /*
     * Included columns: ThreadID, MemberName, LastPostMemberName, ThreadTopic, ThreadBody,
     *                   ThreadVoteCount, ThreadVoteTotalStars, ThreadCreationDate, ThreadLastPostDate, ThreadType,
     *                   ThreadOption, ThreadStatus, ThreadHasPoll, ThreadViewCount, ThreadReplyCount,
     *                   ThreadIcon, ThreadDuration, ReferenceThreadID
     * Excluded columns: ForumID
     */
    /**
     * Note: This is a customized method
     */
    private Collection getBeans_inForum_withSortSupport_limit_noscroll(int forumID, int offset, int rowsToReturn, String sort, String order, boolean enable)
            throws IllegalArgumentException, DatabaseException {

        if (offset < 0) throw new IllegalArgumentException("The offset < 0 is not allowed.");
        if (rowsToReturn <= 0) throw new IllegalArgumentException("The rowsToReturn <= 0 is not allowed.");

        if ((!sort.equals("ThreadLastPostDate")) &&
                (!sort.equals("ThreadCreationDate")) &&
                (!sort.equals("MemberName")) &&
                (!sort.equals("ThreadTopic")) &&
                (!sort.equals("ThreadID")) &&
                (!sort.equals("ThreadReplyCount")) &&
                (!sort.equals("ThreadViewCount"))) {
            throw new IllegalArgumentException("Cannot sort, reason: dont understand the criteria '" + sort + "'.");
        }

        if ((!order.equals("ASC")) &&
                (!order.equals("DESC"))) {
            throw new IllegalArgumentException("Cannot sort, reason: dont understand the order '" + order + "'.");
        }

        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;
        Collection retValue = new ArrayList();
        StringBuffer sql = new StringBuffer(512);
        sql.append("SELECT ThreadID, MemberName, LastPostMemberName, ThreadTopic, ThreadBody, ThreadVoteCount, ThreadVoteTotalStars, ThreadCreationDate, ThreadLastPostDate, ThreadType, ThreadOption, ThreadStatus, ThreadHasPoll, ThreadViewCount, ThreadReplyCount, ThreadIcon, ThreadDuration, ReferenceThreadID");
        sql.append(" FROM " + TABLE_NAME);
        sql.append(" WHERE ForumID = ?");
        if (enable) {
            sql.append(" AND ThreadStatus <> 1 ");
        } else {//disable
            sql.append(" AND ThreadStatus = 1 ");
        }
        sql.append(" ORDER BY " + sort + " " + order);// ColumnName, ASC|DESC
        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString());
            statement.setMaxRows(offset + rowsToReturn);
            statement.setInt(1, forumID);
            resultSet = statement.executeQuery();
            int rowIndex = -1;
            while (resultSet.next()) {
                rowIndex++;
                if (rowIndex < offset) continue;
                ThreadBean bean = new ThreadBean();
                bean.setThreadID(resultSet.getInt("ThreadID"));
                bean.setForumID(forumID);
                bean.setMemberName(resultSet.getString("MemberName"));
                bean.setLastPostMemberName(resultSet.getString("LastPostMemberName"));
                bean.setThreadTopic(resultSet.getString("ThreadTopic"));
                bean.setThreadBody(resultSet.getString("ThreadBody"));
                bean.setThreadVoteCount(resultSet.getInt("ThreadVoteCount"));
                bean.setThreadVoteTotalStars(resultSet.getInt("ThreadVoteTotalStars"));
                bean.setThreadCreationDate(resultSet.getTimestamp("ThreadCreationDate"));
                bean.setThreadLastPostDate(resultSet.getTimestamp("ThreadLastPostDate"));
                bean.setThreadType(resultSet.getInt("ThreadType"));
                bean.setThreadOption(resultSet.getInt("ThreadOption"));
                bean.setThreadStatus(resultSet.getInt("ThreadStatus"));
                bean.setThreadHasPoll(resultSet.getInt("ThreadHasPoll"));
                bean.setThreadViewCount(resultSet.getInt("ThreadViewCount"));
                bean.setThreadReplyCount(resultSet.getInt("ThreadReplyCount"));
                bean.setThreadIcon(resultSet.getString("ThreadIcon"));
                bean.setThreadDuration(resultSet.getInt("ThreadDuration"));
                bean.setReferenceThreadID(resultSet.getInt("ReferenceThreadID"));
                retValue.add(bean);
            }
            return retValue;
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.getBeans_inForum_withSortSupport_limit_noscroll.");
        } finally {
            DBUtils.closeResultSet(resultSet);
            DBUtils.resetStatement(statement);
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }
    }

    /*
     * Included columns: ThreadID, MemberName, LastPostMemberName, ThreadTopic, ThreadBody,
     *                   ThreadVoteCount, ThreadVoteTotalStars, ThreadCreationDate, ThreadLastPostDate, ThreadType,
     *                   ThreadOption, ThreadStatus, ThreadHasPoll, ThreadViewCount, ThreadReplyCount,
     *                   ThreadIcon, ThreadDuration, ReferenceThreadID
     * Excluded columns: ForumID
     */
    /**
     * Note: This is a customized method
     */
    private Collection getBeans_inForum_withSortSupport_limit_general(int forumID, int offset, int rowsToReturn, String sort, String order, boolean enable)
            throws IllegalArgumentException, DatabaseException {

        if (offset < 0) throw new IllegalArgumentException("The offset < 0 is not allowed.");
        if (rowsToReturn <= 0) throw new IllegalArgumentException("The rowsToReturn <= 0 is not allowed.");

        if ((!sort.equals("ThreadLastPostDate")) &&
                (!sort.equals("ThreadCreationDate")) &&
                (!sort.equals("MemberName")) &&
                (!sort.equals("ThreadTopic")) &&
                (!sort.equals("ThreadID")) &&
                (!sort.equals("ThreadReplyCount")) &&
                (!sort.equals("ThreadViewCount"))) {
            throw new IllegalArgumentException("Cannot sort, reason: dont understand the criteria '" + sort + "'.");
        }

        if ((!order.equals("ASC")) &&
                (!order.equals("DESC"))) {
            throw new IllegalArgumentException("Cannot sort, reason: dont understand the order '" + order + "'.");
        }

        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;
        Collection retValue = new ArrayList();
        StringBuffer sql = new StringBuffer(512);
        sql.append("SELECT ThreadID, MemberName, LastPostMemberName, ThreadTopic, ThreadBody, ThreadVoteCount, ThreadVoteTotalStars, ThreadCreationDate, ThreadLastPostDate, ThreadType, ThreadOption, ThreadStatus, ThreadHasPoll, ThreadViewCount, ThreadReplyCount, ThreadIcon, ThreadDuration, ReferenceThreadID");
        sql.append(" FROM " + TABLE_NAME);
        sql.append(" WHERE ForumID = ?");
        if (enable) {
            sql.append(" AND ThreadStatus <> 1 ");
        } else {//disable
            sql.append(" AND ThreadStatus = 1 ");
        }
        sql.append(" ORDER BY " + sort + " " + order);// ColumnName, ASC|DESC
        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString(), ResultSet.TYPE_SCROLL_INSENSITIVE, ResultSet.CONCUR_READ_ONLY);
            statement.setInt(1, forumID);
            statement.setMaxRows(offset + rowsToReturn);
            try {
                statement.setFetchSize(rowsToReturn);
            } catch (SQLException sqle) {
                //do nothing, postgreSQL doesnt support this method
            }
            resultSet = statement.executeQuery();
            boolean loop = resultSet.absolute(offset + 1);// the absolute method begin with 1 instead of 0 as in the LIMIT clause
            while (loop) {
                ThreadBean bean = new ThreadBean();
                bean.setThreadID(resultSet.getInt("ThreadID"));
                bean.setForumID(forumID);
                bean.setMemberName(resultSet.getString("MemberName"));
                bean.setLastPostMemberName(resultSet.getString("LastPostMemberName"));
                bean.setThreadTopic(resultSet.getString("ThreadTopic"));
                bean.setThreadBody(resultSet.getString("ThreadBody"));
                bean.setThreadVoteCount(resultSet.getInt("ThreadVoteCount"));
                bean.setThreadVoteTotalStars(resultSet.getInt("ThreadVoteTotalStars"));
                bean.setThreadCreationDate(resultSet.getTimestamp("ThreadCreationDate"));
                bean.setThreadLastPostDate(resultSet.getTimestamp("ThreadLastPostDate"));
                bean.setThreadType(resultSet.getInt("ThreadType"));
                bean.setThreadOption(resultSet.getInt("ThreadOption"));
                bean.setThreadStatus(resultSet.getInt("ThreadStatus"));
                bean.setThreadHasPoll(resultSet.getInt("ThreadHasPoll"));
                bean.setThreadViewCount(resultSet.getInt("ThreadViewCount"));
                bean.setThreadReplyCount(resultSet.getInt("ThreadReplyCount"));
                bean.setThreadIcon(resultSet.getString("ThreadIcon"));
                bean.setThreadDuration(resultSet.getInt("ThreadDuration"));
                bean.setReferenceThreadID(resultSet.getInt("ReferenceThreadID"));
                retValue.add(bean);
                if (retValue.size() == rowsToReturn) break;// Fix the Sybase bug
                loop = resultSet.next();
            }//while
            return retValue;
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.getBeans_inForum_withSortSupport_limit_general.");
        } finally {
            DBUtils.closeResultSet(resultSet);
            DBUtils.resetStatement(statement);
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }
    }

    /*
     * Included columns: ForumID
     */
    public void update_ForumID(int threadID, // primary key
                               int forumID)
            throws ObjectNotFoundException, DatabaseException, ForeignKeyNotFoundException {

        try {
            // @todo: modify the parameter list as needed
            // If this method does not change the foreign key columns, you can comment this block of code.
            DAOFactory.getForumDAO().findByPrimaryKey(forumID);
        } catch (ObjectNotFoundException e) {
            throw new ForeignKeyNotFoundException("Foreign key refers to table 'Forum' does not exist. Cannot update table 'Thread'.");
        }

        Connection connection = null;
        PreparedStatement statement = null;
        StringBuffer sql = new StringBuffer(512);
        sql.append("UPDATE " + TABLE_NAME + " SET ForumID = ?");
        sql.append(" WHERE ThreadID = ?");
        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString());

            // // column(s) to update
            statement.setInt(1, forumID);

            // primary key column(s)
            statement.setInt(2, threadID);

            if (statement.executeUpdate() != 1) {
                throw new ObjectNotFoundException("Cannot update table Thread where primary key = (" + threadID + ").");
            }
            m_dirty = true;
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.update_ForumID.");
        } finally {
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }
    }

    /*
     * Included columns: ThreadType
     */
    public void update_Type(int threadID, // primary key
                               int threadType)
            throws ObjectNotFoundException, DatabaseException, ForeignKeyNotFoundException {

        Connection connection = null;
        PreparedStatement statement = null;
        StringBuffer sql = new StringBuffer(512);
        sql.append("UPDATE " + TABLE_NAME + " SET ThreadType = ?");
        sql.append(" WHERE ThreadID = ?");
        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString());

            // // column(s) to update
            statement.setInt(1, threadType);

            // primary key column(s)
            statement.setInt(2, threadID);

            if (statement.executeUpdate() != 1) {
                throw new ObjectNotFoundException("Cannot update table Thread where primary key = (" + threadID + ").");
            }
            m_dirty = true;
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.update_Type.");
        } finally {
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }
    }

    /*
     * Included columns: ThreadStatus
     */
    public void update_ThreadStatus(int threadID, // primary key
                                    int threadStatus)
            throws ObjectNotFoundException, DatabaseException {

        ThreadBean.validateThreadStatus(threadStatus);

        Connection connection = null;
        PreparedStatement statement = null;
        StringBuffer sql = new StringBuffer(512);
        sql.append("UPDATE " + TABLE_NAME + " SET ThreadStatus = ?");
        sql.append(" WHERE ThreadID = ?");
        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString());

            // // column(s) to update
            statement.setInt(1, threadStatus);

            // primary key column(s)
            statement.setInt(2, threadID);

            if (statement.executeUpdate() != 1) {
                throw new ObjectNotFoundException("Cannot update table Thread where primary key = (" + threadID + ").");
            }
            m_dirty = true;
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.update_ThreadStatus.");
        } finally {
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }
    }

    /**
     * This method should be call only when we can make sure that threadID is in database
     */
    public void increaseViewCount(int threadID)
            throws DatabaseException, ObjectNotFoundException {

        Connection connection = null;
        PreparedStatement statement = null;
        String sql = "UPDATE " + TABLE_NAME + " SET ThreadViewCount = ThreadViewCount + 1 WHERE ThreadID = ?";
        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql);
            statement.setInt(1, threadID);
            if (statement.executeUpdate() != 1) {
                throw new ObjectNotFoundException("Cannot update the ThreadViewCount in table Thread. Please contact Web site Administrator.");
            }
            //@todo: coi lai cho nay
            // ATTENTION !!!
            setDirty(true);
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error occured when update Thread: column name = ThreadViewCount.");
        } finally {
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }
    }

    public void updateReplyCount(int threadID, // primary key
                                 int threadReplyCount)
            throws IllegalArgumentException, DatabaseException, ObjectNotFoundException {

        if (threadReplyCount < 0) {
            throw new IllegalArgumentException("Cannot update a negative reply count.");
        }

        Connection connection = null;
        PreparedStatement statement = null;
        StringBuffer sql = new StringBuffer(512);
        sql.append("UPDATE " + TABLE_NAME + " SET ThreadReplyCount = ?");
        sql.append(" WHERE ThreadID = ?");
        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString());

            // // column(s) to update
            statement.setInt(1, threadReplyCount);

            // primary key column(s)
            statement.setInt(2, threadID);

            if (statement.executeUpdate() != 1) {
                throw new ObjectNotFoundException("Cannot update table Thread where primary key = (" + threadID + ").");
            }
            setDirty(true);
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.updateThreadReplyCount.");
        } finally {
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }
    }

    public void updateVoteCount(int threadID, // primary key
                                 int threadVoteCount,
                                 int threadVoteTotalStars)
            throws IllegalArgumentException, DatabaseException, ObjectNotFoundException {

        if (threadVoteCount < 0) {
            throw new IllegalArgumentException("Cannot update a negative vote count.");
        }

        Connection connection = null;
        PreparedStatement statement = null;
        StringBuffer sql = new StringBuffer(512);
        sql.append("UPDATE " + TABLE_NAME + " SET ThreadVoteCount = ?, ThreadVoteTotalStars = ?");
        sql.append(" WHERE ThreadID = ?");
        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString());

            // // column(s) to update
            statement.setInt(1, threadVoteCount);
            statement.setInt(2, threadVoteTotalStars);


            // primary key column(s)
            statement.setInt(3, threadID);

            if (statement.executeUpdate() != 1) {
                throw new ObjectNotFoundException("Cannot update table Thread where primary key = (" + threadID + ").");
            }
            setDirty(true);
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.updateThreadVoteCount.");
        } finally {
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }
    }

    public int getPreviousEnableThread(int forumID, int threadID)
            throws DatabaseException, AssertionException {

        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;
        String sql = "SELECT MAX(ThreadID) FROM " + TABLE_NAME + " WHERE ThreadID < ? AND ForumID = ? AND ThreadStatus <> 1 ";
        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql);
            statement.setInt(1, threadID);
            statement.setInt(2, forumID);
            resultSet = statement.executeQuery();
            if (!resultSet.next()) {
                /** @todo I am sure that this will not happen in MySql, should check other DBMS */
                throw new AssertionException("Cannot get the previous thread of the thread you requested: ThreadID = " + threadID);
            }
            return resultSet.getInt(1);
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("There is an error when trying to get a previous thread in 'Thread' table.");
        } finally {
            DBUtils.closeResultSet(resultSet);
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }
    }

    public int getNextEnableThread(int forumID, int threadID)
            throws DatabaseException, AssertionException {

        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;
        String sql = "SELECT MIN(ThreadID) FROM " + TABLE_NAME + " WHERE ThreadID > ? AND ForumID = ? AND ThreadStatus <> 1 ";
        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql);
            statement.setInt(1, threadID);
            statement.setInt(2, forumID);
            resultSet = statement.executeQuery();
            if (!resultSet.next()) {
                /** @todo I am sure that this will not happen in MySql, should check other DBMS */
                throw new AssertionException("Cannot get the next thread of the thread you requested: ThreadID = " + threadID);
            }
            return resultSet.getInt(1);
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("There is an error when trying to get a next thread in 'Thread' table.");
        } finally {
            DBUtils.closeResultSet(resultSet);
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }
    }

    /*
     * Included columns: ThreadID, ForumID, MemberName, LastPostMemberName, ThreadTopic,
     *                   ThreadBody, ThreadVoteCount, ThreadVoteTotalStars, ThreadCreationDate, ThreadLastPostDate,
     *                   ThreadType, ThreadOption, ThreadStatus, ThreadHasPoll, ThreadViewCount,
     *                   ThreadReplyCount, ThreadIcon, ThreadDuration, ReferenceThreadID
     * Excluded columns:
     */
    public Collection getEnableThreads_inGlobal(Timestamp sinceDate)
            throws DatabaseException {

        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;
        Collection retValue = new ArrayList();
        StringBuffer sql = new StringBuffer(512);
        sql.append("SELECT ThreadID, thread.ForumID, MemberName, thread.LastPostMemberName, ThreadTopic, ThreadBody, ThreadVoteCount, ThreadVoteTotalStars, ThreadCreationDate, ThreadLastPostDate, ThreadType, ThreadOption, ThreadStatus, ThreadHasPoll, ThreadViewCount, ThreadReplyCount, ThreadIcon, ThreadDuration, ReferenceThreadID");
        sql.append(" FROM " + TABLE_NAME + " thread, " + ForumDAO.TABLE_NAME + " forum ");
        sql.append(" WHERE thread.ThreadStatus <> 1 AND thread.ForumID = forum.ForumID AND ThreadLastPostDate > ? ");
        sql.append(" ORDER BY forum.CategoryID ASC, thread.ForumID ASC ");
        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString());
            statement.setTimestamp(1, sinceDate);
            resultSet = statement.executeQuery();
            while (resultSet.next()) {
                ThreadBean bean = new ThreadBean();
                bean.setThreadID(resultSet.getInt("ThreadID"));
                bean.setForumID(resultSet.getInt("ForumID"));
                bean.setMemberName(resultSet.getString("MemberName"));
                bean.setLastPostMemberName(resultSet.getString("LastPostMemberName"));
                bean.setThreadTopic(resultSet.getString("ThreadTopic"));
                bean.setThreadBody(resultSet.getString("ThreadBody"));
                bean.setThreadVoteCount(resultSet.getInt("ThreadVoteCount"));
                bean.setThreadVoteTotalStars(resultSet.getInt("ThreadVoteTotalStars"));
                bean.setThreadCreationDate(resultSet.getTimestamp("ThreadCreationDate"));
                bean.setThreadLastPostDate(resultSet.getTimestamp("ThreadLastPostDate"));
                bean.setThreadType(resultSet.getInt("ThreadType"));
                bean.setThreadOption(resultSet.getInt("ThreadOption"));
                bean.setThreadStatus(resultSet.getInt("ThreadStatus"));
                bean.setThreadHasPoll(resultSet.getInt("ThreadHasPoll"));
                bean.setThreadViewCount(resultSet.getInt("ThreadViewCount"));
                bean.setThreadReplyCount(resultSet.getInt("ThreadReplyCount"));
                bean.setThreadIcon(resultSet.getString("ThreadIcon"));
                bean.setThreadDuration(resultSet.getInt("ThreadDuration"));
                bean.setReferenceThreadID(resultSet.getInt("ReferenceThreadID"));
                retValue.add(bean);
            }
            return retValue;
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.getEnableThreads_inGlobal.");
        } finally {
            DBUtils.closeResultSet(resultSet);
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }
    }

    /*
     * Included columns: ThreadID, ForumID, MemberName, LastPostMemberName, ThreadTopic,
     *                   ThreadBody, ThreadVoteCount, ThreadVoteTotalStars, ThreadCreationDate, ThreadLastPostDate,
     *                   ThreadType, ThreadOption, ThreadStatus, ThreadHasPoll, ThreadViewCount,
     *                   ThreadReplyCount, ThreadIcon, ThreadDuration, ReferenceThreadID
     * Excluded columns:
     */
    public Collection getEnableThreads_inCategory(int categoryID, Timestamp sinceDate)
            throws DatabaseException {

        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;
        Collection retValue = new ArrayList();
        StringBuffer sql = new StringBuffer(512);
        sql.append("SELECT ThreadID, thread.ForumID, MemberName, thread.LastPostMemberName, ThreadTopic, ThreadBody, ThreadVoteCount, ThreadVoteTotalStars, ThreadCreationDate, ThreadLastPostDate, ThreadType, ThreadOption, ThreadStatus, ThreadHasPoll, ThreadViewCount, ThreadReplyCount, ThreadIcon, ThreadDuration, ReferenceThreadID");
        sql.append(" FROM " + TABLE_NAME + " thread, " + ForumDAO.TABLE_NAME + " forum ");
        sql.append(" WHERE thread.ThreadStatus <> 1 AND thread.ForumID = forum.ForumID AND forum.CategoryID = ? AND ThreadLastPostDate > ? ");
        sql.append(" ORDER BY thread.ForumID ASC ");
        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString());
            statement.setInt(1, categoryID);
            statement.setTimestamp(2, sinceDate);
            resultSet = statement.executeQuery();
            while (resultSet.next()) {
                ThreadBean bean = new ThreadBean();
                bean.setThreadID(resultSet.getInt("ThreadID"));
                bean.setForumID(resultSet.getInt("ForumID"));
                bean.setMemberName(resultSet.getString("MemberName"));
                bean.setLastPostMemberName(resultSet.getString("LastPostMemberName"));
                bean.setThreadTopic(resultSet.getString("ThreadTopic"));
                bean.setThreadBody(resultSet.getString("ThreadBody"));
                bean.setThreadVoteCount(resultSet.getInt("ThreadVoteCount"));
                bean.setThreadVoteTotalStars(resultSet.getInt("ThreadVoteTotalStars"));
                bean.setThreadCreationDate(resultSet.getTimestamp("ThreadCreationDate"));
                bean.setThreadLastPostDate(resultSet.getTimestamp("ThreadLastPostDate"));
                bean.setThreadType(resultSet.getInt("ThreadType"));
                bean.setThreadOption(resultSet.getInt("ThreadOption"));
                bean.setThreadStatus(resultSet.getInt("ThreadStatus"));
                bean.setThreadHasPoll(resultSet.getInt("ThreadHasPoll"));
                bean.setThreadViewCount(resultSet.getInt("ThreadViewCount"));
                bean.setThreadReplyCount(resultSet.getInt("ThreadReplyCount"));
                bean.setThreadIcon(resultSet.getString("ThreadIcon"));
                bean.setThreadDuration(resultSet.getInt("ThreadDuration"));
                bean.setReferenceThreadID(resultSet.getInt("ReferenceThreadID"));
                retValue.add(bean);
            }
            return retValue;
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.getEnableThreads_inCategory.");
        } finally {
            DBUtils.closeResultSet(resultSet);
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }
    }

    public Map getCompetitionThreads_perReferences_inForum(int forumID, String fromDate, String toDate, MVNForumPermission permission, boolean classEval)
            throws AssertionException, DatabaseException, SQLException {

        Map competitionMap = new LinkedHashMap();
        Collection colForumID = getForumIDs(forumID, permission);
        if (colForumID.size() == 0) return competitionMap;
        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;
        StringBuffer sql = new StringBuffer(512);
        //sql.append(" SELECT B.threadID, substr(A.FormFields,instr(A.FormFields,'Priority=')+9,instr(A.FormFields,'&')-10)");
        sql.append(" SELECT B.threadID, substring(A.FormFields,locate('References=',A.FormFields)+11,locate('&',concat(A.FormFields,'&'),locate('References=',A.FormFields))-locate('References=',A.FormFields)-11)");
        sql.append(" FROM " + TABLE_NAME + " B, " + PostDAO.TABLE_NAME + " A," + ForumDAO.TABLE_NAME + " C");
        sql.append(" WHERE B.ThreadStatus != " + ThreadBean.THREAD_STATUS_DISABLED);
        sql.append(" AND B.ThreadStatus = " + ThreadBean.THREAD_STATUS_CLOSED);
        sql.append(" AND B.ThreadStatus != " + ThreadBean.THREAD_STATUS_DELETE);
        sql.append(" AND B.ThreadID = A.ThreadID");
        sql.append(" AND B.ForumID = C.ForumID");
        sql.append(" AND C.ForumType = " + ForumBean.FORUM_TYPE_COMPETITION);
        sql.append(" AND (B.ThreadType & " + ThreadBean.THREAD_TYPE_COMPETITION + ") = " + ThreadBean.THREAD_TYPE_COMPETITION);
        sql.append(" AND A.ParentPostID = 0");
        Integer cForumID = null;
        int i = 0;
        if (colForumID.size() != 0) sql.append(" AND (");
        for (Iterator iter = colForumID.iterator(); iter.hasNext();) {
            cForumID = (Integer) iter.next();
            if (i == 0)
                sql.append("B.ForumID = " + cForumID.intValue());
            else
                sql.append(" OR B.ForumID = " + cForumID.intValue());
            i++;
        }
        if (colForumID.size() != 0) sql.append(")");
        //sql.append(" AND B.ThreadCreationDate >= to_date('" + fromDate + "','dd.mm.yyyy')");
        //sql.append(" AND B.ThreadCreationDate <= to_date('" + toDate + "','dd.mm.yyyy')");
        sql.append(" AND B.ThreadCreationDate >= '" + DateUtil.getDateYYYYMMDD(fromDate) + "'");
        sql.append(" AND B.ThreadCreationDate <= '" + DateUtil.getDateYYYYMMDD(toDate) + "'");
        //sql.append(" ORDER BY substr(A.FormFields,instr(A.FormFields,'Priority=')+9,instr(A.FormFields,'&')-10)");
        if (classEval)
            sql.append(" ORDER BY substring(A.FormFields,locate('References=',A.FormFields)+11,locate('&',concat(A.FormFields,'&'),locate('References=',A.FormFields))-locate('References=',A.FormFields)-11), (select CASE B.ThreadVoteCount WHEN 0 THEN 0 ELSE (B.ThreadVoteTotalStars*10 / B.ThreadVoteCount) end) DESC, B.ThreadVoteCount DESC");
        else
            sql.append(" ORDER BY (select CASE B.ThreadVoteCount WHEN 0 THEN 0 ELSE (B.ThreadVoteTotalStars*10 / B.ThreadVoteCount) end) DESC, B.ThreadVoteCount DESC");

        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString());
            resultSet = statement.executeQuery();
            while (resultSet.next()) {
                int threadID = resultSet.getInt(1);
                String references = resultSet.getString(2);
                if (references == null) references = "no";
                competitionMap.put(new Integer(threadID), references);
            }
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.getCompetitionThreads_perReferences_inForum.");
        } finally {
            DBUtils.closeResultSet(resultSet);
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }

        return competitionMap;
    }

    public Collection getTitleThreads_perPriority_inForum(int forumID, MVNForumPermission permission)
            throws AssertionException, DatabaseException, SQLException {

        Collection titleCol = new ArrayList();
        Collection colForumID = getForumIDs(forumID, permission);
        if (colForumID.size() == 0) return titleCol;
        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;
        StringBuffer sql = new StringBuffer(512);
        sql.append(" SELECT B.threadID, substring(A.FormFields,locate('Priority=',A.FormFields)+9,locate('&',concat(A.FormFields,'&'),locate('Priority=',A.FormFields))-locate('Priority=',A.FormFields)-9)");
        sql.append(" FROM " + TABLE_NAME + " B, " + PostDAO.TABLE_NAME + " A," + ForumDAO.TABLE_NAME + " C");
        sql.append(" WHERE B.ThreadStatus != " + ThreadBean.THREAD_STATUS_DISABLED);
        sql.append(" AND B.ThreadStatus = " + ThreadBean.THREAD_STATUS_CLOSED);
        sql.append(" AND B.ThreadStatus != " + ThreadBean.THREAD_STATUS_DELETE);
        sql.append(" AND B.ThreadID = A.ThreadID");
        sql.append(" AND B.ForumID = C.ForumID");
        sql.append(" AND (B.ThreadType & " + ThreadBean.THREAD_TYPE_TITLE + ") = " + ThreadBean.THREAD_TYPE_TITLE);
        sql.append(" AND A.ParentPostID = 0");
        Integer cForumID = null;
        int i = 0;
        if (colForumID.size() != 0) sql.append(" AND (");
        for (Iterator iter = colForumID.iterator(); iter.hasNext();) {
            cForumID = (Integer) iter.next();
            if (i == 0)
                sql.append("B.ForumID = " + cForumID.intValue());
            else
                sql.append(" OR B.ForumID = " + cForumID.intValue());
            i++;
        }
        if (colForumID.size() != 0) sql.append(")");
        sql.append(" ORDER BY substring(A.FormFields,locate('Priority=',A.FormFields)+9,locate('&',concat(A.FormFields,'&'),locate('Priority=',A.FormFields))-locate('Priority=',A.FormFields)-9)");

        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString());
            resultSet = statement.executeQuery();
            while (resultSet.next()) {
                int threadID = resultSet.getInt(1);
                titleCol.add(new Integer(threadID));
            }
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.getListThreads_perPriority_inForum.");
        } finally {
            DBUtils.closeResultSet(resultSet);
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }

        return titleCol;
    }

    public Collection getListThreads_perPriority_inForum(int forumID, MVNForumPermission permission)
            throws AssertionException, DatabaseException, SQLException {

        Collection titleCol = new ArrayList();
        Collection colForumID = getForumIDs(forumID, permission);
        if (colForumID.size() == 0) return titleCol;
        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;
        StringBuffer sql = new StringBuffer(512);
        sql.append(" SELECT B.threadID, substring(A.FormFields,locate('Priority=',A.FormFields)+9,locate('&',concat(A.FormFields,'&'),locate('Priority=',A.FormFields))-locate('Priority=',A.FormFields)-9)");
        sql.append(" FROM " + TABLE_NAME + " B, " + PostDAO.TABLE_NAME + " A," + ForumDAO.TABLE_NAME + " C");
        sql.append(" WHERE B.ThreadStatus != " + ThreadBean.THREAD_STATUS_DISABLED);
        sql.append(" AND B.ThreadStatus = " + ThreadBean.THREAD_STATUS_CLOSED);
        sql.append(" AND B.ThreadStatus != " + ThreadBean.THREAD_STATUS_DELETE);
        sql.append(" AND B.ThreadID = A.ThreadID");
        sql.append(" AND B.ForumID = C.ForumID");
        sql.append(" AND (B.ThreadType & " + ThreadBean.THREAD_TYPE_LIST + ") = " + ThreadBean.THREAD_TYPE_LIST);
        sql.append(" AND A.ParentPostID = 0");
        Integer cForumID = null;
        int i = 0;
        if (colForumID.size() != 0) sql.append(" AND (");
        for (Iterator iter = colForumID.iterator(); iter.hasNext();) {
            cForumID = (Integer) iter.next();
            if (i == 0)
                sql.append("B.ForumID = " + cForumID.intValue());
            else
                sql.append(" OR B.ForumID = " + cForumID.intValue());
            i++;
        }
        if (colForumID.size() != 0) sql.append(")");
        sql.append(" ORDER BY substring(A.FormFields,locate('Priority=',A.FormFields)+9,locate('&',concat(A.FormFields,'&'),locate('Priority=',A.FormFields))-locate('Priority=',A.FormFields)-9)");

        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString());
            resultSet = statement.executeQuery();
            while (resultSet.next()) {
                int threadID = resultSet.getInt(1);
                titleCol.add(new Integer(threadID));
            }
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.getTitleThreads_perPriority_inForum.");
        } finally {
            DBUtils.closeResultSet(resultSet);
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }

        return titleCol;
    }

    /*
     * Included columns: ThreadID, ForumID, MemberName, LastPostMemberName, ThreadTopic,
     *                   ThreadBody, ThreadVoteCount, ThreadVoteTotalStars, ThreadCreationDate, ThreadLastPostDate,
     *                   ThreadType, ThreadOption, ThreadStatus, ThreadHasPoll, ThreadViewCount,
     *                   ThreadReplyCount, ThreadIcon, ThreadDuration, ReferenceThreadID
     * Excluded columns:
     */
    public Collection getEnableThreads_inForum(int forumID, Timestamp sinceDate)
            throws DatabaseException {

        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;
        Collection retValue = new ArrayList();
        StringBuffer sql = new StringBuffer(512);
        sql.append("SELECT ThreadID, ForumID, MemberName, LastPostMemberName, ThreadTopic, ThreadBody, ThreadVoteCount, ThreadVoteTotalStars, ThreadCreationDate, ThreadLastPostDate, ThreadType, ThreadOption, ThreadStatus, ThreadHasPoll, ThreadViewCount, ThreadReplyCount, ThreadIcon, ThreadDuration, ReferenceThreadID");
        sql.append(" FROM " + TABLE_NAME);
        sql.append(" WHERE ThreadStatus <> 1 AND ForumID = ? AND ThreadLastPostDate > ? ");
        //sql.append(" ORDER BY ColumnName ASC|DESC "); // @todo: uncomment as needed
        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString());
            statement.setInt(1, forumID);
            statement.setTimestamp(2, sinceDate);
            resultSet = statement.executeQuery();
            while (resultSet.next()) {
                ThreadBean bean = new ThreadBean();
                bean.setThreadID(resultSet.getInt("ThreadID"));
                bean.setForumID(resultSet.getInt("ForumID"));
                bean.setMemberName(resultSet.getString("MemberName"));
                bean.setLastPostMemberName(resultSet.getString("LastPostMemberName"));
                bean.setThreadTopic(resultSet.getString("ThreadTopic"));
                bean.setThreadBody(resultSet.getString("ThreadBody"));
                bean.setThreadVoteCount(resultSet.getInt("ThreadVoteCount"));
                bean.setThreadVoteTotalStars(resultSet.getInt("ThreadVoteTotalStars"));
                bean.setThreadCreationDate(resultSet.getTimestamp("ThreadCreationDate"));
                bean.setThreadLastPostDate(resultSet.getTimestamp("ThreadLastPostDate"));
                bean.setThreadType(resultSet.getInt("ThreadType"));
                bean.setThreadOption(resultSet.getInt("ThreadOption"));
                bean.setThreadStatus(resultSet.getInt("ThreadStatus"));
                bean.setThreadHasPoll(resultSet.getInt("ThreadHasPoll"));
                bean.setThreadViewCount(resultSet.getInt("ThreadViewCount"));
                bean.setThreadReplyCount(resultSet.getInt("ThreadReplyCount"));
                bean.setThreadIcon(resultSet.getString("ThreadIcon"));
                bean.setThreadDuration(resultSet.getInt("ThreadDuration"));
                bean.setReferenceThreadID(resultSet.getInt("ReferenceThreadID"));
                retValue.add(bean);
            }
            return retValue;
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.getEnableThreads_inForum.");
        } finally {
            DBUtils.closeResultSet(resultSet);
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }
    }

    /*
     * Included columns: ThreadID, ForumID, MemberName, LastPostMemberName, ThreadTopic,
     *                   ThreadBody, ThreadVoteCount, ThreadVoteTotalStars, ThreadCreationDate, ThreadLastPostDate,
     *                   ThreadType, ThreadOption, ThreadStatus, ThreadHasPoll, ThreadViewCount,
     *                   ThreadReplyCount, ThreadIcon, ThreadDuration, ReferenceThreadID
     * Excluded columns:
     */
    public Collection getEnableThreads_inThread(int threadID, Timestamp sinceDate)
            throws DatabaseException {

        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;
        Collection retValue = new ArrayList();
        StringBuffer sql = new StringBuffer(512);
        sql.append("SELECT ThreadID, ForumID, MemberName, LastPostMemberName, ThreadTopic, ThreadBody, ThreadVoteCount, ThreadVoteTotalStars, ThreadCreationDate, ThreadLastPostDate, ThreadType, ThreadOption, ThreadStatus, ThreadHasPoll, ThreadViewCount, ThreadReplyCount, ThreadIcon, ThreadDuration, ReferenceThreadID");
        sql.append(" FROM " + TABLE_NAME);
        sql.append(" WHERE ThreadStatus <> 1 AND ThreadID = ? AND ThreadLastPostDate > ? ");
        //sql.append(" ORDER BY ColumnName ASC|DESC "); // @todo: uncomment as needed
        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString());
            statement.setInt(1, threadID);
            statement.setTimestamp(2, sinceDate);
            resultSet = statement.executeQuery();
            while (resultSet.next()) {
                ThreadBean bean = new ThreadBean();
                bean.setThreadID(resultSet.getInt("ThreadID"));
                bean.setForumID(resultSet.getInt("ForumID"));
                bean.setMemberName(resultSet.getString("MemberName"));
                bean.setLastPostMemberName(resultSet.getString("LastPostMemberName"));
                bean.setThreadTopic(resultSet.getString("ThreadTopic"));
                bean.setThreadBody(resultSet.getString("ThreadBody"));
                bean.setThreadVoteCount(resultSet.getInt("ThreadVoteCount"));
                bean.setThreadVoteTotalStars(resultSet.getInt("ThreadVoteTotalStars"));
                bean.setThreadCreationDate(resultSet.getTimestamp("ThreadCreationDate"));
                bean.setThreadLastPostDate(resultSet.getTimestamp("ThreadLastPostDate"));
                bean.setThreadType(resultSet.getInt("ThreadType"));
                bean.setThreadOption(resultSet.getInt("ThreadOption"));
                bean.setThreadStatus(resultSet.getInt("ThreadStatus"));
                bean.setThreadHasPoll(resultSet.getInt("ThreadHasPoll"));
                bean.setThreadViewCount(resultSet.getInt("ThreadViewCount"));
                bean.setThreadReplyCount(resultSet.getInt("ThreadReplyCount"));
                bean.setThreadIcon(resultSet.getString("ThreadIcon"));
                bean.setThreadDuration(resultSet.getInt("ThreadDuration"));
                bean.setReferenceThreadID(resultSet.getInt("ReferenceThreadID"));
                retValue.add(bean);
            }
            return retValue;
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.getEnableThreads_inThread.");
        } finally {
            DBUtils.closeResultSet(resultSet);
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }
    }

    public int getNumberOfEnableThreadsWithPendingPosts()
            throws AssertionException, DatabaseException {

        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;
        StringBuffer sql = new StringBuffer(512);
        sql.append("SELECT Count(DISTINCT thread.ThreadID)");
        sql.append(" FROM " + TABLE_NAME + " thread, " + PostDAO.TABLE_NAME + " post ");
        sql.append(" WHERE post.ThreadID = thread.ThreadID AND PostStatus = 1 AND ThreadStatus <> 1");
        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString());
            resultSet = statement.executeQuery();
            if (!resultSet.next()) {
                throw new AssertionException("Assertion in ThreadDAOImplJDBC.getNumberOfEnableThreadsHavingPendingPosts.");
            }
            return resultSet.getInt(1);
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.getNumberOfEnableThreadsHavingPendingPosts.");
        } finally {
            DBUtils.closeResultSet(resultSet);
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }
    }

    public int getNumberOfEnableThreadsWithPendingPosts_inForum(int forumID)
            throws AssertionException, DatabaseException {

        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;
        StringBuffer sql = new StringBuffer(512);
        sql.append("SELECT Count(DISTINCT thread.ThreadID)");
        sql.append(" FROM " + TABLE_NAME + " thread, " + PostDAO.TABLE_NAME + " post ");
        sql.append(" WHERE post.ThreadID = thread.ThreadID AND PostStatus = 1 AND ThreadStatus <> 1 AND thread.ForumID = ?");
        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString());
            statement.setInt(1, forumID);
            resultSet = statement.executeQuery();
            if (!resultSet.next()) {
                throw new AssertionException("Assertion in ThreadDAOImplJDBC.getNumberOfEnableThreadsWithPendingPosts_inForum.");
            }
            return resultSet.getInt(1);
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.getNumberOfEnableThreadsWithPendingPosts_inForum.");
        } finally {
            DBUtils.closeResultSet(resultSet);
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }
    }

    /**
     * This method is used to get enable threads that having at least one pending post (for moderation)
     * <p/>
     * Note: current implementation use the NOSCROLL method which is quite slow
     *
     * @param offset
     * @param rowsToReturn
     * @param sort
     * @param order
     * @return
     * @throws java.lang.IllegalArgumentException
     *                           if the arguments are not valid
     * @throws DatabaseException
     */
    public Collection getEnableThreadsWithPendingPosts_withSortSupport_limit(int offset, int rowsToReturn, String sort, String order)
            throws IllegalArgumentException, DatabaseException, ObjectNotFoundException {

        return getEnableThreadsWithPendingPosts_withSortSupport_limit_noscroll(-1/*mean all forums*/, offset, rowsToReturn, sort, order);
    }

    /**
     * This method is used to get enable threads that having at least one pending post (for moderation)
     * <p/>
     * Note: current implementation use the NOSCROLL method which is quite slow
     * NOTE: This method is a hack for Oracle because of the error "Not a Group By expression"
     * and when add to the group by clause, then it cannot group by a LONG column
     *
     * @param offset
     * @param rowsToReturn
     * @param sort
     * @param order
     * @return
     * @throws java.lang.IllegalArgumentException
     *                           if the arguments are not valid
     * @throws DatabaseException
     */
    public Collection getEnableThreadsWithPendingPosts_inForum_withSortSupport_limit(int forumID, int offset, int rowsToReturn, String sort, String order)
            throws IllegalArgumentException, DatabaseException, ObjectNotFoundException {

        return getEnableThreadsWithPendingPosts_withSortSupport_limit_noscroll(forumID, offset, rowsToReturn, sort, order);
    }

    /**
     * @param forumID the forumID to get threads, or -1 mean get threads in all forums
     */
    private Collection getEnableThreadsWithPendingPosts_withSortSupport_limit_noscroll(int forumID, int offset, int rowsToReturn, String sort, String order)
            throws IllegalArgumentException, DatabaseException, ObjectNotFoundException {

        if (offset < 0) throw new IllegalArgumentException("The offset < 0 is not allowed.");
        if (rowsToReturn <= 0) throw new IllegalArgumentException("The rowsToReturn <= 0 is not allowed.");

        if ((!sort.equals("ThreadLastPostDate")) &&
                (!sort.equals("ThreadCreationDate")) &&
                (!sort.equals("MemberName")) &&
                (!sort.equals("ThreadTopic")) &&
                (!sort.equals("ThreadID")) &&
                (!sort.equals("ThreadReplyCount")) &&
                (!sort.equals("ThreadViewCount")) &&
                (!sort.equals("ForumID")) &&
                (!sort.equals("ThreadPendingPostCount"))) {//ThreadPendingPostCount get from GROUP BY clause
            throw new IllegalArgumentException("Cannot sort, reason: dont understand the criteria '" + sort + "'.");
        }

        if ((!order.equals("ASC")) &&
                (!order.equals("DESC"))) {
            throw new IllegalArgumentException("Cannot sort, reason: dont understand the order '" + order + "'.");
        }

        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;
        Collection retValue = new ArrayList();
        StringBuffer sql = new StringBuffer(512);
        sql.append("SELECT thread.ThreadID, thread.ForumID, thread.MemberName, ThreadCreationDate, ThreadLastPostDate, ThreadViewCount, ThreadReplyCount, COUNT(thread.ThreadID) AS ThreadPendingPostCount");
        sql.append(" FROM " + TABLE_NAME + " thread, " + PostDAO.TABLE_NAME + " post ");
        // PostStatus = 1 means pending(disabled) posts
        // ThreadStatus <> 1 means enable threads
        sql.append(" WHERE post.ThreadID = thread.ThreadID AND PostStatus = 1 AND ThreadStatus <> 1");
        if (forumID != -1) {
            sql.append(" AND thread.ForumID = ?");
        }
        sql.append(" GROUP BY thread.ThreadID, thread.ForumID, thread.MemberName, ThreadCreationDate, ThreadLastPostDate, ThreadViewCount, ThreadReplyCount");
        if (sort.equals("ThreadPendingPostCount")) {
            sql.append(" ORDER BY ThreadPendingPostCount " + order);// ColumnName, ASC|DESC
        } else {
            sql.append(" ORDER BY thread." + sort + " " + order);// ColumnName, ASC|DESC
        }
        try {
            connection = DBUtils.getConnection();
            statement = connection.prepareStatement(sql.toString());
            if (forumID != -1) {
                statement.setInt(1, forumID);
            }
            statement.setMaxRows(offset + rowsToReturn);
            resultSet = statement.executeQuery();
            int rowIndex = -1;
            while (resultSet.next()) {
                rowIndex++;
                if (rowIndex < offset) continue;
                ThreadBean bean = new ThreadBean();
                bean.setThreadID(resultSet.getInt("ThreadID"));
                bean.setForumID(resultSet.getInt("ForumID"));
                bean.setMemberName(resultSet.getString("MemberName"));
                bean.setThreadCreationDate(resultSet.getTimestamp("ThreadCreationDate"));
                bean.setThreadLastPostDate(resultSet.getTimestamp("ThreadLastPostDate"));
                bean.setThreadViewCount(resultSet.getInt("ThreadViewCount"));
                bean.setThreadReplyCount(resultSet.getInt("ThreadReplyCount"));
                bean.setThreadPendingPostCount(resultSet.getInt("ThreadPendingPostCount"));
                retValue.add(bean);
            }
        } catch (SQLException sqle) {
            log.error("Sql Execution Error!", sqle);
            throw new DatabaseException("Error executing SQL in ThreadDAOImplJDBC.getEnableThreadsHavingPendingPosts_withSortSupport_limit_noscroll.");
        } finally {
            DBUtils.closeResultSet(resultSet);
            DBUtils.resetStatement(statement);
            DBUtils.closeStatement(statement);
            DBUtils.closeConnection(connection);
        }

        ArrayList newThreadBeans = new ArrayList();
        for (Iterator iter = retValue.iterator(); iter.hasNext();) {
            ThreadBean threadBean = (ThreadBean) iter.next();
            ThreadBean fullThreadBean = getBean(threadBean.getThreadID());
            fullThreadBean.setThreadPendingPostCount(threadBean.getThreadPendingPostCount());
            newThreadBeans.add(fullThreadBean);
        }
        return newThreadBeans;
    }


}// end of class ThreadDAOImplJDBC
