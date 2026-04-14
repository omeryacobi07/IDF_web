<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="MilitaryWeb.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style>

        .header {
            background-color: #333;
            color: #fff;
            padding: 20px;
            text-align: center;
        }

        .input-field {
            width: 300px;
            height: 40px;
            font-size: 18px;
            margin-bottom: 10px;
        }

        .submit-button {
            width: 200px;
            height: 60px;
            font-size: 24px;
            background-color: #808000;
            border: none;
            border-radius: 5px;
            color: #ffffff;
            margin-top: 20px;
            transition: background-color 0.4s ease;
        }

        .submit-button:hover{
            background-color: #45a049;
        }

        .form_login {
            position: fixed;
            width: 500px;
            height: 200px;
            top: 50%;
            left: 50%;
            margin-top: -100px; /* Negative half of height. */
            margin-left: -250px; /* Negative half of width. */
        }
    </style>

</head>
<body>
    <div class="header">
        <h1>Login Form</h1>
    </div>
    <a href="HomePage.html">Back to Homepage</a>

    <form id="form1" runat="server" method="post" action="LogIn.aspx" class="form-container">
        <div class="form_login" style="text-align: center">
            <input type="text" name="uName" id="uName" class="input-field" placeholder="Username" />
            <br />
            <br />
            <input type="text" name="uPass" id="uPass" class="input-field" placeholder="Password" />
            <br />
            <br />
            <input type="submit" name="submit" id="submit" value="Log In" class="submit-button" />
            <div style="color:red">
                <%=serverError%>
            </div>
            <br />
            <h3>Don't have an acount?</h3>
            <br />
            <a href="Register.aspx">create an acount now</a>
        </div>
    </form>
</body></html>
