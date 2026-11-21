using System;
using System.Web.UI;

namespace StockForge
{
    public partial class PurchaseOrderDetails : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string po = Request.QueryString["po"];
                if (!string.IsNullOrEmpty(po))
                {
                    litPONumber.Text = po;
                }
            }
        }
    }
}
