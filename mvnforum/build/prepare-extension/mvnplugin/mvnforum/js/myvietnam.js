/*
 * $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/js/myvietnam.js,v 1.2 2004/09/24 11:13:34 Ziska Exp $
 * $Author: Ziska $
 * $Revision: 1.2 $
 * $Date: 2004/09/24 11:13:34 $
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
function trimLeft(s) {
    var whitespaces = " \t\n\r";
    for(n = 0; n < s.length; n++) { if (whitespaces.indexOf(s.charAt(n)) == -1) return (n > 0) ? s.substring(n, s.length) : s; }
    return("");
}

function trimRight(s){
    var whitespaces = " \t\n\r";
    for(n = s.length - 1; n  > -1; n--) { if (whitespaces.indexOf(s.charAt(n)) == -1) return (n < (s.length - 1)) ? s.substring(0, n+1) : s; }
    return("");
}

function trim(s) {return ((s == null) ? "" : trimRight(trimLeft(s))); }

function isSelected(field, strBodyHeader) {
    for(i=0; i < field.length; i++) { 
        if (field[i].selected && (trim(field[i].value).length > 0)) {
            return true;
        }
    }
    alert("\"" + strBodyHeader + "\" is a required field. Please choose a selection.");
    field.focus();
    return false;
}

var emailPat=/^(.+)@(.+)$/;
var specialChars="\\(\\)><@,;:\\\\\\\"\\.\\[\\]";
var validChars="\[^" + specialChars + "\]";
var quotedString="(\"[^\"]*\")";
var ipDomainPat=/^(\d{1,3})\.(\d{1,3})\.(\d{1,3})\.(\d{1,3})$/;
var atom=validChars + '+';
var word="(" + atom + "|" + quotedString + ")";
var atomPat=new RegExp("^" + atom + "$");
var localPat=new RegExp("^" + word + "(\\." + word + ")*$");
var domainPat=new RegExp("^" + atom + "(\\." + atom +")*$");
var complexPat=/^(.+)<(.+)>$/;
var commentPat=/(.*)\((.*)\)(.*)$/;

function simpleEmailCheck (emailStr) {
    if(emailStr == "") return false;
    var matchArray=emailStr.match(emailPat);
    if (matchArray==null) return false;
    var user=matchArray[1];
    var domain=matchArray[2];
    for (i=0; i<user.length; i++) {
        if (user.charCodeAt(i)>127) return false;
    }
    for (i=0; i<domain.length; i++) {
        if (domain.charCodeAt(i)>127) return false;
    }
    if( !checkUser(user)) return false;
    var IPArray=domain.match(ipDomainPat);
    if (IPArray!=null) {
        for (var i=1;i<=4;i++) {
            if (IPArray[i]>255) return false;
        }
        return true;
    }
    var domArr=domain.split(".");
    var len=domArr.length;
    for (i=0;i<len;i++) {
        if( !checkDomain(domArr[i]) ) return false;
    }
    return true;
}
function checkDomain(domain) {
    var validDomain = true;
    var domainArray = domain.match(commentPat);
    if( domainArray == null ) {
        if( domain.match(atomPat)==-1) validDomain = false;
    } else {
        for(var i=1; i<domainArray.length; i++) {
            if( domainArray[i] != "" && !checkDomain(domainArray[i]) ) validDomain = false;
        }
    }
    return validDomain;
}
function checkUser(user){
    var validUser = true;
    var userArray = user.match(commentPat);
    if( userArray == null ){
        if (user.match(localPat)==null)  validUser = false;
    }
    else {
        for(var i=1; i<userArray.length; i++) {
            if( userArray[i] != "" && !checkUser(userArray[i]) ) validUser = false;
        }
    }
    return validUser;
}
function complexEmailCheck(emailStr){
    if(emailStr == "") return false;
    if(emailStr.indexOf("@")==-1) return false;
    var matchArray=emailStr.match(complexPat);
    if (matchArray==null) {
        if( simpleEmailCheck(emailStr) ) return true;
        else return false;
    }
    var phrase=matchArray[1];
    var routeAddr=matchArray[2];
    if( !simpleEmailCheck(routeAddr) ) return false;
    else return true;
}

function writeEmail(name, domain, subject, body, linkname, classstyle) {
    if (subject == "") subject = null;
    if (body == "") body = null;
    if (linkname == "") linkname = null;
    if (classstyle == "") classstyle = "";
    if (subject == null && body == null) {
      document.write("<a href=\"mailto:" + name + "@" + domain + "\" class=\"" + classstyle + "\">");
    } else if (subject != null && body == null) {
      document.write("<a href=\"mailto:" + name + "@" + domain + "?subject=" + subject + "\" class=\"" + classstyle + "\">");
    } else if (subject == null && body != null) {
      document.write("<a href=\"mailto:" + name + "@" + domain + "?body=" + body + "\" class=\"" + classstyle + "\">");
    } else {
      document.write("<a href=\"mailto:" + name + "@" + domain + "?subject=" + subject + "&body=" + body + "\" class=\"" + classstyle + "\">");
    }
    if (linkname == null) {
      document.write(name + "@" + domain);
    } else {
      document.write(linkname);
    }
    document.write("</a>")
}

function writeDomain(emailstring) {
    var index;
    var result;
    if (!simpleEmailCheck(emailstring)) return emailstring;
    index = emailstring.indexOf("@");
    result= emailstring.substring(index+1, emailstring.length);
    return result;
    //alert(result);
}

function writeEmailTitle(emailstring) {
    if (!simpleEmailCheck(emailstring)) return emailstring;
    var index;
    var result;
    index = emailstring.indexOf("@");
    result= emailstring.substring(0, index);
    //alert(result);
    return result;
}
///////////////////////////////////////////////////////
function popUp(URL)
{
  day = new Date();
  id = day.getTime();
  eval("page" + id + " = window.open(URL, '" + id + "', 'toolbar=0,scrollbars=0,location=0,statusbar=0,menubar=0,resizable=0,width=280,height=415');");
}

function popUpPost(URL)
{
  day = new Date();
  id = day.getTime();
  eval("page" + id + " = window.open(URL, '" + id + "', 'toolbar=0,scrollbars=1,location=0,statusbar=0,menubar=0,resizable=0,width=280,height=415');");
}
  
function openWin(dir,name,w,h)
{
  var left = (screen.availWidth/2) - (w/2);
  var top = (screen.availHeight/2) - (h/2);
  colorWin = window.open(dir, name, 'scrollbars=1, toolbar=0, statusbar=0, width='+w+', height='+h+', left='+left+', top='+top);
  colorWin.focus()
}  

function dodel(gb,gburl){
  if(confirm(gb)){
    window.location = gburl
  }
}

var ie45,ns6,ns4,dom;
if (navigator.appName=="Microsoft Internet Explorer") {
  ie45=parseInt(navigator.appVersion)>=4;
} else if (navigator.appName=="Netscape") {
  ns6=parseInt(navigator.appVersion)>=5;
  ns4=parseInt(navigator.appVersion)<5;
}
dom=ie45 || ns6;

function showhide(id) {
  el = document.all ? document.all[id] : 
    dom ? document.getElementById(id) : 
    document.layers[id];
  els = dom ? el.style : el;
  if (dom){
    if (els.display == "none")
      els.display = "";
    else els.display = "none";
  } else if (ns4){
    if (els.display == "show")
      els.display = "hide";
    else els.display = "show";
  }
}

function isDateString(stringValue) {

  // this function is designed to mimic the "date" portion of the
  // VBScript IsDate() function, allowing dates to be validated
  // with JavaScript in browsers before you run into a problem
  // in ASP pages with date database columns or the VBScript
  // CDate() function; an exception is that string months
  // ("Jan," etc.) are not accepted

  // this function does not handle BC dates or dates past 12/31/9999

  // you obviously want to strip the comments from production scripts

  // create a String object
  var theString = new String(stringValue);

  // determine the delimiter character (must be ".")
  var delimiterCharacter
  if ( theString.indexOf('.') > 0 )
     delimiterCharacter = '.';
  else
     return false;

  // split the string into an array of tokens
  var theTokens = theString.split(delimiterCharacter);

  // there must be three tokens
  if ( theTokens.length != 3 )
     return false;

  // convert the tokens to String objects, which will be needed later,
  // stripping a single leading 0
  var tokenIndex;
  for ( tokenIndex = 0; tokenIndex < theTokens.length; tokenIndex++ ) {
     theTokens[tokenIndex] = new String(theTokens[tokenIndex])
     if ( theTokens[tokenIndex].charAt(0) == '0' )
        theTokens[tokenIndex] = theTokens[tokenIndex].substring(1, theTokens[tokenIndex].length);
  }

  // all of the tokens must be positive integers
  for ( tokenIndex = 0; tokenIndex < theTokens.length; tokenIndex++ ) {
     if ( ! isNonnegativeInteger(theTokens[tokenIndex]) )
        return false;
  }

  // we need to identify the year, month, and day tokens
  var numericValue;
  var yearTokenIndex = -1;
  var monthTokenIndex = -1;
  var dayTokenIndex = -1;
  for ( tokenIndex = 0; tokenIndex < theTokens.length; tokenIndex++ ) {

     // convert the value
     numericValue = parseInt(theTokens[tokenIndex], 10);

     // could this token be a month?
     if ( numericValue <= 12 ) {

        // yes; do we already have a month?
        if ( monthTokenIndex == -1 ) {

           // no; assign this token to the month and continue
           monthTokenIndex = tokenIndex;
           continue;
        }
        else {

           // we already have a month; this token could
           // also be the day; do we already have a day?
           if ( dayTokenIndex == -1 ) {

              // no; assign this token to the day and continue
              dayTokenIndex = tokenIndex;
              continue;
           }
           else {

              // we already have a day; this token could
              // also be the year; do we alreay have a year?
              if ( yearTokenIndex == -1 ) {

                 // no; assign this token to the year and continue
                 yearTokenIndex = tokenIndex;
                 continue;
              }
           }
        }
     }
     else {

        // the value is too large for a month;
        // could this token be a day?
        if ( numericValue <= 31 ) {

           // yes; do we already have a day?
           if ( dayTokenIndex == -1 ) {

              // no; assign this token to the day and continue
              dayTokenIndex = tokenIndex;
              continue;
           }
           else {

              // we already have a day; this token could
              // also be the year; do we alreay have a year?
              if ( yearTokenIndex == -1 ) {

                 // no; assign this token to the year and continue
                 yearTokenIndex = tokenIndex;
                 continue;
              }
           }
        }
        else {

           // the value is too large for a day;
           // could this token be a year?
           if ( numericValue <= 9999 ) {

              // yes; do we already have a year?
              if ( yearTokenIndex == -1 ) {

                 // no; assign this token to the year
                 yearTokenIndex = tokenIndex;
              }
           }
        }
     }
  }   // end of for loop

 // three tokens; we should have found tokens for year, month, and day
 if ( yearTokenIndex == -1 || monthTokenIndex == -1 || dayTokenIndex == -1 )

    // missing one or more
    return false;
 else

    // found all; however, VBScript can only handle the following sequences
    if ( monthTokenIndex == 0 ) {

       // must be m/d/y
       if ( dayTokenIndex != 1 || yearTokenIndex != 2)
          return false;
    }
    else
       if ( dayTokenIndex == 0 ) {

          // must be d/m/y
          if ( monthTokenIndex != 1 || yearTokenIndex != 2)
             return false;
       }
       else
          if ( yearTokenIndex == 0 ) {

             // must be y/m/d
             if ( monthTokenIndex != 1 || dayTokenIndex != 2)
                return false;
          }
          else

             // something is wrong
             return false;

    // make sure it's a valid date (we were testing days using a value
    // of 31, and that might be too many for the actual month)
    return isDate(theTokens[yearTokenIndex], theTokens[monthTokenIndex], theTokens[dayTokenIndex]);

}

function isTimeString(stringValue) {

  // this function is designed to mimic the "time" portion of the
  // VBScript IsDate() function, allowing times to be validated
  // with JavaScript in browsers before you run into a problem
  // in ASP pages with date database columns or the VBScript
  // CDate() function

  // you obviously want to strip the comments from production scripts
  // and place this function in the library file

  // create a String object
  var theString = new String(stringValue);

  // the string must have either two (hours and minutes) or three
  // (hours, minutes and seconds) tokens, delimited by ":";
  // split the string into an array of tokens
  var theTokens = theString.split(':');
  if ( theTokens.length < 2 || theTokens.length > 3 )
     return false;

  // convert the tokens to String objects, which will be needed later,
  // stripping whitespace
  var firstToken = new String(theTokens[0])
  firstToken = trim(firstToken);
  var middleToken;
  if ( theTokens.length == 3 ) {
     middleToken = new String(theTokens[1])
     middleToken = trim(middleToken);
  }
  var lastToken = new String(theTokens[theTokens.length - 1])
  lastToken = trim(lastToken);

  // the first token (hours) must be an integer between 0 and 23
  if ( ! isInteger(firstToken) )
     return false;
  if ( ! isIntegerInRange(firstToken, 0, 23) )
     return false;

  // are there three tokens?
  if ( theTokens.length == 3 ){

     // the middle token (minutes) must be an integer between 0 and 59
     if ( ! isInteger(middleToken) )
        return false;
     if ( ! isIntegerInRange(middleToken, 0, 59) )
        return false;
  }

  // the first one or two characters of the last token (either minutes
  // and optional am/pm indicator or seconds and am/pm indicator) must
  // be digits
  if ( ! isDigit(lastToken.charAt(0)) )
     return false;

  // the first character is a digit; split the last token into the minutes
  // or seconds value and the indicator; depending on the second character
  var lastValue;
  var ampmIndicator;
  if ( isDigit(lastToken.charAt(1)) ) {
     lastValue = new String(lastToken.substring(0, 2));
     if ( lastToken.length >= 3 )
        ampmIndicator = new String(trim(lastToken.substring(2, lastToken.length)));
     else
        ampmIndicator = new String();
  }
  else {
     lastValue = new String(lastToken.substring(0, 1));
     if ( lastToken.length >= 2 )
        ampmIndicator = new String(trim(lastToken.substring(1, lastToken.length)));
     else
        ampmIndicator = new String();
  }
  ampmIndicator = ampmIndicator.toUpperCase();

  // the last value must be between 0 and 59
  if ( ! isIntegerInRange(lastValue, 0, 59) )
     return false;

  // check the am/pm indicator, if there is one
  if ( ampmIndicator.length > 0 )
     if ( ! ( ampmIndicator == "AM" || ampmIndicator == "PM" ) )
        return false;

  // valid time
  return true;
}

// most of the following was derived from Netscape's FormChek.js
// library, which should be reviewed for documentation and comments

var daysInMonth = makeArray(12);
daysInMonth[1] = 31;
daysInMonth[2] = 29;
daysInMonth[3] = 31;
daysInMonth[4] = 30;
daysInMonth[5] = 31;
daysInMonth[6] = 30;
daysInMonth[7] = 31;
daysInMonth[8] = 31;
daysInMonth[9] = 30;
daysInMonth[10] = 31;
daysInMonth[11] = 30;
daysInMonth[12] = 31;

var whitespace = " \t\n\r";

function charInString(c, s) {
  for (i = 0; i < s.length; i++) {
     if (s.charAt(i) == c)
        return true;
   }
   return false
}

function daysInFebruary(year) {
   return ( ((year % 4 == 0) && ((!(year % 100 == 0)) || (year % 400 == 0))) ? 29 : 28 );
}

function isDate(year, month, day) {
   if ( ! ( isYear(year) && isMonth(month) && isDay(day) ) ) return false;
   var intYear = parseInt(year);
   var intMonth = parseInt(month);
   var intDay = parseInt(day);
   if ( intDay > daysInMonth[intMonth] ) return false;
   if ( ( intMonth == 2 ) && ( intDay > daysInFebruary(intYear) ) ) return false;
   return true;
}

function isDay(s) {
   return isIntegerInRange(s, 1, 31);
}

function isDigit(c) {
  return ( ( c >= "0" ) && ( c <= "9" ) )
}

function isInteger(s) {
  var i;
   for ( i = 0; i < s.length; i++ )
   {
       var c = s.charAt(i);
       if ( ! isDigit(c) ) return false;
   }
   return true;
}

function isIntegerInRange(s, a, b) {
   if ( ! isInteger(s) ) return false;
   var num = parseInt (s);
   return ( ( num >= a ) && ( num <= b ) );
}

function isMonth(s) {
   return isIntegerInRange (s, 1, 12);
}

function isNonnegativeInteger(s) {
   return ( isSignedInteger(s) && ( parseInt(s) >= 0 ) );
}

function isSignedInteger(s) {
   var startPos = 0;
   if ( ( s.charAt(0) == "-" ) || ( s.charAt(0) == "+" ) )
      startPos = 1;
   return ( isInteger(s.substring(startPos, s.length)) )
}

function isYear(s) {
  if ( ! isNonnegativeInteger(s) ) return false;
   return ( (s.length == 2) || (s.length == 4) );
}

function lTrim(s) {
  var i = 0;
   while ( (i < s.length) && charInString(s.charAt(i), whitespace) )
      i++;
   return s.substring(i, s.length);
}

function makeArray(n) {
  for ( var i = 1; i <= n; i++ ) {
     this[i] = 0
  }
  return this
}

function rTrim(s) {
  var i = 0;
   while ( (i < s.length) && charInString(s.charAt(i), whitespace) )
      i++;
   return s.substring(i, s.length);
}

function trim(s) {
  return lTrim(rTrim(s));
}

