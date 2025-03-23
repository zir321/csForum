The content of this directory:

NOTE: If this folder does not contain the driver for your database, please 
      look at the short guide in the header of sql/mvnForum_<yourdatabase>.sql
      Ex: The driver for Oracle is in sql/mvnForum_oracle9.sql


mysql-connector-java-3.0.14-production-bin.jar 
    Description: driver for Mysql (Connector/J)
    Driver     : com.mysql.jdbc.Driver
    Url        : jdbc:mysql://<host>/<database>?useUnicode=true&characterEncoding=utf-8
    Version    : 3.0.14-production



mm.mysql-2.0.14-bin.jar
    Description: driver for Mysql 
    Driver     : org.gjt.mm.mysql.Driver
    Url        : jdbc:mysql://<host>/<database>?useUnicode=true&characterEncoding=utf-8
    Version    : 2.0.14
    Note       : latest driver is here http://www.mysql.com/downloads/api-jdbc-stable.html


hsqldb.jar 
    Description: driver and database engine for hsqldb
    Driver     : org.hsqldb.jdbcDriver
    Url        : jdbc:hsqldb:<database>
    Version    : 1.7.2 RC6c
    Note       : latest driver is here http://hsqldb.sourceforge.net



postgresql.jar 
    Description: driver for PostgreSql 
    Driver     : org.postgresql.Driver
    Url        : jdbc:postgresql://host:port/database
    Version    : 7.3
    Note       : latest driver is here http://jdbc.postgresql.org/download.html



jtds-0.8.jar 
    Description: driver for MS Sql Server or Sybase
    Driver     : net.sourceforge.jtds.jdbc.Driver
    Url        : jdbc:jtds:sqlserver://<hostname>[:<port][/<dbname>][;<property>=<value>[;...]]
                 jdbc:jtds:sybase://<hostname>[:<port][/<dbname>][;<property>=<value>[;...]]
    Version    : 0.8
    Note       : latest driver is here http://jtds.sourceforge.net/
    Note       : <port> is the port the server is listening to (with a default of 1433 for SQL Server 
                 and 4000 for Sybase) and <database> is the database name -- or catalog 
                 in the JDBC terminology -- (default is 'master').

