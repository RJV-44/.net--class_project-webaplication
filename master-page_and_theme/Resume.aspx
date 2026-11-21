<%@ Page Title="Resume | Rajvi Lunagariya (24SOECE11019)" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Resume.aspx.cs" Inherits="PersonalWebsite.Resume" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Resume Top Action Bar (No Print) -->
    <div style="display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 12px; margin-bottom: 20px;" class="no-print">
        <div>
            <h2 style="font-size: 1.5rem; font-weight: 800;">Academic &amp; Developer Curriculum Vitae</h2>
            <p style="color: var(--text-muted); font-size: 0.9rem;">Verified student profile, technical qualifications, and StockForge project architecture</p>
        </div>
        <div style="display: flex; gap: 10px;">
            <button type="button" class="theme-btn theme-btn-primary" onclick="window.print();">
                🖨️ Print / Save PDF
            </button>
            <asp:Button ID="btnExportSummary" runat="server" SkinID="SecondaryBtn" Text="💾 Export Text Summary" OnClick="btnExportSummary_Click" />
        </div>
    </div>

    <!-- Resume Header Banner -->
    <asp:Panel ID="pnlResumeHeader" runat="server" CssClass="theme-card resume-header">
        <div class="resume-header-left">
            <img src="<%= ResolveUrl("~/Images/logo.svg") %>" alt="StockForge Developer" class="resume-photo" style="border-radius: 16px;" />
            <div>
                <h1 class="resume-candidate-name">Rajvi Lunagariya</h1>
                <div class="resume-candidate-role">Computer Engineering Student &amp; Lead Developer · StockForge System</div>
                <div class="contact-pills">
                    <span class="contact-pill">🎓 Enrollment No: <strong>24SOECE11019</strong></span>
                    <span class="contact-pill">🏢 Dept: Computer Engineering</span>
                    <span class="contact-pill">📍 Gujarat, India</span>
                    <span class="contact-pill">🛠️ ASP.NET Web Forms &amp; C#</span>
                    <span class="contact-pill">📦 Project: StockForge Management</span>
                </div>
            </div>
        </div>
    </asp:Panel>

    <!-- 2-Column Resume Body -->
    <div class="resume-layout">
        <!-- Left Sidebar: Skills, Education, Certifications -->
        <aside>
            <!-- Technical Skills Card -->
            <asp:Panel ID="pnlSkills" runat="server" CssClass="theme-card">
                <h3 class="resume-section-title">⚡ Technical Skills</h3>
                
                <div class="skill-group">
                    <div class="skill-category-label">Backend &amp; Languages</div>
                    <div class="skill-badge-cloud">
                        <span class="skill-tag highlight">C# 10 / 11</span>
                        <span class="skill-tag highlight">ASP.NET Web Forms</span>
                        <span class="skill-tag highlight">.NET Framework 4.8</span>
                        <span class="skill-tag">ADO.NET</span>
                        <span class="skill-tag">SQL Server / T-SQL</span>
                        <span class="skill-tag">LINQ &amp; DataTables</span>
                    </div>
                </div>

                <div class="skill-group">
                    <div class="skill-category-label">Web Forms &amp; UI Architecture</div>
                    <div class="skill-badge-cloud">
                        <span class="skill-tag highlight">Master Pages (.master)</span>
                        <span class="skill-tag highlight">App_Themes &amp; Skins (.skin)</span>
                        <span class="skill-tag">Page Lifecycle &amp; PreInit</span>
                        <span class="skill-tag">HTML5 &amp; CSS3</span>
                        <span class="skill-tag">Responsive Flex &amp; Grid</span>
                        <span class="skill-tag">Bootstrap 5 Integration</span>
                    </div>
                </div>

                <div class="skill-group">
                    <div class="skill-category-label">Database &amp; Tools</div>
                    <div class="skill-badge-cloud">
                        <span class="skill-tag">Microsoft SQL Server</span>
                        <span class="skill-tag">Visual Studio 2022</span>
                        <span class="skill-tag">IIS Express</span>
                        <span class="skill-tag">Figma UI Design</span>
                        <span class="skill-tag">Git Version Control</span>
                    </div>
                </div>
            </asp:Panel>

            <!-- Education & Academic Profile -->
            <asp:Panel ID="pnlEducation" runat="server" CssClass="theme-card">
                <h3 class="resume-section-title">🎓 Academic Profile</h3>
                
                <div class="edu-item">
                    <div class="edu-degree">Bachelor of Technology / Engineering</div>
                    <div class="edu-school">Department of Computer Engineering</div>
                    <div class="edu-year">Enrollment No: <strong>24SOECE11019</strong></div>
                    <p style="font-size: 0.85rem; color: var(--text-muted); margin-top: 6px;">
                        Specializing in Software Development, Database Management Systems, Object-Oriented System Architecture, and Enterprise Web Applications with .NET.
                    </p>
                </div>

                <div class="edu-item" style="margin-top: 14px;">
                    <div class="edu-degree">Core Coursework Highlights</div>
                    <ul style="padding-left: 18px; font-size: 0.85rem; color: var(--text-muted); margin-top: 6px; line-height: 1.6;">
                        <li>Object-Oriented Programming with C#</li>
                        <li>Web Development using ASP.NET Web Forms</li>
                        <li>Database Management with SQL Server</li>
                        <li>Data Structures &amp; Algorithms</li>
                        <li>Software Engineering &amp; UI/UX Prototyping</li>
                    </ul>
                </div>
            </asp:Panel>

            <!-- Project Highlights Metrics -->
            <asp:Panel ID="pnlMetrics" runat="server" CssClass="theme-card">
                <h3 class="resume-section-title">🏆 Project Key Metrics</h3>
                <div style="display: flex; flex-direction: column; gap: 10px; font-size: 0.88rem;">
                    <div><strong>Project:</strong> StockForge Management</div>
                    <div><strong>Design Source:</strong> Figma Hardware Spec</div>
                    <div><strong>Core Modules:</strong> 8+ Integrated Modules</div>
                    <div><strong>Currency:</strong> Indian Rupee (₹ / INR)</div>
                    <div><strong>Theme Engine:</strong> 3 Dynamic Skins (Light, Dark, Ocean)</div>
                </div>
            </asp:Panel>
        </aside>

        <!-- Right Column: Projects & Practical Experience -->
        <main>
            <!-- Featured Project: StockForge -->
            <asp:Panel ID="pnlFeaturedProject" runat="server" CssClass="theme-card">
                <h3 class="resume-section-title">🚀 Featured Capstone Project: StockForge</h3>
                
                <div class="exp-item">
                    <div class="exp-role">StockForge — Hardware Supply Business Management System</div>
                    <div class="exp-company">Lead Architecture &amp; Implementation · Figma to ASP.NET Web Forms</div>
                    <div class="exp-duration">Academic Semester Project · 2026</div>
                    <p class="exp-desc">
                        Designed and engineered a complete enterprise hardware supply chain and inventory tracking portal 
                        using <strong>ASP.NET Web Forms (.NET Framework 4.8)</strong> with <strong>C#</strong>. The project faithfully 
                        implements high-fidelity Figma designs, Indian Rupee (₹) financial localization, and full responsive behavior.
                    </p>

                    <h4 style="font-size: 1rem; font-weight: 700; margin: 14px 0 8px 0;">Architectural &amp; Functional Highlights:</h4>
                    <ul class="exp-points">
                        <li>
                            <strong>Centralized Master Page Layout:</strong> Implemented <code>Site.Master</code> as the common application shell, 
                            ensuring consistent navigation, breadcrumb tracking, user session context, and responsive side/top navigation bars across all content pages.
                        </li>
                        <li>
                            <strong>Dynamic Multi-Theme Skinning Engine:</strong> Built three distinct ASP.NET themes (Light, Dark, and Ocean Blue) using 
                            <code>App_Themes</code> and <code>.skin</code> control templates, dynamically applied during the <code>Page_PreInit</code> lifecycle stage.
                        </li>
                        <li>
                            <strong>Inventory Control &amp; Valuation:</strong> Automated real-time stock counting, threshold alerts for low inventory, 
                            category classification (Power Tools, Fasteners, Safety Gear), and comprehensive valuation reports.
                        </li>
                        <li>
                            <strong>Purchase Order Workflow:</strong> Engineered end-to-end PO lifecycle management from creation and vendor assignment to 
                            goods receiving verification, stock adjustments, and supplier ledger updates.
                        </li>
                        <li>
                            <strong>Sales &amp; GST Invoicing Engine:</strong> Developed commercial invoice generators featuring line-item calculation, 
                            taxation, and print-ready receipts strictly formatted in Indian Rupee (₹ / INR).
                        </li>
                        <li>
                            <strong>Role-Based Access Control (RBAC):</strong> Configured role-based user management for Administrators, Inventory Managers, 
                            and Cashiers with granular operational permissions.
                        </li>
                    </ul>
                </div>
            </asp:Panel>

            <!-- Coursework Lab Tutorials & Practicals -->
            <asp:Panel ID="pnlTutorials" runat="server" CssClass="theme-card">
                <h3 class="resume-section-title">📚 Coursework Practicals &amp; Tutorials</h3>

                <div class="exp-item">
                    <div class="exp-role">ASP.NET &amp; C# Practical Portfolio (Tutorials 1–6)</div>
                    <div class="exp-company">Department of Computer Engineering Coursework</div>
                    <div class="exp-duration">Enrollment: 24SOECE11019</div>
                    <ul class="exp-points" style="margin-top: 10px;">
                        <li>
                            <strong>Tutorial 1 &amp; 2 — C# Basics &amp; OOP Foundations:</strong> Console applications demonstrating control flow, 
                            classes, methods, constructors, and encapsulation.
                        </li>
                        <li>
                            <strong>Tutorial 3 — Advanced OOP &amp; Polymorphism:</strong> Multi-class structures implementing inheritance, abstract classes, 
                            polymorphism, and custom collections.
                        </li>
                        <li>
                            <strong>Tutorial 4 &amp; 5 — Interfaces &amp; Data Access:</strong> Designing robust interface contracts (e.g. <code>IEmployee</code>, 
                            <code>IPersonalDetails</code>), exception handling, and database interaction.
                        </li>
                        <li>
                            <strong>Tutorial 6 &amp; Master Page Practical:</strong> Developing ASP.NET Web Forms applications incorporating Master Pages, 
                            nested templates, dynamic Themes &amp; Skins, and user state persistence.
                        </li>
                    </ul>
                </div>
            </asp:Panel>
        </main>
    </div>
</asp:Content>
