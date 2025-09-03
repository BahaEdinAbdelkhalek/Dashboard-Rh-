using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using OfficeWebUI;

public partial class _Default : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        var Matricule = Page.Session["matricule"];
        var User = Page.Session["UtilisateurSession"];

        if (Matricule == null)
        {
            Page.Response.Redirect("Contact.aspx");
        }
        else
        {
            lblNomSession.InnerText = User.ToString();
        }

        DataLayerExperienceDataContext Layer = new DataLayerExperienceDataContext();

        if (Request.QueryString["showEmployees"] == "true")
        {
            LoadEmployeeList();
        }
    }

    private void LoadEmployeeList()
    {
        string script = @"
            <script type='text/javascript'>
                window.onload = function() {
                    SetSplitterPane('ListeRessource.aspx');
                };
            </script>";
        
        ClientScript.RegisterClientScriptBlock(this.GetType(), "LoadEmployees", script, false);
    }
}