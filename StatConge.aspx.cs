using System;
using System.Data;
using System.Linq;
using DevExpress.XtraCharts;

public partial class StatConge : System.Web.UI.Page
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
        var congeData = StatHelper.GetCongeData();

        // 1. Pie chart by type
        WebChartControlCongePie.Series.Clear();
        WebChartControlCongePie.Titles.Clear();
        Series seriesPie = new Series("Congés par type", ViewType.Pie);
        seriesPie.DataSource = congeData;
        seriesPie.ArgumentDataMember = "TypeConge";
        seriesPie.ValueDataMembers.AddRange("Count");

        // Add this line to customize the legend (shows type and value)
        seriesPie.LegendTextPattern = "{A}: {V}";

        WebChartControlCongePie.Series.Add(seriesPie);
        WebChartControlCongePie.Titles.Add(new ChartTitle() { Text = "Répartition des congés par type" });
        WebChartControlCongePie.DataBind();

        // 2. Bar chart by type
        WebChartControlCongeBar.Series.Clear();
        WebChartControlCongeBar.Titles.Clear();
        Series seriesBar = new Series("Congés par type", ViewType.Bar);
        seriesBar.DataSource = congeData;
        seriesBar.ArgumentDataMember = "TypeConge";
        seriesBar.ValueDataMembers.AddRange("Count");
        WebChartControlCongeBar.Series.Add(seriesBar);
        WebChartControlCongeBar.Titles.Add(new ChartTitle() { Text = "Nombre de congés par type" });
        WebChartControlCongeBar.DataBind();

        // 3. Congés par mois
        var db = new DataLayerExperienceDataContext();
        var demandes = db.SELECT_DEMANDE_CONGE();
        var monthData = demandes
            .GroupBy(d => d.DateDemande.ToString("yyyy-MM"))
            .Select(g => new { Mois = g.Key, Count = g.Count() })
            .OrderBy(g => g.Mois)
            .ToList();

        WebChartControlCongeMonth.Series.Clear();
        WebChartControlCongeMonth.Titles.Clear();
        Series seriesMonth = new Series("Congés par mois", ViewType.Bar);
        seriesMonth.DataSource = monthData;
        seriesMonth.ArgumentDataMember = "Mois";
        seriesMonth.ValueDataMembers.AddRange("Count");
        WebChartControlCongeMonth.Series.Add(seriesMonth);
        WebChartControlCongeMonth.Titles.Add(new ChartTitle() { Text = "Nombre de congés par mois" });
        WebChartControlCongeMonth.DataBind();
    }
}