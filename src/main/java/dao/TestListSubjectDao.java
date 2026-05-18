package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import bean.Subject;
public class TestListSubjectDao extends DAO {
    public List<Subject> filter() {
        List<Subject> list = new ArrayList<>();
        try {
            Connection con = getConnection();
            String sql = "SELECT * FROM subject";
            PreparedStatement st =
                    con.prepareStatement(sql);
            ResultSet rs = st.executeQuery();
            while(rs.next()) {
                Subject subject = new Subject();
                subject.setCd(rs.getString("cd"));
                subject.setName(rs.getString("name"));
                list.add(subject);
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