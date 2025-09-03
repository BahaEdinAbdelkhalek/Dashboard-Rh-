using System;
using System.Data;
using System.Linq;
using DevExpress.XtraCharts;

public partial class Pagehomes : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindCharts("Bar");
        }
    }

    private DataTable GetSalaryData()
    {
        var db = new DataLayerExperienceDataContext();
        var employees = db.SELECT_ALL_INFO_ABOUT_EMPLOYE();

        DataTable dt = new DataTable();
        dt.Columns.Add("Function", typeof(string));
        dt.Columns.Add("Role", typeof(string));
        dt.Columns.Add("Salary", typeof(decimal));

        foreach (var emp in employees)
        {
            dt.Rows.Add(
                emp.FonctionDescription ?? "N/A",
                emp.RoleDescription ?? "N/A",
                emp.SalaireDeBase ?? 0
            );
        }

        return dt;
    }

    private DataTable GetCongeData()
    {
        var db = new DataLayerExperienceDataContext();
        var demandes = db.SELECT_DEMANDE_CONGE();

        DataTable dt = new DataTable();
        dt.Columns.Add("TypeConge", typeof(string));
        dt.Columns.Add("Count", typeof(int));

        var grouped = demandes
            .GroupBy(d => d.TypeConge ?? "Inconnu")
            .Select(g => new { TypeConge = g.Key, Count = g.Count() });

        foreach (var item in grouped)
        {
            dt.Rows.Add(item.TypeConge, item.Count);
        }

        return dt;
    }

    private DataTable GetCandidaturesData()
    {
        var db = new DataLayerExperienceDataContext();
        var jobs = db.SELECT_ALL_JOBS();

        DataTable dt = new DataTable();
        dt.Columns.Add("Titre", typeof(string));
        dt.Columns.Add("NombreCandidatures", typeof(int));

        foreach (var job in jobs)
        {
            dt.Rows.Add(job.Titre ?? "Inconnu", job.NombreCandidatures);
        }

        return dt;
    }

    private void BindCharts(string chartType)
    {
        // 1. Salaire moyen par Fonction
        var data = GetSalaryData();
        var fonctionData = data.AsEnumerable()
            .GroupBy(r => r.Field<string>("Function"))
            .Select(g => new
            {
                Fonction = g.Key,
                Salaire = (decimal)Math.Ceiling(g.Average(r => r.Field<decimal>("Salary")))
            }).ToList();

        WebChartControlFonction.Series.Clear();
        Series seriesFonction = new Series("Salaire moyen par Fonction", chartType == "Line" ? ViewType.Line : ViewType.Bar);
        seriesFonction.DataSource = fonctionData;
        seriesFonction.ArgumentDataMember = "Fonction";
        seriesFonction.ValueDataMembers.AddRange("Salaire");
        seriesFonction.View.Color = System.Drawing.Color.DarkOrange; // Pink
        WebChartControlFonction.Series.Add(seriesFonction);
        WebChartControlFonction.Titles.Clear();
        WebChartControlFonction.Titles.Add(new ChartTitle() { Text = "Salaire moyen par Fonction" });
        ((XYDiagram)WebChartControlFonction.Diagram).AxisX.Title.Text = "Fonction";
        ((XYDiagram)WebChartControlFonction.Diagram).AxisY.Title.Text = "Salaire (€)";
        ((XYDiagram)WebChartControlFonction.Diagram).AxisX.Title.Visibility = DevExpress.Utils.DefaultBoolean.True;
        ((XYDiagram)WebChartControlFonction.Diagram).AxisY.Title.Visibility = DevExpress.Utils.DefaultBoolean.True;

        // 2. Salaire moyen par Rôle
        var roleData = data.AsEnumerable()
            .GroupBy(r => r.Field<string>("Role"))
            .Select(g => new
            {
                Role = g.Key,
                Salaire = (decimal)Math.Ceiling(g.Average(r => r.Field<decimal>("Salary")))
            }).ToList();

        WebChartControlRole.Series.Clear();
        Series seriesRole = new Series("Salaire moyen par Rôle", chartType == "Line" ? ViewType.Line : ViewType.Bar);
        seriesRole.DataSource = roleData;
        seriesRole.ArgumentDataMember = "Role";
        seriesRole.ValueDataMembers.AddRange("Salaire");
        seriesRole.View.Color = System.Drawing.Color.SkyBlue; // Blue
        WebChartControlRole.Series.Add(seriesRole);
        WebChartControlRole.Titles.Clear();
        WebChartControlRole.Titles.Add(new ChartTitle() { Text = "Salaire moyen par Rôle" });
        ((XYDiagram)WebChartControlRole.Diagram).AxisX.Title.Text = "Rôle";
        ((XYDiagram)WebChartControlRole.Diagram).AxisY.Title.Text = "Salaire (€)";
        ((XYDiagram)WebChartControlRole.Diagram).AxisX.Title.Visibility = DevExpress.Utils.DefaultBoolean.True;
        ((XYDiagram)WebChartControlRole.Diagram).AxisY.Title.Visibility = DevExpress.Utils.DefaultBoolean.True;

        // 3. Nombre de congés par type (Pie)
        var congeData = GetCongeData();
        WebChartControlConge.Series.Clear();
        Series seriesConge = new Series("Congés par type", ViewType.Pie);
        seriesConge.DataSource = congeData;
        seriesConge.ArgumentDataMember = "TypeConge";
        seriesConge.ValueDataMembers.AddRange("Count");
        seriesConge.LegendTextPattern = "{A}";
        WebChartControlConge.Series.Add(seriesConge);
        WebChartControlConge.Titles.Clear();
        WebChartControlConge.Titles.Add(new ChartTitle() { Text = "Répartition des congés par type" });
        WebChartControlConge.Legend.Visibility = DevExpress.Utils.DefaultBoolean.True;

        // 4. Nombre de candidatures par offre d'emploi (Bar/Line)
        var candidaturesData = GetCandidaturesData();
        WebChartControlCandidatures.Series.Clear();
        Series seriesCandidatures = new Series("Candidatures par offre", chartType == "Line" ? ViewType.Line : ViewType.Bar);
        seriesCandidatures.DataSource = candidaturesData;
        seriesCandidatures.ArgumentDataMember = "Titre";
        seriesCandidatures.ValueDataMembers.AddRange("NombreCandidatures");
        seriesCandidatures.View.Color = System.Drawing.Color.SkyBlue; // Blue
        WebChartControlCandidatures.Series.Add(seriesCandidatures);
        WebChartControlCandidatures.Titles.Clear();
        WebChartControlCandidatures.Titles.Add(new ChartTitle() { Text = "Nombre de candidatures par offre d'emploi" });
        ((XYDiagram)WebChartControlCandidatures.Diagram).AxisX.Title.Text = "Offre d'emploi";
        ((XYDiagram)WebChartControlCandidatures.Diagram).AxisY.Title.Text = "Nombre de candidatures";
        ((XYDiagram)WebChartControlCandidatures.Diagram).AxisX.Title.Visibility = DevExpress.Utils.DefaultBoolean.True;
        ((XYDiagram)WebChartControlCandidatures.Diagram).AxisY.Title.Visibility = DevExpress.Utils.DefaultBoolean.True;

        // DataBind all
        WebChartControlFonction.DataBind();
        WebChartControlRole.DataBind();
        WebChartControlConge.DataBind();
        WebChartControlCandidatures.DataBind();
    }

    protected void cbChartType_SelectedIndexChanged(object sender, EventArgs e)
    {
        string chartType = cbChartType.Value.ToString();
        BindCharts(chartType);
    }
}
