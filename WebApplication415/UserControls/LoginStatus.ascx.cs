using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication415.UserControls
{
    public partial class LoginStatus : System.Web.UI.UserControl
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserName"] != null && Session["Role"] != null)
            {
                HyperLinkHome.Visible = false;
                HyperLinkLogin.Visible = false;
                HyperLinkRegister.Visible = false;
                btnLogOut.Visible = true;
                lblLoginStatus.Text = "You are logged in as " + Session["UserName"].ToString() + " (" + Session["Role"].ToString() + ")";
            }
            else
            {
                HyperLinkLogin.Visible = true;
                HyperLinkRegister.Visible = true;
                btnLogOut.Visible = false;
                lblLoginStatus.Text = "You are not logged in";
            }
        }

        protected void btnLogOut_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("Default.aspx");
        }
    }
}