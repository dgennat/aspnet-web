using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using WEB460_Bookstore.data;
using WEB460_Bookstore.business;

namespace WEB460_Week1_GENNAT.presentation
{
    public partial class CheckOut : System.Web.UI.Page
    {
        

        public String FirstName
        {
            get { return txtFirstName.Text; }
        }

        public String LastName
        {
            get { return txtLastName.Text; }
        }

        public String Email
        {
            get { return txtEmail.Text; }
        }

        public String Phone
        {
            get { return txtPhone.Text; }
        }

        public String Address1
        {
            get { return txtLine1.Text; }
        }

        public String Address2
        {
            get { return txtLine2.Text; }
        }

        public String City
        {
            get { return txtCity.Text; }
        }

        public String State
        {
            get { return txtState.Text; }
        }
        public String CreditCard
        {
            get { return radCreditCard.SelectedValue; }
        }
        public String CreditCardNumber
        {
            get { return txtCardNumber.Text; }
        }

        public Order getOrder
        {
            get
            {
                Order aOrder = new Order();
                aOrder.FirstName = this.FirstName;
                aOrder.LastName = this.LastName;
                aOrder.Email = this.Email;
                aOrder.Phone = this.Phone;
                aOrder.Address1 = this.Address1;
                aOrder.Address2 = this.Address2;
                aOrder.City = this.City;
                aOrder.State = this.State;
                aOrder.CreditCard = this.CreditCard;
                aOrder.CreditCardNumber = this.CreditCardNumber;

                return aOrder;
            }
        }



        protected void Page_Load(object sender, EventArgs e)
        {
            
                (this.Master as DefaultMaster).setNavigation();
                (this.Master as DefaultMaster).checkSecurityLevel("A");
            

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                Order theOrder = this.getOrder;
                if (OrderData.saveOrder(theOrder))
                {
                    Session["order"] = theOrder;
                }
                else
                {
                    Session["order"] = null;
                }
                Response.Redirect("~/presentation/CheckOutConfirm.aspx");
            }
        }
        protected void btnClear_Click(object sender, EventArgs e)
        {
            txtFirstName.Text = "";
            txtLastName.Text = "";
            txtLine1.Text = "";
            txtLine2.Text = "";
            txtCity.Text = "";
            txtState.Text = "";
            txtPhone.Text = "";
            txtEmail.Text = "";
            txtCardNumber.Text = "";

            radCreditCard.ClearSelection();
        }


    }
}