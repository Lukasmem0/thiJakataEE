<%--&lt;%&ndash;--%>
<%--  Created by IntelliJ IDEA.--%>
<%--  User: truongva--%>
<%--  Date: 16/10/25--%>
<%--  Time: 19:14--%>
<%--  To change this template use File | Settings | File Templates.--%>
<%--&ndash;%&gt;--%>
<%--<%@ page contentType="text/html; charset=UTF-8" %>--%>
<%--<%@ page import="java.util.*, com.t2404e.thijakataee.entity.PlayerIndex" %>--%>
<%--<html>--%>
<%--<head>--%>
<%--    <title>Player Index Management</title>--%>
<%--    <link rel="stylesheet" href="style.css">--%>
<%--</head>--%>
<%--<body>--%>
<%--<h2>Player - Index Information</h2>--%>

<%--<form method="post" action="playerindex">--%>
<%--    <input type="hidden" name="id" value="<%= request.getParameter("id") == null ? "" : request.getParameter("id") %>">--%>
<%--    <input type="text" name="playerid" placeholder="Player ID">--%>
<%--    <input type="text" name="indexId" placeholder="Index ID">--%>
<%--    <input type="text" name="values" placeholder="Value">--%>
<%--    <button type="submit" name="action" value="add">Add</button>--%>
<%--</form>--%>

<%--<table>--%>
<%--    <tr><th>ID</th><th>Player ID</th><th>Index ID</th><th>Value</th><th>Action</th></tr>--%>
<%--    <%--%>
<%--        List<PlayerIndex> list = (List<PlayerIndex>) request.getAttribute("playerIndexes");--%>
<%--        if (list != null) for (PlayerIndex e : list) {--%>
<%--    %>--%>
<%--    <tr>--%>
<%--        <td><%= e.getId() %></td>--%>
<%--        <td><%= e.getPlayerid() %></td>--%>
<%--        <td><%= e.getIndexId() %></td>--%>
<%--        <td><%= e.getValues() %></td>--%>
<%--        <td>--%>
<%--            <a href="playerindex?action=edit&id=<%=e.getId()%>">✏️</a>--%>
<%--            <a href="playerindex?action=delete&id=<%=e.getId()%>">🗑️</a>--%>
<%--        </td>--%>
<%--    </tr>--%>
<%--    <% } %>--%>
<%--</table>--%>
<%--</body>--%>
<%--</html>--%>
<%--<%@ page contentType="text/html; charset=UTF-8" %>--%>
<%--<%@ page import="java.util.*, com.t2404e.thijakataee.entity.Player" %>--%>
<%--<html>--%>
<%--<head>--%>
<%--    <title>Player Management</title>--%>
<%--    <link rel="stylesheet" href="style.css">--%>
<%--</head>--%>
<%--<body>--%>
<%--<h2>Player Information</h2>--%>

<%--<form method="post" action="player">--%>
<%--    <input type="hidden" name="id" value="<%= request.getParameter("id") == null ? "" : request.getParameter("id") %>">--%>
<%--    <input type="text" name="name" placeholder="Player name">--%>
<%--    <input type="text" name="fullName" placeholder="Full name">--%>
<%--    <input type="text" name="age" placeholder="Age">--%>
<%--    <input type="text" name="indexId" placeholder="Index ID">--%>
<%--    <button type="submit" name="action" value="add">Add</button>--%>
<%--</form>--%>

<%--<table>--%>
<%--    <tr><th>ID</th><th>Name</th><th>Full Name</th><th>Age</th><th>Index ID</th><th>Action</th></tr>--%>
<%--    <%--%>
<%--        List<Player> list = (List<Player>) request.getAttribute("players");--%>
<%--        if (list != null) for (Player p : list) {--%>
<%--    %>--%>
<%--    <tr>--%>
<%--        <td><%= p.getId() %></td>--%>
<%--        <td><%= p.getName() %></td>--%>
<%--        <td><%= p.getFullName() %></td>--%>
<%--        <td><%= p.getAge() %></td>--%>
<%--        <td><%= p.getIndexId() %></td>--%>
<%--        <td>--%>
<%--            <a href="player?action=edit&id=<%=p.getId()%>">✏️</a>--%>
<%--            <a href="player?action=delete&id=<%=p.getId()%>">🗑️</a>--%>
<%--        </td>--%>
<%--    </tr>--%>
<%--    <% } %>--%>
<%--</table>--%>
<%--</body>--%>
<%--</html>--%>

<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.t2404e.thijakataee.entity.Player" %>
<%@ page import="com.t2404e.thijakataee.entity.PlayerIndex" %>

<%
    // Lấy dữ liệu do Servlet set vào request
    List<Player> players = (List<Player>) request.getAttribute("players");
    List<PlayerIndex> playerIndexes = (List<PlayerIndex>) request.getAttribute("playerIndexes");
%>

<html>
<head>
    <meta charset="UTF-8">
    <title>Player & Player Index Management</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/style.css">
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        h2 { margin-top: 24px; }
        form { margin: 12px 0; }
        input, select { padding: 6px 8px; margin-right: 6px; }
        button { padding: 6px 10px; margin-right: 6px; }
        table { border-collapse: collapse; width: 100%; margin-top: 12px; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background: #f5f5f5; }
        .actions a, .actions button { margin-right: 6px; }
        .section { border: 1px solid #eee; border-radius: 8px; padding: 16px; }
    </style>
</head>
<body>

<!-- ================= Player Index ================= -->
<div class="section">
    <h2>Player - Index Information</h2>

    <!-- Form Add PlayerIndex -->
    <form method="post" action="<%=request.getContextPath()%>/playerindex">
        <!-- hidden id chỉ dùng khi edit, add thì để rỗng -->
        <input type="hidden" name="id" value="<%= request.getParameter("id") == null ? "" : request.getParameter("id") %>">

        <input type="text" name="playerId" placeholder="Player ID">
        <input type="text" name="indexId"  placeholder="Index ID">
        <input type="text" name="value"    placeholder="Value">
        <button type="submit" name="action" value="add">Add</button>
    </form>

    <table>
        <thead>
        <tr>
            <th>ID</th><th>Player ID</th><th>Index ID</th><th>Value</th><th>Action</th>
        </tr>
        </thead>
        <tbody>
        <%
            if (playerIndexes != null) {
                for (PlayerIndex e : playerIndexes) {
        %>
        <tr>
            <td><%= e.getId() %></td>
            <td><%= e.getPlayerId() %></td>
            <td><%= e.getIndexId() %></td>
            <td><%= e.getValue() %></td>
            <td class="actions">
                <a href="<%=request.getContextPath()%>/playerindex?action=edit&id=<%=e.getId()%>">✏️</a>
                <a href="<%=request.getContextPath()%>/playerindex?action=delete&id=<%=e.getId()%>"
                   onclick="return confirm('Delete this record?')">🗑️</a>
            </td>
        </tr>
        <%
                }
            }
        %>
        </tbody>
    </table>
</div>

<!-- ================= Player ================= -->
<div class="section">
    <h2>Player Information</h2>

    <!-- Form Add Player -->
    <form method="post" action="<%=request.getContextPath()%>/player">
        <!-- hidden id chỉ dùng khi edit -->
        <input type="hidden" name="playerId" value="<%= request.getParameter("playerId") == null ? "" : request.getParameter("playerId") %>">

        <input type="text" name="name"     placeholder="Player name">
        <input type="text" name="fullName" placeholder="Full name">
        <input type="text" name="age"      placeholder="Age">
        <input type="text" name="indexId"  placeholder="Index ID">
        <button type="submit" name="action" value="add">Add</button>
    </form>

    <table>
        <thead>
        <tr>
            <th>ID</th><th>Name</th><th>Full Name</th><th>Age</th><th>Index ID</th><th>Action</th>
        </tr>
        </thead>
        <tbody>
        <%
            if (players != null) {
                for (Player p : players) {
        %>
        <tr>
            <td><%= p.getPlayerId() %></td>
            <td><%= p.getName() %></td>
            <td><%= p.getFullName() %></td>
            <td><%= p.getAge() %></td>
            <td><%= p.getIndexId() %></td>
            <td class="actions">
                <a href="<%=request.getContextPath()%>/player?action=edit&playerId=<%=p.getPlayerId()%>">✏️</a>
                <a href="<%=request.getContextPath()%>/player?action=delete&playerId=<%=p.getPlayerId()%>"
                   onclick="return confirm('Delete this player?')">🗑️</a>
            </td>
        </tr>
        <%
                }
            }
        %>
        </tbody>
    </table>
</div>

</body>
</html>