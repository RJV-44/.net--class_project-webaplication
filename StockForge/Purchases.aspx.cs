using System;
using System.Data;
using System.Web.UI;

namespace StockForge
{
    public partial class Purchases : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindPurchases();
            }
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            BindPurchases();
        }

        private void BindPurchases()
        {
            DataTable dt = new DataTable();
            dt.Columns.Add("PONumber", typeof(string));
            dt.Columns.Add("Supplier", typeof(string));
            dt.Columns.Add("OrderDate", typeof(string));
            dt.Columns.Add("ItemsCount", typeof(int));
            dt.Columns.Add("TotalAmount", typeof(decimal));
            dt.Columns.Add("Status", typeof(string));
            dt.Columns.Add("StatusClass", typeof(string));

            dt.Rows.Add("PO-2024-0048", "ABC Hardware Suppliers", "15 Sep 2024", 12, 42500.00m, "Received", "badge badge-success");
            dt.Rows.Add("PO-2024-0049", "National Tools & Equipment Corp", "22 Sep 2024", 8, 89000.00m, "Pending", "badge badge-warning");
            dt.Rows.Add("PO-2024-0041", "ABC Hardware Suppliers", "10 Aug 2024", 25, 128000.00m, "Received", "badge badge-success");
            dt.Rows.Add("PO-2024-0050", "Apex Steel & Fasteners India", "26 Sep 2024", 30, 31200.00m, "Pending", "badge badge-warning");
            dt.Rows.Add("PO-2024-0036", "ABC Hardware Suppliers", "01 Jul 2024", 5, 18500.00m, "Received", "badge badge-success");

            DataView dv = dt.DefaultView;
            if (!string.IsNullOrEmpty(ddlStatusFilter.SelectedValue))
            {
                dv.RowFilter = string.Format("Status = '{0}'", ddlStatusFilter.SelectedValue);
            }

            gvPurchases.DataSource = dv;
            gvPurchases.DataBind();
        }
    }
}
