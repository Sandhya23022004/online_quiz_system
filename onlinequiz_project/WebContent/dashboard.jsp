<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.quiz.model.User" %>
        <% User user=(User) session.getAttribute("user"); if (user==null) { response.sendRedirect("login.jsp"); return;
            } %>
            <!DOCTYPE html>
            <html>

            <head>
                <meta charset="UTF-8">
                <title>Dashboard - Online Quiz</title>
                <link rel="stylesheet" type="text/css" href="css/style.css">
            </head>

            <body>
                <div class="container dashboard-container">
                    <h2>Welcome, <%= user.getUsername() %>!</h2>

                    <% String error=(String) request.getAttribute("error"); if (error !=null) { %>
                        <div class="message error">
                            <%= error %>
                        </div>
                        <% } %>
                            <div class="message">
                                <p>Ready to test your knowledge?</p>
                                <a href="quiz?action=start"><button>Start Quiz</button></a>
                            </div>
                            <div style="margin-top: 20px; text-align: center;">
                                <a href="auth?action=logout">Logout</a>
                            </div>
                </div>
            </body>

            </html>