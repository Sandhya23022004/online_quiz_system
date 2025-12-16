<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <meta charset="UTF-8">
        <title>Login - Online Quiz</title>
        <link rel="stylesheet" type="text/css" href="css/style.css">
    </head>

    <body>
        <div class="container">
            <h2>Login</h2>

            <% String error=(String) request.getAttribute("error"); String message=(String)
                request.getAttribute("message"); if (error !=null) { %>
                <div class="message error">
                    <%= error %>
                </div>
                <% } %>
                    <% if (message !=null) { %>
                        <div class="message success">
                            <%= message %>
                        </div>
                        <% } %>

                            <form action="auth" method="post">
                                <input type="hidden" name="action" value="login">
                                <div class="form-group">
                                    <label for="username">Username</label>
                                    <input type="text" id="username" name="username" required>
                                </div>
                                <div class="form-group">
                                    <label for="password">Password</label>
                                    <input type="password" id="password" name="password" required>
                                </div>
                                <button type="submit">Login</button>
                            </form>
                            <div class="message">
                                Don't have an account? <a href="register.jsp">Register here</a>
                            </div>
        </div>
    </body>

    </html>