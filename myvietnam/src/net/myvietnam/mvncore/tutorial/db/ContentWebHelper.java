package net.myvietnam.mvncore.tutorial.db;

/**
 * <p>Title: </p>
 * <p>Description: </p>
 * <p>Copyright: Copyright (c) 2003</p>
 * <p>Company: </p>
 * @author not attributable
 * @version 1.0
 */

public class ContentWebHelper {
    private static final String CONTENT = "Welcome to mvnFramework's tutorial";
    public ContentWebHelper() {
    }
    public static void main(String[] args) {
        ContentWebHelper contentWebHelper1 = new ContentWebHelper();
    }
    protected String getContent(){
        return CONTENT;
    }

}