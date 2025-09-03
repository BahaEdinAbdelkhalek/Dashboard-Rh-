using System;
using System.Linq;

public partial class DetailCondidature : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
            LoadDetails();
    }

    private void LoadDetails()
    {
        int jobId, applicationId, candidateId;
        int.TryParse(Request.QueryString["JobId"], out jobId);
        int.TryParse(Request.QueryString["ApplicationId"], out applicationId);
        int.TryParse(Request.QueryString["CandidateId"], out candidateId);

        var db = new DataLayerExperienceDataContext();

        // Call the stored procedure with jobId (or null if not provided)
        var results = db.SELECT_ALL_JOBAPPLICATIONS(jobId == 0 ? (int?)null : jobId);

        // Filter by ApplicationId and CandidateId
        var detail = results.FirstOrDefault(r =>
            r.ApplicationId == applicationId &&
            r.CandidateId == candidateId
        );

        if (detail != null)
        {


            lblNomPrenom.Text = detail.NomPrenom ?? "";
            lblEmail.Text = detail.Email ?? "";
            lblTel.Text = detail.Telephone ?? "";
            lblFormation.Text = detail.Formation ?? "";
            lblCandidateExperience.Text = detail.CandidateExperience != null ? detail.CandidateExperience.ToString() : "";
            lblCandidateCompetences.Text = detail.CandidateCompetences ?? "";
            lblCandidateSalaire.Text = detail.CandidateSalaire != null ? detail.CandidateSalaire.ToString() : "";
            lnkCV.NavigateUrl = detail.CV != null ? "DownloadCV.ashx?CandidateId=" + detail.CandidateId : "";
            lnkCV.Text = detail.CV != null ? "Télécharger le CV" : "Aucun CV disponible";
            lblDateCandidature.Text = detail.DateCandidature.ToString("dd/MM/yyyy");
            lblApplicationStatut.Text = detail.ApplicationStatut ?? "";
            lblScore.Text = detail.Score != null ? detail.Score.ToString() : "";
            lblNotes.Text = detail.Notes ?? "";
        }
    }
}