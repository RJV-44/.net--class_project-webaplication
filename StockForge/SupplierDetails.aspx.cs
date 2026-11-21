using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace StockForge
{
    public partial class SupplierDetails : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindPurchaseOrders();
            }
        }

        private void BindPurchaseOrders()
        {
            var purchases = new List<PurchaseOrder>
            {
                new PurchaseOrder { OrderNo = "PO-2024-0048", Date = new DateTime(2024, 12, 12), Items = 45, Total = 124500.00m, Status = "Received" },
                new PurchaseOrder { OrderNo = "PO-2024-0041", Date = new DateTime(2024, 11, 28), Items = 120, Total = 469500.00m, Status = "Delivered" },
                new PurchaseOrder { OrderNo = "PO-2024-0036", Date = new DateTime(2024, 11, 15), Items = 15, Total = 62200.00m, Status = "Ordered" }
            };

            gvPurchases.DataSource = purchases;
            gvPurchases.DataBind();
        }

        public string GetStatusBadge(string status)
        {
            if (string.Equals(status, "Received", StringComparison.OrdinalIgnoreCase))
            {
                return "<span class=\"badge badge-blue\">Received</span>";
            }
            if (string.Equals(status, "Delivered", StringComparison.OrdinalIgnoreCase))
            {
                return "<span class=\"badge badge-success\">Delivered</span>";
            }
            if (string.Equals(status, "Ordered", StringComparison.OrdinalIgnoreCase))
            {
                return "<span class=\"badge badge-amber\">Ordered</span>";
            }
            return "<span class=\"badge badge-amber\">" + status + "</span>";
        }

        protected void btnEdit_Click(object sender, EventArgs e)
        {
            // Edit logic or redirect
        }

        protected void btnDeactivate_Click(object sender, EventArgs e)
        {
            // Deactivate logic
        }

        protected void lnkViewAll_Click(object sender, EventArgs e)
        {
            Response.Redirect("Purchases.aspx");
        }
    }

    public class PurchaseOrder
    {
        public string OrderNo { get; set; }
        public DateTime Date { get; set; }
        public int Items { get; set; }
        public decimal Total { get; set; }
        public string Status { get; set; }
    }
}
