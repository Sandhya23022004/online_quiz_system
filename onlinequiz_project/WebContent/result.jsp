<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.quiz.model.User" %>
        <% User user=(User) session.getAttribute("user"); if (user==null) { response.sendRedirect("login.jsp"); return;
            } Integer score=(Integer) request.getAttribute("score"); Integer total=(Integer)
            request.getAttribute("total"); %>
            <!DOCTYPE html>
            <html>

            <head>
                <meta charset="UTF-8">
                <title>Quiz Result</title>
                <link rel="stylesheet" type="text/css" href="css/style.css">
            </head>

            <body>
                <div class="container">
                    <h2>Quiz Result</h2>
                    <div class="message">
                        <% if (score !=null && total !=null) { %>
                            <h3>You scored <%= score %> out of <%= total %>
                            </h3>
                            <p>Percentage: <%= (score * 100) / total %>%</p>

                            <hr>
                            <h3>Review Answers</h3>
                            <table border="1" style="width:100%; border-collapse: collapse; margin-top: 10px;">
                                <tr>
                                    <th>Question</th>
                                    <th>Your Answer</th>
                                    <th>Correct Answer</th>
                                    <th>Status</th>
                                </tr>
                                <% java.util.List<java.util.Map<String, String>> details = (java.util.List
                                    <java.util.Map<String, String>>) request.getAttribute("answerDetails");
                                        if (details != null) {
                                        for (java.util.Map<String, String> row : details) {
                                            %>
                                            <tr>
                                                <td>
                                                    <%= row.get("question") %>
                                                </td>
                                                <td>
                                                    <%= row.get("userAnswer") %>
                                                </td>
                                                <td>
                                                    <%= row.get("correctAnswer") %>
                                                </td>
                                                <td style="color: <%= " Correct".equals(row.get("status")) ? "green"
                                                    : "red" %>;">
                                                    <%= row.get("status") %>
                                                </td>
                                            </tr>
                                            <% } } %>
                            </table>

                            <% } else { %>
                                <p>No result found.</p>
                                <% } %>
                                    <div style="margin-top: 20px;">
                                        <a href="dashboard.jsp"><button>Back to Dashboard</button></a>
                                    </div>
                    </div>
                </div>
            </body>

            </html>