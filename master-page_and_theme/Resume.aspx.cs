using System;
using System.Text;
using System.Web;

namespace PersonalWebsite
{
    public partial class Resume : BasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Page load initialization
        }

        protected void btnExportSummary_Click(object sender, EventArgs e)
        {
            // Generate clean text export of the resume for download
            var sb = new StringBuilder();
            sb.AppendLine("===================================================================");
            sb.AppendLine("RAJVI LUNAGARIYA - COMPUTER ENGINEERING (ENROLLMENT: 24SOECE11019)");
            sb.AppendLine("LEAD DEVELOPER & ARCHITECT - STOCKFORGE MANAGEMENT SYSTEM");
            sb.AppendLine("===================================================================");
            sb.AppendLine("Enrollment No: 24SOECE11019 | Department: Computer Engineering");
            sb.AppendLine("Location: Gujarat, India | Technology: ASP.NET Web Forms & C#");
            sb.AppendLine();
            sb.AppendLine("PROFESSIONAL & ACADEMIC SUMMARY:");
            sb.AppendLine("Dedicated Computer Engineering student and software developer with proven expertise");
            sb.AppendLine("in building enterprise-grade business applications with ASP.NET Web Forms, C#, and SQL Server.");
            sb.AppendLine("Architect and developer of StockForge, an end-to-end Hardware Supply Business Management System");
            sb.AppendLine("engineered with Master Pages, dynamic App_Themes/Skins, inventory control, and GST invoicing.");
            sb.AppendLine();
            sb.AppendLine("TECHNICAL SKILLS:");
            sb.AppendLine("- Languages: C#, T-SQL, JavaScript, HTML5, CSS3");
            sb.AppendLine("- Frameworks & Core: ASP.NET Web Forms (.NET Framework 4.8), ADO.NET, LINQ");
            sb.AppendLine("- UI Architecture: Master Pages (Site.Master), App_Themes, Control Skins (.skin), Responsive CSS");
            sb.AppendLine("- Database: Microsoft SQL Server, Schema Normalization, Stored Procedures");
            sb.AppendLine("- Tools & Environment: Visual Studio 2022, IIS Express, Figma UI Prototyping, Git");
            sb.AppendLine();
            sb.AppendLine("FEATURED CAPSTONE PROJECT:");
            sb.AppendLine("StockForge — Hardware Supply Business Management System");
            sb.AppendLine("- Implemented centralized Master Page architecture (Site.Master) for uniform navigation and layout.");
            sb.AppendLine("- Designed multi-theme skinning engine (Light, Dark, Ocean Blue) loaded at Page_PreInit.");
            sb.AppendLine("- Real-time inventory tracking, automated minimum stock alerts, and category valuation.");
            sb.AppendLine("- Full purchase order lifecycle from quotation to receiving and inventory updates.");
            sb.AppendLine("- Commercial sales invoicing with GST calculations and Indian Rupee (INR / Rs.) formatting.");
            sb.AppendLine("- Role-Based Access Control (RBAC) managing administrators, inventory managers, and staff.");
            sb.AppendLine();
            sb.AppendLine("COURSEWORK & LAB PRACTICALS (TUTORIALS 1 - 6):");
            sb.AppendLine("- Tutorial 1 & 2: C# Object-Oriented Programming foundations, classes, methods, constructors.");
            sb.AppendLine("- Tutorial 3 & 4: Inheritance, polymorphism, abstract base classes, and custom collections.");
            sb.AppendLine("- Tutorial 5: Interface contracts (IEmployee, IPersonalDetails) and data persistence.");
            sb.AppendLine("- Tutorial 6 & Practical: ASP.NET Master Pages, dynamic Themes, and multi-page web applications.");
            sb.AppendLine();
            sb.AppendLine("EDUCATION:");
            sb.AppendLine("- Bachelor of Technology / Engineering in Computer Engineering");
            sb.AppendLine("- Enrollment: 24SOECE11019");
            sb.AppendLine("===================================================================");

            Response.Clear();
            Response.Buffer = true;
            Response.ContentType = "text/plain";
            Response.AddHeader("Content-Disposition", "attachment; filename=Rajvi_Lunagariya_StockForge_Resume.txt");
            Response.ContentEncoding = Encoding.UTF8;
            Response.Output.Write(sb.ToString());
            Response.Flush();
            Response.SuppressContent = true;
            HttpContext.Current.ApplicationInstance.CompleteRequest();
        }
    }
}
