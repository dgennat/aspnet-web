using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using WEB460_Week1_GENNAT.business;


namespace WEB460_Week1_GENNAT.presentation
{
    public partial class EmployeeList : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            (this.Master as DefaultMaster).setNavigation();
            (this.Master as DefaultMaster).checkSecurityLevel("A");
        }

        protected void SqlDataSource1_Selecting(object sender, SqlDataSourceSelectingEventArgs e)
        {

        }

        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void grdEmployees_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            if (Page.IsValid)
            {
                GridViewRow row = (GridViewRow)grdEmployees.Rows[e.RowIndex];
                string password = ((TextBox)row.Cells[4].Controls[1]).Text;
                string message = null;
                Boolean validPassword = PasswordHelpers.ValidatePassword(password, out message);

                if (validPassword)
                {
                    string userName = ((TextBox)row.Cells[3].Controls[1]).Text;
                    lblStatus.Text = userName + " saved.";
                    lblStatus.CssClass = "noerror";
                }
                else
                {
                    lblStatus.Text = message;
                    lblStatus.CssClass = "error";
                    e.Cancel = true;
                }
            }
        }
    }
}