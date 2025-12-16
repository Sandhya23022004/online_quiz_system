package com.quiz.controller;

import com.quiz.dao.QuestionDAO;
import com.quiz.model.Question;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private QuestionDAO questionDAO;

    public void init() {
        questionDAO = new QuestionDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("add".equals(action)) {
            addQuestion(request, response);
        }
    }

    private void addQuestion(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {
        String questionText = request.getParameter("questionText");
        String option1 = request.getParameter("option1");
        String option2 = request.getParameter("option2");
        String option3 = request.getParameter("option3");
        String option4 = request.getParameter("option4");
        String correctAnswer = request.getParameter("correctAnswer");

        Question q = new Question(questionText, option1, option2, option3, option4, correctAnswer);

        if (questionDAO.addQuestion(q)) {
            request.setAttribute("message", "Question added successfully!");
        } else {
            request.setAttribute("error", "Failed to add question.");
        }
        request.getRequestDispatcher("admin.jsp").forward(request, response);
    }
}
