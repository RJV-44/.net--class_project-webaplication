using System;
using System.Collections.Generic;
using System.IO;

namespace PersonalWebsite
{
    [Serializable]
    public class GalleryPhoto
    {
        public string Title { get; set; }
        public string ImageUrl { get; set; }
        public string Category { get; set; }
        public string Caption { get; set; }
        public string DateTaken { get; set; }
    }

    public partial class Gallery : BasePage
    {
        private const string GallerySessionKey = "StockForgeGalleryList";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session[GallerySessionKey] == null)
                {
                    Session[GallerySessionKey] = GetDefaultPhotos();
                }
                BindGallery();
            }
        }

        private void BindGallery()
        {
            var photos = Session[GallerySessionKey] as List<GalleryPhoto>;
            rptGallery.DataSource = photos;
            rptGallery.DataBind();
        }

        private List<GalleryPhoto> GetDefaultPhotos()
        {
            return new List<GalleryPhoto>
            {
                new GalleryPhoto
                {
                    Title = "Executive Reports & Analytics Dashboard",
                    ImageUrl = "~/Images/stockforge/StockForge Reports Dashboard.png",
                    Category = "Reports",
                    Caption = "High-level overview tracking hardware sales velocity, warehouse valuation, order fulfilment rates, and monthly revenue performance.",
                    DateTaken = "StockForge Architecture"
                },
                new GalleryPhoto
                {
                    Title = "Hardware Inventory & Reorder Monitoring",
                    ImageUrl = "~/Images/stockforge/StockForge Inventory Report.png",
                    Category = "Inventory",
                    Caption = "Comprehensive stock ledger displaying SKU details, unit pricing, real-time quantity on hand, and automated reorder alerts.",
                    DateTaken = "StockForge Architecture"
                },
                new GalleryPhoto
                {
                    Title = "Commercial Sales & GST Invoicing Portal",
                    ImageUrl = "~/Images/stockforge/StockForge Responsive Invoice System.png",
                    Category = "Sales",
                    Caption = "Indian Rupee (₹ / INR) commercial billing engine calculating SGST/CGST breakdown, line-item discounts, and print-ready receipts.",
                    DateTaken = "StockForge Architecture"
                },
                new GalleryPhoto
                {
                    Title = "Procurement & Purchase Order Management",
                    ImageUrl = "~/Images/stockforge/StockForge Responsive Purchase Order System.png",
                    Category = "Purchases",
                    Caption = "End-to-end purchase order workflow managing hardware supplier quotes, expected delivery milestones, and batch approvals.",
                    DateTaken = "StockForge Architecture"
                },
                new GalleryPhoto
                {
                    Title = "Itemized Purchase Order & Vendor Details",
                    ImageUrl = "~/Images/stockforge/StockForge Purchase Order Details.png",
                    Category = "Purchases",
                    Caption = "Detailed inspection screen for supplier contracts, verified line items, delivery status, and invoice reconciliations.",
                    DateTaken = "StockForge Architecture"
                },
                new GalleryPhoto
                {
                    Title = "Goods Inward & Inventory Receiving Workflow",
                    ImageUrl = "~/Images/stockforge/StockForge Receive Purchase.png",
                    Category = "Purchases",
                    Caption = "Warehouse receiving verification updating physical stock bins and logging inward batch numbers upon arrival.",
                    DateTaken = "StockForge Architecture"
                },
                new GalleryPhoto
                {
                    Title = "Sales Performance & Product Margins",
                    ImageUrl = "~/Images/stockforge/StockForge Sales Report.png",
                    Category = "Reports",
                    Caption = "In-depth sales breakdowns by product classification, payment terms (Cash/Credit), customer accounts, and profitability metrics.",
                    DateTaken = "StockForge Architecture"
                },
                new GalleryPhoto
                {
                    Title = "Financial Stock Valuation & Asset Summary",
                    ImageUrl = "~/Images/stockforge/StockForge Stock Valuation Report.png",
                    Category = "Inventory",
                    Caption = "Real-time monetary valuation of on-hand hardware inventory calculated at purchase cost and retail price in Indian Rupees (₹).",
                    DateTaken = "StockForge Architecture"
                },
                new GalleryPhoto
                {
                    Title = "User Accounts & Access Control",
                    ImageUrl = "~/Images/stockforge/StockForge User Management.png",
                    Category = "Admin",
                    Caption = "System administration console managing employee credentials, activity audit trails, and multi-branch operator accounts.",
                    DateTaken = "StockForge Architecture"
                },
                new GalleryPhoto
                {
                    Title = "Role-Based Access Control (RBAC) Matrix",
                    ImageUrl = "~/Images/stockforge/StockForge Roles & Permissions.png",
                    Category = "Admin",
                    Caption = "Fine-grained security configuration granting or restricting permissions across Inventory, Sales, Purchasing, and Reports.",
                    DateTaken = "StockForge Architecture"
                },
                new GalleryPhoto
                {
                    Title = "System Alert & Notification Center",
                    ImageUrl = "~/Images/stockforge/StockForge Notifications.png",
                    Category = "Reports",
                    Caption = "Automated alert engine warning of out-of-stock SKUs, delayed supplier deliveries, and unpaid customer invoices.",
                    DateTaken = "StockForge Architecture"
                },
                new GalleryPhoto
                {
                    Title = "Business Configuration & Tax Setup",
                    ImageUrl = "~/Images/stockforge/StockForge Settings.png",
                    Category = "Admin",
                    Caption = "Global system configuration for company profile, GST rates, invoice prefix numbering, and theme defaults.",
                    DateTaken = "StockForge Architecture"
                }
            };
        }

        protected void btnUploadPhoto_Click(object sender, EventArgs e)
        {
            if (fuPhoto.HasFile)
            {
                try
                {
                    string fileExtension = Path.GetExtension(fuPhoto.FileName).ToLower();
                    string[] allowedExtensions = { ".jpg", ".jpeg", ".png", ".gif", ".webp", ".svg" };

                    bool isAllowed = false;
                    foreach (var ext in allowedExtensions)
                    {
                        if (fileExtension == ext)
                        {
                            isAllowed = true;
                            break;
                        }
                    }

                    if (!isAllowed)
                    {
                        lblUploadStatus.Text = "❌ Invalid file type. Allowed: .jpg, .jpeg, .png, .gif, .webp, .svg";
                        lblUploadStatus.ForeColor = System.Drawing.Color.Red;
                        return;
                    }

                    if (fuPhoto.PostedFile.ContentLength > 10 * 1024 * 1024)
                    {
                        lblUploadStatus.Text = "❌ File size exceeds 10MB limit.";
                        lblUploadStatus.ForeColor = System.Drawing.Color.Red;
                        return;
                    }

                    string uploadDir = Server.MapPath("~/Images/stockforge/");
                    if (!Directory.Exists(uploadDir))
                    {
                        Directory.CreateDirectory(uploadDir);
                    }

                    string uniqueFileName = "upload_" + DateTime.Now.ToString("yyyyMMdd_HHmmss") + "_" + Path.GetFileName(fuPhoto.FileName);
                    string savePath = Path.Combine(uploadDir, uniqueFileName);
                    fuPhoto.SaveAs(savePath);

                    string photoTitle = string.IsNullOrWhiteSpace(txtTitle.Text) ? Path.GetFileNameWithoutExtension(fuPhoto.FileName) : txtTitle.Text.Trim();
                    string photoCategory = ddlUploadCategory.SelectedValue;
                    string photoCaption = string.IsNullOrWhiteSpace(txtUploadCaption.Text) ? "Uploaded StockForge screen/diagram." : txtUploadCaption.Text.Trim();
                    string dateTaken = DateTime.Now.ToString("MMM yyyy");

                    var photos = Session[GallerySessionKey] as List<GalleryPhoto>;
                    if (photos == null)
                    {
                        photos = GetDefaultPhotos();
                    }

                    photos.Insert(0, new GalleryPhoto
                    {
                        Title = photoTitle,
                        ImageUrl = "~/Images/stockforge/" + uniqueFileName,
                        Category = photoCategory,
                        Caption = photoCaption,
                        DateTaken = dateTaken
                    });

                    Session[GallerySessionKey] = photos;

                    txtTitle.Text = string.Empty;
                    txtUploadCaption.Text = string.Empty;
                    lblUploadStatus.Text = "✅ Screenshot uploaded successfully to the gallery!";
                    lblUploadStatus.ForeColor = System.Drawing.Color.FromArgb(16, 185, 129);

                    BindGallery();
                }
                catch (Exception ex)
                {
                    lblUploadStatus.Text = "❌ Upload failed: " + ex.Message;
                    lblUploadStatus.ForeColor = System.Drawing.Color.Red;
                }
            }
            else
            {
                lblUploadStatus.Text = "⚠️ Please select an image file to upload.";
                lblUploadStatus.ForeColor = System.Drawing.Color.Orange;
            }
        }

        protected void btnResetGallery_Click(object sender, EventArgs e)
        {
            Session[GallerySessionKey] = GetDefaultPhotos();
            BindGallery();
            lblUploadStatus.Text = "🔄 Gallery reset to default StockForge modules.";
            lblUploadStatus.ForeColor = System.Drawing.Color.FromArgb(59, 130, 246);
        }
    }
}
