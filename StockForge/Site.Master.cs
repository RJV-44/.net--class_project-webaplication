using System;
using System.IO;
using System.Web.UI;

namespace StockForge
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserAvatar"] != null)
                {
                    imgAvatar.ImageUrl = Session["UserAvatar"].ToString();
                }
            }
        }

        public string IsActivePage(string pageName)
        {
            string currentPage = Path.GetFileNameWithoutExtension(Request.Url.AbsolutePath);
            if (string.Equals(currentPage, pageName, StringComparison.OrdinalIgnoreCase))
            {
                return "active";
            }
            
            // Suppliers page group check
            if ((pageName.Equals("Suppliers", StringComparison.OrdinalIgnoreCase) || pageName.Equals("Dashboard", StringComparison.OrdinalIgnoreCase)) &&
                (currentPage.Equals("SupplierDetails", StringComparison.OrdinalIgnoreCase) && pageName.Equals("Suppliers", StringComparison.OrdinalIgnoreCase)))
            {
                return "active";
            }

            // Default fallback if on default page
            if (string.IsNullOrEmpty(currentPage) || currentPage.Equals("Default", StringComparison.OrdinalIgnoreCase))
            {
                if (pageName.Equals("Dashboard", StringComparison.OrdinalIgnoreCase))
                    return "active";
            }

            return string.Empty;
        }
    }
}