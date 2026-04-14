<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="MilitaryWeb.Register" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>Registartion</title>
    <script type="text/javascript">
        window.onload = myInitilize;

        function myInitilize() {
            InitilizeDay();
            InitilizeMonth();
            InitilizeYear();
            InitilizeMobile();
        }
        function InitilizeMobile() {
            
            var num = "<%=uMobile%>"; // Mobile number from server
            var nindex = 2; // Default value index in the list
            var mobile = "";
            var prefs = [
                "050",
                "051",
                "052",
                "053",
                "054",
                "055",
                "058"
            ];

            if (num != "") {
                mobile = num.substring(3, 10);
                var pref = num.substring(0, 3);
                for (i = 0; i < prefs.length; i++) {
                    if (prefs[i] == pref)
                        nindex = i;
                }
                alert("pref" + pref);
                alert("mobile" + mobile);
            }

            var myPrefMobile = document.getElementById("mPref");
            for (i = 0; i < prefs.length; i++) {
                myPrefMobile.appendChild(new Option(prefs[i]));

            }
            // Update mobile number
            document.getElementById("uMobile").value = mobile;
            myPrefMobile.selectedIndex = nindex;


        }

        function initControl(controlID) {
            var cName = document.getElementById(controlID);
            cName.style.borderColor = "";
            document.getElementById(controlID + "Error").innerText = "";
            
        }

        function updateControl(controlID, errorMessage) {
            var cName = document.getElementById(controlID);
            cName.style.borderColor = "red";
            document.getElementById(controlID + "Error").innerText = errorMessage;
        }

        function InitilizeDay() {
            var bDay = document.getElementById("bDay");

            for (i = 1; i <= 31; i++) {
                bDay.appendChild(new Option(i));
            }

            bDay.selectedIndex = 14;
        }

        function InitilizeMonth() {
            var bMonth = document.getElementById("bMonth");

            for (i = 1; i <= 12; i++) {
                bMonth.appendChild(new Option(i));
            }

            bMonth.selectedIndex = 5;
        }

        function InitilizeYear() {
            var bYear = document.getElementById("bYear");

            for (i = 1902; i <= 2022; i++) {
                bYear.appendChild(new Option(i));
            }

            bYear.selectedIndex = (2022 - 1902)/2 - 1;
        }
       
        function show_password() {

            var sPass = document.getElementById("showpass");
            var uPass = document.getElementById("uPass");

            if (sPass.checked) {
                uPass.type = "text";
            }
            else {
                uPass.type = "password"
            }
        }

        function validate() {
            
            fName = firstName();
            lName = lastName();
            uEmail = email();
            uPass = password();
            uMobile = phone();
            bDate = dateOK();

            return fName && lName && uEmail && uPass && uMobile && bDate;
           
        }

        function firstName() {
            var fName = document.getElementById("fName");
            initControl("fName");

            if (fName.value == "") {
                updateControl("fName","חסר שם פרטי");
                return false;
            }
            if (fName.value.indexOf("\'") != -1) {
                updateControl("fName", "אסור שהשם יכלול סימנים מיוחדים");
                return false;
            }

            return true;
        }

        function lastName() {

            var lName = document.getElementById("lName");
            initControl("lName");

            if (lName.value == "") {
                updateControl("lName", "חסר שם משפחה");
                return false;
            }
            if (lName.value.indexOf("\'") != -1) {
                updateControl("lName", "אסור שהשם משפחה יכלול '");
                return false;
            }
          
            return true;
        }

        function email() {

            var uEmail = document.getElementById("uEmail");
            initControl("uEmail");

            if (uEmail.value == "") {
                updateControl("uEmail", "חסר אימייל");
                return false;
            }

            return true;
        }

        function password() {

            var uPass = document.getElementById("uPass");

            uPass.style.borderColor = "";
            document.getElementById("uPassError").innerText = "";

            if (uPass.value == "") {
                document.getElementById("uPassError").innerText = "חסר סיסמה";
                uPass.style.borderColor = "red";
                return false;
            }

            if (uPass.value.length < 6) {
                document.getElementById("uPassError").innerText = "הכנס לפחות 6 תווים";
                uPass.style.borderColor = "red";
                return false;
            }

            return true;
        }

        function phone() {
            var uMobile = document.getElementById("uMobile");


            initControl("uMobile");

            if (uMobile.value == "") {
                updateControl("uMobile", "חסר מספר טלפון");

                return false;
            }

            if (isNaN(uMobile.value) == true) {
                updateControl("uMobile", "המספר טלפון יכלול ספרות בלבד");

                return false;
            }
            if (uMobile.value.length != 7) {
                updateControl("uMobile", "מספר טלפון לא תקין");

                return false;
            }

            return true;
        }

        function dateOK() {

            var bDate_day = document.getElementById("bDay");
            var bDate_month = document.getElementById("bMonth");
            var bDate_year = document.getElementById("bYear");

            initControl("bDay");

            switch (bDate_month.value) {
                case '4':
                case '6':
                case '9':
                case '11':
                    if (parseInt(bDate_day.value) == 31) {
                        updateControl("bDay", "*בחודש זה יש 30 ימים");
                        return false;
                    }
                    break;

                case '2': //שנה מעוברת msg = "בחודש זה יש 29 ימים";
                    if (isLeapYear(parseInt(bDate_year.value))) {
                        if (parseInt(bDate_day.value) > 29) {
                            updateControl("bDay", "*בחודש זה יש 29 ימים");
                            return false;
                        }
                    }
                    else if (parseInt(bDate_day.value) > 28) {
                        updateControl("bDay", "*בחודש זה יש 28 ימים");
                        return false;
                    }
                    break;

            }
            return true;
        }

        function isLeapYear(bDate_Year) {

            if (((bDate_Year % 4 == 0) && (bDate_Year % 100 != 0)) || (bDate_Year % 400 == 0))
                return true;
            return false;
        }
        

    </script>
    <style>
        .header {
            background-color: #333;
            color: #fff;
            padding: 20px;
            text-align: center;
        }
    </style>
</head>
<body runat="server">
   <div class="header">
       <h1>Register form</h1>
   </div>
    <a href="Login.aspx">Back to Login</a>
    <br />
    <table width="100%" border="0">
        <tr>
            <td width="30%"></td>
            <td>
                <form id="form" name="form" method="post" action="Register.aspx" onsubmit="return validate()" runat="server">
                    <table width="100%" border="0" dir="ltr">
                        <!--First Name-->
                        <tr>
                            <td dir="ltr" align="right"><h3>First Name: </h3></td>
                            <td>
                                <input type="text" id="fName" name="fName" size="50" maxlength="50" style="padding:12px" placeholder="שם פרטי" value="<%=fName%>"/>
                            </td>

                            <td><div id="fNameError" style="color:red"></div></td>
                        </tr>

                        <!--Last Name-->
                        <tr>
                            <td dir="ltr" align="right"><h3>Last Name: </h3></td>
                            <td>
                                <input type="text" id="lName" name="lName" size="50" maxlength="50" style="padding:12px" placeholder="שם משפחה" value="<%=lName%>"/>
                            </td>
                            <td><div id="lNameError" style="color:red"></div></td>

                        </tr>

                        <!--Email-->
                        <tr>
                            <td dir="ltr" align="right"><h3>Email: </h3></td>
                            <td>
                                <input type="email" id="uEmail" name="uEmail" size="50" maxlength="50" style="padding:12px" placeholder="דואר אלקטרוני" value="<%=uEmail%>"/>
                            </td>
                            <td><div id="uEmailError" style="color:red"></div></td>
                        </tr>


                        <!--Password-->
                        <tr>
                            <td dir="ltr" align="right"><h3>Password:</h3></td>
                            <td>
                                <input type="password" id="uPass" name="uPass" size="50" maxlength="50" style="padding:12px" placeholder="סיסמה" value="<%=uPass%>"/>
                                <br />
                                Show Password<input type="checkbox" id="showpass" onchange="show_password()" />
                            </td>
                            <td><div id="uPassError" style="color:red"></div></td>
                        </tr>

                        <!--Phone Number-->
                        <tr>
                            <td dir="ltr" align="right"><h3>Mobile Number: </h3></td>
                            <td>
                                <input dir="ltr" type="number" id="uMobile" name="uMobile" size="30" maxlength="30" style="padding:12px" placeholder="מספר טלפון" value=<%=uMobile%>/>
                                <select id="mPref" align="left" dir="ltr" name="mPref" style="padding:12px"/>
                            </td>
                            <td><div id="uMobileError" style="color:red"></div></td>

                        </tr>

                        <!--Birth Date-->
                        <tr>
                            <td align="left"><h3>Date Of Birth: </h3></td>
                            <td>
                                <select id="bDay" name="bDay" style="padding:12px"></select>
                                <select id="bMonth" name="bMonth" style="padding:12px"></select>
                                <select id="bYear" name="bYear" style="padding:12px"></select>
                            </td>
                            <td dir="ltr"><div id="bDayError" style="color:red"></div></td>
                        </tr>

                        <!--City-->
                        <!--<tr>

        <td>
            <select id="uCity" name="uCity" size="50" maxlength="50" style="padding:12px" placeholder="שם העיר">
                <option>Tel aviv</option>
                <option>Jerusalem</option>
                <option>Netanya</option>
                <option>Ramat gan</option>
                <option selected>שם העיר</option>
            </select>
        </td>
        <td dir="rtl" align="right"><h3>עיר מגורים:</h3></td>
    </tr>-->
                        
                        <!--Gender-->
                        <tr>
                            <td dir="ltr" align="right"><h3>Gender: </h3></td>
                            <td>
                                <table border="1">
                                    <tr>
                                        <td>
                                            <input type="radio" id="uMale" name="uGenger" checked />
                                        </td>
                                        <td>Male</td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <input type="radio" id="uFemale" name="uGenger" />
                                        </td>
                                        <td>Female</td>
                                    </tr>
                                </table>

                            </td>
                            <td></td>
                        </tr>


                        <!--Submit-->
                        <tr>

                            <td colspan="2">
                                <input type="submit" id="submit" name="submit" value="Register"
                                       style="padding: 15px 170px; background-color:darkolivegreen; color:white; text-align:center; font-size:16px;" />
                                <input type="reset" id="reset" name="reset" value="clear" />
                                <br />
                                <div style="color:red">
                                    <%=emailError%>
                                </div>
                            </td>

                        </tr>
                    </table>

                           
                </form>
            </td>
            <td width="30%"></td>
        </tr>
    </table>
</body>
</html>

