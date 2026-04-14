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
    public partial class Login : System.Web.UI.Page
    {
        public string serverError = string.Empty;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.IsPostBack)
            {
                string uName = Request.Form["uName"];
                string uPass = Request.Form["uPass"];

                //string sql = "SELECT * FROM Users WHERE UserEMail LIKE '" +
                //uName + "' AND UserPass LIKE '" + uPass + "'";

                SqlCommand command = new SqlCommand(
                    "SELECT * FROM Users WHERE UserEMail=@uName AND UserPass=@uPass"
                    );

                command.Parameters.AddWithValue("@uName", uName);
                command.Parameters.AddWithValue("@uPass", uPass);

                //DataTable dt = MyAdoHelper.ExecuteDataTable(sql);
                DataTable dt = MyAdoHelper.ExecuteDataTable(command);

                if (dt.Rows.Count > 0)//table not empty -> user exist
                {
                    Session["UserRow"] = dt.Rows[0];
                    if (IsAdmin())
                        Session["Admin"] = true;

                    Response.Redirect("MainPage.aspx");
                }
                else
                {
                    serverError = "User detials incorrect";
                }
            }
        }
        private bool IsAdmin()
        {
            return (bool)(((DataRow)Session["UserRow"])["IsAdmin"]);
        }
    }
}