package auth;

import java.util.HashMap;
import java.util.Map;

import bean.Subject;
import bean.Teacher;
import dao.SubjectDAO;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import tool.Action;

public class SubjectCreateExecuteAction extends Action {

    public void execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

        HttpSession session = request.getSession();
        Teacher teacher = (Teacher) session.getAttribute("teacher");

        SubjectDAO dao = new SubjectDAO();
        Map<String, String> errors = new HashMap<>();

        // 入力取得
        String cd = request.getParameter("cd");
        String name = request.getParameter("name");
        if (cd == null || cd.isEmpty()) {
            errors.put("cd", "科目コードを入力してください");
        }

        if (name == null || name.isEmpty()) {
            errors.put("name", "科目名を入力してください");
        }

        // ❗ 重複チェック
        if (cd != null && !cd.isEmpty()) {
            if (dao.get(cd) != null) {
                errors.put("cd", "科目コードが重複しています");
            }
        }

        // エラーがある場合
        if (!errors.isEmpty()) {
            request.setAttribute("errors", errors);
            request.getRequestDispatcher("subject_create.jsp")
                   .forward(request, response);
            return;
        }

        // 登録処理
        Subject subject = new Subject();
        subject.setCd(cd);
        subject.setName(name);
        subject.setSchool_cd(teacher.getSchool_cd()); 

        dao.insert(subject);

        // 完了画面へ
        request.getRequestDispatcher("subject_create_done.jsp")
               .forward(request, response);
    }
}