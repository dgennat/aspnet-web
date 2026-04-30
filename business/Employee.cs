using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Text;

namespace WEB460_Bookstore.business
{
    public class Employee
    {
        public int ID { get; set; }

        public String UserName { get; set; }
        public String PassWord { get; set; }    
        public String FirstName { get; set; }
        public String LastName { get; set; }
        public String Email { get; set; }
        public String Phone { get; set; }
        public DateTime HireDate { get; set; }
        public String SecurityLevel { get; set; }
        public String FullName
        {
            get { return FirstName + " " + LastName; }
        }

        public override string ToString()
        {
            StringBuilder str = new StringBuilder();
            str.AppendLine("ID: " + ID);
            str.AppendLine(FirstName + " " + LastName);
            str.AppendLine("Email: " + Email);
            str.AppendLine("Phone: " + Phone);
            str.AppendLine("Hire Date: " + HireDate.ToString("MM/dd/yyyy"));
            str.AppendLine("Security Level: " + SecurityLevel);

            return str.ToString();
        }
        
    }
}