<%@ Page Title="Hardware Catalog - Products" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Products.aspx.cs" Inherits="StockForge.Products" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .filter-card {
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
        .filter-group {
            display: flex;
            align-items: center;
            gap: 0.75rem;
            flex-wrap: wrap;
        }
        .search-box {
            position: relative;
            min-width: 260px;
        }
        .search-box i {
            position: absolute;
            left: 12px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--text-secondary);
        }
        .search-box input {
            width: 100%;
            padding: 0.5rem 0.75rem 0.5rem 2.25rem;
            border: 1px solid var(--border);
            border-radius: var(--radius-md);
            outline: none;
            font-size: 0.875rem;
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
    <a href="Products.aspx">Products</a>
    <i class="fa-solid fa-chevron-right separator"></i>
    <span class="active-crumb">Catalog</span>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <div class="page-header-title">
            <h1>Hardware Product Catalog</h1>
            <p>Manage hardware inventory items, categories, pricing, and stock levels.</p>
        </div>
        <div class="page-header-actions">
            <a href="AddProduct.aspx" class="btn btn-primary">
                <i class="fa-solid fa-plus"></i> Add New Product
            </a>
        </div>
    </div>

    <!-- Filter & Search Bar -->
    <div class="filter-card">
        <div class="filter-group">
            <div class="search-box">
                <i class="fa-solid fa-magnifying-glass"></i>
                <asp:TextBox ID="txtSearch" runat="server" Placeholder="Search by SKU, Name..." AutoPostBack="true" OnTextChanged="btnFilter_Click"></asp:TextBox>
            </div>
            <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-select-custom" AutoPostBack="true" OnSelectedIndexChanged="btnFilter_Click">
                <asp:ListItem Text="All Categories" Value="" />
                <asp:ListItem Text="Fasteners & Screws" Value="Fasteners" />
                <asp:ListItem Text="Power Tools" Value="Power Tools" />
                <asp:ListItem Text="Plumbing & Pipes" Value="Plumbing" />
                <asp:ListItem Text="Electrical & Wiring" Value="Electrical" />
                <asp:ListItem Text="Safety Gear" Value="Safety" />
                <asp:ListItem Text="Hand Tools" Value="Hand Tools" />
            </asp:DropDownList>
            <asp:DropDownList ID="ddlStockStatus" runat="server" CssClass="form-select-custom" AutoPostBack="true" OnSelectedIndexChanged="btnFilter_Click">
                <asp:ListItem Text="All Stock Status" Value="" />
                <asp:ListItem Text="In Stock" Value="In Stock" />
                <asp:ListItem Text="Low Stock" Value="Low Stock" />
                <asp:ListItem Text="Out of Stock" Value="Out of Stock" />
            </asp:DropDownList>
        </div>
        <div>
            <span style="color: var(--text-secondary); font-size: 0.875rem;">Showing <strong><asp:Literal ID="litCount" runat="server">6</asp:Literal></strong> hardware items</span>
        </div>
    </div>

    <!-- Products Grid -->
    <div class="panel-card">
        <div class="table-responsive">
            <asp:GridView ID="gvProducts" runat="server" AutoGenerateColumns="false" CssClass="table-custom" GridLines="None">
                <Columns>
                    <asp:TemplateField HeaderText="SKU Code">
                        <ItemTemplate>
                            <span style="font-family: monospace; font-weight: 600; color: var(--primary);"><%# Eval("SKU") %></span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Product Name">
                        <ItemTemplate>
                            <a href='ProductDetails.aspx?sku=<%# Eval("SKU") %>' class="po-number" style="font-weight: 600;"><%# Eval("Name") %></a>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:BoundField DataField="Category" HeaderText="Category" />

                    <asp:TemplateField HeaderText="Cost Price">
                        <ItemTemplate>
                            ₹<%# string.Format("{0:N2}", Eval("CostPrice")) %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Selling Price">
                        <ItemTemplate>
                            <strong style="color: var(--text-primary);">₹<%# string.Format("{0:N2}", Eval("SellingPrice")) %></strong>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Stock Quantity">
                        <ItemTemplate>
                            <strong><%# Eval("StockQty") %></strong> <%# Eval("Unit") %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <span class='<%# Eval("StatusClass") %>'><%# Eval("Status") %></span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <a href='ProductDetails.aspx?sku=<%# Eval("SKU") %>' class="btn btn-outline" style="padding: 0.25rem 0.6rem; font-size: 0.8rem;">
                                <i class="fa-solid fa-eye"></i> View
                            </a>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
