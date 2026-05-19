package auth;

import java.util.List;

import bean.Subject;
import bean.Test;
import dao.SubjectDAO;
import dao.TestDAO;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import tool.Action;

public class TestRegistAction extends Action {

    @Override
    public void execute(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws Exception {

        request.setCharacterEncoding("UTF-8");

       
        SubjectDAO subjectDAO = new SubjectDAO();
        List<Subject> subjectList =
                subjectDAO.findAll();
        request.setAttribute(
                "subjectList",
                subjectList
        );

     
        String entYearStr =
                request.getParameter("ent_year");
        String classNum =
                request.getParameter("class_num");
        String subjectCd =
                request.getParameter("subject_cd");
        String noStr =
                request.getParameter("no");

        if (noStr == null) {

            request.getRequestDispatcher(
                    "test_regist.jsp")
                    .forward(request, response);

            return;
        }


        if (isEmpty(entYearStr)
                || isEmpty(classNum)
                || isEmpty(subjectCd)
                || isEmpty(noStr)) {

            request.setAttribute(
                    "error",
                    "入学年度とクラスと科目と回数を選択してください"
            );

            request.getRequestDispatcher(
                    "test_regist.jsp")
                    .forward(request, response);

            return;
        }

        int entYear;
        int no;

        try {

            entYear =
                    Integer.parseInt(entYearStr);

            no =
                    Integer.parseInt(noStr);

        } catch (NumberFormatException e) {

            request.setAttribute(
                    "error",
                    "入力値が不正です"
            );

            request.getRequestDispatcher(
                    "test_regist.jsp")
                    .forward(request, response);

            return;
        }


        TestDAO dao = new TestDAO();

        List<Test> list =
                dao.filter(
                        entYear,
                        classNum,
                        subjectCd,
                        no
                );


        if (list == null || list.isEmpty()) {

            request.setAttribute(
                    "error",
                    "学生情報が存在しませんでした"
            );

            request.getRequestDispatcher(
                    "test_regist.jsp")
                    .forward(request, response);

            return;
        }


        request.setAttribute(
                "searched",
                true
        );

        request.setAttribute(
                "testList",
                list
        );

        request.setAttribute(
                "ent_year",
                entYear
        );

        request.setAttribute(
                "class_num",
                classNum
        );

        request.setAttribute(
                "subject_cd",
                subjectCd
        );

        request.setAttribute(
                "no",
                no
        );

        request.getRequestDispatcher(
                "test_regist.jsp")
                .forward(request, response);
    }


    private boolean isEmpty(String str) {

        return str == null
                || str.trim().isEmpty();
    }
}