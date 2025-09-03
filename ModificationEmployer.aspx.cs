using DevExpress.Web;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class ModificationEmployer : System.Web.UI.Page
{
    private byte[] uploadedPhotoData = null;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadMatriculeList();
        }

    }
    protected void uploadPhoto_FileUploadComplete(object sender, FileUploadCompleteEventArgs e)
    {
        try
        {
            string[] allowedExtensions = { ".jpg", ".jpeg", ".png", ".gif", ".bmp" };

            string fileExtension = Path.GetExtension(e.UploadedFile.FileName)?.ToLowerInvariant();

            if (!allowedExtensions.Any(ext => ext.Equals(fileExtension, StringComparison.OrdinalIgnoreCase)))
            {
                e.ErrorText = "Veuillez sélectionner un fichier image valide (JPG, JPEG, PNG, GIF, BMP).";
                e.IsValid = false;
                return;
            }

            if (e.UploadedFile.ContentLength > 5242880)
            {
                e.ErrorText = "La taille du fichier ne doit pas dépasser 5 MB.";
                e.IsValid = false;
                return;
            }

            string[] allowedMimeTypes = { "image/jpeg", "image/png", "image/gif", "image/bmp" };

            if (!allowedMimeTypes.Contains(e.UploadedFile.ContentType))
            {
                e.ErrorText = "Type de fichier non autorisé.";
                e.IsValid = false;
                return;
            }

            if (e.UploadedFile.ContentLength > 0)
            {
                using (BinaryReader br = new BinaryReader(e.UploadedFile.FileContent))
                {
                    uploadedPhotoData = br.ReadBytes((int)e.UploadedFile.ContentLength);
                }

                hiddenPhotoData.Value = Convert.ToBase64String(uploadedPhotoData);

                e.IsValid = true;
            }
        }
        catch (Exception ex)
        {
            e.ErrorText = "Erreur lors du téléchargement : " + ex.Message;
            e.IsValid = false;
        }
    }

    protected void btnValidation_Click(object sender, EventArgs e)
    {
        try
        {
            DataLayerExperienceDataContext Layer = new DataLayerExperienceDataContext();
             int matricule = NouveauMatricule.Value != null ? Convert.ToInt32(NouveauMatricule.Value) : 0;

            string NomPrenom = NouveauNomPrenom.Text;
            int Tel = NouveauTel.Value != null ? Convert.ToInt32(NouveauTel.Value) : 0;
            string Email = NouveauEmail.Text;
            string adresse = NouveauAdresse.Text;
            int Fonction = NouveauFonction.Value != null ? Convert.ToInt32(NouveauFonction.Value) : 0;
            int Role = NouveauRole.Value != null ? Convert.ToInt32(NouveauRole.Value) : 0;

            int? SalaireDeBase = null;
            if (NouveauSalaireDeBase.Value != null)
            {
                decimal salaireDecimal;
                if (decimal.TryParse(NouveauSalaireDeBase.Value.ToString(), out salaireDecimal))
                {
                    SalaireDeBase = (int)salaireDecimal;
                }
            }

            string TypeDeContrat = NouveauTypeDeContrat.Text;
            string SituationFamiliale = NouveauSituationFamiliale.Text;
            string Genre = NouveauGenre.Text;
            DateTime? DateDeNaissance = NouveauDateNaissance.Date;
            string Nationalite = NouveauNationalite.Text;

            int? SoldeDeConge = null;
            if (NouveauSoldeDeConge.Value != null)
            {
                decimal soldeDecimal;
                if (decimal.TryParse(NouveauSoldeDeConge.Value.ToString(), out soldeDecimal))
                {
                    SoldeDeConge = (int)soldeDecimal;
                }
            }

            byte[] Photo = null;

            if (!string.IsNullOrEmpty(hiddenPhotoData.Value))
            {
                try
                {
                    Photo = Convert.FromBase64String(hiddenPhotoData.Value);
                }
                catch (FormatException)
                {
                    Photo = null;
                }
            }

            if (Photo == null && uploadPhoto.UploadedFiles != null && uploadPhoto.UploadedFiles.Count() > 0)
            {
                var uploadedFile = uploadPhoto.UploadedFiles[0];

                string[] allowedExtensions = { ".jpg", ".jpeg", ".png", ".gif", ".bmp" };
                string fileExtension = System.IO.Path.GetExtension(uploadedFile.FileName).ToLower();

                if (allowedExtensions.Contains(fileExtension) && uploadedFile.ContentLength > 0)
                {
                    using (var stream = uploadedFile.FileContent)
                    {
                        Photo = new byte[uploadedFile.ContentLength];
                        stream.Read(Photo, 0, (int)uploadedFile.ContentLength);
                    }
                }
                else if (!allowedExtensions.Contains(fileExtension))
                {
                    throw new Exception("Veuillez sélectionner un fichier image valide (JPG, JPEG, PNG, GIF, BMP).");
                }
            }

            Layer.UPDATE_EMPLOYE(
                matricule,
                NomPrenom,
                Tel.ToString(),
                Email,
                adresse,
                Role,
                Fonction,
                SalaireDeBase,
                TypeDeContrat,
                SituationFamiliale,
                Genre,
                DateDeNaissance,
                Nationalite,
                SoldeDeConge,
                Photo
            );

            string script = @"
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
        ";

            ClientScript.RegisterStartupScript(this.GetType(), "success", script, true);
        }
        catch (Exception ex)
        {
            string errorScript = $"window.parent.ShowErrorPopup('Erreur : {ex.Message.Replace("'", "\\'")}');";
            ClientScript.RegisterStartupScript(this.GetType(), "error", errorScript, true);
        }
    }
    private void LoadMatriculeList()
    {
        try
        {
            DataLayerExperienceDataContext Layer = new DataLayerExperienceDataContext();
            var matricules = Layer.CompteUtilisateur().Select(x => x.Matricule).ToList();

            StringBuilder matriculeArray = new StringBuilder();
            matriculeArray.Append("[");
            for (int i = 0; i < matricules.Count; i++)
            {
                matriculeArray.Append(matricules[i].ToString());
                if (i < matricules.Count - 1)
                {
                    matriculeArray.Append(",");
                }
            }
            matriculeArray.Append("]");

            string script = $@"
                window.onload = function() {{
                    window.availableMatricules = {matriculeArray.ToString()};
                    console.log('Matricules loaded:', window.availableMatricules);
                    console.log('Type of first matricule:', typeof window.availableMatricules[0]);
                }};
            ";
            ClientScript.RegisterStartupScript(this.GetType(), "MatriculeList", script, true);
        }
        catch (Exception ex)
        {
            string errorScript = @"
                window.onload = function() {
                    window.availableMatricules = [];
                    console.log('Error loading matricules:', '" + ex.Message.Replace("'", "\\'") + @"');
                };
            ";
            ClientScript.RegisterStartupScript(this.GetType(), "MatriculeList", errorScript, true);
        }
    }
}



