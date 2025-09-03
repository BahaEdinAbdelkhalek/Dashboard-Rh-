using System;
using System.Linq;
using System.Web.UI;

public partial class ChangMotsPass : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack && (Session["matricule"] == null || Session["login"] == null))
            Response.Redirect("~/Login.aspx");
    }

    protected void CallbackChangePass_Callback(object s, DevExpress.Web.CallbackEventArgs e)
    {
        string debug = "";
        CallbackChangePass.JSProperties["cp_Inser"] = "Error";

        int? matricule = Session["matricule"] as int?;
        string login = Session["login"] as string;

        debug += $"Session: matricule={matricule}, login={login} | ";

        string oldPwd = (txtOldPassword.Text ?? "").Trim();
        string newPwd = (PasswordTextbox.Text ?? "").Trim();
        string confirmPwd = (PasswordConfirmTextbox.Text ?? "").Trim();

        debug += $"Input: oldPwd={oldPwd}, newPwd={newPwd}, confirmPwd={confirmPwd} | ";

        if (matricule == null || string.IsNullOrEmpty(login))
        {
            Msg.Text = "Session expired.";
            CallbackChangePass.JSProperties["cp_Debug"] = debug + "Session error";
            return;
        }
        if (string.IsNullOrEmpty(oldPwd) || string.IsNullOrEmpty(newPwd) || string.IsNullOrEmpty(confirmPwd))
        {
            Msg.Text = "All fields required.";
            CallbackChangePass.JSProperties["cp_Debug"] = debug + "Empty fields";
            return;
        }
        if (newPwd != confirmPwd)
        {
            Msg.Text = "New password and confirmation do not match.";
            CallbackChangePass.JSProperties["cp_Debug"] = debug + "Mismatch";
            return;
        }
        if (oldPwd == newPwd)
        {
            Msg.Text = "Please choose a password you haven't used before.";
            CallbackChangePass.JSProperties["cp_Debug"] = debug + "Reuse";
            return;
        }

        using (var db = new DataLayerExperienceDataContext())
        {
            var user = db.SELECT_ALL_INFO_ABOUT_EMPLOYE().FirstOrDefault(x => x.Matricule == matricule.Value);
            debug += user == null
                ? "DB: user not found | "
                : $"DB: user.Matricule={user.Matricule}, user.login={user.login}, user.Password={user.Password} | ";

            if (user == null)
            {
                Msg.Text = "User not found.";
                CallbackChangePass.JSProperties["cp_Debug"] = debug + "User not found";
                return;
            }
            if ((user.Password ?? "").Trim() != oldPwd)
            {
                Msg.Text = "Old password is incorrect.";
                CallbackChangePass.JSProperties["cp_Debug"] = debug + "Old password wrong";
                return;
            }

            int updateResult = db.UPDATE_RH(user.Matricule, user.login.Trim(), newPwd);
            debug += $"DB: updateResult={updateResult} | ";

            if (updateResult <= 0)
            {
                Msg.Text = "Password update failed.";
                CallbackChangePass.JSProperties["cp_Debug"] = debug + "Update failed";
                return;
            }

            var userAfter = db.SELECT_ALL_INFO_ABOUT_EMPLOYE().FirstOrDefault(x => x.Matricule == matricule.Value);
            debug += userAfter == null
                ? "DB: userAfter not found | "
                : $"DB: userAfter.Password={userAfter.Password} | ";

            if ((userAfter?.Password ?? "").Trim() != newPwd)
            {
                Msg.Text = "Password update did not persist. Please try again.";
                CallbackChangePass.JSProperties["cp_Debug"] = debug + "Update not persisted";
                return;
            }
        }

        Session["password"] = newPwd;
        Msg.Text = "Password changed.";
        txtOldPassword.Text = "";
        PasswordTextbox.Text = "";
        PasswordConfirmTextbox.Text = "";
        CallbackChangePass.JSProperties["cp_Inser"] = "add";
        CallbackChangePass.JSProperties["cp_Debug"] = debug + "Success";
        CallbackChangePass.JSProperties["cp_SuccessScript"] = @"
            if(window.parent && window.parent.location) {
                window.parent.location.reload();
            } else {
                window.location.reload();
            }
        ";
    }
    protected void btnValidation_Click(object sender, EventArgs e)
    {
        ScriptManager.RegisterStartupScript(this, GetType(), "x", "popupValidation.Hide();", true);
    }
}