/*
 * $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/src/com/mvnforum/search/DeletePostIndexTask.java,v 1.1 2004/09/13 10:03:46 Behravan Exp $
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
package com.mvnforum.search;

import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;

import java.util.TimerTask;

//This class is used for indexing single post
public class DeletePostIndexTask extends TimerTask
{
    private static Log log = LogFactory.getLog(DeletePostIndexTask.class);

    //Constants used for operations
    public static final int OBJECT_TYPE_POST   = 0;
    public static final int OBJECT_TYPE_THREAD = 1;
    public static final int OBJECT_TYPE_FORUM  = 2;

    private int objectID;
    private int objectType;

    /*
     * Contructor with default access, prevent new an instance from outside package
     */
    DeletePostIndexTask(int objectID, int objectType) {
        this.objectID = objectID;
        this.objectType = objectType;
    }

    public void run() {
        log.debug("DeletePostIndexTask.run : objectID = " + objectID + " with objectType = " + objectType);
        try {
            switch (objectType) {
                case OBJECT_TYPE_POST:
                    PostIndexer.deletePostFromIndex(objectID);
                    break;
                case OBJECT_TYPE_THREAD:
                    PostIndexer.deleteThreadFromIndex(objectID);
                    break;
                case OBJECT_TYPE_FORUM:
                    PostIndexer.deleteForumFromIndex(objectID);
                    break;
                default:
                    log.warn("Cannot process the DeletePostIndexTask with objectID = " + objectID + " with objectType = " + objectType);
            }
        } catch (Exception ex) {
            log.error("Error while performing index operation", ex);
        }
    }
}

