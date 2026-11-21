<%@ Page Title="Home | StockForge Management System" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="PersonalWebsite.Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Hero Banner Card -->
    <asp:Panel ID="pnlHero" runat="server" CssClass="theme-card hero-card">
        <div class="hero-content">
            <span class="theme-badge">Hardware Supply &amp; Inventory Management System</span>
            <h2 class="hero-title">StockForge — Enterprise Supply Chain Portal</h2>
            <h3 class="hero-subtitle">Designed &amp; Engineered by Rajvi Lunagariya (24SOECE11019)</h3>
            <p class="hero-desc">
                Welcome to the ASP.NET Web Forms architecture showcase for <strong>StockForge</strong>, 
                an end-to-end Hardware Supply Business Management System. Designed from high-fidelity Figma specifications, 
                this application implements standardized <strong>Master Pages</strong> (<code>Site.Master</code>), 
                runtime multi-theme switching via <strong>App_Themes &amp; Control Skins</strong> (Light, Dark, and Ocean Blue), 
                comprehensive <strong>Developer Resume &amp; System Architecture</strong>, and an interactive 
                <strong>StockForge Modules &amp; UI Gallery</strong>.
            </p>
            <div class="hero-actions">
                <asp:Button ID="btnViewResume" runat="server" Text="📄 View Developer Resume" OnClick="btnViewResume_Click" />
                <asp:Button ID="btnViewGallery" runat="server" SkinID="SecondaryBtn" Text="🖼️ Explore System Gallery" OnClick="btnViewGallery_Click" />
                <asp:Button ID="btnCycleTheme" runat="server" SkinID="OutlineBtn" Text="🌓 Switch Theme" OnClick="btnCycleTheme_Click" />
            </div>
        </div>
        <div class="hero-avatar-box">
            <img src="<%= ResolveUrl("~/Images/logo.svg") %>" alt="StockForge Logo" class="hero-avatar" style="border-radius: 20px; box-shadow: 0 10px 25px rgba(0,0,0,0.2);" />
        </div>
    </asp:Panel>

    <!-- Theme & Skin Showcase Box -->
    <asp:Panel ID="pnlSkinDemo" runat="server" SkinID="HeaderPanel">
        <div style="display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 12px; margin-bottom: 16px;">
            <div>
                <h3 style="font-size: 1.3rem; margin-bottom: 4px;">🎨 Live ASP.NET Theme &amp; Skin Engine</h3>
                <p style="font-size: 0.9rem; opacity: 0.9;">
                    The controls below are rendered dynamically via <code>App_Themes/<%= Session["SelectedTheme"] ?? "Light" %></code> 
                    using <strong>.skin</strong> rules and <strong>.css</strong> stylesheets.
                </p>
            </div>
            <span class="theme-badge">Current Skin: <%= Session["SelectedTheme"] ?? "Light" %></span>
        </div>

        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 16px; align-items: end;">
            <div>
                <asp:Label ID="lblInputCaption" runat="server" Text="Standard Textbox Skin:" />
                <asp:TextBox ID="txtDemoInput" runat="server" Text="StockForge Hardware Inventory..." />
            </div>
            <div>
                <asp:Label ID="lblPrimaryBtn" runat="server" Text="Primary Button Skin:" />
                <asp:Button ID="btnPrimaryDemo" runat="server" Text="Primary Skin" OnClick="btnPrimaryDemo_Click" />
            </div>
            <div>
                <asp:Label ID="lblSecondaryBtn" runat="server" Text="Secondary Button Skin:" />
                <asp:Button ID="btnSecondaryDemo" runat="server" SkinID="SecondaryBtn" Text="Secondary Skin" OnClick="btnSecondaryDemo_Click" />
            </div>
            <div>
                <asp:Label ID="lblSuccessBtn" runat="server" Text="Success Button Skin:" />
                <asp:Button ID="btnSuccessDemo" runat="server" SkinID="SuccessBtn" Text="Success Skin" OnClick="btnSuccessDemo_Click" />
            </div>
        </div>

        <div style="margin-top: 14px;">
            <asp:Label ID="lblFeedback" runat="server" ForeColor="#10b981" Font-Bold="true" />
        </div>
    </asp:Panel>

    <!-- Four Core Pillars Grid -->
    <div class="features-grid">
        <!-- Feature 1: Master Page -->
        <asp:Panel ID="pnlFeat1" runat="server" CssClass="theme-card feature-item">
            <div class="feature-icon">📐</div>
            <h4 class="feature-title">Master Page Architecture</h4>
            <p class="feature-desc">
                Centralized global layout in <code>Site.Master</code> provides a unified header, sticky navigation, context bar, 
                and footer, while delegating dynamic page rendering through <code>ContentPlaceHolder</code> controls.
            </p>
        </asp:Panel>

        <!-- Feature 2: Themes & Skins -->
        <asp:Panel ID="pnlFeat2" runat="server" CssClass="theme-card feature-item">
            <div class="feature-icon">🎨</div>
            <h4 class="feature-title">Themes &amp; Skinning</h4>
            <p class="feature-desc">
                Three comprehensive visual themes (Light, Dark, Ocean Blue) powered by ASP.NET's native <code>App_Themes</code> folder, 
                control <code>.skin</code> definitions, and dynamic <code>Page_PreInit</code> lifecycle switching.
            </p>
        </asp:Panel>

        <!-- Feature 3: Resume & Architecture -->
        <asp:Panel ID="pnlFeat3" runat="server" CssClass="theme-card feature-item">
            <div class="feature-icon">📄</div>
            <h4 class="feature-title">Developer &amp; Project Profile</h4>
            <p class="feature-desc">
                Complete academic curriculum vitae for <strong>Rajvi Lunagariya (24SOECE11019)</strong>, 
                featuring technical proficiencies, course milestones, and StockForge system architectural specifications with instant print/text export.
            </p>
        </asp:Panel>

        <!-- Feature 4: StockForge Gallery -->
        <asp:Panel ID="pnlFeat4" runat="server" CssClass="theme-card feature-item">
            <div class="feature-icon">🖼️</div>
            <h4 class="feature-title">StockForge Modules Gallery</h4>
            <p class="feature-desc">
                Visual gallery featuring 20+ actual Figma designs and module screenshots: Inventory Reports, Purchase Orders, 
                GST Invoicing (₹ INR), Sales Analytics, and User Role Management.
            </p>
        </asp:Panel>
    </div>

    <!-- Quick Tech Stack Highlights -->
    <asp:Panel ID="pnlTech" runat="server" CssClass="theme-card">
        <h4 style="font-size: 1.15rem; font-weight: 700; margin-bottom: 12px;">🛠️ StockForge Technology &amp; Tooling Highlights</h4>
        <div class="skill-badge-cloud">
            <span class="skill-tag highlight">ASP.NET Web Forms 4.8</span>
            <span class="skill-tag highlight">C# 10 / .NET Framework</span>
            <span class="skill-tag highlight">Master Pages (Site.Master)</span>
            <span class="skill-tag highlight">App_Themes &amp; Skins (.skin)</span>
            <span class="skill-tag highlight">Currency: Indian Rupee (₹ / INR)</span>
            <span class="skill-tag">Figma UI Architecture</span>
            <span class="skill-tag">SQL Server / ADO.NET</span>
            <span class="skill-tag">Session State Management</span>
            <span class="skill-tag">HTML5 &amp; CSS3 Responsive Grid</span>
            <span class="skill-tag">IIS Express &amp; Visual Studio 2022</span>
        </div>
    </asp:Panel>
</asp:Content>
