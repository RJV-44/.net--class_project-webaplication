using System;
using System.Data;
using System.Web.UI;

namespace StockForge
{
    public partial class Products : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindProducts();
            }
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            BindProducts();
        }

        private void BindProducts()
        {
            DataTable dt = new DataTable();
            dt.Columns.Add("SKU", typeof(string));
            dt.Columns.Add("Name", typeof(string));
            dt.Columns.Add("Category", typeof(string));
            dt.Columns.Add("CostPrice", typeof(decimal));
            dt.Columns.Add("SellingPrice", typeof(decimal));
            dt.Columns.Add("StockQty", typeof(int));
            dt.Columns.Add("Unit", typeof(string));
            dt.Columns.Add("Status", typeof(string));
            dt.Columns.Add("StatusClass", typeof(string));

            dt.Rows.Add("HW-SCR-008", "Stainless Steel Screws M8 x 50mm", "Fasteners", 1.20m, 2.50m, 500, "pcs", "In Stock", "badge badge-success");
            dt.Rows.Add("HW-DRL-750", "Heavy Duty Power Impact Drill 750W", "Power Tools", 2800.00m, 3999.00m, 2, "units", "Low Stock", "badge badge-warning");
            dt.Rows.Add("HW-HND-014", "Brass Door Handle Satin Finish Model A", "Hand Tools", 450.00m, 720.00m, 8, "sets", "Low Stock", "badge badge-warning");
            dt.Rows.Add("HW-NLG-200", "Pneumatic Nail Gun Pro Heavy Duty", "Power Tools", 4200.00m, 5850.00m, 15, "units", "In Stock", "badge badge-success");
            dt.Rows.Add("HW-HLM-101", "Industrial Yellow Safety Helmets ANSI", "Safety", 180.00m, 320.00m, 0, "pcs", "Out of Stock", "badge badge-danger");
            dt.Rows.Add("HW-PIP-032", "CPVC Heavy Duty Pipe 1 Inch (3m)", "Plumbing", 210.00m, 310.00m, 120, "pipes", "In Stock", "badge badge-success");

            DataTable sessionProducts = Session["SessionProducts"] as DataTable;
            if (sessionProducts != null)
            {
                foreach (DataRow product in sessionProducts.Rows)
                {
                    dt.ImportRow(product);
                }
            }

            // Filter logic
            DataView dv = dt.DefaultView;
            string filterStr = "";

            if (!string.IsNullOrEmpty(txtSearch.Text.Trim()))
            {
                filterStr += string.Format("(SKU LIKE '%{0}%' OR Name LIKE '%{0}%')", txtSearch.Text.Trim().Replace("'", "''"));
            }

            if (!string.IsNullOrEmpty(ddlCategory.SelectedValue))
            {
                if (filterStr.Length > 0) filterStr += " AND ";
                filterStr += string.Format("Category = '{0}'", ddlCategory.SelectedValue);
            }

            if (!string.IsNullOrEmpty(ddlStockStatus.SelectedValue))
            {
                if (filterStr.Length > 0) filterStr += " AND ";
                filterStr += string.Format("Status = '{0}'", ddlStockStatus.SelectedValue);
            }

            dv.RowFilter = filterStr;

            gvProducts.DataSource = dv;
            gvProducts.DataBind();

            litCount.Text = dv.Count.ToString();
        }
    }
}
