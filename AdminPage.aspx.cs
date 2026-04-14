using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MilitaryWeb
{
    public partial class AdminPage : System.Web.UI.Page
    {
        public string usersTable = "";
        protected void Page_Load(object sender, EventArgs e)
        {
            if(Session["Admin"] == null)
                Response.Redirect("HomePage.html");

            usersTable = MyAdoHelper.PrintAllUsers();

        }
    }
}