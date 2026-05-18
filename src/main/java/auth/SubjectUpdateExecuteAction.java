package auth;

import bean.Subject;
import dao.SubjectDAO;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import tool.Action;

public class SubjectUpdateExecuteAction extends Action {

    public void execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

        String cd = request.getParameter("cd");
        String name = request.getParameter("name");
        String school_cd = request.getParameter("school_cd");

        // 未入力チェック（代替フロー①）
        if (name == null || name.trim().isEmpty()) {
            request.setAttribute("error", "このフィールドを入力して下さい");
            request.getRequestDispatcher("subject_update.jsp")
                   .forward(request, response);
            return;
        }

        Subject subject = new Subject();
        subject.setCd(cd);
        subject.setName(name);
        subject.setSchool_cd(school_cd);

        SubjectDAO dao = new SubjectDAO();
        boolean result = dao.update(subject);

        if (result) {
            request.getRequestDispatcher("subject_update_done.jsp")
                   .forward(request, response);
        } else {
            request.setAttribute("error", "更新に失敗しました");
            request.getRequestDispatcher("subject_update.jsp")
                   .forward(request, response);
        }
    }
}