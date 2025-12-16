<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.util.List" %>
        <%@ page import="com.quiz.model.Question" %>
            <%@ page import="com.quiz.model.User" %>
                <% User user=(User) session.getAttribute("user"); List<Question> questions = (List<Question>)
                        session.getAttribute("questions");
                        if (user == null) {
                        response.sendRedirect("login.jsp");
                        return;
                        }
                        if (questions == null || questions.isEmpty()) {
                        out.println("No questions available.");
                        return;
                        }
                        %>
                        <!DOCTYPE html>
                        <html>

                        <head>
                            <meta charset="UTF-8">
                            <title>Quiz Time</title>
                            <link rel="stylesheet" type="text/css" href="css/style.css">
                            <script>
                                function startTimer(duration, display) {
                                    var timer = duration, minutes, seconds;
                                    setInterval(function () {
                                        minutes = parseInt(timer / 60, 10);
                                        seconds = parseInt(timer % 60, 10);

                                        minutes = minutes < 10 ? "0" + minutes : minutes;
                                        seconds = seconds < 10 ? "0" + seconds : seconds;

                                        display.textContent = minutes + ":" + seconds;

                                        if (--timer < 0) {
                                            timer = 0;
                                            document.getElementById("quizForm").submit();
                                        }
                                    }, 1000);
                                }

                                window.onload = function () {
                                    var fiveMinutes = 60 * 5,
                                        display = document.querySelector('#time');
                                    startTimer(fiveMinutes, display);
                                };
                            </script>
                        </head>

                        <body>
                            <div class="container dashboard-container" style="max-width: 800px;">
                                <div class="timer">Time Left: <span id="time">05:00</span></div>
                                <h2>Quiz</h2>

                                <form id="quizForm" action="quiz" method="post">
                                    <input type="hidden" name="action" value="submit">
                                    <% int count=1; for(Question q : questions) { %>
                                        <div class="question-card">
                                            <p><strong>
                                                    <%= count++ %>. <%= q.getQuestionText() %>
                                                </strong></p>
                                            <label><input type="radio" name="q_<%= q.getId() %>"
                                                    value="<%= q.getOption1() %>">
                                                <%= q.getOption1() %>
                                            </label><br>
                                            <label><input type="radio" name="q_<%= q.getId() %>"
                                                    value="<%= q.getOption2() %>">
                                                <%= q.getOption2() %>
                                            </label><br>
                                            <label><input type="radio" name="q_<%= q.getId() %>"
                                                    value="<%= q.getOption3() %>">
                                                <%= q.getOption3() %>
                                            </label><br>
                                            <label><input type="radio" name="q_<%= q.getId() %>"
                                                    value="<%= q.getOption4() %>">
                                                <%= q.getOption4() %>
                                            </label>
                                        </div>
                                        <% } %>
                                            <button type="submit">Submit Quiz</button>
                                </form>
                            </div>
                        </body>

                        </html>