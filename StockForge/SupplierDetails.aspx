<%@ Page Title="Supplier Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="SupplierDetails.aspx.cs" Inherits="StockForge.SupplierDetails" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <!-- Page specific head items if needed -->
</asp:Content>

<asp:Content ID="BreadcrumbContent" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <a href="Suppliers.aspx">Suppliers</a>
    <i class="fa-solid fa-chevron-right separator"></i>
    <span class="active-crumb">Supplier Details</span>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <!-- Page Header Title & Primary Actions -->
    <div class="page-header">
        <div class="page-header-title">
            <h1 id="lblSupplierTitle" runat="server">ABC Hardware Suppliers</h1>
            <p id="lblSupplierSubtitle" runat="server">Supplier information and purchasing activity</p>
        </div>

        <div class="page-header-actions">
            <asp:Button ID="btnDeactivate" runat="server" CssClass="btn btn-secondary" Text="Deactivate" OnClick="btnDeactivate_Click" />
            <asp:LinkButton ID="btnEdit" runat="server" CssClass="btn btn-primary" OnClick="btnEdit_Click">
                <i class="fa-solid fa-pen"></i> Edit Supplier
            </asp:LinkButton>
        </div>
    </div>

    <!-- Top 4-Column Stat Cards Row -->
    <div class="stats-grid">
        <!-- Card 1: Supplier Overview Badge & Contact -->
        <div class="stat-card">
            <div class="stat-card-info">
                <div class="supplier-name-badge">
                    <span class="badge badge-success">Active</span>
                    <h3 id="lblSupplierName" runat="server">ABC Hardware Suppliers</h3>
                </div>
                <div class="contact-detail" style="margin-top: 4px;">
                    <i class="fa-regular fa-user"></i>
                    <span id="lblContact" runat="server">Rajesh Patel</span>
                </div>
                <div class="contact-detail">
                    <i class="fa-solid fa-phone"></i>
                    <span id="lblPhone" runat="server">+91 98765 43210</span>
                </div>
                <div class="contact-detail">
                    <i class="fa-regular fa-envelope"></i>
                    <span id="lblEmail" runat="server">contact@abchardware.com</span>
                </div>
            </div>
        </div>

        <!-- Card 2: Products Supplied -->
        <div class="stat-card">
            <div class="stat-label">Products Supplied</div>
            <div class="stat-value" id="lblProductsSupplied" runat="server">24</div>
        </div>

        <!-- Card 3: Purchase Orders -->
        <div class="stat-card">
            <div class="stat-label">Purchase Orders</div>
            <div class="stat-value" id="lblPurchaseOrders" runat="server">18</div>
        </div>

        <!-- Card 4: Total Purchase Value -->
        <div class="stat-card">
            <div class="stat-label">Total Purchase Value</div>
            <div class="stat-value highlight-green" id="lblTotalPurchaseValue" runat="server">₹8,45,750.00</div>
        </div>
    </div>

    <!-- Two-Column Main Content Layout -->
    <div class="content-grid">
        
        <!-- Left Panel: Business Info & Registered Address -->
        <div class="panel-card">
            <h3 class="panel-title" style="margin-bottom: 16px;">Business Information</h3>
            
            <div class="info-group">
                <div class="info-item">
                    <span class="info-label">Type</span>
                    <span class="info-val" id="lblBusinessType" runat="server">Distributor</span>
                </div>
                <div class="info-item">
                    <span class="info-label">GSTIN</span>
                    <span class="info-val" id="lblGSTIN" runat="server">24ABCDE1234F1Z5</span>
                </div>
                <div class="info-item">
                    <span class="info-label">Payment Terms</span>
                    <span class="info-val" id="lblPaymentTerms" runat="server">30 Days</span>
                </div>
            </div>

            <hr class="divider" />

            <h3 class="panel-title" style="margin-bottom: 14px;">Registered Address</h3>
            <div class="address-box">
                <i class="fa-solid fa-location-dot"></i>
                <div id="lblAddress" runat="server">
                    104 Industrial Estate,<br />
                    Ring Road, Surat,<br />
                    Gujarat - 395002
                </div>
            </div>
        </div>

        <!-- Right Panel: Recent Purchase Orders GridView -->
        <div class="panel-card">
            <div class="panel-header">
                <h3 class="panel-title">Recent Purchase Orders</h3>
                <asp:LinkButton ID="lnkViewAll" runat="server" CssClass="panel-link" OnClick="lnkViewAll_Click">View all</asp:LinkButton>
            </div>

            <div class="table-responsive">
                <asp:GridView ID="gvPurchases" runat="server" AutoGenerateColumns="false" CssClass="table-custom" GridLines="None">
                    <Columns>
                        <asp:TemplateField HeaderText="PO Number">
                            <ItemTemplate>
                                <a href="#" class="po-number"><%# Eval("OrderNo") %></a>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField DataField="Date" HeaderText="Date" DataFormatString="{0:dd MMM yyyy}" />
                        <asp:BoundField DataField="Items" HeaderText="Items" />
                        
                        <asp:TemplateField HeaderText="Total (INR)">
                            <ItemTemplate>
                                <span class="amount"><%# string.Format("₹{0:N2}", Eval("Total")) %></span>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <%# GetStatusBadge(Eval("Status").ToString()) %>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <EmptyDataTemplate>
                        <div style="padding: 24px; text-align: center; color: #64748b;">
                            No recent purchase orders found for this supplier.
                        </div>
                    </EmptyDataTemplate>
                </asp:GridView>
            </div>
        </div>

    </div>

</asp:Content>