using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Test : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void ClbckDetailIntervention_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
    {

          var id = Convert.ToInt32(GrdPrpAdministratif.GetRowValues(GrdPrpAdministratif.FocusedRowIndex, "Id"));
                             


        DataLayerExperienceDataContext Layer = new DataLayerExperienceDataContext();

        var idAp = Convert.ToInt32(e.Parameter);


        var req = (from q in Layer.CompteUtilisateur() select q).ToList();

        if (req.Count() > 0)
        {

        }
        ClbckDetailIntervention.DataBind();
    }
}