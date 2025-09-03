using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using System.Configuration;
using DevExpress.Web;

public partial class GestionConge : System.Web.UI.Page
{
    private Dictionary<string, string> matriculeToNomPrenom;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadMatriculeDictionary();
            BindEmployeeConge();
        }
    }

    private void LoadMatriculeDictionary()
    {
        matriculeToNomPrenom = new Dictionary<string, string>();
        string connStr = ConfigurationManager.ConnectionStrings["ErpAppConnectionString"].ConnectionString;
        using (SqlConnection conn = new SqlConnection(connStr))
        using (SqlCommand cmd = new SqlCommand("CompteUtilisateur", conn))
        {
            cmd.CommandType = CommandType.StoredProcedure;
            conn.Open();
            using (SqlDataReader reader = cmd.ExecuteReader())
            {
                while (reader.Read())
                {
                    string matricule = reader["Matricule"].ToString();
                    string nomPrenom = reader["NomPrenom"].ToString();
                    if (!matriculeToNomPrenom.ContainsKey(matricule))
                        matriculeToNomPrenom.Add(matricule, nomPrenom);
                }
            }
        }
    }

    private void BindEmployeeConge()
    {
        var dt = GetAllEmployeeConge();
        GridViewEmployes.DataSource = dt;
        GridViewEmployes.DataBind();
    }

    private DataTable GetAllEmployeeConge()
    {
        using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["ErpAppConnectionString"].ConnectionString))
        using (SqlCommand cmd = new SqlCommand("SELECT_DEMANDE_CONGE", conn))
        {
            cmd.CommandType = CommandType.StoredProcedure;
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            return dt;
        }
    }

    // DevExpress: Custom display for NomPrenom column
    protected void GridViewEmployes_CustomColumnDisplayText(object sender, ASPxGridViewColumnDisplayTextEventArgs e)
    {
        if (e.Column.FieldName == "NomPrenom")
        {
            // Get EmployeID for the current row
            object employeIdObj = GridViewEmployes.GetRowValuesByKeyValue(e.GetFieldValue("DemandeCongeID"), "EmployeID");
            string employeId = employeIdObj != null ? employeIdObj.ToString() : null;

            string nomPrenom = "";
            if (!string.IsNullOrEmpty(employeId) && matriculeToNomPrenom != null && matriculeToNomPrenom.TryGetValue(employeId, out nomPrenom))
            {
                e.DisplayText = nomPrenom;
            }
            else
            {
                e.DisplayText = string.Empty;
            }
        }
    }
    protected void GridViewEmployes_CustomUnboundColumnData(object sender, ASPxGridViewColumnDataEventArgs e)
    {
        if (e.Column.FieldName == "NomPrenom")
        {
            string employeId = e.GetListSourceFieldValue("EmployeID")?.ToString();
            string nomPrenom = "";
            if (!string.IsNullOrEmpty(employeId) && matriculeToNomPrenom != null && matriculeToNomPrenom.TryGetValue(employeId, out nomPrenom))
            {
                e.Value = nomPrenom;
            }
            else
            {
                e.Value = string.Empty;
            }
        }
    }
}