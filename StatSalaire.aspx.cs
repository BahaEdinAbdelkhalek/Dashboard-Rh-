using System;
using System.Data;
using System.Linq;
using DevExpress.XtraCharts;

public partial class StatSalaire : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindCharts();
        }
    }

    private void BindCharts()
    {
        var data = StatHelper.GetSalaryData();

        // 1. Salaire moyen par Fonction
        var fonctionData = data.AsEnumerable()
            .GroupBy(r => r.Field<string>("Function"))
            .Select(g => new
            {
                Fonction = g.Key,
                Salaire = (decimal)Math.Ceiling(g.Average(r => r.Field<decimal>("Salary")))
            }).ToList();

        WebChartControlFonction.Series.Clear();
        Series seriesFonction = new Series("Salaire moyen par Fonction", ViewType.Bar);
        seriesFonction.DataSource = fonctionData;
        seriesFonction.ArgumentDataMember = "Fonction";
        seriesFonction.ValueDataMembers.AddRange("Salaire");
        WebChartControlFonction.Series.Add(seriesFonction);
        WebChartControlFonction.DataBind();
        WebChartControlFonction.Titles.Clear();
        WebChartControlFonction.Titles.Add(new ChartTitle() { Text = "Salaire moyen par Fonction" });

        // 2. Salaire moyen par Rôle
        var roleData = data.AsEnumerable()
            .GroupBy(r => r.Field<string>("Role"))
            .Select(g => new
            {
                Role = g.Key,
                Salaire = (decimal)Math.Ceiling(g.Average(r => r.Field<decimal>("Salary")))
            }).ToList();

        WebChartControlRole.Series.Clear();
        Series seriesRole = new Series("Salaire moyen par Rôle", ViewType.Bar);
        seriesRole.DataSource = roleData;
        seriesRole.ArgumentDataMember = "Role";
        seriesRole.ValueDataMembers.AddRange("Salaire");
        WebChartControlRole.Series.Add(seriesRole);
        WebChartControlRole.DataBind();
        WebChartControlRole.Titles.Clear();
        WebChartControlRole.Titles.Add(new ChartTitle() { Text = "Salaire moyen par Rôle" });

        // 3. Salaire total par Fonction
        var totalSalaireData = data.AsEnumerable()
            .GroupBy(r => r.Field<string>("Function"))
            .Select(g => new
            {
                Fonction = g.Key,
                SalaireTotal = g.Sum(r => r.Field<decimal>("Salary"))
            }).ToList();

        WebChartControlTotalSalaire.Series.Clear();
        Series seriesTotalSalaire = new Series("Salaire total par Fonction", ViewType.Bar);
        seriesTotalSalaire.DataSource = totalSalaireData;
        seriesTotalSalaire.ArgumentDataMember = "Fonction";
        seriesTotalSalaire.ValueDataMembers.AddRange("SalaireTotal");
        WebChartControlTotalSalaire.Series.Add(seriesTotalSalaire);
        WebChartControlTotalSalaire.DataBind();
        WebChartControlTotalSalaire.Titles.Clear();
        WebChartControlTotalSalaire.Titles.Add(new ChartTitle() { Text = "Salaire total par Fonction" });

        // 4. Nombre d’employés par Fonction
        var countFonctionData = data.AsEnumerable()
            .GroupBy(r => r.Field<string>("Function"))
            .Select(g => new
            {
                Fonction = g.Key,
                Count = g.Count()
            }).ToList();

        WebChartControlCountFonction.Series.Clear();
        Series seriesCountFonction = new Series("Nombre d’employés par Fonction", ViewType.Bar);
        seriesCountFonction.DataSource = countFonctionData;
        seriesCountFonction.ArgumentDataMember = "Fonction";
        seriesCountFonction.ValueDataMembers.AddRange("Count");
        WebChartControlCountFonction.Series.Add(seriesCountFonction);
        WebChartControlCountFonction.DataBind();
        WebChartControlCountFonction.Titles.Clear();
        WebChartControlCountFonction.Titles.Add(new ChartTitle() { Text = "Nombre d’employés par Fonction" });
    }
}