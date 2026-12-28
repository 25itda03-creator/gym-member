<%@ page import="java.util.List" %>
<%@ page import="java.util.Date" %>
<%@ page import="in.kce.wad.model.GymMember" %>
<%@ page import="in.kce.wad.dao.GymMemberDAO" %>

<%
    GymMemberDAO dao = new GymMemberDAO();

    List<GymMember> members = dao.getAllMembers();
%>

<!DOCTYPE html>
<html>
<head>

    <title>Gym Member List</title>

    <style>
        body {
            font-family: Arial;
            background: #eef2f7;
        }

        .container {
            width: 750px;
            margin: 50px auto;
            padding: 25px;
            background: white;
            border-radius: 10px;
            box-shadow: 0 0 10px #ccc;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            border: 1px solid #999;
            padding: 10px;
            text-align: left;
        }

        th {
            background: #dce6ef;
        }

        h2 {
            color: #24577a;
        }
    </style>

</head>

<body>

<div class="container">

    <h2>Registered Gym Members</h2>

    <table>

        <tr>
            <th>ID</th>
            <th>Member Name</th>
            <th>Plan</th>
            <th>Months</th>
            <th>Fee</th>
            <th>Trainer</th>
        </tr>

        <% for (GymMember m : members) { %>

        <tr>
            <td><%= m.getId() %></td>
            <td><%= m.getMemberName() %></td>
            <td><%= m.getPlan() %></td>
            <td><%= m.getMonths() %></td>
            <td>Rs. <%= m.getFee() %></td>
            <td><%= m.getTrainer() %></td>
        </tr>

        <% } %>

    </table>

    <br>

    <a href="add.html">Add Another Member</a>

    <hr>

    <footer>
        Register Number: YOUR REGISTER NUMBER<br><br>
        Server Time: <%= new Date() %>
    </footer>

</div>

</body>
</html>