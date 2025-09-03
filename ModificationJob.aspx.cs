using System;
using System.Linq;
using System.Web.UI;

public partial class ModificationJob : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            int jobId;
            if (Request.QueryString["JobId"] != null && int.TryParse(Request.QueryString["JobId"], out jobId))
            {
                LoadJob(jobId);
            }
        }
    }

    private void LoadJob(int jobId)
    {
        DataLayerExperienceDataContext db = new DataLayerExperienceDataContext();
        var jobs = db.SELECT_ALL_JOBS();
        var job = jobs.Cast<SELECT_ALL_JOBSResult>().FirstOrDefault(j => j.JobId == jobId);
        if (job != null)
        {
            JobId.Value = job.JobId.ToString();
            JobTitle.Text = job.Titre;
            JobDescription.Text = job.Description;
            JobType.Value = job.TypeContrat;
            JobSalary.Text = job.Salaire;
            JobLocation.Text = job.Localisation;
            JobExpiration.Date = job.DateExpiration ?? DateTime.MinValue;
            JobSkills.Text = job.Competences;
            JobExperience.Text = job.Experience;
            JobStatus.Text = job.Statut;
        }
    }

    protected void btnValidation_Click(object sender, EventArgs e)
    {
        try
        {
            DataLayerExperienceDataContext db = new DataLayerExperienceDataContext();

            int jobId = int.Parse(JobId.Value);
            string titre = JobTitle.Text;
            string description = JobDescription.Text;
            string typeContrat = JobType.Text;
            string salaire = JobSalary.Text;
            string localisation = JobLocation.Text;
            DateTime? dateExpiration = JobExpiration.Value as DateTime?;
            string competences = JobSkills.Text;
            string experience = JobExperience.Text;
            string statut = JobStatus.Text;

            db.UPDATE_JOB(
                jobId,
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