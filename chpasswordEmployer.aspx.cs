using System;
using System.Web.UI;

public partial class chpasswordEmployer : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
    }

    protected void btnOKK_Click(object sender, EventArgs e)
    {
        string emailValue = email.Text.Trim();
        string matriculeValue = hfMatricule.Value;
        int matricule = int.Parse(hfMatricule.Value);
        if (string.IsNullOrEmpty(matriculeValue))
        {
            lblPopupMessage.Text = "Aucun Employer dispose cette email.";
            PopupMessage.ShowOnPageLoad = true;
            return;
        }

        string newPassword = GenerateRandomPassword(8);

        try
        {
            DataLayerExperienceDataContext layer = new DataLayerExperienceDataContext();
            layer.UPDATE_RH(matricule, emailValue, newPassword);

            SendPasswordByEmail(emailValue, newPassword);

            lblPopupMessage.Text = "Un nouveau mot de passe a été envoyé à votre email.";
            PopupMessage.ShowOnPageLoad = true;

            // Register the script to run when the popup OK button is clicked
            string script = @"
            document.addEventListener('DOMContentLoaded', function () {
                if (typeof btnPopupOk !== 'undefined') {
                    btnPopupOk.Click.AddHandler(function () {
                        if (window.parent && window.parent.SetSplitterPane) {
                            window.parent.SetSplitterPane('ListeRessource.aspx');
                        } else if (window.parent && window.parent.document.getElementById('Iframe1')) {
                            window.parent.document.getElementById('Iframe1').src = 'ListeRessource.aspx';
                        } else {
                            window.parent.location.href = 'Default.aspx';
                        }
                        if (window.parent && window.parent.popupWind) {
                            window.parent.popupWind.Hide();
                        } else if (window.parent && window.parent.PopupEmployer) {
                            window.parent.PopupEmployer.Hide();
                        }
                    });
                }
            });
        ";
            ClientScript.RegisterStartupScript(this.GetType(), "PopupOkScript", script, true);
        }
        catch (Exception ex)
        {
            lblPopupMessage.Text = "Erreur : " + ex.Message;
        }
      
    }

    private string GenerateRandomPassword(int length)
    {
        const string valid = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890";
        var res = new System.Text.StringBuilder();
        var rnd = new Random();
        while (0 < length--)
            res.Append(valid[rnd.Next(valid.Length)]);
        return res.ToString();
    }

    private void SendPasswordByEmail(string email, string password)
    {
        var mail = new System.Net.Mail.MailMessage();
        mail.To.Add(email);
        mail.Subject = "Votre nouveau mot de passe";
        mail.From = new System.Net.Mail.MailAddress("bahabahabaha2482003@gmail.com");
        mail.IsBodyHtml = true;

        mail.Body = @"
        <html>
        <head>
            <style>
                body {
                    font-family: 'Segoe UI', Arial, sans-serif;
                    background-color: #f3f2f1;
                    margin: 0;
                    padding: 0;
                }
                .container {
                    background: #fff;
                    max-width: 480px;
                    margin: 40px auto;
                    border-radius: 8px;
                    box-shadow: 0 2px 8px rgba(0,0,0,0.08);
                    padding: 32px 24px;
                    color: #323130;
                }
                .header {
                    font-size: 22px;
                    font-weight: 600;
                    color: #0078d4;
                    margin-bottom: 16px;
                }
                .content {
                    font-size: 16px;
                    margin-bottom: 24px;
                }
                .password-box {
                    background: #e1ecf4;
                    color: #005a9e;
                    font-size: 18px;
                    font-weight: bold;
                    padding: 12px 16px;
                    border-radius: 4px;
                    display: inline-block;
                    margin-bottom: 24px;
                }
                .footer {
                    font-size: 13px;
                    color: #605e5c;
                    margin-top: 32px;
                    border-top: 1px solid #edebe9;
                    padding-top: 16px;
                }
            </style>
        </head>
        <body>
            <div class='container'>
                <div class='header'>Réinitialisation du mot de passe</div>
                <div class='content'>
                    Bonjour,<br><br>
                    Votre nouveau mot de passe est :
                </div>
                <div class='password-box'>" + password + @"</div>
                <div class='content'>
                    Merci de le changer après votre première connexion.<br><br>
                    Cordialement,<br>
                    L'équipe RH
                </div>
                <div class='footer'>
                    Ceci est un message automatique, merci de ne pas répondre.
                </div>
            </div>
        </body>
        </html>
        ";

        var smtp = new System.Net.Mail.SmtpClient("smtp.gmail.com", 587);
        smtp.EnableSsl = true;
        smtp.Credentials = new System.Net.NetworkCredential("bahabahabaha2482003@gmail.com", "lrkp awcl ifwg evuv\r\n"); 

        smtp.Send(mail);
    }
}