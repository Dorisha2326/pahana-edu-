<%-- 
    Document   : Welcome.jsp
    Created on : Aug 14, 2025, 2:24:19 PM
    Author     : HP
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8" />
  <title>Welcome</title>
</head>
<body>
  <h2>Welcome!</h2>
  <p>You are logged in as: ${sessionScope.userEmail}</p>
  <form action="logoutServlet" method="post">
    <button type="submit">Logout</button>
  </form>
</body>
</html>
