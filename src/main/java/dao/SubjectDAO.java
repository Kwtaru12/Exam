package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import bean.Subject;

public class SubjectDAO extends DAO {

    // =========================
    // 全件取得
    // =========================
    public List<Subject> findAll() throws Exception {

        Connection con = getConnection();

        PreparedStatement st = con.prepareStatement(
            "select * from subject order by cd"
        );

        ResultSet rs = st.executeQuery();

        List<Subject> list = new ArrayList<>();

        while (rs.next()) {
            Subject s = new Subject();
            s.setCd(rs.getString("cd"));
            s.setName(rs.getString("name"));
            s.setSchool_cd(rs.getString("school_cd"));
            list.add(s);
        }

        st.close();
        con.close();

        return list;
    }

    // =========================
    // 検索（名前のみ）
    // =========================
    public List<Subject> search(String name) throws Exception {

        Connection con = getConnection();

        PreparedStatement st = con.prepareStatement(
            "select * from subject where name like ? order by cd"
        );

        st.setString(1, "%" + name + "%");

        ResultSet rs = st.executeQuery();

        List<Subject> list = new ArrayList<>();

        while (rs.next()) {
            Subject s = new Subject();
            s.setCd(rs.getString("cd"));
            s.setName(rs.getString("name"));
            s.setSchool_cd(rs.getString("school_cd"));
            list.add(s);
        }

        st.close();
        con.close();

        return list;
    }

    // =========================
    // 1件取得
    // =========================
    public Subject get(String cd) throws Exception {

        Connection con = getConnection();

        PreparedStatement st = con.prepareStatement(
            "select * from subject where cd = ?"
        );

        st.setString(1, cd);

        ResultSet rs = st.executeQuery();

        Subject subject = null;

        if (rs.next()) {
            subject = new Subject();
            subject.setCd(rs.getString("cd"));
            subject.setName(rs.getString("name"));
            subject.setSchool_cd(rs.getString("school_cd"));
        }

        st.close();
        con.close();

        return subject;
    }

    // =========================
    // 登録
    // =========================
    public boolean insert(Subject subject) throws Exception {

        Connection con = getConnection();

        PreparedStatement st = con.prepareStatement(
            "insert into subject(cd, name, school_cd) values(?, ?, ?)"
        );

        st.setString(1, subject.getCd());
        st.setString(2, subject.getName());
        st.setString(3, subject.getSchool_cd());

        int count = st.executeUpdate();

        st.close();
        con.close();

        return count > 0;
    }

    // =========================
    // 更新
    // =========================
    public boolean update(Subject subject) throws Exception {

        Connection con = getConnection();

        PreparedStatement st = con.prepareStatement(
            "update subject set name = ?, school_cd = ? where cd = ?"
        );

        st.setString(1, subject.getName());
        st.setString(2, subject.getSchool_cd());
        st.setString(3, subject.getCd());

        int count = st.executeUpdate();

        st.close();
        con.close();

        return count > 0;
    }

    // =========================
    // 削除
    // =========================
    public boolean delete(String cd) throws Exception {

        Connection con = getConnection();

        PreparedStatement st = con.prepareStatement(
            "delete from subject where cd = ?"
        );

        st.setString(1, cd);

        int count = st.executeUpdate();

        st.close();
        con.close();

        return count > 0;
    }
}