<%@ Page Title="Purchase Orders" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Purchases.aspx.cs" Inherits="StockForge.Purchases" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .filter-bar {
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: var(--radius-lg);
            padding: 1rem 1.25rem;
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 1rem;
            box-shadow: var(--shadow-sm);
            flex-wrap: wrap;
        }
        .filter-controls {
            display: flex;
            align-items: center;
            gap: 0.75rem;
            flex-wrap: wrap;
        }
        .form-select-custom {
            padding: 0.5rem 2rem 0.5rem 0.75rem;
            border: 1px solid var(--border);
            border-radius: var(--radius-md);
            outline: none;
            font-size: 0.875rem;
            background: #FFF;
        }
    </style>
</asp:Content>

<asp:Content ID="BreadcrumbContent" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <a href="Purchases.aspx">Purchases</a>
    <i class="fa-solid fa-chevron-right separator"></i>
    <span class="active-crumb">Purchase Orders</span>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <div class="page-header-title">
            <h1>Purchase Orders Management</h1>
            <p>Track supplier restock orders, procurement costs, and receiving shipments</p>
        </div>
        <div class="page-header-actions">
            <a href="SupplierDetails.aspx" class="btn btn-outline">
                <i class="fa-solid fa-building"></i> View Suppliers
            </a>
            <a href="SupplierDetails.aspx" class="btn btn-primary">
                <i class="fa-solid fa-plus"></i> Create Purchase Order
            </a>
        </div>
    </div>

    <!-- 4 Stats Cards -->
    <div class="stats-row">
        <div class="stat-card">
            <div class="stat-header">
                <span class="stat-title">Total Procurement Spent</span>
                <div class="stat-icon-wrapper icon-emerald">
                    <i class="fa-solid fa-indian-rupee-sign"></i>
                </div>
            </div>
            <div class="stat-value">₹12,45,000</div>
            <div class="stat-footer text-success"><i class="fa-solid fa-check"></i> All orders YTD</div>
        </div>

        <div class="stat-card">
            <div class="stat-header">
                <span class="stat-title">Pending Shipments</span>
                <div class="stat-icon-wrapper icon-amber">
                    <i class="fa-solid fa-truck-fast"></i>
                </div>
            </div>
            <div class="stat-value text-warning">5 Orders</div>
            <div class="stat-footer text-warning">Expected within 3 days</div>
        </div>

        <div class="stat-card">
            <div class="stat-header">
                <span class="stat-title">Completed Orders</span>
                <div class="stat-icon-wrapper icon-blue">
                    <i class="fa-solid fa-box-archive"></i>
                </div>
            </div>
            <div class="stat-value">42 Received</div>
            <div class="stat-footer text-muted">100% inspected & logged</div>
        </div>

        <div class="stat-card">
            <div class="stat-header">
                <span class="stat-title">Active Suppliers</span>
                <div class="stat-icon-wrapper icon-purple">
                    <i class="fa-solid fa-handshake"></i>
                </div>
            </div>
            <div class="stat-value">12 Vendors</div>
            <div class="stat-footer text-muted">Primary hardware distributors</div>
        </div>
    </div>

    <!-- Filter Bar -->
    <div class="filter-bar">
        <div class="filter-controls">
            <asp:DropDownList ID="ddlStatusFilter" runat="server" CssClass="form-select-custom" AutoPostBack="true" OnSelectedIndexChanged="btnFilter_Click">
                <asp:ListItem Text="All Order Statuses" Value="" />
                <asp:ListItem Text="Received" Value="Received" />
                <asp:ListItem Text="Pending" Value="Pending" />
                <asp:ListItem Text="Draft" Value="Draft" />
            </asp:DropDownList>
        </div>
        <div>
            <span style="color: var(--text-secondary); font-size: 0.875rem;">Showing <strong>5</strong> active purchase orders</span>
        </div>
    </div>

    <!-- Purchase Orders Grid -->
    <div class="panel-card">
        <div class="table-responsive">
            <asp:GridView ID="gvPurchases" runat="server" AutoGenerateColumns="false" CssClass="table-custom" GridLines="None">
                <Columns>
                    <asp:TemplateField HeaderText="PO Number">
                        <ItemTemplate>
                            <a href='PurchaseOrderDetails.aspx?po=<%# Eval("PONumber") %>' class="po-number" style="font-weight: 600;"><%# Eval("PONumber") %></a>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:BoundField DataField="Supplier" HeaderText="Supplier Vendor" />

                    <asp:BoundField DataField="OrderDate" HeaderText="Order Date" />

                    <asp:BoundField DataField="ItemsCount" HeaderText="Total Items" />

                    <asp:TemplateField HeaderText="Total Amount">
                        <ItemTemplate>
                            <strong style="color: var(--text-primary);">₹<%# string.Format("{0:N2}", Eval("TotalAmount")) %></strong>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <span class='<%# Eval("StatusClass") %>'><%# Eval("Status") %></span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <a href='PurchaseOrderDetails.aspx?po=<%# Eval("PONumber") %>' class="btn btn-outline" style="padding: 0.25rem 0.6rem; font-size: 0.8rem;">
                                <i class="fa-solid fa-file-lines"></i> View Order
                            </a>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
