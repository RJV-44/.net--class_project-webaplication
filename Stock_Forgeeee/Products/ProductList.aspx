<%@ Page Title="Products" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ProductList.aspx.cs" Inherits="Stock_Forgeeee.Products.ProductList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div style="max-width: 1360px; margin: 0 auto;">
        
        <!-- Breadcrumb (Matching Figma / Customer Page) -->
        <div style="display: flex; align-items: center; gap: 6px; font-size: 12px; color: #6B7280; margin-bottom: 10px;">
            <a href="<%= ResolveUrl("~/Dashboard.aspx") %>" style="color: #6B7280; text-decoration: none;" onmouseover="this.style.color='#111827'" onmouseout="this.style.color='#6B7280'">Dashboard</a>
            <i class="bi bi-chevron-right" style="font-size: 10px; color: #9CA3AF;"></i>
            <span style="color: #111827; font-weight: 500;">Products</span>
        </div>

        <!-- Page Header with Working Action Buttons (Matching Figma / Customer Page) -->
        <div style="display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 22px;">
            <div>
                <h1 style="font-size: 26px; font-weight: 700; color: #111827; margin: 0 0 4px 0; letter-spacing: -0.02em;">Products</h1>
                <div style="font-size: 13.5px; color: #6B7280;">Manage hardware inventory, track stock levels, and organize products.</div>
            </div>
            <div style="display: flex; align-items: center; gap: 10px;">
                <a href="<%= ResolveUrl("~/Inventory/StockAdjustment.aspx") %>" style="display: inline-flex; align-items: center; gap: 7px; padding: 8px 16px; background: #FFFFFF; border: 1px solid #D1D5DB; color: #374151; font-size: 13px; font-weight: 600; border-radius: 6px; text-decoration: none; transition: background 0.15s ease;" onmouseover="this.style.background='#F9FAFB'" onmouseout="this.style.background='#FFFFFF'">
                    <i class="bi bi-sliders" style="font-size: 13px;"></i>
                    <span>Adjust Stock</span>
                </a>
                <a href="<%= ResolveUrl("~/Products/AddProduct.aspx") %>" style="display: inline-flex; align-items: center; gap: 7px; padding: 8px 18px; background: #006C44; color: #FFFFFF; font-size: 13px; font-weight: 600; border-radius: 6px; text-decoration: none; border: none; box-shadow: 0 1px 2px rgba(0,0,0,0.05); transition: background 0.15s ease;" onmouseover="this.style.background='#0B5C3B'" onmouseout="this.style.background='#006C44'">
                    <i class="bi bi-plus-lg" style="font-size: 13px; font-weight: 700;"></i>
                    <span>Add Product</span>
                </a>
            </div>
        </div>

        <!-- 4 Stat Cards Row (Matching Figma Screenshot 1) -->
        <div style="display: grid; grid-template-columns: repeat(4, 1fr); gap: 16px; margin-bottom: 20px;">
            <!-- Card 1: TOTAL PRODUCTS -->
            <div style="background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 8px; padding: 18px 20px; display: flex; justify-content: space-between; align-items: flex-start;">
                <div>
                    <div style="font-size: 11px; font-weight: 700; color: #6B7280; text-transform: uppercase; letter-spacing: 0.5px;">TOTAL PRODUCTS</div>
                    <div id="statTotalProducts" style="font-size: 28px; font-weight: 700; color: #111827; margin-top: 6px; line-height: 1.1;">248</div>
                </div>
                <div style="color: #9CA3AF; font-size: 20px; margin-top: 2px;">
                    <i class="bi bi-box"></i>
                </div>
            </div>

            <!-- Card 2: TOTAL UNITS -->
            <div style="background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 8px; padding: 18px 20px; display: flex; justify-content: space-between; align-items: flex-start;">
                <div>
                    <div style="font-size: 11px; font-weight: 700; color: #6B7280; text-transform: uppercase; letter-spacing: 0.5px;">TOTAL UNITS</div>
                    <div id="statTotalUnits" style="font-size: 28px; font-weight: 700; color: #111827; margin-top: 6px; line-height: 1.1; font-variant-numeric: tabular-nums;">8,420</div>
                </div>
                <div style="color: #9CA3AF; font-size: 20px; margin-top: 2px;">
                    <i class="bi bi-layers"></i>
                </div>
            </div>

            <!-- Card 3: LOW STOCK -->
            <div style="background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 8px; padding: 18px 20px; display: flex; justify-content: space-between; align-items: flex-start;">
                <div>
                    <div style="font-size: 11px; font-weight: 700; color: #6B7280; text-transform: uppercase; letter-spacing: 0.5px;">LOW STOCK</div>
                    <div id="statLowStock" style="font-size: 28px; font-weight: 700; color: #DC2626; margin-top: 6px; line-height: 1.1;">18</div>
                </div>
                <div style="color: #DC2626; font-size: 20px; margin-top: 2px;">
                    <i class="bi bi-exclamation-triangle"></i>
                </div>
            </div>

            <!-- Card 4: OUT OF STOCK -->
            <div style="background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 8px; padding: 18px 20px; display: flex; justify-content: space-between; align-items: flex-start;">
                <div>
                    <div style="font-size: 11px; font-weight: 700; color: #6B7280; text-transform: uppercase; letter-spacing: 0.5px;">OUT OF STOCK</div>
                    <div id="statOutOfStock" style="font-size: 28px; font-weight: 700; color: #111827; margin-top: 6px; line-height: 1.1;">6</div>
                </div>
                <div style="color: #9CA3AF; font-size: 20px; margin-top: 2px;">
                    <i class="bi bi-cart3"></i>
                </div>
            </div>
        </div>

        <!-- Filter Row & Needs Attention Alert (Matching Figma Screenshot 1) -->
        <div style="background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 8px 8px 0 0; padding: 12px 16px; display: flex; align-items: center; justify-content: space-between; gap: 12px; flex-wrap: wrap; border-bottom: 1px solid #E5E7EB;">
            <!-- Left Filter Elements -->
            <div style="display: flex; align-items: center; gap: 10px; flex: 1; flex-wrap: wrap;">
                <!-- Search Box -->
                <div style="position: relative; width: 220px;">
                    <i class="bi bi-search" style="position: absolute; left: 10px; top: 50%; transform: translateY(-50%); color: #9CA3AF; font-size: 12.5px;"></i>
                    <input type="text" id="prodSearchInput" onkeyup="filterProductsTable()" placeholder="Search product or SKU..." style="width: 100%; height: 34px; padding: 4px 10px 4px 30px; border: 1px solid #D1D5DB; border-radius: 6px; font-size: 12.5px; color: #111827; background: #FFFFFF; outline: none; box-sizing: border-box;" />
                </div>

                <!-- Category Dropdown -->
                <div style="position: relative;">
                    <select id="prodCategoryFilter" onchange="filterProductsTable()" style="height: 34px; padding: 4px 26px 4px 10px; border: 1px solid #D1D5DB; border-radius: 6px; font-size: 12.5px; color: #374151; background: #FFFFFF; outline: none; appearance: none; -webkit-appearance: none; cursor: pointer;">
                        <option value="">Category: All</option>
                        <option value="Mechanical">Mechanical</option>
                        <option value="Fasteners">Fasteners</option>
                        <option value="Plumbing">Plumbing</option>
                        <option value="Electrical">Electrical</option>
                        <option value="Structural">Structural</option>
                        <option value="Safety">Safety</option>
                        <option value="Chemicals">Chemicals</option>
                        <option value="Tools">Tools</option>
                    </select>
                    <i class="bi bi-caret-down-fill" style="position: absolute; right: 8px; top: 50%; transform: translateY(-50%); font-size: 9px; color: #6B7280; pointer-events: none;"></i>
                </div>

                <!-- Stock Status Dropdown -->
                <div style="position: relative;">
                    <select id="prodStatusFilter" onchange="filterProductsTable()" style="height: 34px; padding: 4px 26px 4px 10px; border: 1px solid #D1D5DB; border-radius: 6px; font-size: 12.5px; color: #374151; background: #FFFFFF; outline: none; appearance: none; -webkit-appearance: none; cursor: pointer;">
                        <option value="">Stock Status: All</option>
                        <option value="In Stock">In Stock</option>
                        <option value="Low Stock">Low Stock</option>
                        <option value="Out of Stock">Out of Stock</option>
                    </select>
                    <i class="bi bi-caret-down-fill" style="position: absolute; right: 8px; top: 50%; transform: translateY(-50%); font-size: 9px; color: #6B7280; pointer-events: none;"></i>
                </div>

                <!-- Supplier Dropdown -->
                <div style="position: relative;">
                    <select id="prodSupplierFilter" onchange="filterProductsTable()" style="height: 34px; padding: 4px 26px 4px 10px; border: 1px solid #D1D5DB; border-radius: 6px; font-size: 12.5px; color: #374151; background: #FFFFFF; outline: none; appearance: none; -webkit-appearance: none; cursor: pointer;">
                        <option value="">Supplier: All</option>
                        <option value="Bosch">Bosch</option>
                        <option value="Stanley">Stanley</option>
                        <option value="National">National</option>
                    </select>
                    <i class="bi bi-caret-down-fill" style="position: absolute; right: 8px; top: 50%; transform: translateY(-50%); font-size: 9px; color: #6B7280; pointer-events: none;"></i>
                </div>

                <!-- Clear Filters Link -->
                <button type="button" onclick="clearProductFilters()" style="background: none; border: none; color: #006C44; font-size: 12.5px; font-weight: 500; cursor: pointer; padding: 4px 6px;">
                    Clear Filters
                </button>
            </div>

            <!-- Right: Needs Attention Pill (Matching Figma) -->
            <div id="attentionPill" style="display: inline-flex; align-items: center; gap: 6px; padding: 5px 12px; background: #FEF2F2; border: 1px solid #FEE2E2; border-radius: 9999px; font-size: 12px; font-weight: 500; color: #DC2626;">
                <i class="bi bi-exclamation-circle" style="font-size: 12px;"></i>
                <span id="attentionCountText">18 products need attention</span>
            </div>
        </div>

        <!-- Products Table Container (Matching Figma Screenshot 1) -->
        <div style="background: #FFFFFF; border: 1px solid #E5E7EB; border-top: none; border-radius: 0 0 8px 8px; overflow: visible; margin-bottom: 20px;">
            <div style="overflow-x: auto; overflow-y: visible;">
                <table id="productsMainTable" style="width: 100%; border-collapse: collapse; font-size: 12.5px; text-align: left;">
                    <thead>
                        <tr style="background: #F9FAFB; border-bottom: 1px solid #E5E7EB;">
                            <th style="padding: 12px 18px; font-size: 11px; font-weight: 700; color: #374151; text-transform: uppercase; letter-spacing: 0.4px;">PRODUCT</th>
                            <th style="padding: 12px 16px; font-size: 11px; font-weight: 700; color: #374151; text-transform: uppercase; letter-spacing: 0.4px;">CATEGORY</th>
                            <th style="padding: 12px 16px; font-size: 11px; font-weight: 700; color: #374151; text-transform: uppercase; letter-spacing: 0.4px; text-align: right;">CURRENT STOCK</th>
                            <th style="padding: 12px 16px; font-size: 11px; font-weight: 700; color: #374151; text-transform: uppercase; letter-spacing: 0.4px; text-align: right;">MIN. STOCK</th>
                            <th style="padding: 12px 16px; font-size: 11px; font-weight: 700; color: #374151; text-transform: uppercase; letter-spacing: 0.4px;">UNIT</th>
                            <th style="padding: 12px 16px; font-size: 11px; font-weight: 700; color: #374151; text-transform: uppercase; letter-spacing: 0.4px; text-align: center;">STATUS</th>
                            <th style="padding: 12px 16px; font-size: 11px; font-weight: 700; color: #374151; text-transform: uppercase; letter-spacing: 0.4px;">LAST UPDATED</th>
                            <th style="padding: 12px 18px; font-size: 11px; font-weight: 700; color: #374151; text-transform: uppercase; letter-spacing: 0.4px; text-align: right;">ACTION</th>
                        </tr>
                    </thead>
                    <tbody id="productsTableBody">
                        <!-- Row 1: Steel Ball Bearing -->
                        <tr id="prod-row-1" class="prod-row" data-id="1" data-name="Steel Ball Bearing" data-sku="SKU-BRG-001" data-cat="Mechanical" data-supplier="Bosch" data-status="In Stock" data-stock="1240" style="border-bottom: 1px solid #F3F4F6; transition: background 0.15s ease;" onmouseover="this.style.background='#F9FAFB'" onmouseout="this.style.background='#FFFFFF'">
                            <td style="padding: 12px 18px;">
                                <div style="display: flex; align-items: center; gap: 10px;">
                                    <div style="width: 32px; height: 32px; border-radius: 4px; background: #F3F4F6; display: flex; align-items: center; justify-content: center; font-size: 15px; color: #4B5563; flex-shrink: 0; border: 1px solid #E5E7EB;">
                                        <i class="bi bi-disc"></i>
                                    </div>
                                    <div>
                                        <a href="<%= ResolveUrl("~/Products/ProductDetails.aspx?id=1") %>" style="font-weight: 600; color: #111827; text-decoration: none;" onmouseover="this.style.color='#006C44'" onmouseout="this.style.color='#111827'">Steel Ball Bearing</a>
                                        <div style="font-size: 11px; color: #6B7280;">SKU-BRG-001</div>
                                    </div>
                                </div>
                            </td>
                            <td style="padding: 12px 16px; color: #4B5563;">Mechanical</td>
                            <td style="padding: 12px 16px; text-align: right; font-weight: 700; color: #111827; font-variant-numeric: tabular-nums;">1,240</td>
                            <td style="padding: 12px 16px; text-align: right; color: #4B5563; font-variant-numeric: tabular-nums;">500</td>
                            <td style="padding: 12px 16px; color: #4B5563;">pcs</td>
                            <td style="padding: 12px 16px; text-align: center;">
                                <span style="display: inline-block; padding: 2px 8px; background: #EAF8EF; border-radius: 4px; font-size: 11px; font-weight: 500; color: #15803D;">In Stock</span>
                            </td>
                            <td style="padding: 12px 16px; color: #4B5563;">2 hours ago</td>
                            <td style="padding: 12px 18px; text-align: right; position: relative;">
                                <button type="button" onclick="toggleProdMenu(event, 'pmenu-1')" style="background: none; border: none; color: #6B7280; font-size: 18px; cursor: pointer; padding: 2px 6px; letter-spacing: 1px; border-radius: 4px; transition: color 0.15s, background 0.15s;" onmouseover="this.style.color='#111827'; this.style.background='#F3F4F6';" onmouseout="this.style.color='#6B7280'; this.style.background='transparent';" title="Actions">
                                    <i class="bi bi-three-dots"></i>
                                </button>
                                <div id="pmenu-1" class="prod-dropdown" style="display: none; position: absolute; right: 18px; top: 38px; background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 6px; box-shadow: 0 4px 12px rgba(0,0,0,0.08); z-index: 100; width: 150px; text-align: left; padding: 4px 0;">
                                    <a href="<%= ResolveUrl("~/Products/ProductDetails.aspx?id=1") %>" style="display: flex; align-items: center; gap: 8px; padding: 6px 12px; font-size: 12.5px; color: #374151; text-decoration: none;" onmouseover="this.style.background='#F3F4F6'" onmouseout="this.style.background='transparent'">
                                        <i class="bi bi-eye" style="font-size: 13px; color: #6B7280;"></i>
                                        <span>View Details</span>
                                    </a>
                                    <a href="<%= ResolveUrl("~/Products/EditProduct.aspx?id=1") %>" style="display: flex; align-items: center; gap: 8px; padding: 6px 12px; font-size: 12.5px; color: #374151; text-decoration: none;" onmouseover="this.style.background='#F3F4F6'" onmouseout="this.style.background='transparent'">
                                        <i class="bi bi-pencil" style="font-size: 13px; color: #6B7280;"></i>
                                        <span>Edit</span>
                                    </a>
                                    <a href="<%= ResolveUrl("~/Inventory/StockAdjustment.aspx?productId=1") %>" style="display: flex; align-items: center; gap: 8px; padding: 6px 12px; font-size: 12.5px; color: #374151; text-decoration: none;" onmouseover="this.style.background='#F3F4F6'" onmouseout="this.style.background='transparent'">
                                        <i class="bi bi-sliders" style="font-size: 13px; color: #6B7280;"></i>
                                        <span>Adjust Stock</span>
                                    </a>
                                    <div style="height: 1px; background: #F3F4F6; margin: 4px 0;"></div>
                                    <a href="javascript:void(0)" onclick="deleteProduct(1, 'Steel Ball Bearing')" style="display: flex; align-items: center; gap: 8px; padding: 6px 12px; font-size: 12.5px; color: #DC2626; text-decoration: none;" onmouseover="this.style.background='#FEF2F2'" onmouseout="this.style.background='transparent'">
                                        <i class="bi bi-trash" style="font-size: 13px; color: #DC2626;"></i>
                                        <span>Delete</span>
                                    </a>
                                </div>
                            </td>
                        </tr>

                        <!-- Row 2: Hex Bolt M12 -->
                        <tr id="prod-row-2" class="prod-row" data-id="2" data-name="Hex Bolt M12" data-sku="SKU-FAS-042" data-cat="Fasteners" data-supplier="Stanley" data-status="Low Stock" data-stock="45" style="border-bottom: 1px solid #F3F4F6; transition: background 0.15s ease;" onmouseover="this.style.background='#F9FAFB'" onmouseout="this.style.background='#FFFFFF'">
                            <td style="padding: 12px 18px;">
                                <div style="display: flex; align-items: center; gap: 10px;">
                                    <div style="width: 32px; height: 32px; border-radius: 4px; background: #F3F4F6; display: flex; align-items: center; justify-content: center; font-size: 15px; color: #4B5563; flex-shrink: 0; border: 1px solid #E5E7EB;">
                                        <i class="bi bi-nut"></i>
                                    </div>
                                    <div>
                                        <a href="<%= ResolveUrl("~/Products/ProductDetails.aspx?id=2") %>" style="font-weight: 600; color: #111827; text-decoration: none;" onmouseover="this.style.color='#006C44'" onmouseout="this.style.color='#111827'">Hex Bolt M12</a>
                                        <div style="font-size: 11px; color: #6B7280;">SKU-FAS-042</div>
                                    </div>
                                </div>
                            </td>
                            <td style="padding: 12px 16px; color: #4B5563;">Fasteners</td>
                            <td style="padding: 12px 16px; text-align: right; font-weight: 700; color: #DC2626; font-variant-numeric: tabular-nums;">45</td>
                            <td style="padding: 12px 16px; text-align: right; color: #4B5563; font-variant-numeric: tabular-nums;">200</td>
                            <td style="padding: 12px 16px; color: #4B5563;">box</td>
                            <td style="padding: 12px 16px; text-align: center;">
                                <span style="display: inline-block; padding: 2px 8px; background: #FEF3C7; border-radius: 4px; font-size: 11px; font-weight: 500; color: #B45309;">Low Stock</span>
                            </td>
                            <td style="padding: 12px 16px; color: #4B5563;">Yesterday, 14:30</td>
                            <td style="padding: 12px 18px; text-align: right; position: relative;">
                                <button type="button" onclick="toggleProdMenu(event, 'pmenu-2')" style="background: none; border: none; color: #6B7280; font-size: 18px; cursor: pointer; padding: 2px 6px; letter-spacing: 1px; border-radius: 4px; transition: color 0.15s, background 0.15s;" onmouseover="this.style.color='#111827'; this.style.background='#F3F4F6';" onmouseout="this.style.color='#6B7280'; this.style.background='transparent';" title="Actions">
                                    <i class="bi bi-three-dots"></i>
                                </button>
                                <div id="pmenu-2" class="prod-dropdown" style="display: none; position: absolute; right: 18px; top: 38px; background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 6px; box-shadow: 0 4px 12px rgba(0,0,0,0.08); z-index: 100; width: 150px; text-align: left; padding: 4px 0;">
                                    <a href="<%= ResolveUrl("~/Products/ProductDetails.aspx?id=2") %>" style="display: flex; align-items: center; gap: 8px; padding: 6px 12px; font-size: 12.5px; color: #374151; text-decoration: none;" onmouseover="this.style.background='#F3F4F6'" onmouseout="this.style.background='transparent'">
                                        <i class="bi bi-eye" style="font-size: 13px; color: #6B7280;"></i>
                                        <span>View Details</span>
                                    </a>
                                    <a href="<%= ResolveUrl("~/Products/EditProduct.aspx?id=2") %>" style="display: flex; align-items: center; gap: 8px; padding: 6px 12px; font-size: 12.5px; color: #374151; text-decoration: none;" onmouseover="this.style.background='#F3F4F6'" onmouseout="this.style.background='transparent'">
                                        <i class="bi bi-pencil" style="font-size: 13px; color: #6B7280;"></i>
                                        <span>Edit</span>
                                    </a>
                                    <a href="<%= ResolveUrl("~/Inventory/StockAdjustment.aspx?productId=2") %>" style="display: flex; align-items: center; gap: 8px; padding: 6px 12px; font-size: 12.5px; color: #374151; text-decoration: none;" onmouseover="this.style.background='#F3F4F6'" onmouseout="this.style.background='transparent'">
                                        <i class="bi bi-sliders" style="font-size: 13px; color: #6B7280;"></i>
                                        <span>Adjust Stock</span>
                                    </a>
                                    <div style="height: 1px; background: #F3F4F6; margin: 4px 0;"></div>
                                    <a href="javascript:void(0)" onclick="deleteProduct(2, 'Hex Bolt M12')" style="display: flex; align-items: center; gap: 8px; padding: 6px 12px; font-size: 12.5px; color: #DC2626; text-decoration: none;" onmouseover="this.style.background='#FEF2F2'" onmouseout="this.style.background='transparent'">
                                        <i class="bi bi-trash" style="font-size: 13px; color: #DC2626;"></i>
                                        <span>Delete</span>
                                    </a>
                                </div>
                            </td>
                        </tr>

                        <!-- Row 3: Pressure Valve -->
                        <tr id="prod-row-3" class="prod-row" data-id="3" data-name="Pressure Valve" data-sku="SKU-PLM-110" data-cat="Plumbing" data-supplier="National" data-status="Out of Stock" data-stock="0" style="border-bottom: 1px solid #F3F4F6; transition: background 0.15s ease;" onmouseover="this.style.background='#F9FAFB'" onmouseout="this.style.background='#FFFFFF'">
                            <td style="padding: 12px 18px;">
                                <div style="display: flex; align-items: center; gap: 10px;">
                                    <div style="width: 32px; height: 32px; border-radius: 4px; background: #F3F4F6; display: flex; align-items: center; justify-content: center; font-size: 15px; color: #4B5563; flex-shrink: 0; border: 1px solid #E5E7EB;">
                                        <i class="bi bi-funnel"></i>
                                    </div>
                                    <div>
                                        <a href="<%= ResolveUrl("~/Products/ProductDetails.aspx?id=3") %>" style="font-weight: 600; color: #111827; text-decoration: none;" onmouseover="this.style.color='#006C44'" onmouseout="this.style.color='#111827'">Pressure Valve</a>
                                        <div style="font-size: 11px; color: #6B7280;">SKU-PLM-110</div>
                                    </div>
                                </div>
                            </td>
                            <td style="padding: 12px 16px; color: #4B5563;">Plumbing</td>
                            <td style="padding: 12px 16px; text-align: right; font-weight: 700; color: #DC2626; font-variant-numeric: tabular-nums;">0</td>
                            <td style="padding: 12px 16px; text-align: right; color: #4B5563; font-variant-numeric: tabular-nums;">15</td>
                            <td style="padding: 12px 16px; color: #4B5563;">pcs</td>
                            <td style="padding: 12px 16px; text-align: center;">
                                <span style="display: inline-block; padding: 2px 8px; background: #FEE2E2; border-radius: 4px; font-size: 11px; font-weight: 500; color: #DC2626;">Out of Stock</span>
                            </td>
                            <td style="padding: 12px 16px; color: #4B5563;">3 days ago</td>
                            <td style="padding: 12px 18px; text-align: right; position: relative;">
                                <button type="button" onclick="toggleProdMenu(event, 'pmenu-3')" style="background: none; border: none; color: #6B7280; font-size: 18px; cursor: pointer; padding: 2px 6px; letter-spacing: 1px; border-radius: 4px; transition: color 0.15s, background 0.15s;" onmouseover="this.style.color='#111827'; this.style.background='#F3F4F6';" onmouseout="this.style.color='#6B7280'; this.style.background='transparent';" title="Actions">
                                    <i class="bi bi-three-dots"></i>
                                </button>
                                <div id="pmenu-3" class="prod-dropdown" style="display: none; position: absolute; right: 18px; top: 38px; background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 6px; box-shadow: 0 4px 12px rgba(0,0,0,0.08); z-index: 100; width: 150px; text-align: left; padding: 4px 0;">
                                    <a href="<%= ResolveUrl("~/Products/ProductDetails.aspx?id=3") %>" style="display: flex; align-items: center; gap: 8px; padding: 6px 12px; font-size: 12.5px; color: #374151; text-decoration: none;" onmouseover="this.style.background='#F3F4F6'" onmouseout="this.style.background='transparent'">
                                        <i class="bi bi-eye" style="font-size: 13px; color: #6B7280;"></i>
                                        <span>View Details</span>
                                    </a>
                                    <a href="<%= ResolveUrl("~/Products/EditProduct.aspx?id=3") %>" style="display: flex; align-items: center; gap: 8px; padding: 6px 12px; font-size: 12.5px; color: #374151; text-decoration: none;" onmouseover="this.style.background='#F3F4F6'" onmouseout="this.style.background='transparent'">
                                        <i class="bi bi-pencil" style="font-size: 13px; color: #6B7280;"></i>
                                        <span>Edit</span>
                                    </a>
                                    <a href="<%= ResolveUrl("~/Inventory/StockAdjustment.aspx?productId=3") %>" style="display: flex; align-items: center; gap: 8px; padding: 6px 12px; font-size: 12.5px; color: #374151; text-decoration: none;" onmouseover="this.style.background='#F3F4F6'" onmouseout="this.style.background='transparent'">
                                        <i class="bi bi-sliders" style="font-size: 13px; color: #6B7280;"></i>
                                        <span>Adjust Stock</span>
                                    </a>
                                    <div style="height: 1px; background: #F3F4F6; margin: 4px 0;"></div>
                                    <a href="javascript:void(0)" onclick="deleteProduct(3, 'Pressure Valve')" style="display: flex; align-items: center; gap: 8px; padding: 6px 12px; font-size: 12.5px; color: #DC2626; text-decoration: none;" onmouseover="this.style.background='#FEF2F2'" onmouseout="this.style.background='transparent'">
                                        <i class="bi bi-trash" style="font-size: 13px; color: #DC2626;"></i>
                                        <span>Delete</span>
                                    </a>
                                </div>
                            </td>
                        </tr>

                        <!-- Row 4: Copper Wire -->
                        <tr id="prod-row-4" class="prod-row" data-id="4" data-name="Copper Wire" data-sku="SKU-ELC-088" data-cat="Electrical" data-supplier="Bosch" data-status="In Stock" data-stock="850" style="border-bottom: 1px solid #F3F4F6; transition: background 0.15s ease;" onmouseover="this.style.background='#F9FAFB'" onmouseout="this.style.background='#FFFFFF'">
                            <td style="padding: 12px 18px;">
                                <div style="display: flex; align-items: center; gap: 10px;">
                                    <div style="width: 32px; height: 32px; border-radius: 4px; background: #F3F4F6; display: flex; align-items: center; justify-content: center; font-size: 15px; color: #4B5563; flex-shrink: 0; border: 1px solid #E5E7EB;">
                                        <i class="bi bi-slash-circle"></i>
                                    </div>
                                    <div>
                                        <a href="<%= ResolveUrl("~/Products/ProductDetails.aspx?id=4") %>" style="font-weight: 600; color: #111827; text-decoration: none;" onmouseover="this.style.color='#006C44'" onmouseout="this.style.color='#111827'">Copper Wire</a>
                                        <div style="font-size: 11px; color: #6B7280;">SKU-ELC-088</div>
                                    </div>
                                </div>
                            </td>
                            <td style="padding: 12px 16px; color: #4B5563;">Electrical</td>
                            <td style="padding: 12px 16px; text-align: right; font-weight: 700; color: #111827; font-variant-numeric: tabular-nums;">850</td>
                            <td style="padding: 12px 16px; text-align: right; color: #4B5563; font-variant-numeric: tabular-nums;">100</td>
                            <td style="padding: 12px 16px; color: #4B5563;">m</td>
                            <td style="padding: 12px 16px; text-align: center;">
                                <span style="display: inline-block; padding: 2px 8px; background: #EAF8EF; border-radius: 4px; font-size: 11px; font-weight: 500; color: #15803D;">In Stock</span>
                            </td>
                            <td style="padding: 12px 16px; color: #4B5563;">Today, 09:15</td>
                            <td style="padding: 12px 18px; text-align: right; position: relative;">
                                <button type="button" onclick="toggleProdMenu(event, 'pmenu-4')" style="background: none; border: none; color: #6B7280; font-size: 18px; cursor: pointer; padding: 2px 6px; letter-spacing: 1px; border-radius: 4px; transition: color 0.15s, background 0.15s;" onmouseover="this.style.color='#111827'; this.style.background='#F3F4F6';" onmouseout="this.style.color='#6B7280'; this.style.background='transparent';" title="Actions">
                                    <i class="bi bi-three-dots"></i>
                                </button>
                                <div id="pmenu-4" class="prod-dropdown" style="display: none; position: absolute; right: 18px; top: 38px; background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 6px; box-shadow: 0 4px 12px rgba(0,0,0,0.08); z-index: 100; width: 150px; text-align: left; padding: 4px 0;">
                                    <a href="<%= ResolveUrl("~/Products/ProductDetails.aspx?id=4") %>" style="display: flex; align-items: center; gap: 8px; padding: 6px 12px; font-size: 12.5px; color: #374151; text-decoration: none;" onmouseover="this.style.background='#F3F4F6'" onmouseout="this.style.background='transparent'">
                                        <i class="bi bi-eye" style="font-size: 13px; color: #6B7280;"></i>
                                        <span>View Details</span>
                                    </a>
                                    <a href="<%= ResolveUrl("~/Products/EditProduct.aspx?id=4") %>" style="display: flex; align-items: center; gap: 8px; padding: 6px 12px; font-size: 12.5px; color: #374151; text-decoration: none;" onmouseover="this.style.background='#F3F4F6'" onmouseout="this.style.background='transparent'">
                                        <i class="bi bi-pencil" style="font-size: 13px; color: #6B7280;"></i>
                                        <span>Edit</span>
                                    </a>
                                    <a href="<%= ResolveUrl("~/Inventory/StockAdjustment.aspx?productId=4") %>" style="display: flex; align-items: center; gap: 8px; padding: 6px 12px; font-size: 12.5px; color: #374151; text-decoration: none;" onmouseover="this.style.background='#F3F4F6'" onmouseout="this.style.background='transparent'">
                                        <i class="bi bi-sliders" style="font-size: 13px; color: #6B7280;"></i>
                                        <span>Adjust Stock</span>
                                    </a>
                                    <div style="height: 1px; background: #F3F4F6; margin: 4px 0;"></div>
                                    <a href="javascript:void(0)" onclick="deleteProduct(4, 'Copper Wire')" style="display: flex; align-items: center; gap: 8px; padding: 6px 12px; font-size: 12.5px; color: #DC2626; text-decoration: none;" onmouseover="this.style.background='#FEF2F2'" onmouseout="this.style.background='transparent'">
                                        <i class="bi bi-trash" style="font-size: 13px; color: #DC2626;"></i>
                                        <span>Delete</span>
                                    </a>
                                </div>
                            </td>
                        </tr>

                        <!-- Row 5: L-Bracket Aluminum -->
                        <tr id="prod-row-5" class="prod-row" data-id="5" data-name="L-Bracket Aluminum" data-sku="SKU-STR-201" data-cat="Structural" data-supplier="Stanley" data-status="In Stock" data-stock="312" style="border-bottom: 1px solid #F3F4F6; transition: background 0.15s ease;" onmouseover="this.style.background='#F9FAFB'" onmouseout="this.style.background='#FFFFFF'">
                            <td style="padding: 12px 18px;">
                                <div style="display: flex; align-items: center; gap: 10px;">
                                    <div style="width: 32px; height: 32px; border-radius: 4px; background: #F3F4F6; display: flex; align-items: center; justify-content: center; font-size: 15px; color: #4B5563; flex-shrink: 0; border: 1px solid #E5E7EB;">
                                        <i class="bi bi-square-half"></i>
                                    </div>
                                    <div>
                                        <a href="<%= ResolveUrl("~/Products/ProductDetails.aspx?id=5") %>" style="font-weight: 600; color: #111827; text-decoration: none;" onmouseover="this.style.color='#006C44'" onmouseout="this.style.color='#111827'">L-Bracket Aluminum</a>
                                        <div style="font-size: 11px; color: #6B7280;">SKU-STR-201</div>
                                    </div>
                                </div>
                            </td>
                            <td style="padding: 12px 16px; color: #4B5563;">Structural</td>
                            <td style="padding: 12px 16px; text-align: right; font-weight: 700; color: #111827; font-variant-numeric: tabular-nums;">312</td>
                            <td style="padding: 12px 16px; text-align: right; color: #4B5563; font-variant-numeric: tabular-nums;">150</td>
                            <td style="padding: 12px 16px; color: #4B5563;">pcs</td>
                            <td style="padding: 12px 16px; text-align: center;">
                                <span style="display: inline-block; padding: 2px 8px; background: #EAF8EF; border-radius: 4px; font-size: 11px; font-weight: 500; color: #15803D;">In Stock</span>
                            </td>
                            <td style="padding: 12px 16px; color: #4B5563;">Oct 12, 2023</td>
                            <td style="padding: 12px 18px; text-align: right; position: relative;">
                                <button type="button" onclick="toggleProdMenu(event, 'pmenu-5')" style="background: none; border: none; color: #6B7280; font-size: 18px; cursor: pointer; padding: 2px 6px; letter-spacing: 1px; border-radius: 4px; transition: color 0.15s, background 0.15s;" onmouseover="this.style.color='#111827'; this.style.background='#F3F4F6';" onmouseout="this.style.color='#6B7280'; this.style.background='transparent';" title="Actions">
                                    <i class="bi bi-three-dots"></i>
                                </button>
                                <div id="pmenu-5" class="prod-dropdown" style="display: none; position: absolute; right: 18px; top: 38px; background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 6px; box-shadow: 0 4px 12px rgba(0,0,0,0.08); z-index: 100; width: 150px; text-align: left; padding: 4px 0;">
                                    <a href="<%= ResolveUrl("~/Products/ProductDetails.aspx?id=5") %>" style="display: flex; align-items: center; gap: 8px; padding: 6px 12px; font-size: 12.5px; color: #374151; text-decoration: none;" onmouseover="this.style.background='#F3F4F6'" onmouseout="this.style.background='transparent'">
                                        <i class="bi bi-eye" style="font-size: 13px; color: #6B7280;"></i>
                                        <span>View Details</span>
                                    </a>
                                    <a href="<%= ResolveUrl("~/Products/EditProduct.aspx?id=5") %>" style="display: flex; align-items: center; gap: 8px; padding: 6px 12px; font-size: 12.5px; color: #374151; text-decoration: none;" onmouseover="this.style.background='#F3F4F6'" onmouseout="this.style.background='transparent'">
                                        <i class="bi bi-pencil" style="font-size: 13px; color: #6B7280;"></i>
                                        <span>Edit</span>
                                    </a>
                                    <a href="<%= ResolveUrl("~/Inventory/StockAdjustment.aspx?productId=5") %>" style="display: flex; align-items: center; gap: 8px; padding: 6px 12px; font-size: 12.5px; color: #374151; text-decoration: none;" onmouseover="this.style.background='#F3F4F6'" onmouseout="this.style.background='transparent'">
                                        <i class="bi bi-sliders" style="font-size: 13px; color: #6B7280;"></i>
                                        <span>Adjust Stock</span>
                                    </a>
                                    <div style="height: 1px; background: #F3F4F6; margin: 4px 0;"></div>
                                    <a href="javascript:void(0)" onclick="deleteProduct(5, 'L-Bracket Aluminum')" style="display: flex; align-items: center; gap: 8px; padding: 6px 12px; font-size: 12.5px; color: #DC2626; text-decoration: none;" onmouseover="this.style.background='#FEF2F2'" onmouseout="this.style.background='transparent'">
                                        <i class="bi bi-trash" style="font-size: 13px; color: #DC2626;"></i>
                                        <span>Delete</span>
                                    </a>
                                </div>
                            </td>
                        </tr>

                        <!-- Row 6: Safety Goggles -->
                        <tr id="prod-row-6" class="prod-row" data-id="6" data-name="Safety Goggles" data-sku="SKU-PPE-004" data-cat="Safety" data-supplier="National" data-status="Low Stock" data-stock="12" style="border-bottom: 1px solid #F3F4F6; transition: background 0.15s ease;" onmouseover="this.style.background='#F9FAFB'" onmouseout="this.style.background='#FFFFFF'">
                            <td style="padding: 12px 18px;">
                                <div style="display: flex; align-items: center; gap: 10px;">
                                    <div style="width: 32px; height: 32px; border-radius: 4px; background: #F3F4F6; display: flex; align-items: center; justify-content: center; font-size: 15px; color: #4B5563; flex-shrink: 0; border: 1px solid #E5E7EB;">
                                        <i class="bi bi-eyeglasses"></i>
                                    </div>
                                    <div>
                                        <a href="<%= ResolveUrl("~/Products/ProductDetails.aspx?id=6") %>" style="font-weight: 600; color: #111827; text-decoration: none;" onmouseover="this.style.color='#006C44'" onmouseout="this.style.color='#111827'">Safety Goggles</a>
                                        <div style="font-size: 11px; color: #6B7280;">SKU-PPE-004</div>
                                    </div>
                                </div>
                            </td>
                            <td style="padding: 12px 16px; color: #4B5563;">Safety</td>
                            <td style="padding: 12px 16px; text-align: right; font-weight: 700; color: #DC2626; font-variant-numeric: tabular-nums;">12</td>
                            <td style="padding: 12px 16px; text-align: right; color: #4B5563; font-variant-numeric: tabular-nums;">50</td>
                            <td style="padding: 12px 16px; color: #4B5563;">pair</td>
                            <td style="padding: 12px 16px; text-align: center;">
                                <span style="display: inline-block; padding: 2px 8px; background: #FEF3C7; border-radius: 4px; font-size: 11px; font-weight: 500; color: #B45309;">Low Stock</span>
                            </td>
                            <td style="padding: 12px 16px; color: #4B5563;">Oct 10, 2023</td>
                            <td style="padding: 12px 18px; text-align: right; position: relative;">
                                <button type="button" onclick="toggleProdMenu(event, 'pmenu-6')" style="background: none; border: none; color: #6B7280; font-size: 18px; cursor: pointer; padding: 2px 6px; letter-spacing: 1px; border-radius: 4px; transition: color 0.15s, background 0.15s;" onmouseover="this.style.color='#111827'; this.style.background='#F3F4F6';" onmouseout="this.style.color='#6B7280'; this.style.background='transparent';" title="Actions">
                                    <i class="bi bi-three-dots"></i>
                                </button>
                                <div id="pmenu-6" class="prod-dropdown" style="display: none; position: absolute; right: 18px; top: 38px; background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 6px; box-shadow: 0 4px 12px rgba(0,0,0,0.08); z-index: 100; width: 150px; text-align: left; padding: 4px 0;">
                                    <a href="<%= ResolveUrl("~/Products/ProductDetails.aspx?id=6") %>" style="display: flex; align-items: center; gap: 8px; padding: 6px 12px; font-size: 12.5px; color: #374151; text-decoration: none;" onmouseover="this.style.background='#F3F4F6'" onmouseout="this.style.background='transparent'">
                                        <i class="bi bi-eye" style="font-size: 13px; color: #6B7280;"></i>
                                        <span>View Details</span>
                                    </a>
                                    <a href="<%= ResolveUrl("~/Products/EditProduct.aspx?id=6") %>" style="display: flex; align-items: center; gap: 8px; padding: 6px 12px; font-size: 12.5px; color: #374151; text-decoration: none;" onmouseover="this.style.background='#F3F4F6'" onmouseout="this.style.background='transparent'">
                                        <i class="bi bi-pencil" style="font-size: 13px; color: #6B7280;"></i>
                                        <span>Edit</span>
                                    </a>
                                    <a href="<%= ResolveUrl("~/Inventory/StockAdjustment.aspx?productId=6") %>" style="display: flex; align-items: center; gap: 8px; padding: 6px 12px; font-size: 12.5px; color: #374151; text-decoration: none;" onmouseover="this.style.background='#F3F4F6'" onmouseout="this.style.background='transparent'">
                                        <i class="bi bi-sliders" style="font-size: 13px; color: #6B7280;"></i>
                                        <span>Adjust Stock</span>
                                    </a>
                                    <div style="height: 1px; background: #F3F4F6; margin: 4px 0;"></div>
                                    <a href="javascript:void(0)" onclick="deleteProduct(6, 'Safety Goggles')" style="display: flex; align-items: center; gap: 8px; padding: 6px 12px; font-size: 12.5px; color: #DC2626; text-decoration: none;" onmouseover="this.style.background='#FEF2F2'" onmouseout="this.style.background='transparent'">
                                        <i class="bi bi-trash" style="font-size: 13px; color: #DC2626;"></i>
                                        <span>Delete</span>
                                    </a>
                                </div>
                            </td>
                        </tr>

                        <!-- Row 7: Heavy Machine Lubricant -->
                        <tr id="prod-row-7" class="prod-row" data-id="7" data-name="Heavy Machine Lubricant" data-sku="SKU-CHM-055" data-cat="Chemicals" data-supplier="Bosch" data-status="In Stock" data-stock="42" style="border-bottom: 1px solid #F3F4F6; transition: background 0.15s ease;" onmouseover="this.style.background='#F9FAFB'" onmouseout="this.style.background='#FFFFFF'">
                            <td style="padding: 12px 18px;">
                                <div style="display: flex; align-items: center; gap: 10px;">
                                    <div style="width: 32px; height: 32px; border-radius: 4px; background: #F3F4F6; display: flex; align-items: center; justify-content: center; font-size: 15px; color: #4B5563; flex-shrink: 0; border: 1px solid #E5E7EB;">
                                        <i class="bi bi-droplet"></i>
                                    </div>
                                    <div>
                                        <a href="<%= ResolveUrl("~/Products/ProductDetails.aspx?id=7") %>" style="font-weight: 600; color: #111827; text-decoration: none;" onmouseover="this.style.color='#006C44'" onmouseout="this.style.color='#111827'">Heavy Machine Lubricant</a>
                                        <div style="font-size: 11px; color: #6B7280;">SKU-CHM-055</div>
                                    </div>
                                </div>
                            </td>
                            <td style="padding: 12px 16px; color: #4B5563;">Chemicals</td>
                            <td style="padding: 12px 16px; text-align: right; font-weight: 700; color: #111827; font-variant-numeric: tabular-nums;">42</td>
                            <td style="padding: 12px 16px; text-align: right; color: #4B5563; font-variant-numeric: tabular-nums;">20</td>
                            <td style="padding: 12px 16px; color: #4B5563;">gal</td>
                            <td style="padding: 12px 16px; text-align: center;">
                                <span style="display: inline-block; padding: 2px 8px; background: #EAF8EF; border-radius: 4px; font-size: 11px; font-weight: 500; color: #15803D;">In Stock</span>
                            </td>
                            <td style="padding: 12px 16px; color: #4B5563;">Oct 05, 2023</td>
                            <td style="padding: 12px 18px; text-align: right; position: relative;">
                                <button type="button" onclick="toggleProdMenu(event, 'pmenu-7')" style="background: none; border: none; color: #6B7280; font-size: 18px; cursor: pointer; padding: 2px 6px; letter-spacing: 1px; border-radius: 4px; transition: color 0.15s, background 0.15s;" onmouseover="this.style.color='#111827'; this.style.background='#F3F4F6';" onmouseout="this.style.color='#6B7280'; this.style.background='transparent';" title="Actions">
                                    <i class="bi bi-three-dots"></i>
                                </button>
                                <div id="pmenu-7" class="prod-dropdown" style="display: none; position: absolute; right: 18px; top: 38px; background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 6px; box-shadow: 0 4px 12px rgba(0,0,0,0.08); z-index: 100; width: 150px; text-align: left; padding: 4px 0;">
                                    <a href="<%= ResolveUrl("~/Products/ProductDetails.aspx?id=7") %>" style="display: flex; align-items: center; gap: 8px; padding: 6px 12px; font-size: 12.5px; color: #374151; text-decoration: none;" onmouseover="this.style.background='#F3F4F6'" onmouseout="this.style.background='transparent'">
                                        <i class="bi bi-eye" style="font-size: 13px; color: #6B7280;"></i>
                                        <span>View Details</span>
                                    </a>
                                    <a href="<%= ResolveUrl("~/Products/EditProduct.aspx?id=7") %>" style="display: flex; align-items: center; gap: 8px; padding: 6px 12px; font-size: 12.5px; color: #374151; text-decoration: none;" onmouseover="this.style.background='#F3F4F6'" onmouseout="this.style.background='transparent'">
                                        <i class="bi bi-pencil" style="font-size: 13px; color: #6B7280;"></i>
                                        <span>Edit</span>
                                    </a>
                                    <a href="<%= ResolveUrl("~/Inventory/StockAdjustment.aspx?productId=7") %>" style="display: flex; align-items: center; gap: 8px; padding: 6px 12px; font-size: 12.5px; color: #374151; text-decoration: none;" onmouseover="this.style.background='#F3F4F6'" onmouseout="this.style.background='transparent'">
                                        <i class="bi bi-sliders" style="font-size: 13px; color: #6B7280;"></i>
                                        <span>Adjust Stock</span>
                                    </a>
                                    <div style="height: 1px; background: #F3F4F6; margin: 4px 0;"></div>
                                    <a href="javascript:void(0)" onclick="deleteProduct(7, 'Heavy Machine Lubricant')" style="display: flex; align-items: center; gap: 8px; padding: 6px 12px; font-size: 12.5px; color: #DC2626; text-decoration: none;" onmouseover="this.style.background='#FEF2F2'" onmouseout="this.style.background='transparent'">
                                        <i class="bi bi-trash" style="font-size: 13px; color: #DC2626;"></i>
                                        <span>Delete</span>
                                    </a>
                                </div>
                            </td>
                        </tr>

                        <!-- Row 8: Digital Multimeter -->
                        <tr id="prod-row-8" class="prod-row" data-id="8" data-name="Digital Multimeter" data-sku="SKU-TOL-331" data-cat="Tools" data-supplier="Stanley" data-status="In Stock" data-stock="8" style="transition: background 0.15s ease;" onmouseover="this.style.background='#F9FAFB'" onmouseout="this.style.background='#FFFFFF'">
                            <td style="padding: 12px 18px;">
                                <div style="display: flex; align-items: center; gap: 10px;">
                                    <div style="width: 32px; height: 32px; border-radius: 4px; background: #F3F4F6; display: flex; align-items: center; justify-content: center; font-size: 15px; color: #4B5563; flex-shrink: 0; border: 1px solid #E5E7EB;">
                                        <i class="bi bi-speedometer2"></i>
                                    </div>
                                    <div>
                                        <a href="<%= ResolveUrl("~/Products/ProductDetails.aspx?id=8") %>" style="font-weight: 600; color: #111827; text-decoration: none;" onmouseover="this.style.color='#006C44'" onmouseout="this.style.color='#111827'">Digital Multimeter</a>
                                        <div style="font-size: 11px; color: #6B7280;">SKU-TOL-331</div>
                                    </div>
                                </div>
                            </td>
                            <td style="padding: 12px 16px; color: #4B5563;">Tools</td>
                            <td style="padding: 12px 16px; text-align: right; font-weight: 700; color: #111827; font-variant-numeric: tabular-nums;">8</td>
                            <td style="padding: 12px 16px; text-align: right; color: #4B5563; font-variant-numeric: tabular-nums;">5</td>
                            <td style="padding: 12px 16px; color: #4B5563;">pcs</td>
                            <td style="padding: 12px 16px; text-align: center;">
                                <span style="display: inline-block; padding: 2px 8px; background: #EAF8EF; border-radius: 4px; font-size: 11px; font-weight: 500; color: #15803D;">In Stock</span>
                            </td>
                            <td style="padding: 12px 16px; color: #4B5563;">Sep 28, 2023</td>
                            <td style="padding: 12px 18px; text-align: right; position: relative;">
                                <button type="button" onclick="toggleProdMenu(event, 'pmenu-8')" style="background: none; border: none; color: #6B7280; font-size: 18px; cursor: pointer; padding: 2px 6px; letter-spacing: 1px; border-radius: 4px; transition: color 0.15s, background 0.15s;" onmouseover="this.style.color='#111827'; this.style.background='#F3F4F6';" onmouseout="this.style.color='#6B7280'; this.style.background='transparent';" title="Actions">
                                    <i class="bi bi-three-dots"></i>
                                </button>
                                <div id="pmenu-8" class="prod-dropdown" style="display: none; position: absolute; right: 18px; top: 38px; background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 6px; box-shadow: 0 4px 12px rgba(0,0,0,0.08); z-index: 100; width: 150px; text-align: left; padding: 4px 0;">
                                    <a href="<%= ResolveUrl("~/Products/ProductDetails.aspx?id=8") %>" style="display: flex; align-items: center; gap: 8px; padding: 6px 12px; font-size: 12.5px; color: #374151; text-decoration: none;" onmouseover="this.style.background='#F3F4F6'" onmouseout="this.style.background='transparent'">
                                        <i class="bi bi-eye" style="font-size: 13px; color: #6B7280;"></i>
                                        <span>View Details</span>
                                    </a>
                                    <a href="<%= ResolveUrl("~/Products/EditProduct.aspx?id=8") %>" style="display: flex; align-items: center; gap: 8px; padding: 6px 12px; font-size: 12.5px; color: #374151; text-decoration: none;" onmouseover="this.style.background='#F3F4F6'" onmouseout="this.style.background='transparent'">
                                        <i class="bi bi-pencil" style="font-size: 13px; color: #6B7280;"></i>
                                        <span>Edit</span>
                                    </a>
                                    <a href="<%= ResolveUrl("~/Inventory/StockAdjustment.aspx?productId=8") %>" style="display: flex; align-items: center; gap: 8px; padding: 6px 12px; font-size: 12.5px; color: #374151; text-decoration: none;" onmouseover="this.style.background='#F3F4F6'" onmouseout="this.style.background='transparent'">
                                        <i class="bi bi-sliders" style="font-size: 13px; color: #6B7280;"></i>
                                        <span>Adjust Stock</span>
                                    </a>
                                    <div style="height: 1px; background: #F3F4F6; margin: 4px 0;"></div>
                                    <a href="javascript:void(0)" onclick="deleteProduct(8, 'Digital Multimeter')" style="display: flex; align-items: center; gap: 8px; padding: 6px 12px; font-size: 12.5px; color: #DC2626; text-decoration: none;" onmouseover="this.style.background='#FEF2F2'" onmouseout="this.style.background='transparent'">
                                        <i class="bi bi-trash" style="font-size: 13px; color: #DC2626;"></i>
                                        <span>Delete</span>
                                    </a>
                                </div>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>

        <!-- Pagination Bar (Matching Customer / Figma System) -->
        <div style="display: flex; justify-content: space-between; align-items: center; padding: 6px 4px; font-size: 13px; color: #6B7280; margin-bottom: 24px;">
            <div id="prodPaginationInfo">
                Showing 1-8 of 248 products
            </div>
            <div style="display: flex; align-items: center; gap: 4px;">
                <a href="javascript:void(0)" style="padding: 6px 12px; color: #6B7280; text-decoration: none; font-size: 13px;">Previous</a>
                <span style="width: 32px; height: 32px; display: inline-flex; align-items: center; justify-content: center; background: #006C44; color: #FFFFFF; font-weight: 600; border-radius: 4px; font-size: 13px;">1</span>
                <a href="javascript:void(0)" style="width: 32px; height: 32px; display: inline-flex; align-items: center; justify-content: center; color: #374151; text-decoration: none; font-size: 13px; border-radius: 4px;" onmouseover="this.style.background='#F3F4F6'" onmouseout="this.style.background='transparent'">2</a>
                <a href="javascript:void(0)" style="width: 32px; height: 32px; display: inline-flex; align-items: center; justify-content: center; color: #374151; text-decoration: none; font-size: 13px; border-radius: 4px;" onmouseover="this.style.background='#F3F4F6'" onmouseout="this.style.background='transparent'">3</a>
                <span style="color: #9CA3AF; padding: 0 4px;">...</span>
                <a href="javascript:void(0)" style="width: 32px; height: 32px; display: inline-flex; align-items: center; justify-content: center; color: #374151; text-decoration: none; font-size: 13px; border-radius: 4px;" onmouseover="this.style.background='#F3F4F6'" onmouseout="this.style.background='transparent'">31</a>
                <a href="javascript:void(0)" style="padding: 6px 12px; color: #374151; text-decoration: none; font-size: 13px; font-weight: 500;" onmouseover="this.style.color='#006C44'" onmouseout="this.style.color='#374151'">Next</a>
            </div>
        </div>

        <!-- Hidden elements to preserve designer/code-behind bindings -->
        <div style="display: none;">
            <asp:Repeater ID="rptProducts" runat="server"></asp:Repeater>
            <asp:Panel ID="pnlNoProducts" runat="server"></asp:Panel>
        </div>
    </div>

    <!-- Client-side Interactive Action, Filter & Menu Logic -->
    <script>
        function toggleProdMenu(e, id) {
            e.stopPropagation();
            document.querySelectorAll('.prod-dropdown').forEach(function (d) {
                if (d.id !== id) d.style.display = 'none';
            });
            var menu = document.getElementById(id);
            if (menu) {
                var isOpen = (menu.style.display === 'block');
                menu.style.display = isOpen ? 'none' : 'block';
                if (!isOpen) {
                    var rect = menu.getBoundingClientRect();
                    if (rect.bottom > window.innerHeight) {
                        menu.style.top = 'auto';
                        menu.style.bottom = '38px';
                    } else {
                        menu.style.top = '38px';
                        menu.style.bottom = 'auto';
                    }
                }
            }
        }

        document.addEventListener('click', function () {
            document.querySelectorAll('.prod-dropdown').forEach(function (d) {
                d.style.display = 'none';
            });
        });

        function filterProductsTable() {
            var q = (document.getElementById('prodSearchInput').value || '').toLowerCase().trim();
            var cat = (document.getElementById('prodCategoryFilter').value || '').toLowerCase();
            var status = (document.getElementById('prodStatusFilter').value || '').toLowerCase();
            var supp = (document.getElementById('prodSupplierFilter').value || '').toLowerCase();
            var rows = document.querySelectorAll('#productsTableBody tr.prod-row');
            var visibleCount = 0;

            rows.forEach(function (row) {
                var name = (row.getAttribute('data-name') || '').toLowerCase();
                var sku = (row.getAttribute('data-sku') || '').toLowerCase();
                var rCat = (row.getAttribute('data-cat') || '').toLowerCase();
                var rStatus = (row.getAttribute('data-status') || '').toLowerCase();
                var rSupp = (row.getAttribute('data-supplier') || '').toLowerCase();

                var matchesQ = !q || name.indexOf(q) >= 0 || sku.indexOf(q) >= 0;
                var matchesCat = !cat || rCat === cat;
                var matchesStatus = !status || rStatus === status;
                var matchesSupp = !supp || rSupp === supp;

                if (matchesQ && matchesCat && matchesStatus && matchesSupp) {
                    row.style.display = '';
                    visibleCount++;
                } else {
                    row.style.display = 'none';
                }
            });

            var info = document.getElementById('prodPaginationInfo');
            if (info) {
                info.innerText = 'Showing 1-' + visibleCount + ' of 248 products';
            }
        }

        function clearProductFilters() {
            document.getElementById('prodSearchInput').value = '';
            document.getElementById('prodCategoryFilter').value = '';
            document.getElementById('prodStatusFilter').value = '';
            document.getElementById('prodSupplierFilter').value = '';
            filterProductsTable();
        }

        function deleteProduct(id, name) {
            document.querySelectorAll('.prod-dropdown').forEach(function (d) {
                d.style.display = 'none';
            });

            if (confirm('Are you sure you want to delete "' + name + '"? This will remove it from the product list.')) {
                var row = document.getElementById('prod-row-' + id);
                if (row) {
                    var status = (row.getAttribute('data-status') || '').toLowerCase();
                    row.style.transition = 'all 0.25s ease';
                    row.style.opacity = '0';
                    row.style.transform = 'translateX(10px)';
                    setTimeout(function () {
                        if (row.parentNode) {
                            row.parentNode.removeChild(row);
                            
                            // Update total products count
                            var totalElem = document.getElementById('statTotalProducts');
                            if (totalElem) {
                                var currTotal = parseInt(totalElem.innerText.replace(/,/g, ''), 10) || 248;
                                totalElem.innerText = (currTotal - 1);
                            }

                            // If low stock or out of stock was deleted, update attention count
                            if (status === 'low stock' || status === 'out of stock') {
                                var countElem = document.getElementById('attentionCountText');
                                if (countElem) {
                                    var currAttention = parseInt(countElem.innerText, 10) || 18;
                                    var newCount = Math.max(0, currAttention - 1);
                                    countElem.innerText = newCount + ' products need attention';
                                }
                            }

                            var visibleRows = document.querySelectorAll('#productsTableBody tr.prod-row').length;
                            var info = document.getElementById('prodPaginationInfo');
                            if (info) {
                                info.innerText = 'Showing 1-' + visibleRows + ' of 247 products';
                            }

                            showToast('Product "' + name + '" deleted successfully.');
                        }
                    }, 250);
                }
            }
        }

        function showToast(message) {
            var toast = document.getElementById('prodToast');
            if (!toast) {
                toast = document.createElement('div');
                toast.id = 'prodToast';
                toast.style.cssText = 'position: fixed; bottom: 24px; right: 24px; background: #111827; color: #FFFFFF; padding: 12px 18px; border-radius: 8px; font-size: 13px; font-weight: 500; box-shadow: 0 10px 25px rgba(0,0,0,0.2); z-index: 9999; display: flex; align-items: center; gap: 10px; transition: opacity 0.25s, transform 0.25s;';
                document.body.appendChild(toast);
            }
            toast.innerHTML = '<i class="bi bi-check-circle-fill" style="color: #10B981; font-size: 16px;"></i><span>' + message + '</span>';
            toast.style.opacity = '1';
            toast.style.transform = 'translateY(0)';
            setTimeout(function () {
                toast.style.opacity = '0';
                toast.style.transform = 'translateY(10px)';
            }, 3000);
        }
    </script>
</asp:Content>
