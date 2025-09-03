using System;
using System.Data;
using System.Linq;
using DevExpress.XtraCharts;

public partial class StatOffreEmploi : System.Web.UI.Page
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
        var candidaturesData = StatHelper.GetCandidaturesData();
        WebChartControlCandidaturesBar.Series.Clear();
        WebChartControlCandidaturesBar.Titles.Clear();
        Series seriesBar = new Series("Candidatures par offre", ViewType.Bar);
        seriesBar.DataSource = candidaturesData;
        seriesBar.ArgumentDataMember = "Titre";
        seriesBar.ValueDataMembers.AddRange("NombreCandidatures");
        WebChartControlCandidaturesBar.Series.Add(seriesBar);
        WebChartControlCandidaturesBar.Titles.Add(new ChartTitle() { Text = "Candidatures par offre" });
        WebChartControlCandidaturesBar.DataBind();

        var top5 = candidaturesData.AsEnumerable()
            .OrderByDescending(r => r.Field<int>("NombreCandidatures"))
            .Take(5)
            .Select(r => new
            {
                Titre = r.Field<string>("Titre"),
                NombreCandidatures = r.Field<int>("NombreCandidatures")
            }).ToList();

        WebChartControlCandidaturesTop5.Series.Clear();
        WebChartControlCandidaturesTop5.Titles.Clear();
        Series seriesTop5 = new Series("Top 5 offres", ViewType.Bar);
        seriesTop5.DataSource = top5;
        seriesTop5.ArgumentDataMember = "Titre";
        seriesTop5.ValueDataMembers.AddRange("NombreCandidatures");
        WebChartControlCandidaturesTop5.Series.Add(seriesTop5);
        WebChartControlCandidaturesTop5.Titles.Add(new ChartTitle() { Text = "Top 5 offres avec le plus de candidatures" });
        WebChartControlCandidaturesTop5.DataBind();

        var db = new DataLayerExperienceDataContext();
        var jobs = db.SELECT_ALL_JOBS();
        var statusData = jobs
            .GroupBy(j => string.IsNullOrEmpty(j.Statut) ? "Inconnu" : j.Statut)
            .Select(g => new { Statut = g.Key, Count = g.Count() })
            .ToList();

        WebChartControlOfferStatus.Series.Clear();
        WebChartControlOfferStatus.Titles.Clear();
        Series seriesStatus = new Series("Offres par statut", ViewType.Pie);
        seriesStatus.DataSource = statusData;
        seriesStatus.ArgumentDataMember = "Statut";
        seriesStatus.ValueDataMembers.AddRange("Count");

        seriesStatus.LegendTextPattern = "{A}: {V}";

        WebChartControlOfferStatus.Series.Add(seriesStatus);
        WebChartControlOfferStatus.Titles.Add(new ChartTitle() { Text = "Répartition des offres par statut" });
        WebChartControlOfferStatus.DataBind();

        var formationData = db.SELECT_CONDIDAT_PAR_FORMATION().ToList();

        WebChartControlCandidatesByFormation.Series.Clear();
        WebChartControlCandidatesByFormation.Titles.Clear();
        Series seriesFormation = new Series("Candidats par formation", ViewType.Pie);
        seriesFormation.DataSource = formationData;
        seriesFormation.ArgumentDataMember = "Formation";
        seriesFormation.ValueDataMembers.AddRange("Count");

        seriesFormation.LegendTextPattern = "{A}: {V}";

        WebChartControlCandidatesByFormation.Series.Add(seriesFormation);
        WebChartControlCandidatesByFormation.Titles.Add(new ChartTitle() { Text = "Répartition des candidats par formation" });
        WebChartControlCandidatesByFormation.DataBind();

 
    }
}