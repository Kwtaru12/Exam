package auth;

import bean.Subject;
import bean.Teacher;
import dao.SubjectDAO;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import tool.Action;

public class SubjectUpdateAction extends Action {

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

        // ❗ 他校データ防止
        if (subject == null ||
            !subject.getSchool_cd().equals(teacher.getSchool_cd())) {
            response.sendRedirect("SubjectList.action");
            return;
        }

        request.setAttribute("cd", subject.getCd());
        request.setAttribute("name", subject.getName());
        request.setAttribute("school_cd", subject.getSchool_cd());

        request.getRequestDispatcher("subject_update.jsp")
               .forward(request, response);
    }
}