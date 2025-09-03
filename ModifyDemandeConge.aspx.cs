using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class ModifyDemandeConge : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
        
            string demandeCongeId = Request.QueryString["DemandeCongeID"];
            string employeId = Request.QueryString["EmployeID"];
            string dateDemande = Request.QueryString["DateDemande"];
            string dateDebut = Request.QueryString["DateDebut"];
            string dateFin = Request.QueryString["DateFin"];
            string typeConge = Request.QueryString["TypeConge"];
            string statut = Request.QueryString["Statut"];
            string decision = Request.QueryString["Decision"];

            if (!string.IsNullOrEmpty(employeId))
                EmployeID.Text = employeId;

            if (!string.IsNullOrEmpty(dateDemande))
                DateDemande.Date = DateTime.Today;
           
                

            if (!string.IsNullOrEmpty(dateDebut))
                DateDebut.Date = DateTime.Parse(dateDebut);
            if (!string.IsNullOrEmpty(dateFin))
                DateFin.Date = DateTime.Parse(dateFin);
            if (!string.IsNullOrEmpty(typeConge))
                TypeConge.Value = typeConge;
            if (!string.IsNullOrEmpty(statut))
                Statut.Value = statut;
            if (!string.IsNullOrEmpty(decision))
                Decision.Text = decision;

            if (!string.IsNullOrEmpty(demandeCongeId))
                ViewState["DemandeCongeID"] = demandeCongeId;
        }
    }

    protected void btnValidation_Click(object sender, EventArgs e)
    {
        try
        {
            DataLayerExperienceDataContext db = new DataLayerExperienceDataContext();

            string demandeCongeId = Request.QueryString["DemandeCongeID"];
            int demandeCongeID = int.Parse(demandeCongeId);

            int employeID = int.Parse(EmployeID.Text);
            DateTime dateDemande = DateDemande.Date;
            DateTime dateDebut = DateDebut.Date;
            DateTime dateFin = DateFin.Date;
            string typeConge = TypeConge.Text;
            string statut = Statut.Text;
            string decision = Decision.Text;

            
            int result = db.UPDATE_DEMANDE_CONGE(
                demandeCongeID,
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