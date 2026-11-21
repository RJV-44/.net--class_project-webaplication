using System;
using System.Collections.Generic;
using System.Data;
using System.Web.UI;

namespace StockForge
{
    public partial class Dashboard : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindRecentSales();
                BindLowStockItems();
            }
        }

        private void BindRecentSales()
        {
            DataTable dt = new DataTable();
            dt.Columns.Add("InvoiceNo", typeof(string));
            dt.Columns.Add("Customer", typeof(string));
            dt.Columns.Add("Date", typeof(string));
            dt.Columns.Add("Amount", typeof(decimal));
            dt.Columns.Add("Status", typeof(string));
            dt.Columns.Add("StatusClass", typeof(string));

            dt.Rows.Add("INV-2024-0891", "Apex Hardware Solutions", "28 Sep 2024", 45000.00m, "Paid", "badge badge-success");
            dt.Rows.Add("INV-2024-0890", "BuildCraft Contractors", "27 Sep 2024", 12450.00m, "Paid", "badge badge-success");
            dt.Rows.Add("INV-2024-0889", "Metro Infrastructure", "27 Sep 2024", 89200.00m, "Pending", "badge badge-warning");
            dt.Rows.Add("INV-2024-0888", "Reliable Builders", "26 Sep 2024", 32100.00m, "Paid", "badge badge-success");
            dt.Rows.Add("INV-2024-0887", "Urban Construction", "25 Sep 2024", 18750.00m, "Overdue", "badge badge-danger");

            gvRecentSales.DataSource = dt;
            gvRecentSales.DataBind();
        }

        private void BindLowStockItems()
        {
            DataTable dt = new DataTable();
            dt.Columns.Add("ProductName", typeof(string));
            dt.Columns.Add("CurrentStock", typeof(int));
            dt.Columns.Add("MinStock", typeof(int));
            dt.Columns.Add("PercentStock", typeof(int));

            dt.Rows.Add("Stainless Steel Screws M8 (100pk)", 5, 25, 20);
            dt.Rows.Add("Heavy Duty Power Drill 750W", 2, 10, 20);
            dt.Rows.Add("Brass Door Handles Model A", 8, 30, 26);
            dt.Rows.Add("Pneumatic Nail Gun Pro", 3, 12, 25);
            dt.Rows.Add("Safety Helmets (Industrial Yellow)", 12, 50, 24);

            gvLowStock.DataSource = dt;
            gvLowStock.DataBind();
        }
    }
}
