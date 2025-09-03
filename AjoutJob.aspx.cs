using System;
using System.Web.UI;

public partial class AjoutJob : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
    }

    protected void btnValidation_Click(object sender, EventArgs e)
    {
        try
        {
            DataLayerExperienceDataContext db = new DataLayerExperienceDataContext();

            string titre = JobTitle.Text;
            string description = JobDescription.Text;
            string typeContrat = JobType.Text;
            string salaire = JobSalary.Text;
            string localisation = JobLocation.Text;
            DateTime? dateExpiration = JobExpiration.Value as DateTime?;
            string competences = JobSkills.Text;
            string experience = JobExperience.Text;
            string statut = JobStatus.Text;

            db.INSERT_JOB(
                titre,
                description,
                typeContrat,
                salaire,
                localisation,
                dateExpiration,
                competences,
                experience,
                statut
            );

            string script = @"
                if (window.parent && window.parent.SetSplitterPane) {
                    window.parent.SetSplitterPane('ListJobs.aspx');
                } else if (window.parent && window.parent.document.getElementById('Iframe1')) {
                    window.parent.document.getElementById('Iframe1').src = 'ListJobs.aspx';
                } else {
                    window.parent.location.href = 'Default.aspx';
                }
                if (window.parent && window.parent.popupWind) {
                    window.parent.popupWind.Hide();
                }
            ";
            ClientScript.RegisterStartupScript(this.GetType(), "success", script, true);
        }
        catch (Exception ex)
        {
            string errorScript = $"window.parent.ShowErrorPopup('Erreur : {ex.Message.Replace("'", "\\'")}');";
            ClientScript.RegisterStartupScript(this.GetType(), "error", errorScript, true);
        }
    }
}