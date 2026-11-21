using System;
using System.Collections.Generic;
using System.Web.UI;

namespace StockForge
{
    public partial class Suppliers : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                var list = new List<SupplierItem>
                {
                    new SupplierItem { Name = "ABC Hardware Suppliers", Category = "Hardware & Tools", Contact = "Rajesh Patel", Phone = "+91 98765 43210", ProductsCount = 24 },
                    new SupplierItem { Name = "Global Electricals Co.", Category = "Electrical Components", Contact = "Priya Sharma", Phone = "+91 98123 45678", ProductsCount = 42 },
                    new SupplierItem { Name = "Apex Industrial Plastics", Category = "Raw Materials", Contact = "Vikram Singh", Phone = "+91 97654 32109", ProductsCount = 15 }
                };

                gvSuppliers.DataSource = list;
                gvSuppliers.DataBind();
            }
        }
    }

    public class SupplierItem
    {
        public string Name { get; set; }
        public string Category { get; set; }
        public string Contact { get; set; }
        public string Phone { get; set; }
        public int ProductsCount { get; set; }
    }
}
