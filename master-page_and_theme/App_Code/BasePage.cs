    using System;
using System.Web;
using System.Web.UI;

namespace PersonalWebsite
{
    /// <summary>
    /// BasePage serves as the parent class for all content pages.
    /// Intercepts OnPreInit to dynamically apply the active theme from
    /// QueryString, Session, or Cookie, ensuring full state persistence.
    /// </summary>
    public class BasePage : Page
    {
        protected override void OnPreInit(EventArgs e)
        {
            string theme = null;

            // 1. Check QueryString (?theme=Dark / ?theme=OceanBlue / ?theme=Light)
            if (!string.IsNullOrEmpty(Request.QueryString["theme"]))
            {
                theme = Request.QueryString["theme"];
            }

            // 2. Check Session
            if (string.IsNullOrEmpty(theme) && Session != null && Session["SelectedTheme"] != null)
            {
                theme = Session["SelectedTheme"].ToString();
            }

            // 3. Check Cookie
            if (string.IsNullOrEmpty(theme) && Request.Cookies["ThemePreference"] != null)
            {
                theme = Request.Cookies["ThemePreference"].Value;
            }

            // Validate against supported themes
            if (theme != "Light" && theme != "Dark" && theme != "OceanBlue")
            {
                theme = "Light";
            }

            // Persist to Session
            if (Session != null)
            {
                Session["SelectedTheme"] = theme;
            }

            // Persist to Cookie
            var cookie = new HttpCookie("ThemePreference", theme)
            {
                Expires = DateTime.Now.AddDays(30)
            };
            Response.Cookies.Set(cookie);

            // In ASP.NET Web Forms, Theme MUST be assigned during OnPreInit
            this.Theme = theme;

            base.OnPreInit(e);
        }
    }
}
