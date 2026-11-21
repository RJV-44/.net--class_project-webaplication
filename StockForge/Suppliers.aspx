<%@ Page Title="Suppliers List" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Suppliers.aspx.cs" Inherits="StockForge.Suppliers" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="BreadcrumbContent" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <a href="Suppliers.aspx">Suppliers</a>
    <i class="fa-solid fa-chevron-right separator"></i>
    <span class="active-crumb">All Suppliers</span>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <div class="page-header-title">
            <h1>Suppliers Management</h1>
            <p>Manage your inventory suppliers, contacts, and purchase orders</p>
        </div>

        <div class="page-header-actions">
            <a href="SupplierDetails.aspx" class="btn btn-primary">
                <i class="fa-solid fa-plus"></i> Add New Supplier
            </a>
        </div>
    </div>

    <div class="panel-card">
        <div class="table-responsive">
            <asp:GridView ID="gvSuppliers" runat="server" AutoGenerateColumns="false" CssClass="table-custom" GridLines="None">
                <Columns>
                    <asp:TemplateField HeaderText="Supplier Name">
                        <ItemTemplate>
                            <a href="SupplierDetails.aspx" class="po-number" style="font-weight: 600;"><%# Eval("Name") %></a>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="Category" HeaderText="Category" />
                    <asp:BoundField DataField="Contact" HeaderText="Contact Person" />
                    <asp:BoundField DataField="Phone" HeaderText="Phone" />
                    <asp:BoundField DataField="ProductsCount" HeaderText="Products Supplied" />
                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <span class="badge badge-success">Active</span>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
