using System.Data;
using System.Linq;

public static class StatHelper
{
    public static DataTable GetSalaryData()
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

    public static DataTable GetCongeData()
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

    public static DataTable GetCandidaturesData()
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
}