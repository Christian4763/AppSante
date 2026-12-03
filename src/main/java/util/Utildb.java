package util;

import java.sql.Connection;
import java.sql.DriverManager;

public class Utildb {
    public static Connection connexion() throws Exception{
        try{
            Class.forName("org.mariadb.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mariadb://localhost:3306/Sante","root","");
            conn.setAutoCommit(false);
            return conn;
        }catch(Exception e){
            throw e;
        }
    }
}
