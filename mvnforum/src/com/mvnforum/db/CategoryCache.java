/*
 * $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/src/com/mvnforum/db/CategoryCache.java,v 1.1 2004/09/13 10:03:46 Behravan Exp $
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
package com.mvnforum.db;

import com.mvnforum.db.jdbc.CategoryDAOImplJDBC;
import net.myvietnam.mvncore.exception.DatabaseException;
import net.myvietnam.mvncore.exception.ObjectNotFoundException;

import java.util.Collections;
import java.util.Iterator;
import java.util.List;

public final class CategoryCache {

    // static singleton variable
    static private CategoryCache instance = new CategoryCache();

    // instance variable
    private List beanArray = null;

    /**
     * A private constructor since this is a Singleton
     */
    private CategoryCache() {
    }

    /**
     * Returns the single instance
     * @return CategoryCache : the singleton instance.
     *
     * NOTE: if use normal singleton pattern, this method should be synchronized
     */
    static public CategoryCache getInstance() {
        return instance;
    }

    /**
     * This is a private method, and a util method
     * If a method call ensureNewData(), then it MUST be synchronized
     */
    private synchronized void ensureNewData() throws DatabaseException {
        if ( CategoryDAOImplJDBC.isDirty() || (beanArray == null) ) {
            CategoryDAOImplJDBC.setDirty(false);
            beanArray = (List)DAOFactory.getCategoryDAO().getBeans();
        }
    }

    /**
     * IMPORTANT NOTE: The caller must not alter the returned
     * collection. Any attempt to modify it will throw an
     * <code>UnsupportedOperationException</code>.
     */
    public List getBeans() throws DatabaseException {
        ensureNewData();
        return Collections.unmodifiableList(beanArray);
    }

    public CategoryBean getBean(int categoryID)
        throws DatabaseException, ObjectNotFoundException {

        ensureNewData();
        List beans = beanArray; // We do not want the list to change in the process.

        int size = beans.size();
        for (int i = 0; i < size; i++) {
            CategoryBean bean = (CategoryBean)beans.get(i);
            if (bean.getCategoryID() == categoryID) {
                return bean;
            }
        }
        throw new ObjectNotFoundException("Cannot find the row in table Category "
                                          + "where primary key = (" + categoryID + ").");
    }

    public CategoryBean getBean(String categoryName)
        throws DatabaseException, ObjectNotFoundException {

        ensureNewData();
        List beans = beanArray; // We do not want the list to change in the process.

        for (Iterator it = beans.iterator(); it.hasNext();) {
            CategoryBean bean = (CategoryBean) it.next();
            if (bean.getCategoryName().equals(categoryName)) {
                return bean;
            }
        }
        throw new ObjectNotFoundException("Cannot find a category with the given name: "
                                          + categoryName);
    }

    /**
     * Reload to get the lastest info
     * Normally, this class will detect all the modifications in the table.
     * However, call this method to force a reload
     * Auto call reload after some time (say 1 hour) is also a good idea
     */
    public synchronized void reload() throws DatabaseException {
        CategoryDAOImplJDBC.setDirty(true);
        ensureNewData();
    }
}
