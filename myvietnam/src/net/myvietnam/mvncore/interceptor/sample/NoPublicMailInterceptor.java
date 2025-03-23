/*
 * $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/myvietnam/src/net/myvietnam/mvncore/interceptor/sample/NoPublicMailInterceptor.java,v 1.1 2004/09/13 10:03:48 Behravan Exp $
 * $Author: Behravan $
 * $Revision: 1.1 $
 * $Date: 2004/09/13 10:03:48 $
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
 * All copyright notices regarding MyVietnam and MyVietnam CoreLib
 * MUST remain intact in the scripts and source code.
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
 * Correspondence and Marketing Questions can be sent to:
 * info@MyVietnam.net
 *
 * @author: Minh Nguyen  minhnn@MyVietnam.net
 */
package net.myvietnam.mvncore.interceptor.sample;

import net.myvietnam.mvncore.exception.InterceptorException;
import net.myvietnam.mvncore.interceptor.MailInterceptor;

/**
 * This sample MailInterceptor show how to check that user cannot
 * use public email such as @hotmail.com to use the system. This class
 * show simple method for checking but for real case you should build
 * a list of not-allowed domain and use other data struture for efficiency
 * You can based on this sample to write your own MailInterceptor.
 */
public class NoPublicMailInterceptor implements MailInterceptor {

    public NoPublicMailInterceptor() {
    }

    /**
     * In this sample interceptor, it check that emails in public
     * domain will not be accepted
     *
     * @param email String email to be validated
     * @throws InterceptorException
     */
    public void validateEmail(String email) throws InterceptorException {
        email = email.toLowerCase();
        if (email.endsWith("@yahoo.com") ||
            email.endsWith("@hotmail.com") ||
            email.endsWith("@aol.com") ) {
            throw new InterceptorException("Cannot accept email that is in public domain. Your email = " + email);
        }
    }
}
