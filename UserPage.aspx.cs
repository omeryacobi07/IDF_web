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
    public partial class UserPage : System.Web.UI.Page
    {
        public string fName, lName, uEmail, uPass, uMobile, uBDate;
        public string emailError = "";
        public string userOldEmail = "";

        private void FillUserDetails()
        {
            fName = ((DataRow)Session["UserRow"])["UserFirstName"].ToString();
            lName = ((DataRow)Session["UserRow"])["UserLastName"].ToString();
            uEmail = ((DataRow)Session["UserRow"])["UserEMail"].ToString();
            uPass = ((DataRow)Session["UserRow"])["UserPass"].ToString();
            uMobile = ((DataRow)Session["UserRow"])["UserMobile"].ToString();
            uBDate = ((DataRow)Session["UserRow"])["UserBDate"].ToString();
        }
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserRow"] != null) //User Loged in
            {
                if (Page.IsPostBack) //After Sumbit
                {
                    if(Session["userFromAdmin"] == null)
                    {
                        userOldEmail = ((DataRow)Session["UserRow"])["UserEMail"].ToString(); //if update user from login
                    }
                    else
                    {
                        userOldEmail = ((DataRow)Session["userFromAdmin"])["UserEMail"].ToString();
                    }


                    GetvaluesFromSubmit();
                    if (Request.Form["uEmail"] != userOldEmail) // if email was changed
                    {
                        //if email exist in database
                        string sql = "SELECT * FROM Users WHERE UserEMail LIKE @uEmail";
                        SqlCommand command = new SqlCommand(sql);
                        command.Parameters.AddWithValue("@uEmail", uEmail);
                        DataTable dt = MyAdoHelper.ExecuteDataTable(command);
                        if (dt.Rows.Count > 0)//email exist - show error message
                        {
                            emailError = "This email already exists, please rty again";
                            FillUserDetails();
                        }
                        else //Email not exist - update user details
                        {
                            UpdateUserDetails();
                        }
                    }
                    else // User Email wasn't changed - Update use detalis
                    {
                        UpdateUserDetails();
                    }

                    GetvaluesFromSubmit();

                }
                else if(Request.Form["hdUEmail"] != null) //from admin page
                {
                    SqlCommand command = new SqlCommand($"SELECT * FROM Users WHERE UserEMail= '{Request.Form["hdUEmail"]}'");
                    DataTable dt = MyAdoHelper.ExecuteDataTable(command);
                    DataRow userRow = dt.Rows[0];
                    Session["userFromAdmin"] = userRow;

                    fName = userRow["UserFirstName"].ToString();
                    lName = userRow["UserLastName"].ToString();
                    uEmail = userRow["UserEMail"].ToString();
                    uPass = userRow["UserPass"].ToString();
                    uMobile = userRow["UserMobile"].ToString();
                    uBDate = userRow["UserBDate"].ToString();
                }
                else // from MainPage
                {
                    FillUserDetails();
                }
            }
            else
            {
                Response.Redirect("HomePage.html");
            }

        }

        private void UpdateUserDetails()
        {
            GetvaluesFromSubmit();
            SqlCommand command = new SqlCommand();

            command.CommandText = "UPDATE Users SET " +

                                "UserFirstName = @fName, " +
                                "UserLastName = @lName, " +
                                "UserEMail = @uEMail, " +
                                "UserPass = @uPass, " +
                                "UserMobile = @uMobile, " +
                                "UserBDate = @uBDate " +
                                "WHERE UserEMail = '" + userOldEmail + "'";


            command.Parameters.AddWithValue("@fName", fName);
            command.Parameters.AddWithValue("@lName", lName);
            command.Parameters.AddWithValue("@uEmail", uEmail);
            command.Parameters.AddWithValue("@uPass", uPass);
            command.Parameters.AddWithValue("@uMobile", uMobile);
            command.Parameters.AddWithValue("@uBDate", uBDate);
            MyAdoHelper.DoQuery(command);

            

            if(Session["userFromAdmin"] != null) // user from admin
            {
                Session["userFromAmin"] = null;
                Response.Redirect("AdminPage.aspx");
            }
            else
            {
                //LogIn process
                command.CommandText = "SELECT * FROM Users WHERE UserEMail=@uEmail AND UserPass=@uPass";
                DataTable dt = MyAdoHelper.ExecuteDataTable(command);
                Session["UserRow"] = dt.Rows[0];
                Response.Redirect("MainPage.aspx");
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