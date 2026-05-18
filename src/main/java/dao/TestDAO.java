package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import bean.Student;
import bean.Subject;
import bean.Test;

public class TestDAO extends DAO {

    // =========================
    // 登録
    // =========================
    public boolean save(Test test) throws Exception {

        Connection con = getConnection();

        PreparedStatement st = con.prepareStatement(
            "INSERT INTO test " +
            "(student_no, subject_cd, school_cd, class_num, no, point) " +
            "VALUES (?, ?, ?, ?, ?, ?)"
        );

        st.setString(1, test.getStudent().getNo());
        st.setString(2, test.getSubject().getCd());
        st.setString(3, test.getSchool().getCd());
        st.setString(4, test.getClassNum());
        st.setInt(5, test.getNo());
        st.setInt(6, test.getPoint());

        int count = st.executeUpdate();

        st.close();
        con.close();

        return count > 0;
    }

    // =========================
    // 更新
    // =========================
    public boolean update(Test test) throws Exception {

        Connection con = getConnection();

        PreparedStatement st = con.prepareStatement(
            "UPDATE test SET point = ? " +
            "WHERE student_no = ? " +
            "AND subject_cd = ? " +
            "AND school_cd = ? " +
            "AND class_num = ? " +
            "AND no = ?"
        );

        st.setInt(1, test.getPoint());
        st.setString(2, test.getStudent().getNo());
        st.setString(3, test.getSubject().getCd());
        st.setString(4, test.getSchool().getCd());
        st.setString(5, test.getClassNum());
        st.setInt(6, test.getNo());

        int count = st.executeUpdate();

        st.close();
        con.close();

        return count > 0;
    }

    // =========================
    // 条件検索（回数なし）
    // =========================
    public List<Test> filter(
            int entYear,
            String classNum,
            String subjectCd
    ) throws Exception {

        List<Test> list = new ArrayList<>();

        Connection con = getConnection();

        PreparedStatement st = con.prepareStatement(

            "SELECT " +

            "s.no AS student_no, " +
            "s.name AS student_name, " +
            "s.ent_year AS student_ent_year, " +
            "s.class_num AS student_class_num, " +

            "t.subject_cd, " +
            "sub.name AS subject_name, " +

            "t.point, " +
            "t.no AS test_no " +

            "FROM student s " +

            "LEFT JOIN test t " +
            "ON s.no = t.student_no " +
            "AND t.subject_cd = ? " +
            "AND t.class_num = ? " +

            "LEFT JOIN subject sub " +
            "ON t.subject_cd = sub.cd " +

            "WHERE s.ent_year = ? " +
            "AND s.class_num = ? " +

            "ORDER BY s.no ASC"
        );

        st.setString(1, subjectCd);
        st.setString(2, classNum);
        st.setInt(3, entYear);
        st.setString(4, classNum);

        ResultSet rs = st.executeQuery();

        while (rs.next()) {

            Student student = new Student();

            student.setNo(
                    rs.getString("student_no"));

            student.setName(
                    rs.getString("student_name"));

            student.setEntYear(
                    rs.getInt("student_ent_year"));

            student.setClassNum(
                    rs.getString("student_class_num"));

            Subject subject = new Subject();

            subject.setCd(
                    rs.getString("subject_cd"));

            subject.setName(
                    rs.getString("subject_name"));

            Test test = new Test();

            test.setStudent(student);

            test.setSubject(subject);

            test.setClassNum(
                    rs.getString("student_class_num"));

            test.setPoint(
                    rs.getInt("point"));

            test.setNo(
                    rs.getInt("test_no"));

            list.add(test);
        }

        rs.close();
        st.close();
        con.close();

        return list;
    }

    // =========================
    // 条件検索（回数あり）
    // =========================
    public List<Test> filter(
            int entYear,
            String classNum,
            String subjectCd,
            int no
    ) throws Exception {

        List<Test> list = new ArrayList<>();

        Connection con = getConnection();

        PreparedStatement st = con.prepareStatement(

            "SELECT " +

            "s.no AS student_no, " +
            "s.name AS student_name, " +
            "s.ent_year AS student_ent_year, " +
            "s.class_num AS student_class_num, " +

            "t.subject_cd, " +
            "sub.name AS subject_name, " +

            "t.point, " +
            "t.no AS test_no " +

            "FROM student s " +

            "LEFT JOIN test t " +
            "ON s.no = t.student_no " +
            "AND t.subject_cd = ? " +
            "AND t.class_num = ? " +
            "AND t.no = ? " +

            "LEFT JOIN subject sub " +
            "ON t.subject_cd = sub.cd " +

            "WHERE s.ent_year = ? " +
            "AND s.class_num = ? " +

            "ORDER BY s.no ASC"
        );

        st.setString(1, subjectCd);
        st.setString(2, classNum);
        st.setInt(3, no);
        st.setInt(4, entYear);
        st.setString(5, classNum);

        ResultSet rs = st.executeQuery();

        while (rs.next()) {

            Student student = new Student();

            student.setNo(
                    rs.getString("student_no"));

            student.setName(
                    rs.getString("student_name"));

            student.setEntYear(
                    rs.getInt("student_ent_year"));

            student.setClassNum(
                    rs.getString("student_class_num"));

            Subject subject = new Subject();

            subject.setCd(
                    rs.getString("subject_cd"));

            subject.setName(
                    rs.getString("subject_name"));

            Test test = new Test();

            test.setStudent(student);

            test.setSubject(subject);

            test.setClassNum(
                    rs.getString("student_class_num"));

            test.setPoint(
                    rs.getInt("point"));

            test.setNo(
                    rs.getInt("test_no"));

            list.add(test);
        }

        rs.close();
        st.close();
        con.close();

        return list;
    }

    // =========================
    // 学生別検索
    // =========================
    public List<Test> filterStudent(
            String studentNo
    ) throws Exception {

        List<Test> list = new ArrayList<>();

        Connection con = getConnection();

        PreparedStatement st = con.prepareStatement(

            "SELECT " +

            "s.no AS student_no, " +
            "s.name AS student_name, " +
            "s.ent_year AS student_ent_year, " +
            "s.class_num AS student_class_num, " +

            "t.subject_cd, " +
            "sub.name AS subject_name, " +

            "t.no AS test_no, " +
            "t.point " +

            "FROM test t " +

            "INNER JOIN student s " +
            "ON t.student_no = s.no " +

            "INNER JOIN subject sub " +
            "ON t.subject_cd = sub.cd " +

            "WHERE t.student_no = ? " +

            "ORDER BY t.no ASC"
        );

        st.setString(1, studentNo);

        ResultSet rs = st.executeQuery();

        while (rs.next()) {

            Student student = new Student();

            student.setNo(
                    rs.getString("student_no"));

            student.setName(
                    rs.getString("student_name"));

            student.setEntYear(
                    rs.getInt("student_ent_year"));

            student.setClassNum(
                    rs.getString("student_class_num"));

            Subject subject = new Subject();

            subject.setCd(
                    rs.getString("subject_cd"));

            subject.setName(
                    rs.getString("subject_name"));

            Test test = new Test();

            test.setStudent(student);

            test.setSubject(subject);

            test.setClassNum(
                    rs.getString("student_class_num"));

            test.setNo(
                    rs.getInt("test_no"));

            test.setPoint(
                    rs.getInt("point"));

            list.add(test);
        }

        rs.close();
        st.close();
        con.close();

        return list;
    }
}