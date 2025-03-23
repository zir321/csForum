/*
 * $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/src/com/mvnforum/MVNForumInfo.java,v 1.2 2004/11/09 11:21:04 Ziska Exp $
 * $Author: Ziska $
 * $Revision: 1.2 $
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
package com.mvnforum;

import java.awt.*;
import java.awt.image.BufferedImage;

public class MVNForumInfo {

    private MVNForumInfo() {
    }

    private static String PRODUCT_NAME         = "csForum";

    private static String PRODUCT_DESC         = "csForum 1.0.0 RC3";

    private static String PRODUCT_VERSION      = "1.1";

    private static String PRODUCT_RELEASE_DATE = "08.11.2004";

    private static String PRODUCT_HOMEPAGE     = "http://www.pharmatechnik.de";

    public static String getProductName() {
        return PRODUCT_NAME;
    }

    public static String getProductDesc() {
        return PRODUCT_DESC;
    }

    public static String getProductVersion() {
        return PRODUCT_VERSION;
    }

    public static String getProductReleaseDate() {
        return PRODUCT_RELEASE_DATE;
    }

    public static String getProductHomepage() {
        return PRODUCT_HOMEPAGE;
    }

    public static BufferedImage getImage() {

        String str = PRODUCT_VERSION + " on " + PRODUCT_RELEASE_DATE;
        int IMAGE_WIDTH  = 250;
        int IMAGE_HEIGHT = 30;

        BufferedImage bufferedImage = new BufferedImage(IMAGE_WIDTH, IMAGE_HEIGHT, BufferedImage.TYPE_INT_RGB);
        Graphics2D g = bufferedImage.createGraphics();
        g.setBackground(Color.BLUE);
        g.setColor(Color.WHITE);
        g.draw3DRect(0, 0, IMAGE_WIDTH, IMAGE_HEIGHT, false);
        FontMetrics fontMetrics = g.getFontMetrics();
        int strWidth  = fontMetrics.stringWidth(str);
        int strHeight = fontMetrics.getAscent() + fontMetrics.getDescent();
        g.drawString(str, (IMAGE_WIDTH - strWidth) / 2, IMAGE_HEIGHT - ((IMAGE_HEIGHT - strHeight) / 2) - fontMetrics.getDescent());
        g.dispose(); // free resource
        return bufferedImage;
    }

}
