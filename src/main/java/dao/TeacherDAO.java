package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import bean.Teacher;

public class TeacherDAO extends DAO {

    // searchメソッド（商品名で部分一致検索）

	public Teacher login(String id, String password) throws Exception {
        Teacher teacher=null;
        

        Connection con = getConnection();

        PreparedStatement st = con.prepareStatement(
            "SELECT * FROM teacher WHERE id=? and password= ?");
        st.setString(1,id);
        st.setString(2, password);
        

        ResultSet rs = st.executeQuery();

        while (rs.next()) {
            teacher  = new Teacher();
            teacher.setId(rs.getString("id"));
            teacher.setPassword(rs.getString("password"));
            teacher.setName(rs.getString("name"));
            teacher.setSchool_cd(rs.getString("school_cd"));
        }

        st.close();
        con.close();

        return teacher;
    }
}