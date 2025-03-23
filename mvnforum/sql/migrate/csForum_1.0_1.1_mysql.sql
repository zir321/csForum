-- $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/sql/migrate/csForum_1.0_1.1_mysql.sql,v 1.3 2004/09/20 13:30:49 Ziska Exp $
-- $Author: Ziska $
-- $Revision: 1.3 $
-- $Date: 2004/09/20 13:30:49 $
--
-- This script is used to migrate csForum from V1.0 to V1.1
--
-- Database: MySql 4.1



  alter table mvnforumCategory
     modify CategoryName                   varchar(250)                   not null
  ;

  alter table mvnforumForum
     modify LastPostMemberName             VARCHAR(30)                    not null,
     modify ForumName                      varchar(250)                   not null,
     modify ForumPassword                  VARCHAR(41)                    not null
   ;


  alter table mvnforumGroups
     modify GroupOwnerName                 VARCHAR(30)                    not null,
     modify GroupName                      varchar(250)                   not null
  ;

  alter table mvnforumMember
     modify MemberName                     VARCHAR(30)                    not null,
     modify MemberPassword                 VARCHAR(41)                    not null,
     modify MemberFirstEmail               VARCHAR(60)                    not null,
     modify MemberEmail                    VARCHAR(60)                    not null,
     modify MemberFirstIP                  varchar(20)                    not null,
     modify MemberLastIP                   varchar(20)                    not null,
     modify MemberActivateCode             VARCHAR(40)                    not null,
     modify MemberTempPassword             VARCHAR(41)                    not null,
     modify MemberTitle                    varchar(250)                   not null,
     modify MemberSignature                VARCHAR(250)                   not null,
     modify MemberAvatar                   VARCHAR(200)                   not null,
     modify MemberSkin                     VARCHAR(70)                    not null,
     modify MemberLanguage                 VARCHAR(70)                    not null,
     modify MemberFirstname                VARCHAR(70)                    not null,
     modify MemberLastname                 VARCHAR(70)                    not null,
     modify MemberAddress                  VARCHAR(150)                   not null,
     modify MemberCity                     VARCHAR(70)                    not null,
     modify MemberState                    VARCHAR(70)                    not null,
     modify MemberCountry                  VARCHAR(70)                    not null,
     modify MemberPhone                    VARCHAR(40)                    not null,
     modify MemberMobile                   VARCHAR(40)                    not null,
     modify MemberFax                      VARCHAR(40)                    not null,
     modify MemberCareer                   VARCHAR(50)                    not null,
     modify MemberHomepage                 VARCHAR(200)                   not null,
     modify MemberYahoo                    VARCHAR(70)                    not null,
     modify MemberAol                      VARCHAR(70)                    not null,
     modify MemberIcq                      VARCHAR(70)                    not null,
     modify MemberMsn                      VARCHAR(70)                    not null,
     modify MemberCoolLink1                VARCHAR(200)                   not null,
     modify MemberCoolLink2                VARCHAR(200)                   not null
  ;

  alter table mvnforumMemberGroup
     modify MemberName                     VARCHAR(30)                    not null
  ;


  alter table mvnforumMessageFolder
     modify FolderName                     VARCHAR(30)                    not null
  ;

  alter table mvnforumPost
     modify MemberName                     VARCHAR(30)                    not null,
     modify LastEditMemberName             VARCHAR(30)                    not null,
     modify PostTopic                      VARCHAR(250)                   not null,
     modify PostCreationIP                 varchar(20)                    not null,
     modify PostLastEditIP                 varchar(20)                    not null,
     modify PostIcon                       VARCHAR(10)                    not null
  ;


  alter table mvnforumThread
     modify ThreadBody                     BLOB                           not null,
     modify MemberName                     VARCHAR(30)                    not null,
     modify LastPostMemberName             VARCHAR(30)                    not null,
     modify ThreadTopic                    VARCHAR(250)                   not null,
     modify ThreadIcon                     VARCHAR(10)                    not null
   ;


  alter table mvnforumAttachment
     modify AttachFilename                 VARCHAR(250)                   not null,
     modify AttachMimeType                 VARCHAR(70)                    not null,
     modify AttachDesc                     VARCHAR(250)                   not null,
     modify AttachCreationIP               VARCHAR(20)                    not null
  ;

  alter table mvnforumRank
     modify RankTitle                      VARCHAR(250)                   not null,
     modify RankImage                      VARCHAR(250)                   not null
  ;


