<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.quiz.model.User" %>
        <% User user=(User) session.getAttribute("user"); if (user==null || !"admin".equals(user.getRole())) {
            response.sendRedirect("login.jsp"); return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <meta charset="UTF-8">
                <title>Admin Dashboard - Online Quiz</title>
                <link rel="stylesheet" type="text/css" href="css/style.css">
            </head>

            <body>
                <div class="container dashboard-container">
                    <h2>Admin Dashboard</h2>

                    <% String message=(String) request.getAttribute("message"); String error=(String)
                        request.getAttribute("error"); if (message !=null) { %>
                        <div class="message success">
                            <%= message %>
                        </div>
                        <% } %>
                            <% if (error !=null) { %>
                                <div class="message error">
                                    <%= error %>
                                </div>
                                <% } %>

                                    <h3>Add New Question</h3>
                                    <form action="admin" method="post">
                                        <input type="hidden" name="action" value="add">
                                        <div class="form-group">
                                            <label>Question Text</label>
                                            <input type="text" name="questionText" required>
                                        </div>
                                        <div class="form-group">
                                            <label>Option 1</label>
                                            <input type="text" name="option1" required>
                                        </div>
                                        <div class="form-group">
                                            <label>Option 2</label>
                                            <input type="text" name="option2" required>
                                        </div>
                                        <div class="form-group">
                                            <label>Option 3</label>
                                            <input type="text" name="option3" required>
                                        </div>
                                        <div class="form-group">
                                            <label>Option 4</label>
                                            <input type="text" name="option4" required>
                                        </div>
                                        <div class="form-group">
                                            <label>Correct Answer (Must match one option)</label>
                                            <input type="text" name="correctAnswer" required>
                                        </div>
                                        <button type="submit">Add Question</button>
                                    </form>
                                    <div style="margin-top: 20px; text-align: center;">
                                        <a href="auth?action=logout">Logout</a>
                                    </div>
                </div>
            </body>

            </html>