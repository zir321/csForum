/*
 * $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/myvietnam/src/net/myvietnam/mvncore/filter/URLFilter.java,v 1.1 2004/09/13 10:03:48 Behravan Exp $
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
 * @author: Anatol Pomozov (aka wassup) anatol.pomozov@pms-software.com
 */
package net.myvietnam.mvncore.filter;

import java.util.Locale;

public final class LanguageFilter {

    static final boolean OPEN_NEW_WINDOW = true;

    private LanguageFilter() { //prevent instantiation
    }

    /**
     * NOTE: For security, we should call DisableHtmlTagFilter before call this method
     *
     * @param input the string to filter
     * @return the string after being filtered
     */
    public static String filter(String input, String currentLocale, String defLocale, Locale[] locales) {
        if (input == null || input.length() == 0)
            return input;

        int mode = 0;
        if (currentLocale.equals(""))
            currentLocale = defLocale;
        else if (input.indexOf("[l" + currentLocale.substring(0,2) + "]") > -1) 
        	mode = 1;
        else if (input.indexOf("[l" + currentLocale + "]") > -1) 
        	mode = 2;
        else
            currentLocale = defLocale;
        StringBuffer buf = new StringBuffer(input.length() + 25);
        char chars[] = input.toCharArray();
        int len = input.length();
        int index = -1;
        int i = 0;
        int j = 0;
        int oldend = 0;
        while (++index < len) {
            char cur = chars[i = index];
            j = -1;
            for (int iv = 0; iv < locales.length; iv++) {
                String locale = locales[iv].getLanguage() + "_" + locales[iv].getCountry();
                String lang = locales[iv].getLanguage();
                if (cur == '[' && index < len - 6 && chars[i = index + 1] == 'l' && chars[++i] == locale.charAt(0) && chars[++i] == locale.charAt(1) && chars[++i] == ']') {
                    j = ++i;
                    int u1 = j - 1;
                    if (input.indexOf("\r\n",u1 + 1) == u1 + 1) u1+=2;
                    int u2 = input.indexOf("[/l" + lang + "]", u1 + 1);
                    if (u2 < 0) {
                        buf.append(chars, oldend, j - oldend);
                        oldend = j;
                    } else {
                        buf.append(chars, oldend, index - oldend);
                        if (currentLocale.substring(0, 2).equals(lang)) buf.append(input.substring(u1 + 1, u2).trim());
                        oldend = u2 + 6; // 6 == length of [/lde]
                        if (input.indexOf("\r\n[l",oldend) == oldend && !input.substring(oldend).equals("\r\n")) oldend +=2;
                    }
                    index = oldend - 1;// set to the last char of the tag, that is ']'
                }
                else if (cur == '[' && index < len - 6 && chars[i = index + 1] == 'l' && chars[++i] == locale.charAt(0) && chars[++i] == locale.charAt(1) && chars[++i] == locale.charAt(2) && chars[++i] == locale.charAt(3) && chars[++i] == locale.charAt(4) && chars[++i] == ']') {
                    j = ++i;
                    int u1 = j - 1;
                    if (input.indexOf("\r\n",u1 + 1) == u1 + 1) u1+=2;
                    int u2 = input.indexOf("[/l" + locale + "]", u1 + 1);
                    if (u2 < 0) {
                        buf.append(chars, oldend, j - oldend);
                        oldend = j;
                    } else {
                        buf.append(chars, oldend, index - oldend);
                        if (currentLocale.equals(locale)) buf.append(input.substring(u1 + 1, u2).trim());
                        oldend = u2 + 9; // 9 == length of [/lde_DE]
                        if (input.indexOf("\r\n[l",oldend) == oldend && !input.substring(oldend).equals("\r\n")) oldend +=2;
                    }
                    index = oldend - 1;// set to the last char of the tag, that is ']'
                }
            }
        }
        if (oldend < len)
            buf.append(chars, oldend, len - oldend);
        return buf.toString();
    }
}
