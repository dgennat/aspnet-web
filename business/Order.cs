using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Web;

namespace WEB460_Bookstore.business
{
    public class Order
    {
        public int ID {  get; set; }
        public string FirstName { get; set; } = String.Empty;
        public string LastName { get; set; }
        public string FullName 
        { get { return FirstName + " " + LastName; }
            }
        public string Email { get; set; }
        public string Phone { get; set; }
        public string Address1 { get; set; }
        public string Address2 { get; set; }
        public string City { get; set; }
        public string State { get; set; }
        public string FullAddress
        {
            get
            {
                StringBuilder sb = new StringBuilder();
                sb.AppendLine(this.Address1);
                if (!string.IsNullOrEmpty(this.Address2))
                {
                    sb.AppendLine(this.Address2);
                }
                sb.AppendLine(this.City + " " + this.State);
                return sb.ToString();
            }
        }
        public string CreditCard { get; set; }
        public string CreditCardNumber { get; set; }

        public string CreditCardInformation
        {
            get
            {
                StringBuilder sb = new StringBuilder();

                if (!string.IsNullOrEmpty(this.CreditCard))
                {
                    sb.AppendLine(this.CreditCard);
                }

                if (!string.IsNullOrEmpty(this.CreditCardNumber))
                {
                    sb.AppendLine(this.CreditCardNumber);
                }

                return sb.ToString();
            }
        }

    }
}