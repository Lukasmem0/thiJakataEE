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
    List<Player> players = (List<Player>) request.getAttribute("players");
    List<PlayerIndex> playerIndexes = (List<PlayerIndex>) request.getAttribute("playerIndexes"); // giữ nếu bạn có servlet /playerindex
%>

<html>
<head>
    <meta charset="UTF-8">
    <title>Player & Player Index Management</title>

    <!-- ================== STYLE ✨ đẹp, gọn, responsive ================== -->
    <style>
        :root{
            --bg:#f6f7fb; --card:#ffffff; --muted:#6b7280; --text:#0f172a;
            --primary:#2563eb; --primary-600:#1d4ed8; --danger:#ef4444; --warning:#f59e0b;
            --border:#e5e7eb; --success:#16a34a;
            --radius:14px; --shadow:0 8px 24px rgba(0,0,0,.06);
        }
        *{box-sizing:border-box}
        body{
            margin:0; font-family: ui-sans-serif, system-ui, -apple-system, Segoe UI, Roboto, Helvetica, Arial, "Apple Color Emoji","Segoe UI Emoji";
            color:var(--text); background:linear-gradient(180deg,#f8fafc, #eef2ff 120%);
        }
        .container{
            max-width:1100px; margin:32px auto; padding:0 16px;
        }
        .page-title{
            display:flex; align-items:center; gap:12px; margin:0 0 18px;
            font-size:28px; font-weight:800; letter-spacing:.2px;
        }
        .crumb{
            color:var(--muted); font-weight:600; font-size:13px; margin-bottom:22px;
        }
        .grid{ display:grid; gap:22px; }
        @media (min-width:1000px){ .grid{ grid-template-columns: 1fr; } }

        .card{
            background:var(--card); border:1px solid var(--border);
            border-radius:var(--radius); box-shadow:var(--shadow);
            overflow:hidden;
        }
        .card-header{
            display:flex; align-items:center; justify-content:space-between; gap:12px;
            padding:16px 18px; border-bottom:1px solid var(--border);
            background:linear-gradient(180deg,#fff, #fafafa);
        }
        .card-title{ font-size:18px; font-weight:800; margin:0; }
        .card-sub{ color:var(--muted); font-size:13px; margin:2px 0 0; }
        .card-body{ padding:18px; }

        /* Form */
        .form-grid{
            display:grid; gap:14px; grid-template-columns: repeat(12,1fr);
        }
        .col-3{ grid-column: span 3; }
        .col-4{ grid-column: span 4; }
        .col-6{ grid-column: span 6; }
        .col-12{ grid-column: span 12; }
        @media (max-width: 900px){
            .col-3,.col-4,.col-6{ grid-column: span 12; }
        }
        label{ display:block; font-size:13px; font-weight:700; color:#111827; margin-bottom:6px; }
        .input{
            width:100%; padding:10px 12px; border:1px solid var(--border);
            border-radius:10px; background:#fff; transition:border-color .15s, box-shadow .15s;
            font-size:14px;
        }
        .input:focus{ outline:none; border-color:var(--primary); box-shadow:0 0 0 3px rgba(37,99,235,.15); }

        .actions{ display:flex; gap:10px; margin-top:8px; flex-wrap:wrap; }
        .btn{
            border:0; border-radius:10px; padding:10px 14px; font-weight:700; cursor:pointer; font-size:14px;
            transition:transform .05s ease, filter .15s ease, background .15s ease;
        }
        .btn:hover{ transform:translateY(-1px); filter:brightness(1.03); }
        .btn:active{ transform:translateY(0); }
        .btn-primary{ background:var(--primary); color:#fff; }
        .btn-primary:hover{ background:var(--primary-600); }
        .btn-secondary{ background:#e2e8f0; color:#0f172a; }
        .btn-warning{ background:#fef3c7; color:#92400e; }
        .btn-danger{ background:#fee2e2; color:#991b1b; }
        .badge{
            display:inline-flex; align-items:center; gap:6px; border-radius:999px;
            background:#eef2ff; color:#3730a3; padding:6px 10px; font-size:12px; font-weight:700;
        }

        /* Table */
        .table-wrap{ overflow:auto; border:1px solid var(--border); border-radius:12px; }
        table{ width:100%; border-collapse:separate; border-spacing:0; min-width:720px; }
        thead th{
            position:sticky; top:0; background:#f8fafc; z-index:1; text-align:left;
            font-size:12px; color:#64748b; letter-spacing:.02em; text-transform:uppercase; padding:12px 14px; border-bottom:1px solid var(--border);
        }
        tbody td{ padding:12px 14px; border-bottom:1px solid var(--border); background:#fff; }
        tbody tr:nth-child(odd) td{ background:#fcfcff; }
        tbody tr:hover td{ background:#f1f5ff; }

        .table-actions{ display:flex; gap:8px; align-items:center; }
        .link-btn{
            display:inline-flex; align-items:center; justify-content:center; gap:6px;
            padding:8px 10px; border-radius:8px; text-decoration:none; font-weight:700; font-size:13px;
            border:1px solid var(--border); background:#ffffff;
        }
        .link-btn.warn{ background:#fff7ed; color:#9a3412; }
        .link-btn.danger{ background:#fef2f2; color:#991b1b; }
        .empty{ color:var(--muted); padding:14px; }
    </style>
</head>
<body>
<div class="container">
    <div class="crumb">Home / Players</div>
    <h1 class="page-title">⚽ Player Evaluation</h1>

    <!-- ================= Player ================= -->
    <div class="grid">
        <div class="card">
            <div class="card-header">
                <div>
                    <p class="card-title">Player</p>
                    <p class="card-sub">Thêm mới / cập nhật thông tin cầu thủ</p>
                </div>
                <span class="badge">Tổng: <%= (players==null?0:players.size()) %></span>
            </div>

            <div class="card-body">
                <!-- Form Add/Update -->
                <form id="playerForm" method="post" action="<%=request.getContextPath()%>/players">
                    <input type="hidden" name="action" id="formAction" value="create">
                    <input type="hidden" name="playerId" id="playerId" value="<%= request.getParameter("playerId") == null ? "" : request.getParameter("playerId") %>">

                    <div class="form-grid">
                        <div class="col-4">
                            <label for="name">Name</label>
                            <input class="input" type="text" name="name" id="name" placeholder="Ví dụ: Messi">
                        </div>
                        <div class="col-6">
                            <label for="fullName">Full name</label>
                            <input class="input" type="text" name="fullName" id="fullName" placeholder="Ví dụ: Lionel Andrés Messi">
                        </div>
                        <div class="col-2">
                            <label for="age">Age</label>
                            <input class="input" type="text" name="age" id="age" placeholder="e.g. 36">
                        </div>
                        <div class="col-3">
                            <label for="indexId">Index ID</label>
                            <input class="input" type="text" name="indexId" id="indexId" placeholder="1, 2, 3...">
                        </div>
                        <div class="col-9" style="display:flex; align-items:flex-end;">
                            <div class="actions">
                                <button type="submit" class="btn btn-primary">Save</button>
                                <button type="button" id="btnReset" class="btn btn-secondary">Reset</button>
                            </div>
                        </div>
                    </div>
                </form>

                <!-- Table -->
                <div class="table-wrap" style="margin-top:14px;">
                    <table>
                        <thead>
                        <tr>
                            <th>ID</th><th>Name</th><th>Full Name</th><th>Age</th><th>Index ID</th><th>Actions</th>
                        </tr>
                        </thead>
                        <tbody>
                        <%
                            if (players != null && !players.isEmpty()) {
                                for (Player p : players) {
                        %>
                        <tr>
                            <td><%= p.getPlayerId() %></td>
                            <td><%= p.getName() %></td>
                            <td><%= p.getFullName() %></td>
                            <td><%= p.getAge() %></td>
                            <td><%= p.getIndexId() %></td>
                            <td>
                                <div class="table-actions">
                                    <a href="#" class="link-btn warn btn-edit"
                                       data-playerid="<%=p.getPlayerId()%>"
                                       data-name="<%=p.getName()%>"
                                       data-fullname="<%=p.getFullName()%>"
                                       data-age="<%=p.getAge()%>"
                                       data-indexid="<%=p.getIndexId()%>">✏️ Edit</a>

                                    <form method="post" action="<%=request.getContextPath()%>/players" onsubmit="return confirm('Delete this player?')">
                                        <input type="hidden" name="action" value="delete">
                                        <input type="hidden" name="playerId" value="<%=p.getPlayerId()%>">
                                        <button class="link-btn danger" type="submit">🗑️ Delete</button>
                                    </form>
                                </div>
                            </td>
                        </tr>
                        <%
                            }
                        } else {
                        %>
                        <tr><td colspan="6" class="empty">Chưa có player nào — hãy thêm mới phía trên.</td></tr>
                        <% } %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <!-- ============ PlayerIndex (chỉ dùng nếu bạn có servlet /playerindex) ============ -->
        <div class="card">
            <div class="card-header">
                <div>
                    <p class="card-title">Player Index</p>
                    <p class="card-sub">Quản lý giá trị theo chỉ số (cần servlet /playerindex)</p>
                </div>
            </div>
            <div class="card-body">
                <form method="post" action="<%=request.getContextPath()%>/playerindex">
                    <input type="hidden" name="id" value="<%= request.getParameter("id") == null ? "" : request.getParameter("id") %>">
                    <div class="form-grid">
                        <div class="col-4">
                            <label>Player ID</label>
                            <input class="input" type="text" name="playerId" placeholder="Ví dụ: 1">
                        </div>
                        <div class="col-4">
                            <label>Index ID</label>
                            <input class="input" type="text" name="indexId" placeholder="Ví dụ: 2">
                        </div>
                        <div class="col-4">
                            <label>Value</label>
                            <input class="input" type="text" name="value" placeholder="Ví dụ: 9.5">
                        </div>
                        <div class="col-12" style="display:flex; align-items:flex-end;">
                            <div class="actions">
                                <button type="submit" name="action" value="add" class="btn btn-primary">Add</button>
                            </div>
                        </div>
                    </div>
                </form>

                <div class="table-wrap" style="margin-top:14px;">
                    <table>
                        <thead>
                        <tr><th>ID</th><th>Player ID</th><th>Index ID</th><th>Value</th><th>Actions</th></tr>
                        </thead>
                        <tbody>
                        <%
                            if (playerIndexes != null && !playerIndexes.isEmpty()) {
                                for (PlayerIndex e : playerIndexes) {
                        %>
                        <tr>
                            <td><%= e.getId() %></td>
                            <td><%= e.getPlayerId() %></td>
                            <td><%= e.getIndexId() %></td>
                            <td><%= e.getValue() %></td>
                            <td>
                                <div class="table-actions">
                                    <a class="link-btn warn" href="<%=request.getContextPath()%>/playerindex?action=edit&id=<%=e.getId()%>">✏️ Edit</a>
                                    <a class="link-btn danger" href="<%=request.getContextPath()%>/playerindex?action=delete&id=<%=e.getId()%>"
                                       onclick="return confirm('Delete this record?')">🗑️ Delete</a>
                                </div>
                            </td>
                        </tr>
                        <%
                            }
                        } else {
                        %>
                        <tr><td colspan="5" class="empty">Chưa có player-index row nào.</td></tr>
                        <% } %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- ================== JS: fill form khi Edit & Reset ================== -->
<script>
    (function(){
        var formAction = document.getElementById('formAction');
        var playerId   = document.getElementById('playerId');
        var name       = document.getElementById('name');
        var fullName   = document.getElementById('fullName');
        var age        = document.getElementById('age');
        var indexId    = document.getElementById('indexId');
        var btnReset   = document.getElementById('btnReset');

        function set(el, v){ if (el) el.value = v || ''; }

        document.querySelectorAll('.btn-edit').forEach(function(btn){
            btn.addEventListener('click', function(e){
                e.preventDefault();
                formAction.value = 'update';
                set(playerId, btn.getAttribute('data-playerid'));
                set(name,      btn.getAttribute('data-name'));
                set(fullName,  btn.getAttribute('data-fullname'));
                set(age,       btn.getAttribute('data-age'));
                set(indexId,   btn.getAttribute('data-indexid'));
                window.scrollTo({top:0, behavior:'smooth'});
            });
        });

        btnReset.addEventListener('click', function(){
            formAction.value = 'create';
            set(playerId,''); set(name,''); set(fullName,''); set(age,''); set(indexId,'');
        });
    })();
</script>
</body>
</html>

