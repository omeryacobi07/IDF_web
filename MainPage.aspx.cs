using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MilitaryWeb
{
    public partial class MainPage : System.Web.UI.Page
    {
        public string serverVar = string.Empty;
        public string visitors = string.Empty;

        protected void Page_Load(object sender, EventArgs e)
        {
            //Not signed user
            if (Session["UserRow"] == null)
            {
                Response.Redirect("HomePage.html");
            }

            //User visit counter
            //Application.Lock();
            //if (Application["hits"] != null)
            //{
            //    Application["hits"] = (int)Application["hits"] + 1;
            //}
            //Application.UnLock();

            if (Session["Admin"] != null)
            {
                serverVar = "Hello <a href='UserPage.aspx'>" +
                    ((DataRow)Session["UserRow"])["UserFirstName"].ToString() + 
                    "</a>" + 
                    "|<a href = 'AdminPage.aspx'>admin</a>";
            }
            else
            {
                serverVar = "Hello <a href='UserPage.aspx'>" + ((DataRow)Session["UserRow"])["UserFirstName"].ToString();
            }
                
            //visitors = Application["hits"].ToString();



        }
    }
}