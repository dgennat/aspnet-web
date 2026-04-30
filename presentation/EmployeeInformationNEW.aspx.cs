using System;
using System.Drawing;
using WEB460_Bookstore.business;
using WEB460_Bookstore.data;
using WEB460_Week1_GENNAT.business;

namespace WEB460_Week1_GENNAT.presentation
{
    public partial class EmployeeInformationNEW : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            (this.Master as DefaultMaster).setNavigation();
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                Employee aEmployee = new Employee
                {
                    UserName = txtUserName.Text,
                    FirstName = txtFirstName.Text,
                    LastName = txtLastName.Text,
                    Email = txtEmail.Text,
                    Phone = txtPhone.Text,
                    HireDate = Convert.ToDateTime(txtHireDate.Text),
                    SecurityLevel = radE.SelectedValue
                };

                string password = txtPassword.Text;
                string message = String.Empty;

                Boolean validPassword =
                    PasswordHelpers.ValidatePassword(password, out message);

                if (validPassword)
                {
                    lblPasswordError.Visible = false;
                    lblStatus.Visible = true;
                    aEmployee.PassWord = password;

                    if (EmployeeData.saveEmployee(aEmployee))
                    {
                        lblStatus.Text = aEmployee.FullName + " saved.";
                        lblStatus.CssClass = "noerror";
                    }
                    else
                    {
                        string errMsg = aEmployee.FullName + " NOT saved. ";
                        if (!String.IsNullOrEmpty(message))
                        {
                            errMsg += ": " + message;
                        }
                        lblStatus.Text = aEmployee.FullName + " NOT saved.";
                        lblStatus.CssClass = "error";
                    }
                }
                else
                {
                    lblPasswordError.Visible = true;
                    lblPasswordError.Text = message;
                }
            }
        }
    }
}