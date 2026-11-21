using System;
using System.Web;
using System.Web.UI;

namespace PersonalWebsite
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string currentTheme = Session["SelectedTheme"] as string;

            if (string.IsNullOrEmpty(currentTheme) && Request.Cookies["ThemePreference"] != null)
            {
                currentTheme = Request.Cookies["ThemePreference"].Value;
            }

            if (string.IsNullOrEmpty(currentTheme))
            {
                currentTheme = "Light";
            }

            if (!IsPostBack)
            {
                if (ddlTheme.Items.FindByValue(currentTheme) != null)
                {
                    ddlTheme.SelectedValue = currentTheme;
                }
            }

            lblCurrentThemeBadge.Text = currentTheme;
            lblServerTime.Text = DateTime.Now.ToString("dd MMM yyyy, hh:mm:ss tt");
        }

        protected void ddlTheme_SelectedIndexChanged(object sender, EventArgs e)
        {
            string newTheme = ddlTheme.SelectedValue;

            if (Session != null)
            {
                Session["SelectedTheme"] = newTheme;
            }

            var cookie = new HttpCookie("ThemePreference", newTheme)
            {
                Expires = DateTime.Now.AddDays(30)
            };
            Response.Cookies.Set(cookie);

            // Strip any conflicting ?theme= query parameter before redirecting
            string rawUrl = Request.Url.GetLeftPart(UriPartial.Path);
            Response.Redirect(rawUrl);
        }
    }
}
