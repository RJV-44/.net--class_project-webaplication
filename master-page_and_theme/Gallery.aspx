<%@ Page Title="Modules & UI Gallery | StockForge" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Gallery.aspx.cs" Inherits="PersonalWebsite.Gallery" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Gallery Header & Toolbar -->
    <div class="gallery-toolbar no-print">
        <div>
            <h2 style="font-size: 1.8rem; font-weight: 800;">StockForge Modules &amp; UI Gallery</h2>
            <p style="color: var(--text-muted); font-size: 0.95rem;">
                Visual architecture gallery featuring 20+ actual Figma designs, functional screens, and reporting views of StockForge.
            </p>
        </div>

        <!-- Category Filter Buttons -->
        <div class="category-filter-bar">
            <button type="button" class="filter-btn active" onclick="filterGallery('all', this)">All Modules</button>
            <button type="button" class="filter-btn" onclick="filterGallery('Inventory', this)">📦 Inventory</button>
            <button type="button" class="filter-btn" onclick="filterGallery('Purchases', this)">🛒 Purchases</button>
            <button type="button" class="filter-btn" onclick="filterGallery('Sales', this)">🧾 Sales &amp; Invoicing</button>
            <button type="button" class="filter-btn" onclick="filterGallery('Reports', this)">📊 Reports</button>
            <button type="button" class="filter-btn" onclick="filterGallery('Admin', this)">⚙️ Admin &amp; RBAC</button>
        </div>
    </div>

    <!-- Real-time Photo Upload Panel -->
    <asp:Panel ID="pnlUpload" runat="server" CssClass="theme-card upload-panel no-print">
        <div style="display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 8px;">
            <h3 style="font-size: 1.15rem; font-weight: 700;">
                📤 Upload a New Screen / Diagram to the Gallery
            </h3>
            <span style="font-size: 0.8rem; color: var(--text-muted);">Supported: .jpg, .png, .jpeg, .svg, .webp (Max 10MB)</span>
        </div>

        <div class="upload-form-grid">
            <div>
                <asp:Label ID="lblFile" runat="server" Text="Select Image File: *" />
                <asp:FileUpload ID="fuPhoto" runat="server" CssClass="theme-input" />
            </div>
            <div>
                <asp:Label ID="lblTitle" runat="server" Text="Module / Screen Title: *" />
                <asp:TextBox ID="txtTitle" runat="server" placeholder="e.g. Real-Time Barcode Scanner" />
            </div>
            <div>
                <asp:Label ID="lblCat" runat="server" Text="Category: *" />
                <asp:DropDownList ID="ddlUploadCategory" runat="server">
                    <asp:ListItem Text="📦 Inventory" Value="Inventory" />
                    <asp:ListItem Text="🛒 Purchases" Value="Purchases" />
                    <asp:ListItem Text="🧾 Sales & Invoicing" Value="Sales" />
                    <asp:ListItem Text="📊 Reports" Value="Reports" />
                    <asp:ListItem Text="⚙️ Admin & RBAC" Value="Admin" />
                </asp:DropDownList>
            </div>
            <div>
                <asp:Label ID="lblCaption" runat="server" Text="Description / Architecture Note:" />
                <asp:TextBox ID="txtUploadCaption" runat="server" placeholder="Brief note about this workflow or design" />
            </div>
        </div>

        <div style="margin-top: 16px; display: flex; align-items: center; gap: 14px; flex-wrap: wrap;">
            <asp:Button ID="btnUploadPhoto" runat="server" Text="⬆️ Upload Screenshot" OnClick="btnUploadPhoto_Click" />
            <asp:Button ID="btnResetGallery" runat="server" SkinID="OutlineBtn" Text="🔄 Reset Default Modules" OnClick="btnResetGallery_Click" />
            <asp:Label ID="lblUploadStatus" runat="server" Font-Bold="true" />
        </div>
    </asp:Panel>

    <!-- Gallery Grid (Populated via ASP.NET Repeater) -->
    <div class="gallery-grid" id="galleryContainer">
        <asp:Repeater ID="rptGallery" runat="server">
            <ItemTemplate>
                <div class="gallery-card" data-category="<%# Eval("Category") %>">
                    <div class="gallery-img-container" onclick="openLightbox('<%# ResolveUrl((string)Eval("ImageUrl")) %>', '<%# Eval("Title") %>', '<%# Eval("Caption") %>', '<%# Eval("Category") %>', '<%# Eval("DateTaken") %>')">
                        <img src="<%# ResolveUrl((string)Eval("ImageUrl")) %>" alt="<%# Eval("Title") %>" class="gallery-img-tag" loading="lazy" />
                        <span class="gallery-category-badge"><%# Eval("Category") %></span>
                        <div class="gallery-zoom-overlay">
                            <span class="zoom-icon">🔍 View Fullscreen</span>
                        </div>
                    </div>
                    <div class="gallery-card-body">
                        <h4 class="gallery-photo-title"><%# Eval("Title") %></h4>
                        <p class="gallery-photo-caption"><%# Eval("Caption") %></p>
                        <div class="gallery-photo-footer">
                            <span>🏷️ <%# Eval("DateTaken") %></span>
                            <span style="color: var(--primary); font-weight: 600; cursor: pointer;" 
                                  onclick="openLightbox('<%# ResolveUrl((string)Eval("ImageUrl")) %>', '<%# Eval("Title") %>', '<%# Eval("Caption") %>', '<%# Eval("Category") %>', '<%# Eval("DateTaken") %>')">
                                Click to View &rarr;
                            </span>
                        </div>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>

    <!-- Lightbox Modal Viewer -->
    <div id="lightboxModal" class="lightbox-modal" onclick="onLightboxBgClick(event)">
        <div class="lightbox-content-box" onclick="event.stopPropagation()">
            <button type="button" class="lightbox-close-btn" onclick="closeLightbox()" title="Close">&times;</button>
            <div class="lightbox-img-wrapper">
                <img id="lightboxImg" src="" alt="Enlarged Screenshot" />
            </div>
            <div class="lightbox-info">
                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 8px;">
                    <h3 id="lightboxTitle" style="font-size: 1.3rem; font-weight: 700;"></h3>
                    <span id="lightboxCategory" class="theme-badge"></span>
                </div>
                <p id="lightboxCaption" style="font-size: 0.95rem; color: var(--text-secondary); line-height: 1.6; margin-bottom: 10px;"></p>
                <div style="font-size: 0.82rem; color: var(--text-muted);" id="lightboxDate"></div>
            </div>
            <button type="button" class="lightbox-nav-btn lightbox-prev" onclick="prevLightboxPhoto()" title="Previous">&#10094;</button>
            <button type="button" class="lightbox-nav-btn lightbox-next" onclick="nextLightboxPhoto()" title="Next">&#10095;</button>
        </div>
    </div>

    <!-- Lightbox & Filter Client Script -->
    <script type="text/javascript">
        var galleryItems = [];
        var currentIndex = 0;

        function initGalleryIndex() {
            galleryItems = [];
            var cards = document.querySelectorAll('.gallery-card');
            cards.forEach(function(card, idx) {
                var img = card.querySelector('.gallery-img-tag');
                var title = card.querySelector('.gallery-photo-title');
                var caption = card.querySelector('.gallery-photo-caption');
                var badge = card.querySelector('.gallery-category-badge');
                var footer = card.querySelector('.gallery-photo-footer span');
                if (img) {
                    galleryItems.push({
                        src: img.src,
                        title: title ? title.innerText : '',
                        caption: caption ? caption.innerText : '',
                        category: badge ? badge.innerText : '',
                        date: footer ? footer.innerText : '',
                        element: card
                    });
                }
            });
        }

        function filterGallery(category, btn) {
            // Update active button state
            var buttons = document.querySelectorAll('.filter-btn');
            buttons.forEach(function(b) { b.classList.remove('active'); });
            if (btn) btn.classList.add('active');

            // Show / hide cards based on category
            var cards = document.querySelectorAll('.gallery-card');
            cards.forEach(function(card) {
                var cardCat = card.getAttribute('data-category');
                if (category === 'all' || cardCat === category) {
                    card.style.display = 'flex';
                } else {
                    card.style.display = 'none';
                }
            });
        }

        function openLightbox(src, title, caption, category, date) {
            initGalleryIndex();
            // Find index of clicked item
            for (var i = 0; i < galleryItems.length; i++) {
                if (galleryItems[i].src === src || galleryItems[i].src.endsWith(src)) {
                    currentIndex = i;
                    break;
                }
            }
            showLightboxAt(currentIndex);
            document.getElementById('lightboxModal').classList.add('active');
            document.body.style.overflow = 'hidden';
        }

        function showLightboxAt(index) {
            if (galleryItems.length === 0) return;
            if (index < 0) index = galleryItems.length - 1;
            if (index >= galleryItems.length) index = 0;
            currentIndex = index;

            var item = galleryItems[currentIndex];
            document.getElementById('lightboxImg').src = item.src;
            document.getElementById('lightboxTitle').innerText = item.title;
            document.getElementById('lightboxCaption').innerText = item.caption;
            document.getElementById('lightboxCategory').innerText = item.category;
            document.getElementById('lightboxDate').innerText = item.date;
        }

        function closeLightbox() {
            document.getElementById('lightboxModal').classList.remove('active');
            document.body.style.overflow = 'auto';
        }

        function onLightboxBgClick(e) {
            if (e.target.id === 'lightboxModal') {
                closeLightbox();
            }
        }

        function prevLightboxPhoto() {
            showLightboxAt(currentIndex - 1);
        }

        function nextLightboxPhoto() {
            showLightboxAt(currentIndex + 1);
        }

        // Keyboard navigation (Esc to close, Left/Right arrows to navigate)
        document.addEventListener('keydown', function(e) {
            var modal = document.getElementById('lightboxModal');
            if (modal && modal.classList.contains('active')) {
                if (e.key === 'Escape') closeLightbox();
                if (e.key === 'ArrowLeft') prevLightboxPhoto();
                if (e.key === 'ArrowRight') nextLightboxPhoto();
            }
        });

        window.addEventListener('DOMContentLoaded', initGalleryIndex);
    </script>
</asp:Content>
