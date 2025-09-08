using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplicationsessionstate
{
    public partial class StateDemo:System.Web.UI.Page
    {
        protected void Page_Load(object sender,EventArgs e)
        {
            // Show visitors count (Application State)
            if(Application["Visitors"] == null)
                Application["Visitors"] = 0;

            lblApp.Text = "Total Visitors (Application State): " + Application["Visitors"].ToString();

            // Display QueryString value (if any)
            if(!IsPostBack && Request.QueryString["name"] != null)
            {
                lblQuery.Text = "Received from QueryString: " + Request.QueryString["name"];
            }
        }

        // ViewState Example
        protected void btnView_Click(object sender,EventArgs e)
        {
            int count = 0;
            if(ViewState["clicks"] != null)
                count = (int)ViewState["clicks"];

            count++;
            lblView.Text = count.ToString();
            ViewState["clicks"] = count;
        }

        // Session Example
        protected void btnSession_Click(object sender,EventArgs e)
        {
            Session["username"] = txtSession.Text;
            lblSession.Text = "Stored in Session: " + Session["username"];

        }

        // QueryString Example
        protected void btnQuery_Click(object sender,EventArgs e)
        {
            Response.Redirect("StateDemo.aspx?name=" + txtQuery.Text);
        }

        // HiddenField Example
        protected void btnHidden_Click(object sender,EventArgs e)
        {
            int count = int.Parse(HiddenField1.Value) + 1;
            HiddenField1.Value = count.ToString();
            lblHidden.Text = "Hidden Field Value: " + count;

        }
    }
}