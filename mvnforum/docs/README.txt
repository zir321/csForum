/*
 * $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/docs/README.txt,v 1.1 2004/09/13 10:03:45 Behravan Exp $
 * $Revision: 1.1 $
 * $Date: 2004/09/13 10:03:45 $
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
 * All copyright notices regarding mvnForum
 * MUST remain intact in the scripts and in the outputted HTML
 * The "powered by" text/logo with a link back to
 * http://www.mvnForum.com and http://www.MyVietnam.net in the footer of the pages MUST
 * remain visible when the pages are viewed on the internet or intranet.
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
 */

//////////////////////////////////////////////////////////////////////////////////
//      mvnForum 1.0.0 RC3  -  29 June 2004
//////////////////////////////////////////////////////////////////////////////////




    IMPORTANT: READ THIS FILE THOTHOUGHLY BEFORE USING mvnForum



0. Table of Contents
==================================================================================

0. Table of Contents
1. mvnForum 1.0.0-RC3 Introduction
2. Installation/Upgrade Instruction
3. Build Instructions
4. mvnForum Development
5. mvnForum License Agreement



1. mvnForum 1.0.0-RC3 Introduction
==================================================================================

Thank you for downloading mvnForum from http://www.mvnForum.com. If you
downloaded this zip-file from an other sites, please check http://www.mvnForum.com
for the latest official release.

This version is the sixth and greatest public release and has a lot of new exciting features.
However, the features are not complete and need some more works before the final
1.0.0 release. Please see the file TODO.TXT for the planned tasks.

At this point of development, we need your help with testing, bug report and feature
discussion, please post your feedback, comments and bugs to http://www.mvnForum.com

NOTE: The mvnForum distribution package does not have the file FEATURE.txt. The
      reason for this is mvnForum features are added quite often, so please
      visit http://www.mvnForum.com/mvnforumweb/feature.jsp for the
      latest features list.

NOTE: At this RC3 release we support 9 DBMS: MySql, Oracle, Sql Server, DB2
      PostgreSql, hsqldb and Interbase/Firebird, SAPDB, Sybase. The next releases (RC4 or later)
      will support more databases. (If mvnForum doesn't support your database, don't worry,
      you can port the script from mvnForum_JDBC.sql to your database easily)

NOTE: At this RC3 release mvnForum supports 22 languages: English, Vietnamese, Russian,
      Traditional Chinese, Simplified Chinese, Spanish, French, Italian,
      German, Danish, Latvian, Serbian (latin), Serbian (cyrillic), Arabic,
      Slovenian, Dutch, Slovenian, Greek, Japanese, Korean, Portuguese, Turkish.
      (If mvnForum has not been localized to your language, don't worry,
      you can translate the file mvnForum_i18n.properties to your language, and
      if you would like mvnForum officially supports your language in later releases,
      please email me your translation)

All security bugs should be sent directly to minhnn@MyVietnam.net and
the subject should begin with [mvnForum SECURITY]

mvnForum should run on any Servlet Container which supports JSP 1.2 and Servlet 2.3.
However, this release has only been tested on the following configurations:

on the following databases:
    * MySql version 3.23.51
    * Oracle 8i 8.1.7
    * Sql Server 2000
    * postgreSQL 7.3
    * hsqldb 1.7.1
on the following App Servers:
    * Tomcat 4.1.27
    * Tomcat 5.0.16
    * Resin 2.1.11
    * Web Logic 7, Web Logic 8
    * Jboss 3.2.2 & Jetty 4.2.14
on the following JDK:
    * Sun JDK 1.3.1
    * Sun JDK 1.4
    * Sun JDK 1.4.1
    * Sun JDK 1.4.2
on the following OS:
    * Windows 2000
    * Linux

Developed by
- Minh Nguyen <minhnn@MyVietnam.net>
- Mai Nguyen <mai.nh@MyVietnam.net>
and the support group at http://www.mvnForum.com

And many thanks to all the contributors to mvnForum, among them are:
- Anatol Pomozov       (aka wassup)     anatol.pomozov@pms-software.com
- Cord Thomas          (aka cord)       cord@lupinex.com
- Dejan Krsmanovic     (aka dejan)      dejan_krsmanovic@yahoo.com
- Gunther Strube       (aka gbs)        gbs@users.sourceforge.net
- Imants Firsts        (aka Fii)        imantsf@inbox.lv
- Luis Miguel Hernanz                   luish@germinus.com
- Sven Köhler          (aka skoehler)   skoehler@upb.de
- Igor Manic           (aka imanic)     imanic@users.sourceforge.net



2. Installation/Upgrade Instructions
==================================================================================
Please read the file INSTALL.TXT for detailed information on
how to install and/or upgrade mvnForum. This instruction is for
the binary distribution package of mvnForum.



3. Build Instructions
==================================================================================
Please read the file BUILD.TXT for detailed information on
how to build mvnForum. This instruction is for
the source distribution package of mvnForum.



3. mvnForum Development
==================================================================================
If you would like join the mvnForum development team and contribute your
code/patch, please read the file DEVELOPER.TXT first. It contains some
important notes



5. mvnForum License Agreement
==================================================================================
You MUST agree the "mvnForum License Agreement" before using mvnForum:

This program is free software; you can redistribute it and/or
modify it under the terms of the GNU General Public License
as published by the Free Software Foundation; either version 2
of the License, or any later version.

All copyright notices regarding mvnForum MUST remain intact in
the scripts and in the outputted HTML. The "powered by" text/logo
with a link back to http://www.mvnForum.com and http://www.MyVietnam.net
in the footer of the pages MUST remain visible when the pages are viewed
on the internet or intranet.

This program is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
GNU General Public License for more details.




NOTE: This product includes software developed by the
      Apache Software Foundation (http://www.apache.org/).

==================================================================================

Cheers!

minhnn (Minh Nguyen)
http://www.mvnForum.com
minhnn at MyVietnam dot net
