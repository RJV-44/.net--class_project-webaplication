using System;
using System.Web;

namespace PersonalWebsite
{
    public partial class Default : BasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblFeedback.Text = "Click any button above to test server-side postback event handling!";
            }
        }

        protected void btnViewResume_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Resume.aspx");
        }

        protected void btnViewGallery_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Gallery.aspx");
        }

        protected void btnCycleTheme_Click(object sender, EventArgs e)
        {
            string current = Session["SelectedTheme"] as string;
            if (string.IsNullOrEmpty(current) && Request.Cookies["ThemePreference"] != null)
            {
                current = Request.Cookies["ThemePreference"].Value;
            }
            if (string.IsNullOrEmpty(current))
            {
                current = "Light";
            }

            string nextTheme;
            if (current == "Light")
                nextTheme = "Dark";
            else if (current == "Dark")
                nextTheme = "OceanBlue";
            else
                nextTheme = "Light";

            if (Session != null)
            {
                Session["SelectedTheme"] = nextTheme;
            }

            var cookie = new HttpCookie("ThemePreference", nextTheme)
            {
                Expires = DateTime.Now.AddDays(30)
            };
            Response.Cookies.Set(cookie);

            string rawUrl = Request.Url.GetLeftPart(UriPartial.Path);
            Response.Redirect(rawUrl);
        }

        protected void btnPrimaryDemo_Click(object sender, EventArgs e)
        {
            lblFeedback.Text = $"✅ Primary Button clicked at {DateTime.Now:hh:mm:ss tt}! Input value: '{txtDemoInput.Text}'";
        }

        protected void btnSecondaryDemo_Click(object sender, EventArgs e)
        {
            lblFeedback.Text = $"⚡ Secondary Button clicked at {DateTime.Now:hh:mm:ss tt}!";
        }

        protected void btnSuccessDemo_Click(object sender, EventArgs e)
        {
            lblFeedback.Text = $"🎉 Success Button clicked at {DateTime.Now:hh:mm:ss tt}! Theme: {Session["SelectedTheme"]}";
        }
    }
}
