using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Contact : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnValidation_Click(object sender, EventArgs e)
    {
        DataLayerExperienceDataContext Layer = new DataLayerExperienceDataContext();



        var req = (from p in Layer.CompteUtilisateur()
                   where p.login == Textlogin.Text & p.Password == Textmdp.Text 
                   select p).ToList();  
        var req1 = (from p in Layer.SELECT_ALL_INFO_ABOUT_EMPLOYE()
                    where p.login == Textlogin.Text & p.Password == Textmdp.Text & p.FonctionDescription == "ResponsableRh"
                    select p).ToList();
        if (!(req1.Count > 0))
        {
            Msg.Text = "Access denied. You are not part of RH.";
            Msg.Visible = true;
            return;

        }

        if ((req.Count > 0))
        {
            Page.Session["login"] = req[0].login;     
            Page.Session["password"] = req[0].Password;     
            Page.Session["matricule"] = req[0].login;
            Page.Session["UtilisateurSession"] = req[0].NomPrenom;

            // After successful login and user info retrieval
            var db = new DataLayerExperienceDataContext();
            var userInfo = db.SELECT_ALL_INFO_ABOUT_EMPLOYE()
                .FirstOrDefault(emp => emp.login == Textlogin.Text && emp.Password == Textmdp.Text);

            if (userInfo != null)
            {
                Session["matricule"] = userInfo.Matricule;
                Session["login"] = userInfo.login;
                // ... any other session variables
                // Redirect or show success
                Page.Response.Redirect("Default.aspx?ModuleID=10");
            }
            else
            {
                // Show error message
                Msg.Text = "Login failed. Please check your credentials.";
                Msg.Visible = true;
            }
        }
        else
        {

            Page.Response.Redirect("Contact.aspx");
          
        }
    }
}