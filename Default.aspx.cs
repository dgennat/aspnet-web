using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using WEB460_Week1_GENNAT.presentation;

namespace WEB460_Week1_GENNAT
{
    public partial class index : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            DefaultMaster master = this.Master as DefaultMaster;

            if (master != null)
            {
                master.setNavigation();
            }
        }
    }
}