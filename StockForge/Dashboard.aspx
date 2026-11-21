<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="StockForge.Dashboard" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .quick-actions-card {
            background: var(--surface);
            border-radius: var(--radius-lg);
            border: 1px solid var(--border);
            padding: 1.25rem 1.5rem;
            margin-bottom: 1.5rem;
            box-shadow: var(--shadow-sm);
        }
        .quick-actions-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1rem;
            margin-top: 0.75rem;
        }
        .action-tile {
            display: flex;
            align-items: center;
            gap: 1rem;
            padding: 1rem;
            border-radius: var(--radius-md);
            background: #F8FAFC;
            border: 1px solid var(--border);
            text-decoration: none;
            color: var(--text-primary);
            font-weight: 500;
            transition: all 0.2s ease;
        }
        .action-tile:hover {
            background: #F1F5F9;
            transform: translateY(-2px);
            box-shadow: var(--shadow-sm);
            color: var(--primary);
        }
        .action-icon {
            width: 42px;
            height: 42px;
            border-radius: 10px;
            background: var(--primary-light);
            color: var(--primary-dark);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.2rem;
        }
        .dashboard-grid-2 {
            display: grid;
            grid-template-columns: 3fr 2fr;
            gap: 1.5rem;
            margin-bottom: 1.5rem;
        }
        @media (max-width: 1024px) {
            .dashboard-grid-2 {
                grid-template-columns: 1fr;
            }
        }
        .stock-progress-bar {
            height: 6px;
            border-radius: 3px;
            background: #E2E8F0;
            overflow: hidden;
            margin-top: 4px;
        }
        .stock-progress-fill {
            height: 100%;
            background: var(--danger);
            border-radius: 3px;
        }
    </style>
</asp:Content>

<asp:Content ID="BreadcrumbContent" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <span class="active-crumb">Dashboard Overview</span>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Header -->
    <div class="page-header">
        <div class="page-header-title">
            <h1>Executive Dashboard</h1>
            <p>Welcome back! Here is your hardware stock & sales overview for today.</p>
        </div>
        <div class="page-header-actions">
            <a href="AddProduct.aspx" class="btn btn-primary">
                <i class="fa-solid fa-plus"></i> New Product
            </a>
            <a href="Purchases.aspx" class="btn btn-outline">
                <i class="fa-solid fa-file-invoice"></i> Create PO
            </a>
        </div>
    </div>

    <!-- 4 KPI Cards -->
    <div class="stats-row">
        <div class="stat-card">
            <div class="stat-header">
                <span class="stat-title">Monthly Revenue</span>
                <div class="stat-icon-wrapper icon-emerald">
                    <i class="fa-solid fa-indian-rupee-sign"></i>
                </div>
            </div>
            <div class="stat-value">₹4,85,250</div>
            <div class="stat-footer text-success">
                <i class="fa-solid fa-arrow-trend-up"></i> +12.5% vs last month
            </div>
        </div>

        <div class="stat-card">
            <div class="stat-header">
                <span class="stat-title">Total Inventory Valuation</span>
                <div class="stat-icon-wrapper icon-blue">
                    <i class="fa-solid fa-boxes-stacked"></i>
                </div>
            </div>
            <div class="stat-value">₹28,40,000</div>
            <div class="stat-footer text-muted">
                1,420 items across 8 categories
            </div>
        </div>

        <div class="stat-card">
            <div class="stat-header">
                <span class="stat-title">Low Stock Alerts</span>
                <div class="stat-icon-wrapper icon-amber">
                    <i class="fa-solid fa-triangle-exclamation"></i>
                </div>
            </div>
            <div class="stat-value text-danger">8 Items</div>
            <div class="stat-footer text-danger">
                Action required: Reorder needed
            </div>
        </div>

        <div class="stat-card">
            <div class="stat-header">
                <span class="stat-title">Active Purchase Orders</span>
                <div class="stat-icon-wrapper icon-purple">
                    <i class="fa-solid fa-truck-ramp-box"></i>
                </div>
            </div>
            <div class="stat-value">14 Orders</div>
            <div class="stat-footer text-muted">
                5 pending delivery this week
            </div>
        </div>
    </div>

    <!-- Quick Actions Panel -->
    <div class="quick-actions-card">
        <div style="font-weight: 600; font-size: 1rem; color: var(--text-primary);">Quick Actions</div>
        <div class="quick-actions-grid">
            <a href="AddProduct.aspx" class="action-tile">
                <div class="action-icon"><i class="fa-solid fa-plus"></i></div>
                <div>
                    <div>Add Product</div>
                    <span style="font-size: 0.75rem; color: var(--text-secondary);">Product Catalog</span>
                </div>
            </a>
            <a href="Purchases.aspx" class="action-tile">
                <div class="action-icon"><i class="fa-solid fa-file-signature"></i></div>
                <div>
                    <div>Raise Purchase Order</div>
                    <span style="font-size: 0.75rem; color: var(--text-secondary);">Supplier Reorder</span>
                </div>
            </a>
            <a href="Products.aspx" class="action-tile">
                <div class="action-icon"><i class="fa-solid fa-plus-square"></i></div>
                <div>
                    <div>Add Hardware Item</div>
                    <span style="font-size: 0.75rem; color: var(--text-secondary);">Catalog Management</span>
                </div>
            </a>
            <a href="Products.aspx" class="action-tile">
                <div class="action-icon"><i class="fa-solid fa-boxes-stacked"></i></div>
                <div>
                    <div>Review Product Stock</div>
                    <span style="font-size: 0.75rem; color: var(--text-secondary);">Catalog & stock levels</span>
                </div>
            </a>
        </div>
    </div>

    <!-- Main Section Grid: Recent Sales & Low Stock Alerts -->
    <div class="dashboard-grid-2">
        <!-- Recent Sales Card -->
        <div class="panel-card">
            <div class="panel-header">
                <div>
                    <h3 class="panel-title">Recent Sales Transactions</h3>
                    <p class="panel-subtitle">Latest completed invoice payments</p>
                </div>
            </div>

            <div class="table-responsive">
                <asp:GridView ID="gvRecentSales" runat="server" AutoGenerateColumns="false" CssClass="table-custom" GridLines="None">
                    <Columns>
                        <asp:TemplateField HeaderText="Invoice No">
                            <ItemTemplate>
                                <span class="po-number"><%# Eval("InvoiceNo") %></span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="Customer" HeaderText="Customer" />
                        <asp:BoundField DataField="Date" HeaderText="Date" />
                        <asp:TemplateField HeaderText="Amount">
                            <ItemTemplate>
                                <strong>₹<%# string.Format("{0:N2}", Eval("Amount")) %></strong>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <span class='<%# Eval("StatusClass") %>'><%# Eval("Status") %></span>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>

        <!-- Low Stock Items Card -->
        <div class="panel-card">
            <div class="panel-header">
                <div>
                    <h3 class="panel-title">Low Stock Warnings</h3>
                    <p class="panel-subtitle">Items near minimum threshold</p>
                </div>
                <a href="Products.aspx" class="btn btn-outline" style="padding: 0.4rem 0.8rem; font-size: 0.825rem;">View Product Stock</a>
            </div>

            <div class="table-responsive">
                <asp:GridView ID="gvLowStock" runat="server" AutoGenerateColumns="false" CssClass="table-custom" GridLines="None">
                    <Columns>
                        <asp:BoundField DataField="ProductName" HeaderText="Product" />
                        <asp:TemplateField HeaderText="Stock / Min">
                            <ItemTemplate>
                                <span style="color: var(--danger); font-weight: 600;"><%# Eval("CurrentStock") %></span> / <%# Eval("MinStock") %> Units
                                <div class="stock-progress-bar">
                                    <div class="stock-progress-fill" style='width: <%# Eval("PercentStock") %>%;'></div>
                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Action">
                            <ItemTemplate>
                                <a href="Purchases.aspx" class="btn btn-outline" style="padding: 0.25rem 0.5rem; font-size: 0.75rem; color: var(--danger); border-color: var(--danger);">Reorder</a>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>
</asp:Content>
