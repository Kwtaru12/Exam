package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import bean.Student;
public class TestListStudentDao extends DAO {
    public List<Student> filter(String classNum) {
        List<Student> list = new ArrayList<>();
        try {
            Connection con = getConnection();
            PreparedStatement st = con.prepareStatement(
                "SELECT no, name FROM student WHERE class_num = ?"
            );
            st.setString(1, classNum);
            ResultSet rs = st.executeQuery();
            while(rs.next()) {
                Student student = new Student();
                student.setNo(rs.getString("no"));
                student.setName(rs.getString("name"));
                list.add(student);
            }
            rs.close();
            st.close();
            con.close();
        } catch(Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}