using System;
using System.Web.UI;

namespace StockForge
{
    public partial class ProductDetails : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string sku = Request.QueryString["sku"];
                if (!string.IsNullOrEmpty(sku))
                {
                    litSKU.Text = sku;
                }
            }
        }
    }
}
