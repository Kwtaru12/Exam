package bean;
 
public class Teacher implements java.io.Serializable {//シリアライズ指定
	 private String id;//変数はすべてprivate(直接アクセス禁止)
	 private String password;
	 private String name;
	 private String school_cd;
	 public String getId() {//get+変数名（先頭は大文字）で書くのが通例　オブジェクトからデータを取り出す操作
		 return id;
	 }
	 public String getPassword() {
		 return password;
	 }
	 public String getName() {
		 return name;
	 }
	 public String getSchool_cd() {
		 return school_cd;
	 }
	 public void setId(String id) {//set+変数名 オブジェクトにデータを入れる操作
		 this.id=id;
	 }
	 public void setPassword(String password) {
		 this.password=password;
	 }
	 public void setName(String name) {
		 this.name = name;
	 }
	 public void setSchool_cd(String school_cd) {
		 this.school_cd = school_cd;
	 }
}