<%@ Page Title="Product Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ProductDetails.aspx.cs" Inherits="StockForge.ProductDetails" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .details-grid {
            display: grid;
            grid-template-columns: 1fr 2fr;
            gap: 1.5rem;
            margin-bottom: 1.5rem;
        }
        @media (max-width: 900px) {
            .details-grid {
                grid-template-columns: 1fr;
            }
        }
        .product-meta-card {
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: var(--radius-lg);
            padding: 1.5rem;
            box-shadow: var(--shadow-sm);
        }
        .product-icon-box {
            width: 72px;
            height: 72px;
            border-radius: var(--radius-md);
            background: var(--primary-light);
            color: var(--primary-dark);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
            margin-bottom: 1rem;
        }
        .meta-list {
            margin-top: 1.25rem;
            display: flex;
            flex-direction: column;
            gap: 0.75rem;
        }
        .meta-item {
            display: flex;
            justify-content: space-between;
            padding-bottom: 0.5rem;
            border-bottom: 1px dashed var(--border);
            font-size: 0.875rem;
        }
        .meta-label {
            color: var(--text-secondary);
        }
        .meta-value {
            font-weight: 600;
            color: var(--text-primary);
        }
    </style>
</asp:Content>

<asp:Content ID="BreadcrumbContent" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <a href="Products.aspx">Products</a>
    <i class="fa-solid fa-chevron-right separator"></i>
    <span class="active-crumb">Product Details</span>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <div class="page-header-title">
            <h1><asp:Literal ID="litProductName" runat="server">Heavy Duty Power Impact Drill 750W</asp:Literal></h1>
            <p>SKU: <strong style="font-family: monospace; color: var(--primary);"><asp:Literal ID="litSKU" runat="server">HW-DRL-750</asp:Literal></strong> &bull; Category: <asp:Literal ID="litCategory" runat="server">Power Tools</asp:Literal></p>
        </div>
        <div class="page-header-actions">
            <a href="Products.aspx" class="btn btn-outline">
                <i class="fa-solid fa-arrow-left"></i> Back to Catalog
            </a>
            <a href="AddProduct.aspx" class="btn btn-primary">
                <i class="fa-solid fa-pen"></i> Edit Item
            </a>
        </div>
    </div>

    <!-- 4 Stats Banner -->
    <div class="stats-row">
        <div class="stat-card">
            <div class="stat-header">
                <span class="stat-title">Current Stock Level</span>
                <div class="stat-icon-wrapper icon-amber">
                    <i class="fa-solid fa-boxes-packing"></i>
                </div>
            </div>
            <div class="stat-value text-danger">2 Units</div>
            <div class="stat-footer text-danger">Reorder point: 10 units</div>
        </div>

        <div class="stat-card">
            <div class="stat-header">
                <span class="stat-title">Unit Cost Price</span>
                <div class="stat-icon-wrapper icon-blue">
                    <i class="fa-solid fa-file-invoice-dollar"></i>
                </div>
            </div>
            <div class="stat-value">₹2,800.00</div>
            <div class="stat-footer text-muted">Purchase cost ex. tax</div>
        </div>

        <div class="stat-card">
            <div class="stat-header">
                <span class="stat-title">Selling Price (MRP)</span>
                <div class="stat-icon-wrapper icon-emerald">
                    <i class="fa-solid fa-tag"></i>
                </div>
            </div>
            <div class="stat-value text-success">₹3,999.00</div>
            <div class="stat-footer text-success">Margin: +42.8%</div>
        </div>

        <div class="stat-card">
            <div class="stat-header">
                <span class="stat-title">Total In-Stock Value</span>
                <div class="stat-icon-wrapper icon-purple">
                    <i class="fa-solid fa-vault"></i>
                </div>
            </div>
            <div class="stat-value">₹5,600.00</div>
            <div class="stat-footer text-muted">2 units @ cost ₹2,800</div>
        </div>
    </div>

    <!-- Details Grid -->
    <div class="details-grid">
        <!-- Meta Specs Card -->
        <div class="product-meta-card">
            <div class="product-icon-box">
                <i class="fa-solid fa-screwdriver-wrench"></i>
            </div>
            <h3 style="font-size: 1.1rem; color: var(--text-primary); margin-bottom: 0.25rem;">Specification Overview</h3>
            <p style="font-size: 0.825rem; color: var(--text-secondary);">Hardware inventory attributes and supplier details</p>

            <div class="meta-list">
                <div class="meta-item">
                    <span class="meta-label">Primary Supplier</span>
                    <span class="meta-value"><a href="SupplierDetails.aspx" style="color: var(--primary);">ABC Hardware Suppliers</a></span>
                </div>
                <div class="meta-item">
                    <span class="meta-label">Unit of Measure</span>
                    <span class="meta-value">Piece / Unit</span>
                </div>
                <div class="meta-item">
                    <span class="meta-label">Minimum Stock Alert</span>
                    <span class="meta-value text-danger">10 Units</span>
                </div>
                <div class="meta-item">
                    <span class="meta-label">GST Tax Rate</span>
                    <span class="meta-value">18% Standard</span>
                </div>
                <div class="meta-item">
                    <span class="meta-label">Storage Location</span>
                    <span class="meta-value">Aisle 4 - Shelf B2</span>
                </div>
                <div class="meta-item">
                    <span class="meta-label">Last Restocked</span>
                    <span class="meta-value">14 Aug 2024</span>
                </div>
            </div>
        </div>

        <!-- Inventory Movement History -->
        <div class="panel-card">
            <div class="panel-header">
                <div>
                    <h3 class="panel-title">Stock Movement History</h3>
                    <p class="panel-subtitle">Audit trail of purchases, sales, and stock adjustments</p>
                </div>
            </div>

            <div class="table-responsive">
                <table class="table-custom">
                    <thead>
                        <tr>
                            <th>Date</th>
                            <th>Transaction Type</th>
                            <th>Reference</th>
                            <th>Qty Change</th>
                            <th>Balance</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>27 Sep 2024</td>
                            <td><span class="badge badge-danger">Customer Sale</span></td>
                            <td><span class="po-number">INV-2024-0890</span></td>
                            <td style="color: var(--danger); font-weight: 600;">-2</td>
                            <td><strong>2</strong></td>
                        </tr>
                        <tr>
                            <td>14 Aug 2024</td>
                            <td><span class="badge badge-success">Purchase Order</span></td>
                            <td><a href="SupplierDetails.aspx" class="po-number">PO-2024-0036</a></td>
                            <td style="color: var(--success); font-weight: 600;">+10</td>
                            <td><strong>4</strong></td>
                        </tr>
                        <tr>
                            <td>01 Jun 2024</td>
                            <td><span class="badge badge-info">Initial Stock</span></td>
                            <td>SYSTEM-INIT</td>
                            <td style="color: var(--success); font-weight: 600;">+5</td>
                            <td><strong>5</strong></td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</asp:Content>
