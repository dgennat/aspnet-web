using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using WEB460_Bookstore.business;

namespace WEB460_Week1_GENNAT.presentation
{ 
    public partial class CheckOutConfirm : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            (this.Master as DefaultMaster).setNavigation();

            if (!IsPostBack)
            {  
                Order aOrder;

                if (!IsPostBack)
                {
                    try
                    {
                        aOrder = (Order)Session["order"];
                        if (aOrder != null)
                        {

                            lblName.Text = aOrder.FullName;
                            lblEmail.Text = aOrder.Email;
                            lblPhone.Text = aOrder.Phone;
                            txtAddress.Text = aOrder.FullAddress;
                            lblCreditCard.Text = aOrder.CreditCardInformation;

                            lblStatus.Text = "Order confirmed and saved";
                            lblStatus.ForeColor = System.Drawing.Color.Green;
                        }
                        else
                        {
                            lblStatus.Text = "Order NOT saved";
                            lblStatus.ForeColor = System.Drawing.Color.Red;
                        }
                    }
                    catch (Exception ex)
                    {
                        lblStatus.Text = ex.Message;
                        lblStatus.ForeColor = System.Drawing.Color.Red;
                    }
                }
            }
        }
        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            Session["order"] = null;   // optional cleanup
            Response.Redirect("~/Default.aspx");
        }
    }
}

    
