package auth;

import java.util.HashSet;
import java.util.List;
import java.util.Set;

import bean.Student;
import bean.Test;
import dao.StudentDAO;
import dao.SubjectDAO;
import dao.TestDAO;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import tool.Action;

public class TestListAction extends Action {

    @Override
    public void execute(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws Exception {

        request.setCharacterEncoding("UTF-8");

       
        StudentDAO studentDao = new StudentDAO();

        List<Student> studentList =
                studentDao.filter("1", true);

        Set<Integer> entYearSet =
                new HashSet<>();

        Set<String> classNumSet =
                new HashSet<>();

        for (Student s : studentList) {

            entYearSet.add(
                    s.getEntYear()
            );

            classNumSet.add(
                    s.getClassNum()
            );
        }

        request.setAttribute(
                "entYearSet",
                entYearSet
        );

        request.setAttribute(
                "classNumSet",
                classNumSet
        );

      
        SubjectDAO subjectDao =
                new SubjectDAO();

        request.setAttribute(
                "subjectList",
                subjectDao.findAll()
        );

        
        String entYearStr =
                request.getParameter("ent_year");

        String classNum =
                request.getParameter("class_num");

        String subjectCd =
                request.getParameter("subject_cd");

        String studentNo =
                request.getParameter("student_no");

        
        if (entYearStr == null
                && studentNo == null) {

            request.getRequestDispatcher(
                    "test_list.jsp")
                    .forward(request, response);

            return;
        }

        TestDAO dao = new TestDAO();

        List<Test> list = null;

     
        if (studentNo != null
                && !studentNo.trim().isEmpty()) {

            list =
                dao.filterStudent(studentNo);

            
            
           if (list == null || list.isEmpty()) {

                request.setAttribute(
                        "error",
                        "成績情報が存在しませんでした"
                );
            }

            request.setAttribute(
                    "testList",
                    list
            );

            request.setAttribute(
                    "student_no",
                    studentNo
            );

            request.getRequestDispatcher(
                    "test_list_student.jsp")
                    .forward(request, response);

            return;
        }


        if (isEmpty(entYearStr)
                || isEmpty(classNum)
                || isEmpty(subjectCd)) {

            request.setAttribute(
                    "error",
                    "入学年度・クラス・科目を選択してください"
            );

            request.getRequestDispatcher(
                    "test_list.jsp")
                    .forward(request, response);

            return;
        }

        int entYear;

        try {

            entYear =
                    Integer.parseInt(entYearStr);

        } catch (NumberFormatException e) {

            request.setAttribute(
                    "error",
                    "入力値が不正です"
            );

            request.getRequestDispatcher(
                    "test_list.jsp")
                    .forward(request, response);

            return;
        }


        list = dao.filter(
                entYear,
                classNum,
                subjectCd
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
                "subject_name",
                subjectDao.get(subjectCd).getName()
        );


        if (list == null || list.isEmpty()) {

            request.setAttribute(
                    "error",
                    "成績情報が存在しませんでした"
            );
        }

        request.setAttribute(
                "testList",
                list
        );

        request.getRequestDispatcher(
                "test_list_subject.jsp")
                .forward(request, response);
    }


    private boolean isEmpty(String str) {

        return str == null
                || str.trim().isEmpty();
    }
}