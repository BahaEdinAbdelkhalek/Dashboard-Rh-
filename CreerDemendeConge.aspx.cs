using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class CreerDemendeConge : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            DateDemande.Date = DateTime.Today;
            DateDemande.ReadOnly = true;
        }
    }

    protected void btnValidation_Click(object sender, EventArgs e)
    {
        try
        {
            DataLayerExperienceDataContext db = new DataLayerExperienceDataContext();

            int employeID = int.Parse(EmployeID.Text);
            DateTime dateDemande = DateDemande.Date;
            DateTime dateDebut = DateDebut.Date;
            DateTime dateFin = DateFin.Date;
            string typeConge = TypeConge.Text;
            string statut = Statut.Text;
            string decision = Decision.Text;

            db.INSERT_DEMANDE_CONGE(
                employeID,
                dateDemande,
                dateDebut,
                dateFin,
                typeConge,
                statut,
                decision
            );

            string script = @"
                
                if (window.parent && window.parent.SetSplitterPane) {
                    window.parent.SetSplitterPane('GestionConge.aspx');
                } else if (window.parent && window.parent.document.getElementById('Iframe1')) {
                    window.parent.document.getElementById('Iframe1').src = 'GestionConge.aspx';
                } else {
                    window.parent.location.href = 'Default.aspx';
                }
                
                if (window.parent && window.parent.popupWind) {
                    window.parent.popupWind.Hide();
                } else {
                    if (window.parent && window.parent.PopupEmployer) {
                        window.parent.PopupEmployer.Hide();
                    }
                }
            ";

            ClientScript.RegisterStartupScript(this.GetType(), "success", script, true);
        }
        catch (Exception ex)
        {
            ClientScript.RegisterStartupScript(this.GetType(), "error", $"alert('Erreur : {ex.Message.Replace("'", "\\'")}');", true);
        }
    }

}