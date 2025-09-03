using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Text;

public partial class SuppressionEmployer : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadMatriculeList();
        }
    }

    
    protected void btnValidation_Click(object sender, EventArgs e)
    {
        try
        {
            DataLayerExperienceDataContext Layer = new DataLayerExperienceDataContext();
            int matricule = Convert.ToInt32(NouveauMatricule.Text); 

            Layer.DELETE_EMPLOYE(matricule);

            string script = @"
                
                if (window.parent && window.parent.SetSplitterPane) {
                    window.parent.SetSplitterPane('ListeRessource.aspx');
                } else if (window.parent && window.parent.document.getElementById('Iframe1')) {
                    window.parent.document.getElementById('Iframe1').src = 'ListeRessource.aspx';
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
            string errorScript = $"window.parent.ShowErrorPopup('Erreur lors de la suppression: {ex.Message.Replace("'", "\\'")}');";
            ClientScript.RegisterStartupScript(this.GetType(), "error", errorScript, true);
        }
    }

    private void LoadMatriculeList()
    {
        try
        {
            DataLayerExperienceDataContext Layer = new DataLayerExperienceDataContext();
            var matricules = Layer.CompteUtilisateur().Select(x => x.Matricule).ToList();
            
            StringBuilder matriculeArray = new StringBuilder();
            matriculeArray.Append("[");
            for (int i = 0; i < matricules.Count; i++)
            {
                matriculeArray.Append(matricules[i].ToString());
                if (i < matricules.Count - 1)
                {
                    matriculeArray.Append(",");
                }
            }
            matriculeArray.Append("]");

            string script = $@"
                window.onload = function() {{
                    window.availableMatricules = {matriculeArray.ToString()};
                    console.log('Matricules loaded:', window.availableMatricules);
                    console.log('Type of first matricule:', typeof window.availableMatricules[0]);
                }};
            ";
            ClientScript.RegisterStartupScript(this.GetType(), "MatriculeList", script, true);
        }
        catch (Exception ex)
        {
            string errorScript = @"
                window.onload = function() {
                    window.availableMatricules = [];
                    console.log('Error loading matricules:', '" + ex.Message.Replace("'", "\\'") + @"');
                };
            ";
            ClientScript.RegisterStartupScript(this.GetType(), "MatriculeList", errorScript, true);
        }
    }
}