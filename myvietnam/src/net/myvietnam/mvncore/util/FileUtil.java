/*
 * $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/myvietnam/src/net/myvietnam/mvncore/util/FileUtil.java,v 1.1 2004/09/13 10:03:48 Behravan Exp $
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
package net.myvietnam.mvncore.util;

import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;

import java.io.*;
import java.net.URL;
import java.util.HashMap;
import java.util.Map;

public final class FileUtil {

    private static Log log = LogFactory.getLog(FileUtil.class);

    private static FileUtil instance = new FileUtil();

    private static String servletClassesPath = null;

    private FileUtil() { // prevent instantiation
    }

    public static void createDir(String dir, boolean ignoreIfExitst) throws IOException {
        File file = new File(dir);

        if (ignoreIfExitst && file.exists()) {
            return;
        }

        if (file.mkdir() == false) {
            throw new IOException("Cannot create the directory = " + dir);
        }
    }

    public static void createDirs(String dir, boolean ignoreIfExitst) throws IOException {
        File file = new File(dir);

        if (ignoreIfExitst && file.exists()) {
            return;
        }

        if (file.mkdirs() == false) {
            throw new IOException("Cannot create directories = " + dir);
        }
    }

    public static void deleteFile(String filename) throws IOException {
        File file = new File(filename);
        log.trace("Delete file = " + filename);
        if (file.isDirectory()) {
            throw new IOException("IOException -> BadInputException: not a file.");
        }
        if (file.exists() == false) {
            throw new IOException("IOException -> BadInputException: file is not exist.");
        }
        if (file.delete() == false) {
            throw new IOException("Cannot delete file. filename = " + filename);
        }
    }

    public static String getMimeType(String filename) {
        String mimeType = "text/plain";
        String[] tok = filename.replace('.',',').split(",");
        if (tok.length < 1) return mimeType;
        String ext = tok[tok.length - 1];
        Map map = new HashMap();
        map.put("abs", "audio/x-mpeg");
        map.put("abs", "audio/x-mpeg");
        map.put("ai", "application/postscript");
        map.put("aif", "audio/x-aiff");
        map.put("aifc", "audio/x-aiff");
        map.put("aiff", "audio/x-aiff");
        map.put("aim", "application/x-aim");
        map.put("art", "image/x-jg");
        map.put("asf", "video/x-ms-asf");
        map.put("asx", "video/x-ms-asf");
        map.put("au", "audio/basic");
        map.put("avi", "video/x-msvideo");
        map.put("avx", "video/x-rad-screenplay");
        map.put("bcpio", "application/x-bcpio");
        map.put("bin", "application/octet-stream");
        map.put("bmp", "image/bmp");
        map.put("body", "text/html");
        map.put("cdf", "application/x-cdf");
        map.put("cer", "application/x-x509-ca-cert");
        map.put("class", "application/java");
        map.put("cpio", "application/x-cpio");
        map.put("csh", "application/x-csh");
        map.put("css", "text/css");
        map.put("dib", "image/bmp");
        map.put("doc", "application/msword");
        map.put("dtd", "text/plain");
        map.put("dv", "video/x-dv");
        map.put("dvi", "application/x-dvi");
        map.put("eps", "application/postscript");
        map.put("etx", "text/x-setext");
        map.put("exe", "application/octet-stream");
        map.put("gif", "image/gif");
        map.put("gtar", "application/x-gtar");
        map.put("gz", "application/x-gzip");
        map.put("hdf", "application/x-hdf");
        map.put("hqx", "application/mac-binhex40");
        map.put("htc", "text/x-component");
        map.put("htm", "text/html");
        map.put("html", "text/html");
        map.put("hqx", "application/mac-binhex40");
        map.put("ief", "image/ief");
        map.put("jad", "text/vnd.sun.j2me.app-descriptor");
        map.put("jar", "application/java-archive");
        map.put("java", "text/plain");
        map.put("jnlp", "application/x-java-jnlp-file");
        map.put("jpe", "image/jpeg");
        map.put("jpeg", "image/jpeg");
        map.put("jpg", "image/jpeg");
        map.put("js", "text/javascript");
        map.put("jsf", "text/plain");
        map.put("jspf", "text/plain");
        map.put("kar", "audio/x-midi");
        map.put("latex", "application/x-latex");
        map.put("m3u", "audio/x-mpegurl");
        map.put("mac", "image/x-macpaint");
        map.put("man", "application/x-troff-man");
        map.put("me", "application/x-troff-me");
        map.put("mid", "audio/x-midi");
        map.put("midi", "audio/x-midi");
        map.put("mif", "application/x-mif");
        map.put("mov", "video/quicktime");
        map.put("movie", "video/x-sgi-movie");
        map.put("mp1", "audio/mpeg");
        map.put("mp2", "audio/mpeg");
        map.put("mp3", "audio/mpeg");
        map.put("mp4", "video/mp4");
        map.put("mpa", "audio/mpeg");
        map.put("wma", "audio/wma");
        map.put("mpe", "video/mpeg");
        map.put("mpeg", "video/mpeg");
        map.put("mpega", "audio/mpeg");
        map.put("mpg", "video/mpeg");
        map.put("mpv2", "video/mpeg2");
        map.put("ms", "application/x-wais-source");
        map.put("nc", "application/x-netcdf");
        map.put("oda", "application/oda");
        map.put("pbm", "image/x-portable-bitmap");
        map.put("pct", "image/pict");
        map.put("pdf", "application/pdf");
        map.put("pgm", "image/x-portable-graymap");
        map.put("pic", "image/pict");
        map.put("pict", "image/pict");
        map.put("pls", "audio/x-scpls");
        map.put("png", "image/png");
        map.put("pnm", "image/x-portable-anymap");
        map.put("pnt", "image/x-macpaint");
        map.put("ppm", "image/x-portable-pixmap");
        map.put("ppt", "application/powerpoint");
        map.put("ps", "application/postscript");
        map.put("psd", "image/x-photoshop");
        map.put("qt", "video/quicktime");
        map.put("qti", "image/x-quicktime");
        map.put("qtif", "image/x-quicktime");
        map.put("ras", "image/x-cmu-raster");
        map.put("rgb", "image/x-rgb");
        map.put("rm", "application/vnd.rn-realmedia");
        map.put("roff", "application/x-troff");
        map.put("rtf", "application/rtf");
        map.put("rtx", "text/richtext");
        map.put("sh", "application/x-sh");
        map.put("shar", "application/x-shar");
        map.put("smf", "audio/x-midi");
        map.put("sit", "application/x-stuffit");
        map.put("snd", "audio/basic");
        map.put("src", "application/x-wais-source");
        map.put("sv4cpio", "application/x-sv4cpio");
        map.put("sv4crc", "application/x-sv4crc");
        map.put("swf", "application/x-shockwave-flash");
        map.put("t", "application/x-troff");
        map.put("tar", "application/x-tar");
        map.put("tcl", "application/x-tcl");
        map.put("tex", "application/x-tex");
        map.put("texi", "application/x-texinfo");
        map.put("texinfo", "application/x-texinfo");
        map.put("tif", "image/tiff");
        map.put("tiff", "image/tiff");
        map.put("tr", "application/x-troff");
        map.put("tsv", "text/tab-separated-values");
        map.put("txt", "text/plain");
        map.put("ulw", "audio/basic");
        map.put("ustar", "application/x-ustar");
        map.put("xbm", "image/x-xbitmap");
        map.put("xht", "application/xhtml+xml");
        map.put("xhtml", "application/xhtml+xml");
        map.put("xml", "text/xml");
        map.put("xpm", "image/x-xpixmap");
        map.put("xsl", "text/xml");
        map.put("xls", "application/msexcel");
        map.put("xwd", "image/x-xwindowdump");
        map.put("wav", "audio/x-wav");
        map.put("svg", "image/svg+xml");
        map.put("svgz", "image/svg+xml");
        map.put("vsd", "application/x-visio");
        map.put("wbmp", "image/vnd.wap.wbmp");
        map.put("wml", "text/vnd.wap.wml");
        map.put("wmlc", "application/vnd.wap.wmlc");
        map.put("wmls", "text/vnd.wap.wmlscript");
        map.put("wmlscriptc", "application/vnd.wap.wmlscriptc");
        map.put("wrl", "x-world/x-vrml");
        map.put("z", "application/x-compress");
        map.put("zip", "application/zip");
        mimeType = (String) map.get(ext.toLowerCase());
        return mimeType;
    }


    public static void deleteDir(File dir) throws IOException {
        if (dir.isFile()) throw new IOException("IOException -> BadInputException: not a directory.");
        File[] files = dir.listFiles();
        if (files != null) {
            for (int i = 0; i < files.length; i++) {
                File file = files[i];
                if (file.isFile()) {
                    file.delete();
                } else {
                    deleteDir(file);
                }
            }
        }//if
        dir.delete();
    }

    public static long getDirLength(File dir) throws IOException {
        if (dir.isFile()) throw new IOException("BadInputException: not a directory.");
        long size = 0;
        File[] files = dir.listFiles();
        if (files != null) {
            for (int i = 0; i < files.length; i++) {
                File file = files[i];
                long length = 0;
                if (file.isFile()) {
                    length = file.length();
                } else {
                    length = getDirLength(file);
                }
                size += length;
            }//for
        }//if
        return size;
    }

    public static long getDirLength_onDisk(File dir) throws IOException {
        if (dir.isFile()) throw new IOException("BadInputException: not a directory.");
        long size = 0;
        File[] files = dir.listFiles();
        if (files != null) {
            for (int i = 0; i < files.length; i++) {
                File file = files[i];
                long length = 0;
                if (file.isFile()) {
                    length = file.length();
                } else {
                    length = getDirLength_onDisk(file);
                }
                double mod = Math.ceil(((double) length) / 512);
                if (mod == 0) mod = 1;
                length = ((long) mod) * 512;
                size += length;
            }
        }//if
        return size;
    }

    public static File[] getFiles(String path) throws IOException {
        File dir = new File(path);
        if (dir.isFile()) throw new IOException("BadInputException: not a directory.");
        File[] files = dir.listFiles();
        return files;
    }

    public static byte[] getBytes(InputStream inputStream) throws IOException {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(1024);
        byte[] block = new byte[512];
        while (true) {
            int readLength = inputStream.read(block);
            if (readLength == -1) break;// end of file
            byteArrayOutputStream.write(block, 0, readLength);
        }
        byte[] retValue = byteArrayOutputStream.toByteArray();
        byteArrayOutputStream.close();
        return retValue;
    }

    public static boolean writeStream(InputStream inputStream, OutputStream outputStream) throws IOException {
        byte[] block = new byte[512];
        boolean retValue = false;
        while (true) {
            int readLength = inputStream.read(block);
            if (readLength == -1) break;// end of file
            outputStream.write(block, 0, readLength);
        }
        retValue = true;
        outputStream.flush();
        return retValue;
    }

    public static String getFileName(String fullFilePath) {
        if (fullFilePath == null) {
            return "";
        }
        int index1 = fullFilePath.lastIndexOf('/');
        int index2 = fullFilePath.lastIndexOf('\\');

        //index is the maximum value of index1 and index2
        int index = (index1 > index2) ? index1 : index2;
        if (index == -1) {
            // not found the path separator
            return fullFilePath;
        }
        String fileName = fullFilePath.substring(index + 1);
        return fileName;
    }

    /**
     * This method could be used to override the path to WEB-INF/classes
     * It can be set when the web app is inited
     *
     * @param path String : new path to override the default path
     */
    public static void setServletClassesPath(String path) {
        log.debug("FileUtil.setServletClassesPath called with path = " + path);

        servletClassesPath = path;
        if (servletClassesPath.endsWith(File.separator) == false) {
            servletClassesPath = servletClassesPath + File.separatorChar;
            log.debug("FileUtil.setServletClassesPath change path to value = " + servletClassesPath);
        }
    }

    /**
     * This function is used to get the classpath of a reference of one class
     * First, this method tries to get the path from system properties
     * named "mvncore.context.path" (can be configed in web.xml). If it cannot
     * find this parameter, then it will tries to load from the ClassLoader
     *
     * @todo FIXME: load from ClassLoader is not correct on Resin/Linux
     */
    public static String getServletClassesPath() {
        if (servletClassesPath == null) {
            String strPath = System.getProperty("mvncore.context.path");
            if (strPath != null && (strPath.length() > 0)) {
                servletClassesPath = strPath;
            } else {
                ClassLoader classLoader = instance.getClass().getClassLoader();
                URL url = classLoader.getResource("/");
                servletClassesPath = url.getPath();
            }
            log.debug("servletClassesPath = " + servletClassesPath);
            if (servletClassesPath.endsWith(File.separator) == false) {
                servletClassesPath = servletClassesPath + File.separatorChar;
                //log.warn("servletClassesPath does not end with /: " + servletClassesPath);
            }
        }
        return servletClassesPath;
    }


    public static void copyFile(String src, String dest) {
        try {
            FileInputStream in = new FileInputStream(src);
            FileOutputStream out = new FileOutputStream(dest);
            byte[] buf = new byte[4096];
            int len;
            while ((len = in.read(buf)) > 0) {
                out.write(buf, 0, len);
            }
            out.close();
            in.close();
        } catch (IOException e) {
            System.err.println(e.toString());
        }
    }

}
