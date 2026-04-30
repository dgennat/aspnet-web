using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using WEB460_Bookstore.business;
using WEB460_Bookstore.data;

namespace WEB460_Week1_GENNAT.presentation
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Login1_Authenticate(object sender, AuthenticateEventArgs e)
        {
            Employee aEmployee = new Employee();
            aEmployee.UserName = Login1.UserName;
            aEmployee.PassWord = Login1.Password;

            UserLoginData.VerifyUser(aEmployee);

            if (!string.IsNullOrEmpty(aEmployee.SecurityLevel))
            {
                Session["employee"] = aEmployee;
                e.Authenticated = true;

                Response.Redirect("~/Default.aspx");
            }
            else
            {
                e.Authenticated = false;
            }
        }
    }
}