<%@ Page Title="Purchase Order Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="PurchaseOrderDetails.aspx.cs" Inherits="StockForge.PurchaseOrderDetails" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .po-header-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1.5rem;
            margin-bottom: 1.5rem;
        }
        @media (max-width: 768px) {
            .po-header-grid {
                grid-template-columns: 1fr;
            }
        }
        .po-card {
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: var(--radius-lg);
            padding: 1.5rem;
            box-shadow: var(--shadow-sm);
        }
        .po-summary-box {
            display: flex;
            justify-content: flex-end;
            margin-top: 1.5rem;
        }
        .po-summary-table {
            width: 320px;
            font-size: 0.9rem;
        }
        .po-summary-table td {
            padding: 0.5rem 0;
        }
    </style>
</asp:Content>

<asp:Content ID="BreadcrumbContent" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <a href="Purchases.aspx">Purchases</a>
    <i class="fa-solid fa-chevron-right separator"></i>
    <span class="active-crumb">PO Details</span>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <div class="page-header-title">
            <h1>Purchase Order: <asp:Literal ID="litPONumber" runat="server">PO-2024-0048</asp:Literal></h1>
            <p>Created on 15 Sep 2024 &bull; Status: <span class="badge badge-success">Received</span></p>
        </div>
        <div class="page-header-actions">
            <a href="Purchases.aspx" class="btn btn-outline"><i class="fa-solid fa-arrow-left"></i> Back to PO List</a>
            <button type="button" onclick="window.print();" class="btn btn-primary"><i class="fa-solid fa-print"></i> Print PO</button>
        </div>
    </div>

    <!-- PO Vendor & Shipping Details -->
    <div class="po-header-grid">
        <div class="po-card">
            <h3 style="font-size: 1.05rem; color: var(--text-primary); margin-bottom: 0.75rem;">Supplier Vendor</h3>
            <div style="font-weight: 700; color: var(--text-primary); font-size: 1.1rem;">ABC Hardware Suppliers</div>
            <p style="color: var(--text-secondary); font-size: 0.875rem; margin-top: 0.25rem;">
                Plot 42, Industrial Hardware Zone, Sector 6<br />
                Gurugram, Haryana - 122001<br />
                GSTIN: 06AAACA0000A1Z2 | Phone: +91 98765 43210
            </p>
        </div>

        <div class="po-card">
            <h3 style="font-size: 1.05rem; color: var(--text-primary); margin-bottom: 0.75rem;">Shipment Destination</h3>
            <div style="font-weight: 700; color: var(--text-primary); font-size: 1.1rem;">StockForge Central Warehouse</div>
            <p style="color: var(--text-secondary); font-size: 0.875rem; margin-top: 0.25rem;">
                Warehouse #3, Logistics Hardware Park<br />
                New Delhi - 110020<br />
                Received By: Rajesh Kumar (Inventory Lead)
            </p>
        </div>
    </div>

    <!-- Line Items Table -->
    <div class="panel-card">
        <div class="panel-header">
            <h3 class="panel-title">Order Line Items</h3>
        </div>

        <div class="table-responsive">
            <table class="table-custom">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Item Description</th>
                        <th>Category</th>
                        <th>Qty Ordered</th>
                        <th>Qty Received</th>
                        <th>Unit Price</th>
                        <th>Line Total</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>1</td>
                        <td><strong>Stainless Steel Screws M8 x 50mm</strong></td>
                        <td>Fasteners</td>
                        <td>500 pcs</td>
                        <td><span class="badge badge-success">500 pcs</span></td>
                        <td>₹1.20</td>
                        <td>₹600.00</td>
                    </tr>
                    <tr>
                        <td>2</td>
                        <td><strong>Heavy Duty Power Drill 750W</strong></td>
                        <td>Power Tools</td>
                        <td>10 units</td>
                        <td><span class="badge badge-success">10 units</span></td>
                        <td>₹2,800.00</td>
                        <td>₹28,000.00</td>
                    </tr>
                    <tr>
                        <td>3</td>
                        <td><strong>Brass Door Handles Model A</strong></td>
                        <td>Hand Tools</td>
                        <td>30 sets</td>
                        <td><span class="badge badge-success">30 sets</span></td>
                        <td>₹450.00</td>
                        <td>₹13,900.00</td>
                    </tr>
                </tbody>
            </table>
        </div>

        <div class="po-summary-box">
            <table class="po-summary-table">
                <tr>
                    <td style="color: var(--text-secondary);">Subtotal:</td>
                    <td style="text-align: right; font-weight: 600;">₹42,500.00</td>
                </tr>
                <tr>
                    <td style="color: var(--text-secondary);">GST Tax (18%):</td>
                    <td style="text-align: right; font-weight: 600;">₹7,650.00</td>
                </tr>
                <tr style="border-top: 2px solid var(--border);">
                    <td style="font-weight: 700; font-size: 1.1rem;">Grand Total:</td>
                    <td style="text-align: right; font-weight: 700; font-size: 1.1rem; color: var(--primary);">₹50,150.00</td>
                </tr>
            </table>
        </div>
    </div>
</asp:Content>
