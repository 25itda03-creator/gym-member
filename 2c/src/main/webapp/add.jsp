<%@ page import="java.util.Date" %>
<%@ page import="in.kce.wad.model.GymMember" %>
<%@ page import="in.kce.wad.dao.GymMemberDAO" %>

<%
    request.setCharacterEncoding("UTF-8");

    String name = request.getParameter("memberName");
    String plan = request.getParameter("plan");
    String monthsValue = request.getParameter("months");
    String feeValue = request.getParameter("fee");
    String trainer = request.getParameter("trainer");

    boolean saved = false;
    String errorMessage = "";

    try {

        if (name == null || name.trim().isEmpty()
            || plan == null || monthsValue == null
            || feeValue == null || trainer == null) {

            throw new Exception("Please fill all the fields.");

        }

        int months = Integer.parseInt(monthsValue);
        double fee = Double.parseDouble(feeValue);

        if (months <= 0 || fee <= 0) {
            throw new Exception("Months and fee must be greater than zero.");
        }

        GymMember member = new GymMember(
            name.trim(),
            plan,
            months,
            fee,
            trainer
        );

        GymMemberDAO dao = new GymMemberDAO();

        saved = dao.insertMember(member);

    } catch (Exception e) {

        errorMessage = e.getMessage();

        if (errorMessage == null) {
            errorMessage = "Unable to save member details.";
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Gym Membership Result</title>

    <style>
        body {
            font-family: Arial;
            background: #eef2f7;
        }

        .container {
            width: 420px;
            margin: 60px auto;
            padding: 25px;
            background: white;
            border-radius: 10px;
            box-shadow: 0 0 10px #ccc;
        }

        h2 {
            color: #24577a;
        }

        p {
            padding: 5px;
        }

        a {
            color: #24577a;
        }

        footer {
            font-size: 12px;
            margin-top: 20px;
        }
    </style>
</head>

<body>

<div class="container">

    <% if (saved) { %>

        <h2 style="color:green;">
            Record Saved Successfully!
        </h2>

        <p>Member Name: <%= name %></p>

        <p>Membership Plan: <%= plan %></p>

        <p>Number of Months: <%= monthsValue %></p>

        <p>Monthly Fee: Rs. <%= feeValue %></p>

        <p>Trainer: <%= trainer %></p>

        <hr>

        <a href="list.jsp">View Gym Member List</a>

    <% } else { %>

        <h2 style="color:red;">
            Record Not Saved!
        </h2>

        <p><%= errorMessage %></p>

        <a href="add.html">Go Back and Try Again</a>

    <% } %>

    <hr>

    <footer>
        Register Number:721225ITDA03
        <br><br>
        Server Time: <%= new Date() %>
    </footer>

</div>

</body>
</html>