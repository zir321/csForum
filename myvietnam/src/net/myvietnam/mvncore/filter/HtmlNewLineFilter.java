/*
 * $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/myvietnam/src/net/myvietnam/mvncore/filter/HtmlNewLineFilter.java,v 1.1 2004/09/13 10:03:48 Behravan Exp $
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
 * @author: Mai  Nguyen  mai.nh@MyVietnam.net
 */
package net.myvietnam.mvncore.filter;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.StringReader;

public final class HtmlNewLineFilter {

    private HtmlNewLineFilter() { //prevent instantiation
    }

    public static String filter(String input) {
        if (input == null) {
            return null;
        }
        StringReader stringReader = new StringReader(input);
        BufferedReader reader = new BufferedReader(stringReader);

        StringBuffer ret = new StringBuffer(input.length() + 200);// add more room to the result String

        String line = null;
        try {
            while ((line = reader.readLine()) != null) {
                ret.append(line).append("<br>");
            }//while
        } catch (IOException ex) {}
        if (ret.length() > 9 && ret.toString().indexOf("</table>",ret.length()-12) == ret.length()-12)
            return ret.toString().substring(0,ret.length()-4);
        return ret.toString();
    }
}
