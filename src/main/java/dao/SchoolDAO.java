package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import bean.School;

public class SchoolDAO extends DAO {

    public School find(String cd) throws Exception {

        School school = null;

        Connection con = getConnection();

        PreparedStatement st = con.prepareStatement(
            "SELECT * FROM school WHERE school_cd = ?"
        );
        
        st.setString(1, cd);
        
        ResultSet rs = st.executeQuery();

        if (rs.next()) {
            school = new School();

            school.setCd(rs.getString("school_cd"));
            school.setName(rs.getString("school_name"));
        }

        rs.close();
        st.close();
        con.close();

        return school;
    }
}