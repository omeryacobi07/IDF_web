<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MainPage.aspx.cs" Inherits="MilitaryWeb.MainPage" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <script>
        if (localStorage.getItem("LoginFlag") == "false") {
            window.locationbar.reload(true);
        }
        function myLogout() {
            localStorage.setItem("LoginFlag", "false");
        }
    </script>
    <style>
        header {
            background-color: #333;
            color: #fff;
            padding: 20px;
            text-align: center;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>Welcome to Main Page</h1>
    </div>
    <h3>
        <%=serverVar%>
    </h3>
    <h3> <a href="Logout.aspx">Logout</a></h3>
    <br />
    <br />
    <form id="form1" runat="server">
        <div>
        </div>
    </form>
</body>
</html>
