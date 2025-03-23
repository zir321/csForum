/*
 * $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/myvietnam/src/net/myvietnam/mvncore/filter/EnableMVNCodeFilter.java,v 1.1 2004/09/13 10:03:48 Behravan Exp $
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

public final class EnableMVNCodeFilter {

    private EnableMVNCodeFilter() { //prevent instantiation
    }

    static String[][] mvnCode = {
        {"[b]", "<b>"},
        {"[/b]", "</b>"},
        {"[i]", "<i>"},
        {"[/i]", "</i>"},
        {"[u]", "<u>"},
        {"[/u]", "</u>"},
        {"[s]", "<s>"},
        {"[/s]", "</s>"},

        {"[hr]", "<hr>"},
        {"[br]", "<br>"},
        {"[p]", "<p>"},

        {"[h1]", "<h1>"},
        {"[/h1]", "</h1>"},
        {"[h2]", "<h2>"},
        {"[/h2]", "</h2>"},
        {"[h3]", "<h3>"},
        {"[/h3]", "</h3>"},
        {"[h4]", "<h4>"},
        {"[/h4]", "</h4>"},
        {"[h5]", "<h5>"},
        {"[/h5]", "</h5>"},
        {"[h6]", "<h6>"},
        {"[/h6]", "</h6>"},

        {"[/size]", "</font>"},
        {"[size=+1]", "<font size=\"+1\">"},
        {"[size=+2]", "<font size=\"+2\">"},
        {"[size=+3]", "<font size=\"+3\">"},
        {"[size=+4]", "<font size=\"+4\">"},
        {"[size=+5]", "<font size=\"+5\">"},
        {"[size=+6]", "<font size=\"+6\">"},

        {"[size=1]", "<font size=\"1\">"},
        {"[size=2]", "<font size=\"2\">"},
        {"[size=3]", "<font size=\"3\">"},
        {"[size=4]", "<font size=\"4\">"},
        {"[size=5]", "<font size=\"5\">"},
        {"[size=6]", "<font size=\"6\">"},

        {"[size=-1]", "<font size=\"-1\">"},
        {"[size=-2]", "<font size=\"-2\">"},
        {"[size=-3]", "<font size=\"-3\">"},
        {"[size=-4]", "<font size=\"-4\">"},
        {"[size=-5]", "<font size=\"-5\">"},
        {"[size=-6]", "<font size=\"-6\">"},

        {"[/font]", "</font>"},
        {"[font=arial]", "<font face=\"arial\">"},
        {"[font=times new roman]", "<font face=\"times new roman\">"},
        {"[font=courier new]", "<font face=\"courier new\">"},
        {"[font=century gothic]", "<font face=\"Century Gothic\">"},

        {"[/color]", "</span>"},
        {"[color=skyblue]", "<span style=\"color: skyblue\">"},
        {"[color=royalblue]", "<span style=\"color: royalblue\">"},
        {"[color=blue]", "<span style=\"color: blue\">"},
        {"[color=darkblue]", "<span style=\"color: darkblue\">"},
        {"[color=orange]", "<span style=\"color: orange\">"},
        {"[color=orangered]", "<span style=\"color: orangered\">"},
        {"[color=crimson]", "<span style=\"color: crimson\">"},
        {"[color=red]", "<span style=\"color: red\">"},
        {"[color=firebrick]", "<span style=\"color: firebrick\">"},
        {"[color=darkred]", "<span style=\"color: darkred\">"},
        {"[color=green]", "<span style=\"color: green\">"},
        {"[color=limegreen]", "<span style=\"color: limegreen\">"},
        {"[color=seagreen]", "<span style=\"color: seagreen\">"},
        {"[color=deeppink]", "<span style=\"color: deeppink\">"},
        {"[color=tomato]", "<span style=\"color: tomato\">"},
        {"[color=coral]", "<span style=\"color: coral\">"},
        {"[color=purple]", "<span style=\"color: purple\">"},
        {"[color=indigo]", "<span style=\"color: indigo\">"},
        {"[color=burlywood]", "<span style=\"color: burlywood\">"},
        {"[color=sandybrown]", "<span style=\"color: sandybrown\">"},
        {"[color=sienna]", "<span style=\"color: sienna\">"},
        {"[color=chocolate]", "<span style=\"color: chocolate\">"},
        {"[color=teal]", "<span style=\"color: teal\">"},
        {"[color=silver]", "<span style=\"color: silver\">"},
        {"[color=brown]", "<span style=\"color: brown\">"},
        {"[color=yellow]", "<span style=\"color: yellow\">"},
        {"[color=olive]", "<span style=\"color: olive\">"},
        {"[color=cyan]", "<span style=\"color: cyan\">"},
        {"[color=violet]", "<span style=\"color: violet\">"},
        {"[color=white]", "<span style=\"color: white\">"},
        {"[color=black]", "<span style=\"color: black\">"},
        {"[color=pink]", "<span style=\"color: pink\">"},
        {"[color=purple]", "<span style=\"color: purple\">"},
        {"[color=navy]", "<span style=\"color: navy\">"},
        {"[color=beige]", "<span style=\"color: beige\">"},

        {"[list]", "<ul>"},
        {"[/list]", "</ul>"},

        {"[list=1]", "<ul type=\"1\">"},
        {"[/list=1]", "</ul>"},

        {"[list=a]", "<ul type=\"a\">"},
        {"[/list=a]", "</ul>"},

        {"[list=A]", "<ul type=\"A\">"},
        {"[/list=A]", "</ul>"},

        {"[list=i]", "<ul type=\"i\">"},
        {"[/list=i]", "</ul>"},

        {"[list=I]", "<ul type=\"I\">"},
        {"[/list=I]", "</ul>"},

        {"[*]", "<li>"},

        {"[code]", "<pre>"},
        {"[/code]", "</pre>"},

        {"[quote]", "<table width='96%' cellspacing='1' cellpadding='3' border='0' align='center'><tr><td>" +
//                                "<span class='genmed'><b>##### wrote:</b></span>" + There can be something like 'wassup on Mon 12 Jan 2003 wrote:'
            "&nbsp;" +
            "</td></tr><tr><td class='quote'>"},
        {"[/quote]", "</td></tr></table>"},
        {"[table]", "<table width='100%' cellspacing='0' cellpadding='2' border='0' align='top'><tr>"},
        {"[table1]", "<table class='body1' width='100%' cellspacing='0' cellpadding='2' border='0' align='top'><tr>"},
        {"[table2]", "<table class='body2' width='100%' cellspacing='0' cellpadding='2' border='0' align='top'><tr>"},
        {"[table3]", "<table class='body3' width='100%' cellspacing='0' cellpadding='2' border='0' align='top'><tr>"},
        {"[table4]", "<table class='body4' width='100%' cellspacing='0' cellpadding='2' border='0' align='top'><tr>"},
        {"[table5]", "<table class='body5' width='100%' cellspacing='0' cellpadding='2' border='0' align='top'><tr>"},
        {"[td]", "<td valign='top'><font size='2'>"},
        {"[/td]", "</font></td>"},
        {"[td1]", "<td valign='top' width='1'><font size='2'>"},
        {"[/td1]", "</font></td>"},
        {"[/table]", "</tr></table>"},
    };

    private static String translate(String input) {
        if (input == null || input.equals("")) return "";
        if (input.equals("\r\n")) return "\r\n";
        String[] line = input.split("\r\n");
        String all = "";
        if (line.length == 0) all = input;
        for (int j = 0; j < line.length; j++) {
            int index = -1;
            String result = "";
            int inputLength = line[j].length();

            for (int i = 0; i < inputLength; i++) {
                if (line[j].charAt(i) == ' ') {
                    index = i;
                } else {
                    break;
                }
            }
            if (index == -1)
                result = line[j];
            else if (index < inputLength - 1)
                result = line[j].substring(0, index + 1).replaceAll(" ", "&nbsp;") + line[j].substring(index + 1);
            else
                result = line[j].substring(0, index + 1).replaceAll(" ", "&nbsp;");
            if (j == line.length - 1) {
                if (input.lastIndexOf("\r\n") != -1 && input.lastIndexOf("\r\n") == input.length() - 2)
                    all += result + "\r\n";
                else
                    all += result;
            } else
                all += result + "\r\n";
        }
        return all;
    }

    public static String filter(String input) {
        int beginIndex = 0;
        int currentBracketIndex = 0;
        int inputLength = input.length();
        int mvnCodeLength = mvnCode.length;
        StringBuffer output = new StringBuffer(inputLength * 2);// is it the best init value ?
        String match = "";

        while (beginIndex < inputLength) {
            currentBracketIndex = input.indexOf('[', beginIndex);
            if (currentBracketIndex == -1) { // cannot find bracket

                String remain = translate(input.substring(beginIndex, inputLength));// slow here !
                if (match.indexOf("list") != -1 && remain.indexOf("\r\n") == 0) remain = remain.replaceFirst("\r\n", "");
                output.append(remain);
                break;
            } else {// found the bracket
                String remain = translate(input.substring(beginIndex, currentBracketIndex));// slow here !
                if (match.indexOf("list") != -1 && remain.indexOf("\r\n") == 0) remain = remain.replaceFirst("\r\n", "");
                output.append(remain);
                boolean matchFound = false;
                match = "";

                // try to find if it matchs any mvnCode
                for (int i = 0; i < mvnCodeLength; i++) {
                    String currentEmotion = mvnCode[i][0];
                    int endIndex = currentBracketIndex + currentEmotion.length();
                    if (endIndex > inputLength) continue;
                    match = input.substring(currentBracketIndex, endIndex);// too slow here !!!
                    if (currentEmotion.equals(match)) {
                        output.append(mvnCode[i][1]);
                        beginIndex = currentBracketIndex + currentEmotion.length();
                        matchFound = true;
                        break;
                    }
                }// for

                if (matchFound == false) {
                    beginIndex = currentBracketIndex + 1;
                    output.append('[');
                }
            }//else
        }// while

        return output.toString();
    }

    /*
    public static void main(String[] args) {
        String input = " [][b]smile[/b] [ib][/i]]/b]) grin[)) sad = -[(cry[((minh[[>[)bdfdfc[";
        System.out.println("input = '" + input + "' length = " + input.length());
        EnableMVNCodeFilter enableMVNCodeFilter = new EnableMVNCodeFilter();

        long start = System.currentTimeMillis();
        String output = null;
        for (int i = 0; i <10000; i++) {
            output = enableMVNCodeFilter.filter(input);
        }
        long time = System.currentTimeMillis() - start;
        System.out.println("total time = " + time);

        System.out.println("output= '" + output + "'");
    }
    */
}
