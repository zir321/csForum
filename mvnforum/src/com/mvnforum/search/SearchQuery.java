/*
 * $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/src/com/mvnforum/search/SearchQuery.java,v 1.5 2004/10/25 13:28:10 Ziska Exp $
 * $Author: Ziska $
 * $Revision: 1.5 $
 * $Date: 2004/10/25 13:28:10 $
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
 * @author: Dejan Krsmanovic dejan_krsmanovic@yahoo.com
 */
package com.mvnforum.search;

import com.mvnforum.MVNForumConfig;
import com.mvnforum.auth.MVNForumPermission;
import com.mvnforum.db.DAOFactory;
import com.mvnforum.db.ForumBean;
import com.mvnforum.db.ForumCache;
import com.mvnforum.db.PostBean;
import net.myvietnam.mvncore.exception.DatabaseException;
import net.myvietnam.mvncore.exception.ObjectNotFoundException;
import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;
import org.apache.lucene.analysis.Analyzer;
import org.apache.lucene.document.Document;
import org.apache.lucene.index.Term;
import org.apache.lucene.queryParser.ParseException;
import org.apache.lucene.queryParser.QueryParser;
import org.apache.lucene.search.*;

import java.io.IOException;
import java.sql.Timestamp;
import java.util.*;

/**
 * This class is used for specifying query that should be searched for. Query
 * can contain keywords and further it can be filtered by specifying member
 * name of the author, forumID as well as date interval for searching.
 *
 * searchString contains one or more keywords. Each keyword can use wildcards.
 * ? for single character and * for multiple characters.
 * For specifying boolean operators AND and OR operators can be used.....
 *
 * For all available options consult Lucene documentation http://jakarta.apache.org/lucene
 *
 * @author Dejan Krsmanovic dejan_krsmanovic@yahoo.com
 */
public class SearchQuery
{
    private static Log log = LogFactory.getLog(SearchQuery.class);

    private int memberID = -1;
    private int forumID = 0;
    private String searchString = null;
    private Map mapSearchFields = new HashMap();
    private int threadID = 0;
    private int threadStatus = -1;
    private Timestamp fromDate = null;
    private Timestamp toDate = null;
    private MVNForumPermission permission = null;
    private String searchArchive  = "0";

    private String searchIndexDir = null;
    private int hitCount = 0;
    private Collection searchResult = null;

    public SearchQuery() {
        searchIndexDir = MVNForumConfig.getSearchIndexDir();
    }

    /**
     * Set name of the author that should be searched for
     * @param memberId
     */
    public void setMemberId(int memberId) {
        this.memberID = memberId;
    }

    /**
     * Id of forum where post belongs. Set to -1 if all forums should be searched
     * @param forumID
     */
    public void setForumId(int forumID) {
        this.forumID = forumID;
    }

    public void setThreadID(int threadID) {
        this.threadID = threadID;
    }

    public void setThreadStatus(int threadStatus) {
        this.threadStatus = threadStatus;
    }
    /**
     * Set string that should be searched for.
     * @param searchString
     */
    public void setSearchString(String searchString) {
        this.searchString = searchString;
    }

    public void setPermission(MVNForumPermission permission) {
        this.permission = permission;
    }

    public void setSearchArchive(String searchArchive) {
         this.searchArchive = searchArchive;
    }

    public void setMapSearchFields(Map mapSearchFields) {
        this.mapSearchFields = mapSearchFields;
    }

    public void setFromDate(Timestamp fromDate) {
        this.fromDate = fromDate;
    }

    public void setToDate(Timestamp toDate) {
        this.toDate = toDate;
    }

    protected IndexSearcher getSearcher() throws IOException {
        try {
            IndexSearcher searcher = new IndexSearcher(searchIndexDir);
            return searcher;
        } catch (IOException ex) {
            // we throw new IOException because the original exception
            // contain sensitive directory information
            log.error("Cannot access the lucene search index for query. Please check if you have configed csForumHome properly. You can also go to Admin Zone to rebuild the Lucene index files.", ex);
            throw new IOException("Cannot access the lucene search index. Please report this error to web site Administrator (check csForumHome or rebuild Lucene index).");
        }
    }

    public void searchDocuments(int offset, int rowsToReturn)
        throws IOException, DatabaseException, ObjectNotFoundException {
        //Build the query
        if (searchString == null || searchString.equals("")) {
            if (memberID == -1 && mapSearchFields.size() == 0 && toDate == null && fromDate == null
                && threadID == 0 && threadStatus == -1) {
                return;
            }
        }
        Analyzer analyzer = PostIndexer.getAnalyzer();
        BooleanQuery query = new BooleanQuery();
        try {
            Query topicBodyQuery = getTopicBodyQuery();
            if (topicBodyQuery != null) {
                query.add(topicBodyQuery, true, false);
                log.debug("topicBodyQuery = " + topicBodyQuery);
            }

            Query categoryForumQuery = getCategoryForumQuery();
            if (categoryForumQuery != null) {
                log.debug("categoryForumQuery = " + categoryForumQuery);
                query.add(categoryForumQuery, true, false);
            }

            Query memberQuery = getMemberQuery();
            if (memberQuery != null) {
                log.debug("memberQuery = " + memberQuery);
                query.add(memberQuery, true, false);
            }

            Query threadStatusQuery = getThreadStatusQuery();
             if (threadStatusQuery != null) {
                 log.debug("threadStatusQuery = " + threadStatusQuery);
                 query.add(threadStatusQuery, true, false);
             }

            Query threadIDQuery = getThreadIDQuery();
             if (threadIDQuery != null) {
                 log.debug("threadIDQuery = " + threadIDQuery);
                 query.add(threadIDQuery, true, false);
             }

            Query formFieldsQuery = getFormFieldsQuery();
            if (formFieldsQuery != null) {
                query.add(formFieldsQuery, true, false);
                log.debug("formFieldsQuery = " + formFieldsQuery);
            }

        } catch (ParseException pe) {
            log.error("Cannot parse the search query", pe);
        }
        log.debug("booleanQuery = " + query);

        DateFilter dateFilter = null;
        //Add date filter if some of dates provided
        if (fromDate != null && toDate != null) {
            dateFilter = new DateFilter(PostIndexer.FIELD_POST_DATE, fromDate, toDate);
        } else if (fromDate != null) {
            dateFilter = DateFilter.After(PostIndexer.FIELD_POST_DATE, fromDate);
        } else if (toDate != null) {
            dateFilter = DateFilter.Before(PostIndexer.FIELD_POST_DATE, toDate);
        }

        //Now search the documents
        IndexSearcher searcher = null;
        try {
            searcher = getSearcher();

            //If dateFilter set then use it
            Hits postHits = null;
            if (dateFilter != null) {
                postHits = searcher.search(query, dateFilter);
            } else {
                postHits = searcher.search(query);
            }
            hitCount = postHits.length();
            searchResult = getPosts(postHits, offset, rowsToReturn);
        } catch (IOException ex) {
            throw ex;
        } finally {
            try {
                if (searcher != null) {
                    searcher.close();
                }
            } catch (Exception ex) {}
        }
    }

        public void reportDocuments(int offset, int rowsToReturn)
        throws IOException, DatabaseException, ObjectNotFoundException {
        //Build the query

        Analyzer analyzer = PostIndexer.getAnalyzer();
        BooleanQuery query = new BooleanQuery();
        try {
            Query topicBodyQuery = getTopicBodyQuery();
            if (topicBodyQuery != null) {
                query.add(topicBodyQuery, true, false);
                log.debug("topicBodyQuery = " + topicBodyQuery);
            }

            Query categoryForumQuery = getCategoryForumQuery();
            if (categoryForumQuery != null) {
                log.debug("categoryForumQuery = " + categoryForumQuery);
                query.add(categoryForumQuery, true, false);
            }

            Query memberQuery = getMemberQuery();
            if (memberQuery != null) {
                log.debug("memberQuery = " + memberQuery);
                query.add(memberQuery, true, false);
            }

        } catch (ParseException pe) {
            log.error("Cannot parse the search query", pe);
        }
        log.debug("booleanQuery = " + query);

        DateFilter dateFilter = null;
        //Add date filter if some of dates provided
        if (fromDate != null && toDate != null) {
            dateFilter = new DateFilter(PostIndexer.FIELD_POST_DATE, fromDate, toDate);
        } else if (fromDate != null) {
            dateFilter = DateFilter.After(PostIndexer.FIELD_POST_DATE, fromDate);
        } else if (toDate != null) {
            dateFilter = DateFilter.Before(PostIndexer.FIELD_POST_DATE, toDate);
        }

        //Now search the documents
        IndexSearcher searcher = null;
        try {
            searcher = getSearcher();

            //If dateFilter set then use it
            Hits postHits = null;
            if (dateFilter != null) {
                postHits = searcher.search(query, dateFilter);
            } else {
                postHits = searcher.search(query);
            }
            hitCount = postHits.length();
            searchResult = getPosts(postHits, offset, rowsToReturn);
        } catch (IOException ex) {
            throw ex;
        } finally {
            try {
                if (searcher != null) {
                    searcher.close();
                }
            } catch (Exception ex) {}
        }
    }

    public int getHitCount() {
        return hitCount;
    }

    public Collection getPostResult() {
        return searchResult;
    }

    private Collection getPosts(Hits postHits, int offset, int rowsToReturn)
        throws IOException, ObjectNotFoundException, DatabaseException {

        if (offset < 0) throw new IllegalArgumentException("The offset < 0 is not allowed.");
        if (rowsToReturn < 0) throw new IllegalArgumentException("The rowsToReturn <= 0 is not allowed.");

        int hitCount = getHitCount();
        ArrayList retValue = new ArrayList(hitCount);
        if (rowsToReturn == 0) rowsToReturn = hitCount;

        for (int i = offset; (i < offset + rowsToReturn) && (i < hitCount); i++) {
            Document postDocument = postHits.doc(i);
            int postID = Integer.parseInt(postDocument.get(PostIndexer.FIELD_POST_ID));
            PostBean postBean = DAOFactory.getPostDAO().getPost(postID);
            retValue.add(postBean);
        }
        return retValue;
    }

    private Query getTopicBodyQuery() throws ParseException {
        if (searchString == null || searchString.equals("")) {
            return null;
        }
        Analyzer analyzer = PostIndexer.getAnalyzer();
        BooleanQuery topicBodyQuery = new BooleanQuery();

        //add topic query
        Query topicQuery = QueryParser.parse(searchString,
                                             PostIndexer.FIELD_POST_TOPIC,
                                             analyzer);
        topicBodyQuery.add(topicQuery, false, false);

        //add body query
        Query bodyQuery = QueryParser.parse(searchString,
                                            PostIndexer.FIELD_POST_BODY,
                                            analyzer);
        topicBodyQuery.add(bodyQuery, false, false);

        return topicBodyQuery;
    }

    private Query getFormFieldsQuery() throws ParseException {
        if (mapSearchFields.size() == 0) {
            return null;
        }
        Analyzer analyzer = PostIndexer.getAnalyzer();
        BooleanQuery formFieldsQuery = new BooleanQuery();

        //add topic query

        for (Iterator its = mapSearchFields.keySet().iterator(); its.hasNext(); ) {
            String fieldName = (String)its.next();
            String searchValue = (String)mapSearchFields.get(fieldName);
            Query formFieldQuery = QueryParser.parse(searchValue,
                                             fieldName,
                                             analyzer);
            formFieldsQuery.add(formFieldQuery, true, false);
        }
        return formFieldsQuery;
    }

    private Query getMemberQuery() throws ParseException {
        Query memberQuery = null;
        if (memberID > 0) {
            Term memberTerm = new Term(PostIndexer.FIELD_MEMBER_ID, String.valueOf(memberID));
            memberQuery = new TermQuery(memberTerm);
        }
        return memberQuery;
    }

    private Query getThreadIDQuery() throws ParseException {
        Query threadIDQuery = null;
        if (threadID > 0) {
            Term threadIDTerm = new Term(PostIndexer.FIELD_THREAD_ID, String.valueOf(threadID));
            threadIDQuery = new TermQuery(threadIDTerm);
        }
        return threadIDQuery;
    }

    private Query getThreadStatusQuery() throws ParseException {
        Query threadStatusQuery = null;
        if (threadStatus > -1) {
            Term threadStatusTerm = new Term(PostIndexer.FIELD_THREAD_STATUS, String.valueOf(threadStatus));
            threadStatusQuery = new TermQuery(threadStatusTerm);
        }
        return threadStatusQuery;
    }

    private Query getCategoryForumQuery() throws ParseException, DatabaseException {
        BooleanQuery categoryForumQuery = new BooleanQuery();
        if (forumID == 0) {
            // search all forum
            ForumCache forumCache = ForumCache.getInstance();
            Collection forumBeans = forumCache.getBeans();
            for (Iterator iter = forumBeans.iterator(); iter.hasNext(); ) {
                ForumBean forumBean = (ForumBean)iter.next();
                int currentForumID = forumBean.getForumID();
                if (permission.canReadPost(currentForumID)) {
                    Term forumTerm = new Term(PostIndexer.FIELD_FORUM_ID, String.valueOf(currentForumID));
                    Query forumQuery = new TermQuery(forumTerm);
                    categoryForumQuery.add(forumQuery, false, false);
                }
            }
        } else if (forumID > 0) {
            // search in forum
            if (permission.canReadPost(forumID)) {
                Term forumTerm = new Term(PostIndexer.FIELD_FORUM_ID, String.valueOf(forumID));
                Query forumQuery = new TermQuery(forumTerm);
                categoryForumQuery.add(forumQuery, false, false);
            }
            if (searchArchive.equals("true")) {
                ForumCache forumCache = ForumCache.getInstance();
                Collection forumBeans = forumCache.getBeans();
                for (Iterator forumIter = forumBeans.iterator(); forumIter.hasNext(); ) {
                    ForumBean forumBean = (ForumBean)forumIter.next();
                    int currentForumID = forumBean.getForumID();
                    if (forumBean.getForumType() == ForumBean.FORUM_TYPE_ARCHIVE && currentForumID != forumID
                        && permission.canReadPost(currentForumID)) {
                        Term forumTerm = new Term(PostIndexer.FIELD_FORUM_ID, String.valueOf(currentForumID));
                        Query forumQuery = new TermQuery(forumTerm);
                        categoryForumQuery.add(forumQuery, false, false);
                    }
                }
            }
        } else if (forumID < 0) {
            // search in category
            int categoryID = -forumID;
            ForumCache forumCache = ForumCache.getInstance();
            Collection forumBeans = forumCache.getBeans();
            for (Iterator iter = forumBeans.iterator(); iter.hasNext(); ) {
                ForumBean forumBean = (ForumBean)iter.next();
                if (forumBean.getCategoryID() == categoryID) {
                    int currentForumID = forumBean.getForumID();
                    if (permission.canReadPost(currentForumID)) {
                        Term forumTerm = new Term(PostIndexer.FIELD_FORUM_ID, String.valueOf(currentForumID));
                        Query forumQuery = new TermQuery(forumTerm);
                        categoryForumQuery.add(forumQuery, false, false);
                    }
                }
            }
        }
        return categoryForumQuery;
    }
}
