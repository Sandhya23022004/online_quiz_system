package com.quiz.controller;

import com.quiz.dao.QuestionDAO;
import com.quiz.model.Question;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import com.quiz.dao.ResultDAO; // Import ResultDAO
import com.quiz.model.User; // Import User
import java.io.IOException;
import java.util.ArrayList; // Import ArrayList
import java.util.HashMap; // Import HashMap
import java.util.List;
import java.util.Map; // Import Map

@WebServlet("/quiz")
public class QuizServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private QuestionDAO questionDAO;
    private ResultDAO resultDAO; // Declare ResultDAO

    public void init() {
        questionDAO = new QuestionDAO();
        resultDAO = new ResultDAO(); // Initialize ResultDAO
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("start".equals(action)) {
            HttpSession session = request.getSession();
            User user = (User) session.getAttribute("user");

            if (user != null && resultDAO.hasAttempted(user.getId())) {
                request.setAttribute("error", "You have already attempted the quiz!");
                request.getRequestDispatcher("dashboard.jsp").forward(request, response);
                return;
            }

            List<Question> questions = questionDAO.getAllQuestions();
            session.setAttribute("questions", questions);
            response.sendRedirect("quiz.jsp");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("submit".equals(action)) {
            calculateScore(request, response);
        }
    }

    private void calculateScore(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {
        HttpSession session = request.getSession();
        List<Question> questions = (List<Question>) session.getAttribute("questions");
        int score = 0;
        List<Map<String, String>> answerDetails = new ArrayList<>();

        if (questions != null) {
            for (Question q : questions) {
                String userAnswer = request.getParameter("q_" + q.getId());
                Map<String, String> detail = new HashMap<>();
                detail.put("question", q.getQuestionText());
                detail.put("userAnswer", userAnswer != null ? userAnswer : "Not Answered");
                detail.put("correctAnswer", q.getCorrectAnswer());

                if (userAnswer != null && userAnswer.equals(q.getCorrectAnswer())) {
                    score++;
                    detail.put("status", "Correct");
                } else {
                    detail.put("status", "Incorrect");
                }
                answerDetails.add(detail);
            }
        }

        User user = (User) session.getAttribute("user");
        if (user != null) {
            resultDAO.saveResult(user.getId(), score, questions != null ? questions.size() : 0);
        }

        request.setAttribute("score", score);
        request.setAttribute("total", questions != null ? questions.size() : 0);
        request.setAttribute("answerDetails", answerDetails);
        request.getRequestDispatcher("result.jsp").forward(request, response);
    }
}
