using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MilitaryWeb
{
    public partial class DeleteUser : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserRow"] == null)
                Response.Redirect("MainPage.html");

            string uEmail = Request.Form["hdUEmail"];
            string sql = "DELETE FROM Users WHERE UserEMail='" + uEmail + "'";
            MyAdoHelper.DoQuery(new SqlCommand(sql));
            Response.Redirect("AdminPage.aspx");
        }
    }
}