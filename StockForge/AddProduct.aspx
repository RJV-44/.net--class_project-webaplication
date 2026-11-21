<%@ Page Title="Add New Hardware Product" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AddProduct.aspx.cs" Inherits="StockForge.AddProduct" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1.25rem;
        }
        @media (max-width: 768px) {
            .form-grid {
                grid-template-columns: 1fr;
            }
        }
        .form-group {
            display: flex;
            flex-direction: column;
            gap: 0.4rem;
        }
        .form-group label {
            font-size: 0.875rem;
            font-weight: 600;
            color: var(--text-primary);
        }
        .form-control-custom {
            padding: 0.6rem 0.8rem;
            border: 1px solid var(--border);
            border-radius: var(--radius-md);
            font-size: 0.875rem;
            outline: none;
        }
        .form-control-custom:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(5, 150, 105, 0.1);
        }
    </style>
</asp:Content>

<asp:Content ID="BreadcrumbContent" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <a href="Products.aspx">Products</a>
    <i class="fa-solid fa-chevron-right separator"></i>
    <span class="active-crumb">Add Hardware Product</span>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <div class="page-header-title">
            <h1>Add New Hardware Item</h1>
            <p>Register a new product in the StockForge hardware catalog</p>
        </div>
        <div class="page-header-actions">
            <a href="Products.aspx" class="btn btn-outline">Cancel</a>
            <asp:Button ID="btnSave" runat="server" Text="Save Product" CssClass="btn btn-primary" OnClick="btnSave_Click" />
        </div>
    </div>

    <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-success" style="padding: 1rem; border-radius: var(--radius-md); background: #DEF7EC; color: #03543F; margin-bottom: 1.5rem;">
        <i class="fa-solid fa-circle-check"></i> <asp:Literal ID="litAlertMsg" runat="server"></asp:Literal>
    </asp:Panel>

    <div class="panel-card">
        <div class="panel-header">
            <h3 class="panel-title">Product & Pricing Information</h3>
        </div>

        <div class="form-grid">
            <div class="form-group">
                <asp:Label runat="server" AssociatedControlID="txtSKU">SKU / Product Code *</asp:Label>
                <asp:TextBox ID="txtSKU" runat="server" CssClass="form-control-custom" Placeholder="e.g. HW-SCR-009"></asp:TextBox>
            </div>

            <div class="form-group">
                <asp:Label runat="server" AssociatedControlID="txtName">Product Name *</asp:Label>
                <asp:TextBox ID="txtName" runat="server" CssClass="form-control-custom" Placeholder="e.g. Brass Door Hinge 4 Inch"></asp:TextBox>
            </div>

            <div class="form-group">
                <asp:Label runat="server" AssociatedControlID="ddlCategory">Category *</asp:Label>
                <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-control-custom">
                    <asp:ListItem Text="-- Select Category --" Value="" />
                    <asp:ListItem Text="Fasteners & Screws" Value="Fasteners" />
                    <asp:ListItem Text="Power Tools" Value="Power Tools" />
                    <asp:ListItem Text="Plumbing & Pipes" Value="Plumbing" />
                    <asp:ListItem Text="Electrical & Wiring" Value="Electrical" />
                    <asp:ListItem Text="Safety Gear" Value="Safety" />
                    <asp:ListItem Text="Hand Tools" Value="Hand Tools" />
                </asp:DropDownList>
            </div>

            <div class="form-group">
                <asp:Label runat="server" AssociatedControlID="ddlUnit">Unit of Measure *</asp:Label>
                <asp:DropDownList ID="ddlUnit" runat="server" CssClass="form-control-custom">
                    <asp:ListItem Text="Pieces / Units (pcs)" Value="pcs" />
                    <asp:ListItem Text="Sets / Boxes (sets)" Value="sets" />
                    <asp:ListItem Text="Meters / Feet (m)" Value="m" />
                    <asp:ListItem Text="Kilograms (kg)" Value="kg" />
                </asp:DropDownList>
            </div>

            <div class="form-group">
                <asp:Label runat="server" AssociatedControlID="txtCostPrice">Cost Price (₹ ex. GST) *</asp:Label>
                <asp:TextBox ID="txtCostPrice" runat="server" CssClass="form-control-custom" Placeholder="e.g. 150.00"></asp:TextBox>
            </div>

            <div class="form-group">
                <asp:Label runat="server" AssociatedControlID="txtSellingPrice">Selling Price (₹ MRP) *</asp:Label>
                <asp:TextBox ID="txtSellingPrice" runat="server" CssClass="form-control-custom" Placeholder="e.g. 240.00"></asp:TextBox>
            </div>

            <div class="form-group">
                <asp:Label runat="server" AssociatedControlID="txtInitialStock">Initial Opening Stock Qty *</asp:Label>
                <asp:TextBox ID="txtInitialStock" runat="server" CssClass="form-control-custom" Text="50"></asp:TextBox>
            </div>

            <div class="form-group">
                <asp:Label runat="server" AssociatedControlID="txtMinStock">Minimum Reorder Stock Alert *</asp:Label>
                <asp:TextBox ID="txtMinStock" runat="server" CssClass="form-control-custom" Text="15"></asp:TextBox>
            </div>

            <div class="form-group" style="grid-column: 1 / -1;">
                <asp:Label runat="server" AssociatedControlID="ddlSupplier">Primary Supplier</asp:Label>
                <asp:DropDownList ID="ddlSupplier" runat="server" CssClass="form-control-custom">
                    <asp:ListItem Text="ABC Hardware Suppliers" Value="1" />
                    <asp:ListItem Text="National Tools & Equipment Corp" Value="2" />
                    <asp:ListItem Text="Apex Steel & Fasteners India" Value="3" />
                </asp:DropDownList>
            </div>
        </div>
    </div>
</asp:Content>
