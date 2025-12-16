<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <meta charset="UTF-8">
        <title>Register - Online Quiz</title>
        <link rel="stylesheet" type="text/css" href="css/style.css">
    </head>

    <body>
        <div class="container">
            <h2>Register</h2>

            <% String error=(String) request.getAttribute("error"); if (error !=null) { %>
                <div class="message error">
                    <%= error %>
                </div>
                <% } %>

                    <form action="auth" method="post">
                        <input type="hidden" name="action" value="register">
                        <div class="form-group">
                            <label for="username">Username</label>
                            <input type="text" id="username" name="username" required minlength="6"
                                title="Must be at least 6 characters">
                        </div>
                        <div class="form-group">
                            <label for="email">Email</label>
                            <input type="email" id="email" name="email" required>
                        </div>
                        <div class="form-group">
                            <label for="password">Password</label>
                            <input type="password" id="password" name="password" required
                                pattern="^(?=.*[0-9])(?=.*[a-z])(?=.*[A-Z])(?=.*[@#$%^&+=])(?=\S+$).{6,}$"
                                title="Must contain at least one number, one uppercase, one lowercase letter, one special character, and at least 6 or more characters">
                        </div>
                        <button type="submit">Register</button>
                    </form>
                    <div class="message">
                        Already have an account? <a href="login.jsp">Login here</a>
                    </div>
        </div>
    </body>

    </html>