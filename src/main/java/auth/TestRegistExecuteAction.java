package auth;

import bean.School;
import bean.Student;
import bean.Subject;
import bean.Test;
import dao.TestDAO;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import tool.Action;

public class TestRegistExecuteAction extends Action {

    @Override
    public void execute(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws Exception {

        request.setCharacterEncoding("UTF-8");
       
        String classNum = request.getParameter("class_num");
        String subjectCd =request.getParameter("subject_cd");
        int no =Integer.parseInt(request.getParameter("no"));
        String[] studentNos =request.getParameterValues("student_no");
        String[] points =request.getParameterValues("point");
        TestDAO dao = new TestDAO();
        boolean hasError = false;

        for (int i = 0; i < studentNos.length; i++) {

            String studentNo = studentNos[i];
            String pointStr = points[i];


            if (pointStr == null
                    || pointStr.trim().isEmpty()) {

                continue;
            }

            int point;

            try {

                point = Integer.parseInt(pointStr);

            } catch (Exception e) {

                hasError = true;
                continue;
            }

            
            if (point < 0 || point > 100) {

                hasError = true;
                continue;
            }

          

            Student student = new Student();
            student.setNo(studentNo);

            Subject subject = new Subject();
            subject.setCd(subjectCd);

            
            School school = new School();

            
            school.setCd("oom");

            Test test = new Test();

            test.setStudent(student);
            test.setSubject(subject);
            test.setSchool(school);
            test.setClassNum(classNum);
            test.setNo(no);
            test.setPoint(point);

       
            dao.save(test);
        }

    
        if (hasError) {

            request.setAttribute(
                    "error",
                    "一部の入力値が不正でした"
            );

            request.getRequestDispatcher(
                    "test_regist.jsp")
                    .forward(request, response);

            return;
        }


        request.getRequestDispatcher(
                "test_regist_done.jsp")
                .forward(request, response);
    }
}