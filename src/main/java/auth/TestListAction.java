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

        // =========================
        // 入学年度・クラス一覧取得
        // =========================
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

        // =========================
        // 科目一覧
        // =========================
        SubjectDAO subjectDao =
                new SubjectDAO();

        request.setAttribute(
                "subjectList",
                subjectDao.findAll()
        );

        // =========================
        // パラメータ取得
        // =========================
        String entYearStr =
                request.getParameter("ent_year");

        String classNum =
                request.getParameter("class_num");

        String subjectCd =
                request.getParameter("subject_cd");

        String studentNo =
                request.getParameter("student_no");

        // =========================
        // 初期表示
        // =========================
        if (entYearStr == null
                && studentNo == null) {

            request.getRequestDispatcher(
                    "test_list.jsp")
                    .forward(request, response);

            return;
        }

        TestDAO dao = new TestDAO();

        List<Test> list = null;

        // =========================
        // 学生番号検索
        // =========================
        if (studentNo != null
                && !studentNo.trim().isEmpty()) {

            list =
                dao.filterStudent(studentNo);

            // =========================
            // データなし
            // =========================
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

            // =========================
            // 学生検索画面へ
            // =========================
            request.getRequestDispatcher(
                    "test_list_student.jsp")
                    .forward(request, response);

            return;
        }

        // =========================
        // 条件検索
        // =========================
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

        // =========================
        // 科目検索
        // =========================
        list = dao.filter(
                entYear,
                classNum,
                subjectCd
        );

        // =========================
        // 検索条件保持
        // =========================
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

        // =========================
        // 科目名取得
        // =========================
        request.setAttribute(
                "subject_name",
                subjectDao.get(subjectCd).getName()
        );

        // =========================
        // データなし
        // =========================
        if (list == null || list.isEmpty()) {

            request.setAttribute(
                    "error",
                    "成績情報が存在しませんでした"
            );
        }

        // =========================
        // JSPへ渡す
        // =========================
        request.setAttribute(
                "testList",
                list
        );

        // =========================
        // 科目検索画面へ
        // =========================
        request.getRequestDispatcher(
                "test_list_subject.jsp")
                .forward(request, response);
    }

    // =========================
    // 空チェック
    // =========================
    private boolean isEmpty(String str) {

        return str == null
                || str.trim().isEmpty();
    }
}