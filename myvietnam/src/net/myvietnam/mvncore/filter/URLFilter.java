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

import net.myvietnam.mvncore.security.Encoder;
import net.myvietnam.mvncore.util.ParamUtil;

/*
    public static void main(String[] args) {
        //encodePath("localhost:8080/path/index.jsp");
        String[] input = {
            "[url=mailto:minhnn@myvietnam.net]Minh[/url][img]http://localhost:8080/mvnforum/mvnplugin/mvnforum/images/logo.gif[/img]",
            "-dfadg=[img] \" onmousemove=\"alert(1); [/img]",
            "(= http://a\"onmouseover='alert(1);')",
            "[url=http://sun.com]SUN[/url] http://sun.com",
            "[url sun.com]SUN[/url]", //What to do if no http???
            "[url=javascript:alert(1);]SUN[/url]",
            "[url=\" onmousemove=\"alert(1);]Hack[/url]",
            "[url=\" onmousemove='alert(1);']Hack[/url]"//somebody wants to hack us
        };

        //URLFilter enableMVNCodeFilter = new URLFilter();
        long start = System.currentTimeMillis();

        for (int i = 0; i < input.length; i++) {
            System.out.println("input = '" + input[i] + "' length = " + input[i].length());

            String output = null;
            for (int j = 0; j < 1; j++) {
                output = URLFilter.filter(input[i]);
            }

            System.out.println("output= '" + output + "'");
        }

        long time = System.currentTimeMillis() - start;
        System.out.println("total time = " + time);
    }
 */
    /*
    public static String enableImg(String input) {
        String output = input;
        try {
            RE exp = new RE("(.*)\\[img\\](.*)\\[\\/img\\](.*)");
            boolean matched = exp.match(input);
            if (matched) {
                String front = new String();
                String back = new String();
                String matchedPattern = new String();

                front = exp.getParen(1);
                matchedPattern = exp.getParen(2);
                matchedPattern = "<img src=\"" + matchedPattern + "\" border=0 >";
                back = exp.getParen(3);

                output = front + matchedPattern + back;

                //log.info("image path is: " + output);
            }
        } catch (RESyntaxException e) {
            //log.info(e.getMessage());
        }
        return output;
    }*/

    /*
    public static void main1(String[] args) {
        URLFilter enableMVNCodeFilter = new URLFilter();
        long start = System.currentTimeMillis();

        String input = "[img]http://loclahost/test[/img] [img]http://[/img]";
        System.out.println("input = '" + input + "' length = " + input.length());

        String output = null;
        for (int j = 0; j < 1; j++) {
            output = enableMVNCodeFilter.enableImg(input);
        }

        System.out.println("output= '" + output + "'");

        long time = System.currentTimeMillis() - start;
        System.out.println("total time = " + time);
    }
    */

public final class URLFilter {

    static final boolean OPEN_NEW_WINDOW = true;
    static boolean proggies2go = false;

    private URLFilter() { //prevent instantiation
    }

    /**
     * NOTE: For security, we should call DisableHtmlTagFilter before call this method
     *
     * @param input the string to filter
     * @return the string after being filtered
     */
    public static String filter(String input, int postId, int categoryParentID) {
        if (input == null || input.length() == 0)
            return input;

        StringBuffer buf = new StringBuffer(input.length() + 25);
        char chars[] = input.toCharArray();
        int len = input.length();
        int index = -1;
        int i = 0;
        int j = 0;
        proggies2go = false;
        String divid = "";
        int oldend = 0;
        while (++index < len) {
            divid = index + "_" + postId;
            char cur = chars[i = index];
            j = -1;
            if ((cur == 'f' && index < len - 6 && chars[++i] == 't' && chars[++i] == 'p' ||
                    cur == 'h' && (i = index) < len - 7 && chars[++i] == 't' && chars[++i] == 't' && chars[++i] == 'p' && (chars[++i] == 's' || chars[--i] == 'p'))
                    && i < len - 4 && chars[++i] == ':' && chars[++i] == '/' && chars[++i] == '/')
                j = ++i;
            if (j > 0) {// check to process http:// or https:// or ftp://
                if (index == 0 || (cur = chars[index - 1]) != '\'' && cur != '"' && cur != '<' && cur != '=') {
                    cur = chars[j];
                    while (j < len) {
                        if (cur == ' ' || cur == '\t' || cur == '\'' ||
                                cur == '"' || cur == '<' || cur == '[' ||
                                cur == '\n' ||
                                cur == '\r' && j < len - 1 && chars[j + 1] == '\n')
                            break;
                        if (++j < len)
                            cur = chars[j];
                    }
                    cur = chars[j - 1];
                    if (cur == '.' || cur == ',' || cur == ')' || cur == ']')
                        j--;
                    buf.append(chars, oldend, index - oldend);
                    buf.append("<a href='");
                    String href = input.substring(index, j).trim();
                    //buf.append(chars, index, j - index);
                    buf.append(Encoder.filterUrl(href));
                    buf.append('"');
                    if (OPEN_NEW_WINDOW)
                        buf.append(" target='_blank'");
                    buf.append('>');
                    //buf.append(chars, index, j - index);
                    buf.append(href);// should we filter it ???
                    buf.append("</a>");
                } else {
                    buf.append(chars, oldend, j - oldend);
                }
                oldend = index = j;
            } else
            if (cur == '[' && index < len - 6 && chars[i = index + 1] == 'u' && chars[++i] == 'r' && chars[++i] == 'l' &&
                    (chars[++i] == '=' || chars[i] == ' ')) {
                // process [url]
                j = ++i;
                int u2;
                int u1 = u2 = input.indexOf("]", j);
                if (u1 > 0) {
                    u2 = input.indexOf("[/url]", u1 + 1);
                }
                if (u2 < 0) {
                    buf.append(chars, oldend, j - oldend);
                    oldend = j;
                } else {
                    buf.append(chars, oldend, index - oldend);
                    String href = input.substring(j, u1).trim();
                    // Add http:// to the front of links if and only if it doesn't have any protocols.
                    // Doing this handles this: "[url=sun.com]SUN[/url]"
                    // Changing it to <a href="http://sun.com">SUN</a>
                    // instead of <a href="http://localhost:8080/mvnforum/sun.com">SUN</a>
                    boolean newWindow = OPEN_NEW_WINDOW;
                    String image = "";
                    int ipos = href.indexOf(",");
                    int ipos1 = href.indexOf(";");
                    String format = "";
                    if ((href.indexOf("://") == -1) && (href.startsWith("mailto:") == false)) {
                        if (href.indexOf("#") == 0) {
                            if (ipos == -1)
                                href = "getattachment?attach=" + href.substring(1) + "&edit=false";
                            else {
                                image = href.substring(ipos + 1);
                                href = "getattachment?attach=" + href.substring(1, ipos) + "&edit=false";
                            }
                            newWindow = false;
                        } else if (href.indexOf("%") == 0) {
                            if (ipos == -1)
                                href = "listthreads?forum=" + href.substring(1) + "&categoryParentID=" + categoryParentID;
                            else {
                                image = href.substring(ipos + 1);
                                href = "listthreads?forum=" + href.substring(1, ipos) + "&categoryParentID=" + categoryParentID;
                            }
                            newWindow = false;
                        } else if (href.indexOf("$") == 0) {
                            if (ipos == -1) {
                                if (ipos1 > 0) {
                              	    format = href.substring(ipos1 + 1);   
                              	    href = "viewthread?thread=" + href.substring(1,ipos1) + "&categoryParentID=" + categoryParentID;
                                }
                                else
                                    href = "viewthread?thread=" + href.substring(1) + "&categoryParentID=" + categoryParentID;
                            } else {
                                if (ipos1 > 0) {
                                  	image = href.substring(ipos + 1, ipos1);
                                    format = href.substring(ipos1 + 1);
                                }
                                else
                                    image = href.substring(ipos + 1);
                          	    href = "viewthread?thread=" + href.substring(1,ipos) + "&categoryParentID=" + categoryParentID;                                    
                            }
                            newWindow = false;
                        } else {
                            if (ipos == -1)
                                href = "http://" + href;
                            else {
                                image = href.substring(ipos + 1);
                                href = "http://" + href.substring(0, ipos);
                                newWindow = false;
                            }
                        }

                    } else {
                    	if (ipos == -1) {
                           if (ipos1 > 0) {
                         	    format = href.substring(ipos1 + 1);   
                                href = href.substring(0, ipos1);
                           }
                    	} else {
                           if (ipos1 > 0) {
                               image = href.substring(ipos + 1, ipos1);
                               format = href.substring(ipos1 + 1);
                           }
                           else
                               image = href.substring(ipos + 1);
                           href = href.substring(0, ipos);
                    	}
                    	if (href.contains("http://"))
                    		newWindow = false;
                    }
                    if (format.contains("area")) {
                    	buf.append("<a class='area' href='");
	                    if (href.indexOf("javascript:") == -1 && href.indexOf("file:") == -1) {
	                        buf.append(Encoder.filterUrl(href));
	                    }
                        buf.append("' style='display:block;margin:0px;width:100%;height:100%;");
	                    if (newWindow)
	                        buf.append("' target='_blank");
	                    buf.append("'>");
                    	buf.append("<table width='100%' cellspacing='0' cellpadding='2' border='0' align='top' style='font-size:12'><tr>");
	                    if (!image.equals("")) {
                            buf.append("<td valign='top' width='1'>");
                            for (int cnt = 0; cnt < image.split(",").length; cnt++) {
                                buf.append("<td valign='top' width='1'><img src='getattachment?attach=" + image.split(",")[cnt] + "'></td>");
                            }
	                    }
	                    buf.append("<td valign='top'>");
                        buf.append(input.substring(u1 + 1, u2).trim());
	                    buf.append("</td></tr></table></a>");
                    }               	
                    else {
	                    buf.append("<a href='");
	                    if (href.indexOf("javascript:") == -1 && href.indexOf("file:") == -1) {
	                        buf.append(Encoder.filterUrl(href));
	                    }
	 	                if (newWindow)
	                        buf.append("' target='_blank");
	                    buf.append("'>");
	                    if (!image.equals("")) {
	                        buf.append("<img src='getattachment?attach=" + image + "'>");
	                    }
	                    buf.append(input.substring(u1 + 1, u2).trim());
	                    buf.append("</a>");
                    }               	
                    oldend = u2 + 6; // 6 == length of [/url]
                }
                index = oldend - 1;// set to the last char of the tag, that is ']'
            } else
            if (cur == '[' && index < len - 6 && chars[i = index + 1] == 'i' && chars[++i] == 'm' && chars[++i] == 'g' && chars[++i] == ']') {
                //process [img]
                j = ++i;
                int u1 = j - 1;
                int u2 = input.indexOf("[/img]", u1 + 1);
                if (u2 < 0) {
                    buf.append(chars, oldend, j - oldend);
                    oldend = j;
                } else {
                    buf.append(chars, oldend, index - oldend);
                    buf.append("<img src='");
                    String href = input.substring(u1 + 1, u2).trim();
                    // Add http:// to the front of links if and only if it doesn't have any protocols.
                    // Doing this handles this: "[url=sun.com]SUN[/url]"
                    // Changing it to <a href="http://sun.com">SUN</a>
                    // instead of <a href="http://localhost:8080/mvnforum/sun.com">SUN</a>
                    if (href.indexOf("://") == -1) {
                        if (href.indexOf("images") == 0)
                            href = ParamUtil.getContextPath() + "/mvnplugin/mvnforum/" + href;
                        else if (href.indexOf("#") == 0)
                            href = "getattachment?attach=" + href.substring(1);
                        else
                            href = "http://" + href;
                    }
                    if (href.indexOf("javascript:") == -1 && href.indexOf("file:") == -1) {
                        buf.append(Encoder.filterUrl(href));
                    }
                    buf.append("' border='0'>");
                    oldend = u2 + 6; // 6 == length of [/img]
                }
                index = oldend - 1;// set to the last char of the tag, that is ']'
            } else
            if (cur == '[' && index < len - 6 && chars[i = index + 1] == 'm' && chars[++i] == 'p' && chars[++i] == '3' && chars[++i] == ']') {
                //process [img]
                j = ++i;
                int u1 = j - 1;
                int u2 = input.indexOf("[/mp3]", u1 + 1);
                if (u2 < 0) {
                    buf.append(chars, oldend, j - oldend);
                    oldend = j;
                } else {
                    buf.append(chars, oldend, index - oldend);
                    buf.append("<audio");
                    String href = input.substring(u1 + 1, u2).trim();
                    // Add http:// to the front of links if and only if it doesn't have any protocols.
                    // Doing this handles this: "[url=sun.com]SUN[/url]"
                    // Changing it to <a href="http://sun.com">SUN</a>
                    // instead of <a href="http://localhost:8080/mvnforum/sun.com">SUN</a>
                    String attrib = " controls";
                    int ipos = href.indexOf(",");
                    if (ipos == -1)
                        href = href.substring(0);
                    else {
                        String search = href.substring(ipos + 1);
                        if (search.indexOf("h") != -1) attrib = "";
                        if (search.indexOf("a") != -1) attrib += " autoplay";
                        if (search.indexOf("l") != -1) attrib += " loop";
                        if (search.indexOf("m") != -1) attrib += " muted";
                        if (search.indexOf("p1") != -1) attrib += " preload='auto'";
                        if (search.indexOf("p2") != -1) attrib += " preload='metadata'";
                        if (search.indexOf("p3") != -1) attrib += " preload='none'";
                        href = href.substring(0, ipos);
                    }
                    buf.append(attrib + ">");
                    buf.append("<source src='");
                    if (href.indexOf("://") == -1) {
                        if (href.indexOf("audio") == 0)
                            href = ParamUtil.getContextPath() + "/mvnplugin/mvnforum/" + href;
                        else if (href.indexOf("#") == 0)
                            href = "getattachment?attach=" + href.substring(1);
                        else
                            href = "http://" + href;
                    }
                    if (href.indexOf("javascript:") == -1 && href.indexOf("file:") == -1) {
                        buf.append(Encoder.filterUrl(href));                       
                    }
                    buf.append("' type='audio/mp3'>");
                    buf.append("</audio>");
                    oldend = u2 + 6; // 6 == length of [/img]
                }
                index = oldend - 1;// set to the last char of the tag, that is ']'
            } else
            if (cur == '[' && index < len - 6 && chars[i = index + 1] == 'a' && chars[++i] == 'a' && chars[++i] == 'p' && chars[++i] == ']') {
                //process /aap]
                j = ++i;
                int u1 = j - 1;
                int u2 = input.indexOf("[/aap]", u1 + 1);
                if (u2 < 0) {
                    buf.append(chars, oldend, j - oldend);
                    oldend = j;
                } else {
                    buf.append(chars, oldend, index - oldend);
                    String href = input.substring(u1 + 1, u2).trim();
                    buf.append("    <div id=\"amazingaudioplayer-1\" style=\"display:block;position:relative;width:100%;max-width:300px;height:auto;margin:0px 0px 0px;\">\n" +
                            "    <ul class=\"amazingaudioplayer-audios\" style=\"display:none;\">\n");
                    String[] track = href.split("<br>");
                    for (int col = 0; col < track.length; col++) {
                        if (track[col].length()>0 && track[col].split(",").length==6) {
                            String[] param = track[col].split(",");
                            buf.append("    <li data-artist=\"" + param[0] + "\" data-title=\"" + param[1] + "\" data-album=\"" + param[2] + "\" data-info=\"\" data-image=\"getattachment?attach=" + param[3] + "\" data-duration=\"" + param[5] + "\">\n" +
                                    "        <div class=\"amazingaudioplayer-source\" data-src=\"getattachment?attach=" + param[4] + "\" data-type=\"audio/mpeg\" ></div>\n" +
                                    "    </li>\n");
                        }
                    }
                    buf.append("    </ul>\n" +
                            "    <div class=\"amazingaudioplayer-engine\"><a href=\"http://amazingaudioplayer.com\" title=\"html5 audio player\">jquery mp3 player</a></div>\n" +
                            "    </div>\n");
                    oldend = u2 + 6; // 6 == length of [/img]
                }
                index = oldend - 1;// set to the last char of the tag, that is ']'
            } else
            if (cur == '[' && index < len - 6 && chars[i = index + 1] == 'a' && chars[++i] == 's' && chars[++i] == 'p' && chars[++i] == ']') {
                //process /aap]
                j = ++i;
                int u1 = j - 1;
                int u2 = input.indexOf("[/asp]", u1 + 1);
                if (u2 < 0) {
                    buf.append(chars, oldend, j - oldend);
                    oldend = j;
                } else {
                    buf.append(chars, oldend, index - oldend);
                    String href = input.substring(u1 + 1, u2).trim();
                    buf.append("    <div id=\"amazingaudioplayer-2\" style=\"display:block;position:relative;width:100%;max-width:300px;height:164px;margin:0px 0px 0px;\">\n" +
                            "    <ul class=\"amazingaudioplayer-audios\" style=\"display:none;\">\n");
                    String[] track = href.split("<br>");
                    for (int col = 0; col < track.length; col++) {
                        if (track[col].length()>0 && track[col].split(",").length==6) {
                            String[] param = track[col].split(",");
                            buf.append("    <li data-artist=\"" + param[0] + "\" data-title=\"" + param[1] + "\" data-album=\"" + param[2] + "\" data-info=\"\" data-image=\"getattachment?attach=" + param[3] + "\" data-duration=\"" + param[5] + "\">\n" +
                                    "        <div class=\"amazingaudioplayer-source\" data-src=\"getattachment?attach=" + param[4] + "\" data-type=\"audio/mpeg\" ></div>\n" +
                                    "    </li>\n");
                        }
                    }
                    buf.append("    </ul>\n" +
                            "    <div class=\"amazingaudioplayer-engine\"><a href=\"http://amazingaudioplayer.com\" title=\"html5 audio player\">jquery mp3 player</a></div>\n" +
                            "    </div>\n");
                    oldend = u2 + 6; // 6 == length of [/img]
                }
                index = oldend - 1;// set to the last char of the tag, that is ']'
            } else
            if (cur == '[' && index < len - 6 && chars[i = index + 1] == 'w' && chars[++i] == 'm' && chars[++i] == 'v' && chars[++i] == ']') {
                //process [wmv]
                j = ++i;
                int u1 = j - 1;
                int u2 = input.indexOf("[/wmv]", u1 + 1);
                if (u2 < 0) {
                    buf.append(chars, oldend, j - oldend);
                    oldend = j;
                } else {
                    buf.append(chars, oldend, index - oldend);
                    buf.append("<embed src='");
                    String href = input.substring(u1 + 1, u2).trim();
                    // Add http:// to the front of links if and only if it doesn't have any protocols.
                    // Doing this handles this: "[url=sun.com]SUN[/url]"
                    // Changing it to <a href="http://sun.com">SUN</a>
                    // instead of <a href="http://localhost:8080/mvnforum/sun.com">SUN</a>
                    String attrib = " autostart='false'";
                    int ipos = href.indexOf(",");
                    if (ipos == -1)
                        href = href.substring(0);
                    else {
                        String search = href.substring(ipos + 1);
                        if (search.indexOf("a") != -1) attrib = " ='true'";
                        if (search.indexOf("h") != -1) attrib += " hidden='true'";
                        if (search.indexOf("c") != -1) attrib += " ShowControls='false'";
                        if (search.indexOf("l") != -1) attrib += " loop='true'";
                        if (search.indexOf("m") != -1) attrib += " Mute='true'";
                        if (search.indexOf("s0") != -1) attrib += " width='160' height='120'";
                        if (search.indexOf("s1") != -1) attrib += " width='320' height='240'";
                        if (search.indexOf("s2") != -1) attrib += " width='640' height='480'";
                        if (search.indexOf("s3") != -1) attrib += " width='800' height='600'";
                        if (search.indexOf("s4") != -1) attrib += " width='160' height='90'";
                        if (search.indexOf("s5") != -1) attrib += " width='320' height='180'";
                        if (search.indexOf("s6") != -1) attrib += " width='640' height='360'";
                        if (search.indexOf("s7") != -1) attrib += " width='800' height='450'";
                        if (search.indexOf("s8") != -1) attrib += " width='960' height='540'";
                        if (search.indexOf("s9") != -1) attrib += " width='1280' height='720'";
                        href = href.substring(0, ipos);
                    }
                    if (href.indexOf("://") == -1) {
                        if (href.indexOf("videos") == 0) {
                            href = ParamUtil.getContextPath() + "/mvnplugin/mvnforum/" + href;
                        } else if (href.indexOf("#") == 0) {
                            href = "getattachment?attach=" + href.substring(1);
                        } else
                            href = "http://" + href;
                    }
                    if (href.indexOf("javascript:") == -1 && href.indexOf("file:") == -1) {
                        buf.append(Encoder.filterUrl(href));
                    }
                    buf.append("'" + attrib + ">");
                    oldend = u2 + 6; // 6 == length of [/img]
                }
                index = oldend - 1;// set to the last char of the tag, that is ']'
            } else
            if (cur == '[' && index < len - 6 && chars[i = index + 1] == 's' && chars[++i] == 'w' && chars[++i] == 'f' && chars[++i] == ']') {
                //process [swf]
                j = ++i;
                int u1 = j - 1;
                int u2 = input.indexOf("[/swf]", u1 + 1);
                if (u2 < 0) {
                    buf.append(chars, oldend, j - oldend);
                    oldend = j;
                } else {
                    buf.append(chars, oldend, index - oldend);
                    String href = input.substring(u1 + 1, u2).trim();
                    String size = "'320', '240'";
                    String params_menu = "params.menu = 'false'; \n";

                    int ipos = href.indexOf(",");
                    if (ipos == -1)  {
                        href = href.substring(0);
                    } else {
                        String search = href.substring(ipos + 1);
                        if (search.indexOf("s0") != -1) size = "'160', '120'";
                        if (search.indexOf("s1") != -1) size = "'320', '240'";
                        if (search.indexOf("s2") != -1) size = "'640', '480'";
                        if (search.indexOf("s3") != -1) size = "'800', '600'";
                        if (search.indexOf("s4") != -1) size = "'160', '90'";
                        if (search.indexOf("s5") != -1) size = "'320', '180'";
                        if (search.indexOf("s6") != -1) size = "'640', '360'";
                        if (search.indexOf("s7") != -1) size = "'800', '450'";
                        if (search.indexOf("s8") != -1) size = "'960', '540'";
                        if (search.indexOf("s9") != -1) size = "'1280', '720'";
                        if (search.indexOf("m") != -1) params_menu = "params.menu = 'true'; \n";

                        href = href.substring(0, ipos);
                    }
                    if (href.indexOf("://") == -1) {
                        if (href.indexOf("videos") == 0) {
                            href = ParamUtil.getContextPath() + "/mvnplugin/mvnforum/" + href;
                        } else
                            href = "http://" + href;
                    }
                    if (href.indexOf("javascript:") == -1 && href.indexOf("file:") == -1) {
                        href = Encoder.filterUrl(href);
                    }
                    buf.append(
                    "\n<script type='text/javascript'> \n" +
                    " \n" +
                    "var flashvars = {}; \n" +
                    "flashvars.name1 = 'hello'; \n" +
                    " \n" +
                    "var params = {}; \n" +
                    params_menu +
                    " \n" +
                    "var attributes = {}; \n" +
                    "attributes.id = 'APP_SWF_" + divid + "'; \n" +
                    "attributes.name = 'APP_SWF_" + divid + "'; \n" +
                    " \n" +
                    "var minFlashPlayerVersion = '9.0.0'; \n" +
                    "swfobject.embedSWF('" + href + "', 'swfContent" + divid + "', " + size +
                    ", minFlashPlayerVersion,'" + ParamUtil.getContextPath() + "/mvnplugin/mvnforum/js/expressInstall.swf', flashvars, params, attributes); \n" +
                    " \n" +
                    "</script> \n" +
                    "<div id='swfContent" + divid + "'> \n" +
                    "   <p>Alternative content</p> \n" +
                    "</div>"
                    );
                    oldend = u2 + 6; // 6 == length of [/img]
                }
                index = oldend - 1;// set to the last char of the tag, that is ']'
            }  else
            if (cur == '[' && index < len - 6 && chars[i = index + 1] == 'v' && chars[++i] == '3' && chars[++i] == 'd' && chars[++i] == ']') {
                //process [v3d]
                j = ++i;
                int u1 = j - 1;
                int u2 = input.indexOf("[/v3d]", u1 + 1);
                if (u2 < 0) {
                    buf.append(chars, oldend, j - oldend);
                    oldend = j;
                } else {
                    buf.append(chars, oldend, index - oldend);
                    String href = input.substring(u1 + 1, u2).trim();
                    String size = "'800', '450'";
                    String flashvars_globalSettingsURL = "flashvars.globalSettingsURL = '" + ParamUtil.getContextPath() + "/mvnplugin/mvnforum/3D/p2gStereoVideo/app/p2gStereoVideo.en.xml'; \n";
                    String flashvars_stereoArrangement = "flashvars.stereoArrangement = 'NS'; \n";
                    String flashvars_autoPlay  = "flashvars.autopPlay  = false; \n";
                    String flashvars_autoRewind = "flashvars.autoRewind = false; \n";
                    String flashvars_uiMode = "flashvars.uiMode = 0; \n";
                    String flashvars_clickURL = "flashvars.clickURL = ''; \n";
                    String flashvars_clickTarget = "flashvars.clickTarget = ''; \n";
                    String flashvars_clickTip = "flashvars.clickTip = ''; \n";
                    String flashvars_stretch = "flashvars.stretch = false; \n";
                    String flashvars_debug = "flashvars.debug = false;\n";

                    String parameters_menu = "parameters.menu = 'false'; \n";
                    String parameters_scale = "parameters.scale = 'noScale'; \n";
                    String parameters_allowFullScreen = "parameters.allowFullScreen = 'true'; \n";
                    String parameters_allowScriptAccess = "parameters.allowScriptAccess = 'always'; \n";
                    String parameters_bgcolor = "parameters.bgcolor = '#000000'; \n";
                    String parameters_quality = "parameters.quality = 'medium'; \n";
                    String parameters_wmode = "parameters.wmode = 'direct'; \n";

                    String attributes_id = "attributes.id = 'APP_V3D_" + divid + "'; \n";
                    String attributes_name = "attributes.name = 'APP_V3D_" + divid + "'; \n";
                    String attributes_styleclass = "attributes.styleclass = ''; \n";
                    String attributes_style = "attributes.style = ''; \n";

                    int ipos = href.indexOf(",");
                    if (ipos == -1)  {
                        href = href.substring(0);
                    } else {
                        String search = href.substring(ipos + 1);
                        if (search.indexOf("s0") != -1) size = "'160', '120'";
                        if (search.indexOf("s1") != -1) size = "'320', '240'";
                        if (search.indexOf("s2") != -1) size = "'640', '480'";
                        if (search.indexOf("s3") != -1) size = "'800', '600'";
                        if (search.indexOf("s4") != -1) size = "'160', '90'";
                        if (search.indexOf("s5") != -1) size = "'320', '180'";
                        if (search.indexOf("s6") != -1) size = "'640', '360'";
                        if (search.indexOf("s7") != -1) size = "'800', '450'";
                        if (search.indexOf("s8") != -1) size = "'960', '540'";
                        if (search.indexOf("s9") != -1) size = "'1280', '720'";
                        if (search.indexOf("a") != -1) flashvars_autoPlay = "flashvars.autoPlay = true; \n";
                        if (search.indexOf("l") != -1) flashvars_autoRewind = "flashvars.autoRewind = true; \n";
                        if (search.indexOf("h") != -1) flashvars_uiMode = "flashvars.uiMode = 1; \n";
                        if (search.indexOf("c") != -1) flashvars_uiMode = "flashvars.uiMode = 3; \n";
                        if (search.indexOf("3DX") != -1) flashvars_stereoArrangement = "flashvars.stereoArrangement = 'X'; \n";
                        if (search.indexOf("3DXA") != -1) flashvars_stereoArrangement = "flashvars.stereoArrangement = 'XA'; \n";
                        if (search.indexOf("3DP") != -1) flashvars_stereoArrangement = "flashvars.stereoArrangement = 'P'; \n";
                        if (search.indexOf("3DPA") != -1) flashvars_stereoArrangement = "flashvars.stereoArrangement = 'PA'; \n";
                        if (search.indexOf("3DOU") != -1) flashvars_stereoArrangement = "flashvars.stereoArrangement = 'OU'; \n";
                        if (search.indexOf("3DOUA") != -1) flashvars_stereoArrangement = "flashvars.stereoArrangement = 'OUA'; \n";
                        if (search.indexOf("3DUO") != -1) flashvars_stereoArrangement = "flashvars.stereoArrangement = 'UO'; \n";
                        if (search.indexOf("3DUOA") != -1) flashvars_stereoArrangement = "flashvars.stereoArrangement = 'UOA'; \n";
                        if (search.indexOf("3DNS") != -1) flashvars_stereoArrangement = "flashvars.stereoArrangement = 'NS'; \n";

                        href = href.substring(0, ipos);
                    }
                    if (href.indexOf("://") == -1) {
                        if (href.indexOf("videos") == 0) {
                            href = ParamUtil.getContextPath() + "/mvnplugin/mvnforum/" + href;
                        } else if (href.indexOf("#") == 0) {
                            href = ParamUtil.getContextPath() + "/mvnforum/getattachment?attach=" + href.substring(1);
                        } else
                            href = "http://" + href;
                    }
                    if (href.indexOf("javascript:") == -1 && href.indexOf("file:") == -1) {
                        buf.append(Encoder.filterUrl(href));
                    }
                    String flashvars_mediaURL = "flashvars.mediaURL = '" + href + "'; \n";
                    buf.append(
                    "\n<br><script type='text/javascript' src='" + ParamUtil.getContextPath() + "/mvnplugin/mvnforum/3D/p2gStereoVideo/app/p2gStereoStageLIB.js'> \n" +
                    "</script> \n" +
                    "<script type='text/javascript'> \n" +
                    "var flashvars = {}; \n" +
                    flashvars_globalSettingsURL  +
                    flashvars_mediaURL +
                    flashvars_stereoArrangement +
                    flashvars_autoPlay +
                    flashvars_autoRewind +
                    flashvars_uiMode +
                    flashvars_clickURL +
                    flashvars_clickTarget +
                    flashvars_clickTip +
                    flashvars_stretch +
                    flashvars_debug +
                    "var parameters = {};\n" +
                    parameters_menu +
                    parameters_scale +
                    parameters_allowFullScreen +
                    parameters_allowScriptAccess +
                    parameters_bgcolor +
                    parameters_quality +
                    parameters_wmode +
                    "var attributes = {};\n" +
                    attributes_id +
                    attributes_name +
                    attributes_styleclass +
                    attributes_style +
                    "var minFlashPlayerVersion = '10.2.152'; \n" +                    
                    "swfobject.embedSWF('" + ParamUtil.getContextPath() + "/mvnplugin/mvnforum/3D/p2gStereoVideo/app/p2gStereoVideo.swf', 'v3dContent" + divid + "', " +
                    size + ", minFlashPlayerVersion , '" + ParamUtil.getContextPath() + "/mvnplugin/mvnforum/3D/p2gStereoVideo/app/express.swf', flashvars, parameters, attributes); \n" +
                    "</script> \n" +
                    "<div id='v3dContent" + divid + "'> \n" +
                    "   <noscript> \n" +
                    "       JavaScript must be <u>ENABLED!</u><br/> \n" +
                    "   </noscript> \n" +
                    "   <a href='http://www.adobe.com/go/getflashplayer'> \n" +
                    "      Adobe Flash&reg; Player required! \n" +
                    "   </a> \n" +
                    "</div> \n");
                    if (!proggies2go) {
                        buf.append ("<br><a href='http://www.proggies2go.com'> \n" +
                        " Stereoscopic 3D application by &lt;proggies2go&gt;&trade; \n" +
                        "</a> \n"
                        );
                        proggies2go = true;
                    }
                    oldend = u2 + 6; // 6 == length of [/img]
                }
                index = oldend - 1;// set to the last char of the tag, that is ']'
            } else                
            if (cur == '[' && index < len - 6 && chars[i = index + 1] == 'i' && chars[++i] == '3' && chars[++i] == 'd' && chars[++i] == ']') {
                //process ip3d]
                j = ++i;
                int u1 = j - 1;
                int u2 = input.indexOf("[/i3d]", u1 + 1);
                if (u2 < 0) {
                    buf.append(chars, oldend, j - oldend);
                    oldend = j;
                } else {
                    buf.append(chars, oldend, index - oldend);
                    String href = input.substring(u1 + 1, u2).trim();
                    String size = "'800', '450'";
                    String flashvars_globalSettingsURL = "flashvars.globalSettingsURL = '" + ParamUtil.getContextPath() + "/mvnplugin/mvnforum/3D/p2gStereoPhoto/app/p2gStereoPhoto.en.xml'; \n";
                    String flashvars_stereoArrangement = "flashvars.stereoArrangement = 'NS'; \n";
                    String flashvars_uiMode = "flashvars.uiMode = 0; \n";
                    String flashvars_clickURL = "flashvars.clickURL = ''; \n";
                    String flashvars_clickTarget = "flashvars.clickTarget = ''; \n";
                    String flashvars_clickTip = "flashvars.clickTip = ''; \n";
                    String flashvars_stretch = "flashvars.stretch = false; \n";
                    String flashvars_debug = "flashvars.debug = false;\n";

                    String parameters_menu = "parameters.menu = 'false'; \n";
                    String parameters_scale = "parameters.scale = 'noScale'; \n";
                    String parameters_allowFullScreen = "parameters.allowFullScreen = 'true'; \n";
                    String parameters_allowScriptAccess = "parameters.allowScriptAccess = 'always'; \n";
                    String parameters_bgcolor = "parameters.bgcolor = '#000000'; \n";
                    String parameters_quality = "parameters.quality = 'best'; \n";
                    String parameters_wmode = "parameters.wmode = 'opaque'; \n";

                    String attributes_id = "attributes.id = 'APP_I3D_" + divid + "'; \n";
                    String attributes_name = "attributes.name = 'APP_I3D_" + divid + "'; \n";
                    String attributes_styleclass = "attributes.styleclass = ''; \n";
                    String attributes_style = "attributes.style = ''; \n";
                    String image = "";

                    int ipos = href.indexOf(",");
                    if (ipos == -1)  {
                        href = href.substring(0);
                    } else {
                        String search = href.substring(ipos + 1);
                        if (search.indexOf("s0") != -1) size = "'160', '120'";
                        if (search.indexOf("s1") != -1) size = "'320', '240'";
                        if (search.indexOf("s2") != -1) size = "'640', '480'";
                        if (search.indexOf("s3") != -1) size = "'800', '600'";
                        if (search.indexOf("s4") != -1) size = "'160', '90'";
                        if (search.indexOf("s5") != -1) size = "'320', '180'";
                        if (search.indexOf("s6") != -1) size = "'640', '360'";
                        if (search.indexOf("s7") != -1) size = "'800', '450'";
                        if (search.indexOf("s8") != -1) size = "'960', '540'";
                        if (search.indexOf("s9") != -1) size = "'1280', '720'";
                        if (search.indexOf("h") != -1) flashvars_uiMode = "flashvars.uiMode = 1; \n";
                        if (search.indexOf("c") != -1) flashvars_uiMode = "flashvars.uiMode = 3; \n";
                        if (search.indexOf("3DX") != -1) flashvars_stereoArrangement = "flashvars.stereoArrangement = 'X'; \n";
                        if (search.indexOf("3DXA") != -1) flashvars_stereoArrangement = "flashvars.stereoArrangement = 'XA'; \n";
                        if (search.indexOf("3DP") != -1) flashvars_stereoArrangement = "flashvars.stereoArrangement = 'P'; \n";
                        if (search.indexOf("3DPA") != -1) flashvars_stereoArrangement = "flashvars.stereoArrangement = 'PA'; \n";
                        if (search.indexOf("3DOU") != -1) flashvars_stereoArrangement = "flashvars.stereoArrangement = 'OU'; \n";
                        if (search.indexOf("3DOUA") != -1) flashvars_stereoArrangement = "flashvars.stereoArrangement = 'OUA'; \n";
                        if (search.indexOf("3DUO") != -1) flashvars_stereoArrangement = "flashvars.stereoArrangement = 'UO'; \n";
                        if (search.indexOf("3DUOA") != -1) flashvars_stereoArrangement = "flashvars.stereoArrangement = 'UOA'; \n";
                        if (search.indexOf("3DNS") != -1) flashvars_stereoArrangement = "flashvars.stereoArrangement = 'NS'; \n";

                        href = href.substring(0, ipos);
                    }
                    if (href.indexOf("://") == -1) {
                        if (href.indexOf("videos") == 0) {
                            href = ParamUtil.getContextPath() + "/mvnplugin/mvnforum/" + href;
                        } else if (href.indexOf("#") == 0) {
                            href = ParamUtil.getContextPath() + "/mvnforum/getattachment?attach=" + href.substring(1);
                        } else
                            href = "http://" + href;
                    }
                    if (href.indexOf("javascript:") == -1 && href.indexOf("file:") == -1) {
                        buf.append(Encoder.filterUrl(href));
                    }
                    String flashvars_imageURL = "flashvars.imageURL = '" + href + "'; \n";
                    buf.append(
                    "\n<br><script type='text/javascript' src='" + ParamUtil.getContextPath() + "/mvnplugin/mvnforum/3D/p2gStereoPhoto/app/p2gStereoStageLIB.js'> \n" +
                    "</script> \n" +
                    "<script type='text/javascript'> \n" +
                    "var flashvars = {}; \n" +
                    flashvars_globalSettingsURL  +
                    flashvars_imageURL +
                    flashvars_stereoArrangement +
                    flashvars_uiMode +
                    flashvars_clickURL +
                    flashvars_clickTarget +
                    flashvars_clickTip +
                    flashvars_stretch +
                    flashvars_debug +
                    "var parameters = {};\n" +
                    parameters_menu +
                    parameters_scale +
                    parameters_allowFullScreen +
                    parameters_allowScriptAccess +
                    parameters_bgcolor +
                    parameters_quality +
                    parameters_wmode +
                    "var attributes = {};\n" +
                    attributes_id +
                    attributes_name +
                    attributes_styleclass +
                    attributes_style +
                    "var minFlashPlayerVersion = '10.2.152'; \n" +
                    "swfobject.embedSWF('" + ParamUtil.getContextPath() + "/mvnplugin/mvnforum/3D/p2gStereoPhoto/app/p2gStereoPhoto.swf', 'i3dContent" + divid + "', " +
                    size + ", minFlashPlayerVersion , '" + ParamUtil.getContextPath() + "/mvnplugin/mvnforum/3D/p2gStereoPhoto/app/express.swf', flashvars, parameters, attributes); \n" +
                    "</script>\n" +
                    "<div id='i3dContent" + divid + "'> \n" +
                    "   <noscript> \n" +
                    "       JavaScript must be <u>ENABLED!</u><br/> \n" +
                    "   </noscript> \n" +
                    "   <a href='http://www.adobe.com/go/getflashplayer'> \n" +
                    "      Adobe Flash&reg; Player required! \n" +
                    "   </a> \n" +
                    "</div> \n" );
                    if (!proggies2go) {
                        buf.append ("<br><a href='http://www.proggies2go.com'> \n" +
                        " Stereoscopic 3D application by &lt;proggies2go&gt;&trade; \n" +
                        "</a> \n"
                        );
                        proggies2go = true;
                    }

                    oldend = u2 + 6; // 6 == length of [/img]
                }
                index = oldend - 1;// set to the last char of the tag, that is ']'
            } else
            if (cur == '[' && index < len - 6 && chars[i = index + 1] == 'm' && chars[++i] == 'p' && chars[++i] == '4' && chars[++i] == ']') {
                //process [swf]
                j = ++i;
                int u1 = j - 1;
                int u2 = input.indexOf("[/mp4]", u1 + 1);
                if (u2 < 0) {
                    buf.append(chars, oldend, j - oldend);
                    oldend = j;
                } else {
                    buf.append(chars, oldend, index - oldend);
                    String href = input.substring(u1 + 1, u2).trim();
                    String size = "'320', '240'";
                    String flashvars_autoplay  = "flashvars.autoplay  = 'false'; \n";
                    String flashvars_loop = "flashvars.loop = 'false'; \n";
                    String flashvars_controllerstyle = "flashvars.controllerstyle = 'dock'; \n";
                    String flashvars_fullscreen = "flashvars.fullscreen = 'false'; \n";
                    String flashvars_image = "flashvars.image = ''; \n";
                    String flashvars_mute = "flashvars.mute = 'false'; \n";
                    String flashvars_muteonly = "flashvars.muteonly = 'false'; \n";
                    String flashvars_volume = "flashvars.volume = '50'; \n";

                    int ipos = href.indexOf(",");
                    if (ipos == -1)  {
                        href = href.substring(0);
                    } else {
                        String search = href.substring(ipos + 1);
                        if (search.indexOf("s0") != -1) size = "'160', '120'";
                        if (search.indexOf("s1") != -1) size = "'320', '240'";
                        if (search.indexOf("s2") != -1) size = "'640', '480'";
                        if (search.indexOf("s3") != -1) size = "'800', '600'";
                        if (search.indexOf("s4") != -1) size = "'160', '90'";
                        if (search.indexOf("s5") != -1) size = "'320', '180'";
                        if (search.indexOf("s6") != -1) size = "'640', '360'";
                        if (search.indexOf("s7") != -1) size = "'800', '450'";
                        if (search.indexOf("s8") != -1) size = "'960', '540'";
                        if (search.indexOf("s9") != -1) size = "'1280', '720'";
                        if (search.indexOf("a") != -1) flashvars_autoplay = "flashvars.autoplay = 'true'; \n";
                        if (search.indexOf("l") != -1) flashvars_loop = "flashvars.loop = 'true'; \n";
                        if (search.indexOf("h") != -1) flashvars_controllerstyle = "flashvars.controllerstyle = 'overlay'; \n";
                        if (search.indexOf("f") != -1) flashvars_fullscreen = "flashvars.fullscreen = 'true'; \n";
                        if (search.indexOf("m") != -1) flashvars_mute = "flashvars.mute = 'true'; \n";
                        if (search.indexOf("o") != -1) flashvars_muteonly = "flashvars.muteonly = 'true'; \n";
                        if (search.indexOf("v0") != -1) flashvars_volume = "flashvars.volume = '0'; \n";
                        if (search.indexOf("v1") != -1) flashvars_volume = "flashvars.volume = '25'; \n";
                        if (search.indexOf("v2") != -1) flashvars_volume = "flashvars.volume = '50'; \n";
                        if (search.indexOf("v3") != -1) flashvars_volume = "flashvars.volume = '75'; \n";
                        if (search.indexOf("v4") != -1) flashvars_volume = "flashvars.volume = '100'; \n";

                        href = href.substring(0, ipos);
                        ipos = href.indexOf("#");
                        if (ipos == -1)  {
                            href = href.substring(0);
                        } else {
                            flashvars_image = "flashvars.image = 'http://" + href.substring(ipos + 1) + "';\n";
                            href = href.substring(0, ipos);
                        }
                    }
                    if (href.indexOf("://") == -1) {
                        if (href.indexOf("videos") == 0) {
                            href = ParamUtil.getContextPath() + "/mvnplugin/mvnforum/" + href;
                        } else
                            href = "http://" + href;
                    }
                    if (href.indexOf("javascript:") == -1 && href.indexOf("file:") == -1) {
                        href = Encoder.filterUrl(href);
                    }
                    String flashvars_movie = "flashvars.movie = '" + href + "'; \n";
                    buf.append(
                    "\n<script type='text/javascript'> \n" +
                    "var flashvars = {}; \n" +
                    flashvars_image +
                    "\n" +
                    flashvars_movie +
                    flashvars_autoplay +
                    flashvars_loop +
                    "\n" +
                    flashvars_controllerstyle +
                    "\n" +
                    flashvars_fullscreen +
                    flashvars_volume +
                    flashvars_mute +
                    flashvars_muteonly +
                    "\n" +
                    "flashvars.fgcolor = '0x13ABEC'; \n" +
                    "flashvars.bgcolor = '0x051615'; \n" +
                    "var params = {};\n" +
                    "params.allowfullscreen = 'true'; \n" +
                    "params.allowscriptaccess = 'always'; \n" +
                    "params.bgcolor = '#000000'; \n" +
                    "var attributes = {}; \n" +
                    "var minFlashPlayerVersion = '9.0.0'; \n" +
                    "swfobject.embedSWF('" + ParamUtil.getContextPath() + "/mvnplugin/mvnforum/js/player.swf', 'mp4Content" + divid + "', " +
                    size + ", minFlashPlayerVersion, '" + ParamUtil.getContextPath() + "/mvnplugin/mvnforum/js/expressInstall.swf', flashvars, params, attributes); \n" +
                    "</script>\n" +
                    "<div id='mp4Content" + divid + "'> \n" +
                    "   <p>Alternative content</p> \n" +
                    "</div>"
                    );
                    oldend = u2 + 6; // 6 == length of [/img]
                }
                index = oldend - 1;// set to the last char of the tag, that is ']'
            }
        }
        if (oldend < len)
            buf.append(chars, oldend, len - oldend);
        return buf.toString();
    }
}