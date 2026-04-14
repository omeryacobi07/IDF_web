<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminPage.aspx.cs" Inherits="MilitaryWeb.AdminPage" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style>
        body {
            background-image: url('https://i.pinimg.com/originals/1d/f8/e8/1df8e812b20a95e081fba6db88658134.jpg');
            background-size: cover;
            background-position: center;
            font-family: Arial, sans-serif;
            color: #ffffff;
            z-index: 1;
        }
    </style>
</head>
<body>
    <h1 align="center">Admin Page</h1>
    <div>
        <%=usersTable%>
    </div>
</body>
</html>
