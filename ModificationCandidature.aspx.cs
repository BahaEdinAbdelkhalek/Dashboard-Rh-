using System;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class ModificationCandidature : System.Web.UI.Page
{
    protected int ApplicationId
    {
        get
        {
            int id;
            int.TryParse(Request.QueryString["ApplicationId"], out id);
            return id;
        }
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack && ApplicationId > 0)
        {
            LoadCandidature();
        }
    }

    private void LoadCandidature()
    {
        string connStr = System.Configuration.ConfigurationManager.ConnectionStrings["ErpAppConnectionString"].ConnectionString;
        using (SqlConnection conn = new SqlConnection(connStr))
        using (SqlCommand cmd = new SqlCommand(@"
            SELECT ja.ApplicationId, ja.JobId, ja.CandidateId, ja.ApplicationDate, ja.Statut, ja.Score
            FROM JobApplications ja
            WHERE ja.ApplicationId = @ApplicationId", conn))
        {
            cmd.Parameters.AddWithValue("@ApplicationId", ApplicationId);
            conn.Open();
            using (SqlDataReader reader = cmd.ExecuteReader())
            {
                if (reader.Read())
                {
                    hiddenApplicationId.Value = reader["ApplicationId"].ToString();
                    hiddenJobId.Value = reader["JobId"].ToString();
                    hiddenCandidateId.Value = reader["CandidateId"].ToString();
                    hiddenApplicationDate.Value = reader["ApplicationDate"].ToString();
                    hiddenScore.Value = reader["Score"].ToString();
                    cmbStatut.Value = reader["Statut"].ToString();
                }
            }
        }
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        try
        {
            int applicationId = int.Parse(hiddenApplicationId.Value);
            int jobId = int.Parse(hiddenJobId.Value);
            int candidateId = int.Parse(hiddenCandidateId.Value);
            DateTime applicationDate = DateTime.Parse(hiddenApplicationDate.Value);
            int score = int.Parse(hiddenScore.Value);
            string statut = cmbStatut.Value?.ToString() ?? "";

            string connStr = System.Configuration.ConfigurationManager.ConnectionStrings["ErpAppConnectionString"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                using (SqlCommand cmd = new SqlCommand("UPDATE_JOBAPPLICATION", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@ApplicationId", applicationId);
                    cmd.Parameters.AddWithValue("@JobId", jobId);
                    cmd.Parameters.AddWithValue("@CandidateId", candidateId);
                    cmd.Parameters.AddWithValue("@ApplicationDate", applicationDate);
                    cmd.Parameters.AddWithValue("@Statut", statut);
                    cmd.Parameters.AddWithValue("@Score", score);
                    // Add other parameters if your SP requires them

                    cmd.ExecuteNonQuery();
                }
            }

            // On success:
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