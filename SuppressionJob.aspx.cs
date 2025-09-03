using System;
using System.Linq;
using System.Web.UI;

public partial class SuppressionJob : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadJobList();
        }
    }

    private void LoadJobList()
    {
        DataLayerExperienceDataContext db = new DataLayerExperienceDataContext();
        var jobs = db.SELECT_ALL_JOBS().Cast<SELECT_ALL_JOBSResult>().ToList();
        JobIdCombo.Items.Clear();
        foreach (var job in jobs)
        {
            string display = $"{job.JobId} - {job.Titre}";
            JobIdCombo.Items.Add(display, job.JobId.ToString());
        }
    }

    protected void btnValidation_Click(object sender, EventArgs e)
    {
        try
        {
            if (string.IsNullOrEmpty(JobIdCombo.Value?.ToString()))
                throw new Exception("Aucun job sélectionné.");

            int jobId = int.Parse(JobIdCombo.Value.ToString());
            DataLayerExperienceDataContext db = new DataLayerExperienceDataContext();
            db.DELETE_JOB(jobId);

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
            string errorScript = $"window.parent.ShowErrorPopup('Erreur lors de la suppression: {ex.Message.Replace("'", "\\'")}');";
            ClientScript.RegisterStartupScript(this.GetType(), "error", errorScript, true);
        }
    }
}