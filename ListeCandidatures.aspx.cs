using System;
using System.Data;
using System.Data.SqlClient;
using System.Web;

public partial class ListeCandidatures : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void DownloadCV_Command(object sender, System.Web.UI.WebControls.CommandEventArgs e)
    {
        int applicationId;
        if (!int.TryParse(e.CommandArgument.ToString(), out applicationId))
            return;


        string connStr = System.Configuration.ConfigurationManager.ConnectionStrings["ErpAppConnectionString"].ConnectionString;

        using (SqlConnection conn = new SqlConnection(connStr))
        using (SqlCommand cmd = new SqlCommand(@"
            SELECT c.NomPrenom, c.CV
            FROM JobApplications ja
            INNER JOIN Candidates c ON ja.CandidateId = c.CandidateId
            WHERE ja.ApplicationId = @ApplicationId", conn))
        {
            cmd.Parameters.AddWithValue("@ApplicationId", applicationId);
            conn.Open();
            using (SqlDataReader reader = cmd.ExecuteReader())
            {
                if (reader.Read() && reader["CV"] != DBNull.Value)
                {
                    byte[] cvBytes = (byte[])reader["CV"];
                    string nomPrenom = reader["NomPrenom"].ToString();
                    string fileName = "CV_" + nomPrenom.Replace(" ", "_") + ".pdf";

                    HttpContext.Current.Response.Clear();
                    HttpContext.Current.Response.ContentType = "application/pdf";
                    HttpContext.Current.Response.AddHeader("Content-Disposition", "attachment; filename=" + fileName);
                    HttpContext.Current.Response.BinaryWrite(cvBytes);
                    HttpContext.Current.Response.End();
                }
            }
        }
    }
    protected void gridCandidates_CustomUnboundColumnData(object sender, DevExpress.Web.ASPxGridViewColumnDataEventArgs e)
    {
        if (e.Column.FieldName == "ScoreFormatted")
        {
            object scoreObj = e.GetListSourceFieldValue("Score");
            int score = 0;
            if (scoreObj != DBNull.Value && scoreObj != null)
                int.TryParse(scoreObj.ToString(), out score);

            e.Value = score.ToString() + "/100";
        }
    }
    protected void btnSaveApplication_Click(object sender, EventArgs e)
    {
        var cmbJob = formAddApplication.FindControl("cmbJob") as DevExpress.Web.ASPxComboBox;
        var txtNomPrenom = formAddApplication.FindControl("txtNomPrenom") as DevExpress.Web.ASPxTextBox;
        var txtEmail = formAddApplication.FindControl("txtEmail") as DevExpress.Web.ASPxTextBox;
        var txtTelephone = formAddApplication.FindControl("txtTelephone") as DevExpress.Web.ASPxTextBox;
        var txtFormation = formAddApplication.FindControl("txtFormation") as DevExpress.Web.ASPxTextBox;
        var spinExperience = formAddApplication.FindControl("spinExperience") as DevExpress.Web.ASPxSpinEdit;
        var txtCompetences = formAddApplication.FindControl("txtCompetences") as DevExpress.Web.ASPxTextBox;
        var txtSalaire = formAddApplication.FindControl("txtSalaire") as DevExpress.Web.ASPxTextBox;
        var uploadCV = formAddApplication.FindControl("uploadCV") as DevExpress.Web.ASPxUploadControl;
        var dateApp = formAddApplication.FindControl("dateApplication") as DevExpress.Web.ASPxDateEdit;
        var cmbStatut = formAddApplication.FindControl("cmbStatut") as DevExpress.Web.ASPxComboBox;
        var spinScore = formAddApplication.FindControl("spinScore") as DevExpress.Web.ASPxSpinEdit;
        var txtNotes = formAddApplication.FindControl("txtNotes") as DevExpress.Web.ASPxMemo;

        int jobId = cmbJob != null && cmbJob.Value != null ? Convert.ToInt32(cmbJob.Value) : 0;
        string nomPrenom = txtNomPrenom != null ? txtNomPrenom.Text.Trim() : "";
        string email = txtEmail != null ? txtEmail.Text.Trim() : "";
        string telephone = txtTelephone != null ? txtTelephone.Text.Trim() : "";
        string formation = txtFormation != null ? txtFormation.Text.Trim() : "";
        int experience = spinExperience != null && spinExperience.Value != null ? Convert.ToInt32(spinExperience.Value) : 0;
        string competences = txtCompetences != null ? txtCompetences.Text.Trim() : "";
        string salaire = txtSalaire != null ? txtSalaire.Text.Trim() : "";
        byte[] cvBytes = null;
        if (uploadCV != null && uploadCV.UploadedFiles.Length > 0 && uploadCV.UploadedFiles[0].ContentLength > 0)
        {
            using (var stream = uploadCV.UploadedFiles[0].FileContent)
            {
                cvBytes = new byte[uploadCV.UploadedFiles[0].ContentLength];
                stream.Read(cvBytes, 0, cvBytes.Length);
            }
        }
        DateTime applicationDate = dateApp != null && dateApp.Value != null ? (DateTime)dateApp.Value : DateTime.Now;
        string statut = cmbStatut != null && cmbStatut.Value != null ? cmbStatut.Value.ToString() : "";
        int score = spinScore != null && spinScore.Value != null ? Convert.ToInt32(spinScore.Value) : 0;
        string notes = txtNotes != null ? txtNotes.Text : "";

        int candidateId = 0;

        string connStr = System.Configuration.ConfigurationManager.ConnectionStrings["ErpAppConnectionString"].ConnectionString;
        using (SqlConnection conn = new SqlConnection(connStr))
        {
            conn.Open();


            using (SqlCommand checkCmd = new SqlCommand(
                "SELECT TOP 1 CandidateId FROM Candidates WHERE Email = @Email", conn))
            {
                checkCmd.Parameters.AddWithValue("@Email", email);

                object result = checkCmd.ExecuteScalar();
                if (result != null && result != DBNull.Value)
                {
                    candidateId = Convert.ToInt32(result);
                }
            }

            if (candidateId == 0)
            {
                using (SqlCommand insertCmd = new SqlCommand(
                    @"INSERT INTO Candidates 
                    (NomPrenom, Email, Telephone, Formation, Experience, Competences, Salaire, CV) 
                  OUTPUT INSERTED.CandidateId
                  VALUES (@NomPrenom, @Email, @Telephone, @Formation, @Experience, @Competences, @Salaire, @CV)", conn))
                {
                    insertCmd.Parameters.AddWithValue("@NomPrenom", nomPrenom);
                    insertCmd.Parameters.AddWithValue("@Email", email);
                    insertCmd.Parameters.AddWithValue("@Telephone", telephone);
                    insertCmd.Parameters.AddWithValue("@Formation", formation);
                    insertCmd.Parameters.AddWithValue("@Experience", experience);
                    insertCmd.Parameters.AddWithValue("@Competences", competences);
                    insertCmd.Parameters.AddWithValue("@Salaire", salaire);
                    insertCmd.Parameters.Add("@CV", System.Data.SqlDbType.VarBinary).Value = (object)cvBytes ?? DBNull.Value;

                    candidateId = Convert.ToInt32(insertCmd.ExecuteScalar());
                }
            }
            else if (cvBytes != null)
            {
                // Optionally update CV if a new one is uploaded for an existing candidate
                using (SqlCommand updateCmd = new SqlCommand(
                    "UPDATE Candidates SET CV = @CV WHERE CandidateId = @CandidateId", conn))
                {
                    updateCmd.Parameters.AddWithValue("@CV", cvBytes);
                    updateCmd.Parameters.AddWithValue("@CandidateId", candidateId);
                    updateCmd.ExecuteNonQuery();
                }
            }
        }


        SqlJobApplications.InsertParameters["JobId"].DefaultValue = jobId.ToString();
        SqlJobApplications.InsertParameters["CandidateId"].DefaultValue = candidateId.ToString();
        SqlJobApplications.InsertParameters["ApplicationDate"].DefaultValue = applicationDate.ToString("yyyy-MM-dd");
        SqlJobApplications.InsertParameters["Statut"].DefaultValue = statut;
        SqlJobApplications.InsertParameters["Score"].DefaultValue = score.ToString();
        SqlJobApplications.InsertParameters["Notes"].DefaultValue = notes;

        SqlJobApplications.Insert();
        gridCandidates.DataBind();
    }
    protected void gridCandidates_RowDataBound(object sender, DevExpress.Web.ASPxGridViewTableRowEventArgs e)
    {
        if (e.RowType == DevExpress.Web.GridViewRowType.Data)
        {
            object scoreObj = e.GetValue("Score");
            int score = 0;
            if (scoreObj != null && int.TryParse(scoreObj.ToString(), out score))
            {
                e.Row.Attributes["data-score"] = score.ToString();
            }
            else
            {
                e.Row.Attributes["data-score"] = "0";
            }
            e.Row.CssClass += " candidate-row";
        }
    }


}