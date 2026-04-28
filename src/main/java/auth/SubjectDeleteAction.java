package auth;

import bean.Subject;
import bean.Teacher;
import dao.SubjectDAO;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import tool.Action;

public class SubjectDeleteAction extends Action {

    public void execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

        HttpSession session = request.getSession();
        Teacher teacher = (Teacher) session.getAttribute("teacher");

        if (teacher == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String cd = request.getParameter("cd");

        if (cd == null || cd.isEmpty()) {
            response.sendRedirect("SubjectList.action");
            return;
        }

        SubjectDAO dao = new SubjectDAO();
        Subject subject = dao.get(cd);

        if (subject == null ||
            subject.getSchool_cd() == null ||
            !subject.getSchool_cd().equals(teacher.getSchool_cd())) {
            response.sendRedirect("SubjectList.action");
            return;
        }

        // JSPへ渡す
        request.setAttribute("subject", subject);

        // 削除確認画面へ
        request.getRequestDispatcher("subject_delete.jsp").forward(request, response);
    }
}