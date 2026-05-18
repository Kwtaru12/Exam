package auth;

import java.util.List;

import bean.Test;
import dao.TestDAO;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import tool.Action;

public class TestListStudentExecuteAction extends Action {

    @Override
    public void execute(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws Exception {

        String studentNo = request.getParameter("student_no");

        if (isEmpty(studentNo)) {
            request.setAttribute("error", "学生番号を入力してください");
            request.getRequestDispatcher("test_list.jsp")
                    .forward(request, response);
            return;
        }

        TestDAO dao = new TestDAO();
        List<Test> list = dao.filterStudent(studentNo);
        if (list == null || list.isEmpty()) {
            request.setAttribute("error", "成績情報が存在しませんでした");
            request.getRequestDispatcher("test_list.jsp")
                    .forward(request, response);
            return;
        }

        request.setAttribute("testList", list);
        request.getRequestDispatcher("test_list_student.jsp")
                .forward(request, response);
    }
    private boolean isEmpty(String str) {
        return str == null || str.trim().isEmpty();
    }
}