using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MilitaryWeb
{
    public partial class Register : System.Web.UI.Page
    {
        public string fName, lName, uEmail, uPass, uMobile, uBDate;
        public string emailError = "";
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.IsPostBack) //After Sumbit
            {
                GetvaluesFromSubmit();

                //check if user email exists
                //string sql = $"SELECT * FROM Users WHERE UserEMail LIKE '{uEmail}'";

                SqlCommand command = new SqlCommand(
                    "SELECT * FROM Users WHERE UserEMail LIKE @uEmail"
                    );

                command.Parameters.AddWithValue("@uEmail", uEmail);
                DataTable dt = MyAdoHelper.ExecuteDataTable(command);
                if (dt.Rows.Count > 0)//email exist - show error message
                {
                    emailError = "This email already exists, please rty again";
                }
                else
                {
                    //sql = "INSERT INTO Users " +
                    // "(Id,UserFirstName,UserLastName,UserEMail,UserPass,UserMobile,UserBDate) " +
                    // $"VALUES({GetMaxID() + 1},'{fName}','{lName}','{uEmail}','{uPass}','{uMobile}','{uBDate}')";

                    command.CommandText = "INSERT INTO Users " +
                        "(Id,UserFirstName,UserLastName,UserEMail,UserPass,UserMobile,UserBDate,IsAdmin) " +
                        $"VALUES({GetMaxID() + 1},@fName,@lName,@uEmail,@uPass,@uMobile,@uBDate,0)";

                    command.Parameters.AddWithValue("@fName", fName);
                    command.Parameters.AddWithValue("@lName", lName);
                    command.Parameters.AddWithValue("@uPass", uPass);
                    command.Parameters.AddWithValue("@uMobile", uMobile);
                    command.Parameters.AddWithValue("@uBDate", uBDate);
                    MyAdoHelper.DoQuery(command);
                    //Response.Redirect("TestDB.aspx");

                    //LogIn proces
                    command.CommandText = "SELECT * FROM Users WHERE UserEMail=@uEmail AND UserPass=@uPass";
                    dt = MyAdoHelper.ExecuteDataTable(command);
                    Session["UserRow"] = dt.Rows[0];
                    Response.Redirect("MainPage.aspx");
                }

            }

        }
        private void GetvaluesFromSubmit()
        {
            fName = Request.Form["fName"];
            lName = Request.Form["lName"];
            uEmail = Request.Form["uEmail"];
            uPass = Request.Form["uPass"];
            uMobile = Request.Form["mPref"] + Request.Form["uMobile"];
            uBDate = Request.Form["bMonth"] + "/" +
                     Request.Form["bDay"] + "/" +
                      Request.Form["bYear"];
        }
        private int GetMaxID()
        {
            string sql = "SELECT MAX(Id) FROM Users";
            int maxId = (int)MyAdoHelper.GetScalar(sql);
            return maxId;
        }
    }
}