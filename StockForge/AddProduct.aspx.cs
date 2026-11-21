using System;
using System.Data;
using System.Globalization;
using System.Web.UI;

namespace StockForge
{
    public partial class AddProduct : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            string sku = txtSKU.Text.Trim();
            string name = txtName.Text.Trim();
            decimal costPrice;
            decimal sellingPrice;
            int stockQuantity;
            int minimumStock;

            if (string.IsNullOrWhiteSpace(sku) || string.IsNullOrWhiteSpace(name) || string.IsNullOrEmpty(ddlCategory.SelectedValue))
            {
                ShowMessage("SKU, product name, and category are required.", false);
                return;
            }

            if (!decimal.TryParse(txtCostPrice.Text.Trim(), NumberStyles.Number, CultureInfo.InvariantCulture, out costPrice) || costPrice < 0 ||
                !decimal.TryParse(txtSellingPrice.Text.Trim(), NumberStyles.Number, CultureInfo.InvariantCulture, out sellingPrice) || sellingPrice < 0 ||
                !int.TryParse(txtInitialStock.Text.Trim(), out stockQuantity) || stockQuantity < 0 ||
                !int.TryParse(txtMinStock.Text.Trim(), out minimumStock) || minimumStock < 0)
            {
                ShowMessage("Enter valid non-negative prices and whole-number stock quantities.", false);
                return;
            }

            DataTable products = Session["SessionProducts"] as DataTable;
            if (products == null)
            {
                products = CreateProductTable();
            }

            foreach (DataRow existingProduct in products.Rows)
            {
                if (string.Equals(Convert.ToString(existingProduct["SKU"]), sku, StringComparison.OrdinalIgnoreCase))
                {
                    ShowMessage("A product with this SKU already exists in this session.", false);
                    return;
                }
            }

            string status = stockQuantity == 0 ? "Out of Stock" : stockQuantity <= minimumStock ? "Low Stock" : "In Stock";
            string statusClass = stockQuantity == 0 ? "badge badge-danger" : stockQuantity <= minimumStock ? "badge badge-warning" : "badge badge-success";
            products.Rows.Add(sku, name, ddlCategory.SelectedValue, costPrice, sellingPrice, stockQuantity, ddlUnit.SelectedValue, status, statusClass);
            Session["SessionProducts"] = products;

            ShowMessage("Product " + Server.HtmlEncode(name) + " was added to this session's catalog.", true);
            txtSKU.Text = string.Empty;
            txtName.Text = string.Empty;
            txtCostPrice.Text = string.Empty;
            txtSellingPrice.Text = string.Empty;
            txtInitialStock.Text = "50";
            txtMinStock.Text = "15";
            ddlCategory.SelectedIndex = 0;
        }

        private static DataTable CreateProductTable()
        {
            DataTable products = new DataTable();
            products.Columns.Add("SKU", typeof(string));
            products.Columns.Add("Name", typeof(string));
            products.Columns.Add("Category", typeof(string));
            products.Columns.Add("CostPrice", typeof(decimal));
            products.Columns.Add("SellingPrice", typeof(decimal));
            products.Columns.Add("StockQty", typeof(int));
            products.Columns.Add("Unit", typeof(string));
            products.Columns.Add("Status", typeof(string));
            products.Columns.Add("StatusClass", typeof(string));
            return products;
        }

        private void ShowMessage(string message, bool isSuccess)
        {
            pnlAlert.Visible = true;
            pnlAlert.Attributes["style"] = isSuccess
                ? "padding: 1rem; border-radius: var(--radius-md); background: #DEF7EC; color: #03543F; margin-bottom: 1.5rem;"
                : "padding: 1rem; border-radius: var(--radius-md); background: #FDE8E8; color: #9B1C1C; margin-bottom: 1.5rem;";
            pnlAlert.Attributes["role"] = "alert";
            litAlertMsg.Text = message;
        }
    }
}
