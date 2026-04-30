using System;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using WEB460_Bookstore;
using WEB460_Bookstore.business;


namespace WEB460_Week1_GENNAT.presentation
{
    public partial class DefaultMaster : System.Web.UI.MasterPage
    {
        public void enableAdmin(Boolean enable)
        {
            liEmp.Visible = enable;
            liManage.Visible = enable;
        }

        public void enableBusiness(Boolean enable)
        {
            liIndex.Visible = enable;
            liCheckout.Visible = enable;
        }

        public void enableNavigation(Boolean enable)
        {
            enableAdmin(enable);
            enableBusiness(enable);
        }

        public void setNavigation()
        {
           
            liIndex.Visible = true;
            liCheckout.Visible = true;
            liEmp.Visible = true;
            liManage.Visible = true;
        }

        public void checkSecurityLevel(string requiredLevel)
        {
            Boolean reject = true;
            Employee aEmployee = (Employee)Session["employee"];

            if (aEmployee == null)
            {
                reject = true;
            }
            else if (String.Equals(requiredLevel, "B") &&
                     String.Equals(aEmployee.SecurityLevel, "A"))
            {
                reject = false;
            }
            else if (String.Equals(requiredLevel, aEmployee.SecurityLevel))
            {
                reject = false;
            }

            if (reject)
            {
                Response.Redirect("~/presentation/Login.aspx");
            }
        }
    }
}