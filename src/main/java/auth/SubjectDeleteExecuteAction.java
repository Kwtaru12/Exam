package auth;

import bean.Subject;
import bean.Teacher;
import dao.SubjectDAO;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import tool.Action;

public class SubjectDeleteExecuteAction extends Action {

    public void execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

        HttpSession session = request.getSession();
        Teacher teacher = (Teacher) session.getAttribute("teacher");

        if (teacher == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String cd = request.getParameter("cd");

        SubjectDAO dao = new SubjectDAO();
        Subject subject = dao.get(cd);

        if (subject == null ||
            subject.getSchool_cd() == null ||
            !subject.getSchool_cd().equals(teacher.getSchool_cd())) {
            response.sendRedirect("SubjectList.action");
            return;
        }

        dao.delete(cd);

        // 完了画面へ
        request.getRequestDispatcher("subject_delete_done.jsp").forward(request, response);
    }
}