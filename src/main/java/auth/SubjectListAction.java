package auth;

import java.util.List;

import bean.Subject;
import bean.Teacher;
import dao.SubjectDAO;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import tool.Action;

public class SubjectListAction extends Action {

    public void execute(
        HttpServletRequest request,
        HttpServletResponse response
    ) throws Exception {

        HttpSession session = request.getSession();
        Teacher teacher = (Teacher) session.getAttribute("teacher");

        if (teacher == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String subjectName = request.getParameter("f2");

        SubjectDAO dao = new SubjectDAO();
        List<Subject> subjects;

        // 検索あり
        if (subjectName != null && !subjectName.trim().isEmpty()) {
            subjects = dao.search(subjectName);
        }
        // 初期表示：全件
        else {
            subjects = dao.findAll();
        }

        request.setAttribute("subjects", subjects);

        request.getRequestDispatcher("subject_list.jsp")
               .forward(request, response);
    }
}