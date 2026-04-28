package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import bean.School;
import bean.Student;

public class StudentDAO extends DAO {
	
	String baseSql= "select * from student where school_cd = ?";

	//学生番号でstudentテーブルを検索するメソッド
	public Student get(String no) throws Exception {
		Student student = new Student();
		Connection con=getConnection();
		PreparedStatement st = con.prepareStatement("select * from student where no=?");
		// プリペアードステートメントに学生番号をバインド
		st.setString(1, no);
		ResultSet resultSet=st.executeQuery();
		// リストへの格納処理を実行
		if (resultSet.next()) {
			// 学生インスタンスに検索結果をセット
			student.setNo(resultSet.getString("no"));
			student.setName(resultSet.getString("name"));
			student.setEntYear(resultSet.getInt("ent_year"));
			student.setClassNum(resultSet.getString("class_num"));
			student.setIsAttend(resultSet.getBoolean("is_attend"));
			student.setSchool(resultSet.getString("school_cd"));
		} else {
			student = null;//学生情報が存在しない場合はnullとする（新規登録）
		}
		st.close();
		con.close();
		return student;
	}

	//SQL実行結果をstudentにセットするメソッド（リファクタリング向け）
	public List<Student> postFilter(ResultSet ResultSet,School school) throws Exception{
		return null;
	}
	
	//学校コード、入学年度、クラス番号、在籍有無で絞り込むメソッド
	public List<Student> filter(String school_cd,int entYear,String classNum,boolean isAttend) throws Exception{
		// リストを初期化
		List<Student> list = new ArrayList<>();
		// SQL文の条件
		String conditions = " and ent_year = ? and class_num = ?";
		String order = " order by no asc";
		// SQL文を在学フラグ
		String conditionIsAttend = "";
		// 在学フラグがtrueの場合
		if (isAttend) {
			conditionIsAttend = " and is_attend = true";
		}
		Connection con=getConnection();
		// プリペアードステートメントにSQL文をセット
		PreparedStatement st = con.prepareStatement(baseSql + conditions + conditionIsAttend + order);
		// プリペアードステートメントにバインド
		st.setString(1, school_cd);
		st.setInt(2, entYear);
		st.setString(3, classNum);

		// プリペアードステートメントを実行
		ResultSet resultSet=st.executeQuery();
		// リストへの格納処理を実行
		while (resultSet.next()) {
			// 学生インスタンスを初期化
			Student student = new Student();
			// 学生インスタンスに検索結果をセット
			student.setNo(resultSet.getString("no"));
			student.setName(resultSet.getString("name"));
			student.setEntYear(resultSet.getInt("ent_year"));
			student.setClassNum(resultSet.getString("class_num"));
			student.setIsAttend(resultSet.getBoolean("is_attend"));
			student.setSchool(resultSet.getString("school_cd"));
			// リストに追加
			list.add(student);
		}
		st.close();
		con.close();
		System.out.println(list);
		return list;
		
	}
	//学校コード、入学年度、在籍有無で絞り込むメソッド
	public List<Student> filter(String school_cd,int entYear,boolean isAttend) throws Exception{
		// リストを初期化
		List<Student> list = new ArrayList<>();
		// SQL文の条件
		String conditions = " and ent_year = ?";
		String order = " order by no asc";
		// SQL文を在学フラグ
		String conditionIsAttend = "";
		// 在学フラグがtrueの場合
		if (isAttend) {
			conditionIsAttend = " and is_attend = true";
		}
		Connection con=getConnection();
		// プリペアードステートメントにSQL文をセット
		PreparedStatement st = con.prepareStatement(baseSql + conditions + conditionIsAttend + order);
		// プリペアードステートメントにバインド
		st.setString(1, school_cd);
		st.setInt(2, entYear);
		// プリペアードステートメントを実行
		ResultSet resultSet=st.executeQuery();
		// リストへの格納処理を実行
		while (resultSet.next()) {
			// 学生インスタンスを初期化
			Student student = new Student();
			// 学生インスタンスに検索結果をセット
			student.setNo(resultSet.getString("no"));
			student.setName(resultSet.getString("name"));
			student.setEntYear(resultSet.getInt("ent_year"));
			student.setClassNum(resultSet.getString("class_num"));
			student.setIsAttend(resultSet.getBoolean("is_attend"));
			student.setSchool(resultSet.getString("school_cd"));
			// リストに追加
			list.add(student);
		}
		st.close();
		con.close();
		return list;
	}

	//学校コード、在籍有無で絞り込むメソッド
	public List<Student> filter(String school_cd,boolean isAttend) throws Exception{
		
		// リストを初期化
		List<Student> list = new ArrayList<>();
		// SQL文の条件
		String order = " order by no asc";
		// SQL文を在学フラグ
		String conditionIsAttend = "";
		// 在学フラグがtrueの場合
		if (isAttend) {
			conditionIsAttend = " and is_attend = true";
		}
		Connection con=getConnection();
		// プリペアードステートメントにSQL文をセット
		PreparedStatement st = con.prepareStatement(baseSql + conditionIsAttend + order);
		// プリペアードステートメントに学校コードをバインド
		st.setString(1, school_cd);
		// プリペアードステートメントを実行
		ResultSet resultSet=st.executeQuery();
		// リストへの格納処理を実行
		while (resultSet.next()) {
			// 学生インスタンスを初期化
			Student student = new Student();
			// 学生インスタンスに検索結果をセット
			student.setNo(resultSet.getString("no"));
			student.setName(resultSet.getString("name"));
			student.setEntYear(resultSet.getInt("ent_year"));
			student.setClassNum(resultSet.getString("class_num"));
			student.setIsAttend(resultSet.getBoolean("is_attend"));
			student.setSchool(resultSet.getString("school_cd"));
			// リストに追加
			list.add(student);
		}
		st.close();
		con.close();
		return list;	
	}
	public boolean save(Student student) throws Exception {
		Connection con = getConnection();
		PreparedStatement st = null;
		// リザルトセット（不要）
		//ResultSet resultSet = null;
		
		//studentから取り出した学生番号でgetメソッドを実行
		//getメソッドは学生番号でstudentテーブルを検索するメソッド
		//studentテーブルに存在する→既にテーブルに存在する情報（変更）
		//studentテーブルに存在しない→新規登録
		Student old = get(student.getNo());
		if(old==null) {
			//oldがnullなので新規登録処理を実行 学生の情報がない場合
			st = con.prepareStatement("insert into student(no, name, ent_year, class_num, is_attend, school_cd) values(?, ?, ?, ?, ?, ?)");
			// プリペアードステートメントに値をバインド
			st.setString(1, student.getNo());
			st.setString(2, student.getName());
			st.setInt(3, student.getEntYear());
			st.setString(4, student.getClassNum());
			st.setBoolean(5, student.getIsAttend());
			st.setString(6, student.getSchool());
		} else {
			// oldがnullじゃないので変更処理を実行 その学生の情報がある場合
			st = con.prepareStatement("update student set name = ?, ent_year = ?, class_num = ?, is_attend = ? where no = ?");
			// プリペアードステートメントに値をバインド
			st.setString(1, student.getName());
			st.setInt(2, student.getEntYear());
			st.setString(3, student.getClassNum());
			st.setBoolean(4, student.getIsAttend());
			st.setString(5, student.getNo());
		}
			// SQLの実行実行
		st.executeUpdate();
		st.close();
		con.close();		
		return true;		
	}	
}