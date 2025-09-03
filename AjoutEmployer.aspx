<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AjoutEmployer.aspx.cs" Inherits="AjoutEmployer" %>
<%@ Register Assembly="DevExpress.Web.v21.2, Version=21.2.8.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Ajouter un Employé</title>
    <style>
        .flex-container {
            display: flex;
            align-items: center;
            gap: 0px;
            margin-bottom: 10px;
        }
        .label {
            width: fit-content;
            font-size: medium;
        }
        .input {
            width: 100% !important;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <dx:ASPxFormLayout ID="FormFilter" ClientInstanceName="FormFilter" runat="server" CssClass="formLayout" Theme="Office365">
                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />

                <Items>
                    <dx:LayoutGroup Caption="Détails Personnels" GroupBoxStyle-Caption-Font-Bold="true" ColumnCount="2" Paddings-Padding="15px">
                        <Items>
                            <dx:LayoutItem ColumnSpan="2" ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="flex-container">
                                            <dx:ASPxLabel Text="Nom et Prénom :" CssClass="label"  runat="server"  Width="30%"  />
                                            <dx:ASPxTextBox ID="NouveauNomPrenom" runat="server" ClientInstanceName="NouveauNomPrenom" CssClass="input"  Width="70%"  />
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>

                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="flex-container">
                                            <dx:ASPxLabel Text="Téléphone :" CssClass="label"  runat="server"  Width="30%"  />
                                            <dx:ASPxTextBox ID="NouveauTel" runat="server" ClientInstanceName="NouveauTel" CssClass="input"  Width="70%"   />
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>

                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="flex-container">
                                            <dx:ASPxLabel Text="E-mail :" CssClass="label"  runat="server"  Width="30%"  />
                                            <dx:ASPxTextBox ID="NouveauEmail" runat="server" ClientInstanceName="NouveauEmail" CssClass="input"  Width="70%"  />
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>

                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="flex-container">
                                            <dx:ASPxLabel Text="Adresse :" CssClass="label"  runat="server"  Width="30%"  />
                                            <dx:ASPxTextBox ID="NouveauAdresse" runat="server" ClientInstanceName="NouveauAdresse" CssClass="input"  Width="70%"  />
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>

                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="flex-container">
                                            <dx:ASPxLabel Text="Date de naissance :" CssClass="label"  runat="server"  Width="30%"  />
                                            <dx:ASPxDateEdit ID="NouveauDateNaissance" runat="server" ClientInstanceName="NouveauDateNaissance" CssClass="input"  Width="70%"  />
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>

                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="flex-container">
                                            <dx:ASPxLabel Text="Genre :" CssClass="label"  runat="server"  Width="30%"  />
                                            <dx:ASPxComboBox ID="NouveauGenre" runat="server" ClientInstanceName="NouveauGenre" CssClass="input"  Width="70%" >
                                                <Items>
                                                    <dx:ListEditItem Text="Homme" Value="Homme" />
                                                    <dx:ListEditItem Text="Femme" Value="Femme" />
                                                </Items>
                                            </dx:ASPxComboBox>
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>

                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="flex-container">
                                            <dx:ASPxLabel Text="Situation familiale :" CssClass="label"  runat="server"  Width="30%"  />
                                            <dx:ASPxComboBox ID="NouveauSituationFamiliale" runat="server" ClientInstanceName="NouveauSituationFamiliale" CssClass="input"  Width="70%" >
                                                <Items>
                                                    <dx:ListEditItem Text="Célibataire" Value="Célibataire" />
                                                    <dx:ListEditItem Text="Marié(e)" Value="Marié(e)" />
                                                    <dx:ListEditItem Text="Divorcé(e)" Value="Divorcé(e)" />
                                                    <dx:ListEditItem Text="Veuf(ve)" Value="Veuf(ve)" />
                                                </Items>
                                            </dx:ASPxComboBox>
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>

                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="flex-container">
                                            <dx:ASPxLabel Text="Nationalité :" CssClass="label"  runat="server"  Width="30%"  />
                                            <dx:ASPxTextBox ID="NouveauNationalite" runat="server" ClientInstanceName="NouveauNationalite" CssClass="input"  Width="70%"  />
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                        </Items>
                    </dx:LayoutGroup>

                    <dx:LayoutGroup Caption="Poste et Rémunération" ColumnCount="2" Paddings-Padding="15px">
                        <Items>
                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="flex-container">
                                            <dx:ASPxLabel Text="Salaire de base :" CssClass="label"  runat="server"  Width="30%"  />
                                            <dx:ASPxTextBox ID="NouveauSalaireDeBase" runat="server" ClientInstanceName="NouveauSalaireDeBase" CssClass="input"  Width="70%"  Mask="99999" MaskType="Numeric" />
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>

                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="flex-container">
                                            <dx:ASPxLabel Text="Type de contrat :" CssClass="label"  runat="server"  Width="30%"  />
                                            <dx:ASPxComboBox ID="NouveauTypeDeContrat" runat="server" ClientInstanceName="NouveauTypeDeContrat" CssClass="input"  Width="70%" >
                                                <Items>
                                                    <dx:ListEditItem Text="CDI" Value="CDI" />
                                                    <dx:ListEditItem Text="CDD" Value="CDD" />
                                                    <dx:ListEditItem Text="Freelance" Value="Freelance" />
                                                    <dx:ListEditItem Text="Stage" Value="Stage" />
                                                </Items>
                                            </dx:ASPxComboBox>
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>

                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="flex-container">
                                            <dx:ASPxLabel Text="Solde de congé (jours) :" CssClass="label"  runat="server"  Width="30%"  />
                                            <dx:ASPxTextBox ID="NouveauSoldeDeConge" runat="server" ClientInstanceName="NouveauSoldeDeConge" CssClass="input"  Width="70%"  Mask="99" MaskType="Numeric" />
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                        </Items>
                    </dx:LayoutGroup>

                    <dx:LayoutGroup Caption="Identifiants et Accès" ColumnCount="2" Paddings-Padding="15px">
                        <Items>
                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="flex-container">
                                            <dx:ASPxLabel Text="Login :" CssClass="label"  runat="server"  Width="30%"  />
                                            <dx:ASPxTextBox ID="NouveauLogin" runat="server" ClientInstanceName="NouveauLogin" CssClass="input"  Width="70%"  />
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>

                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="flex-container">
                                            <dx:ASPxLabel Text="Mot de passe :" CssClass="label"  runat="server"  Width="30%"  />
                                            <dx:ASPxTextBox ID="NouveauPassword" runat="server" ClientInstanceName="NouveauPassword" CssClass="input"  Width="70%"  Password="True" EnablePasswordToggle="True" />
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>

                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="flex-container">
                                            <dx:ASPxLabel Text="Confirmer mot de passe :" CssClass="label"  runat="server"  Width="30%"  />
                                            <dx:ASPxTextBox ID="NouveauConfirmPassword" runat="server" ClientInstanceName="NouveauConfirmPassword" CssClass="input"  Width="70%"  Password="True" EnablePasswordToggle="True" />
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                        </Items>
                    </dx:LayoutGroup>

                    <dx:LayoutGroup Caption="Fonction et Rôle" ColumnCount="2" Paddings-Padding="15px">
                        <Items>
                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="flex-container">
                                            <dx:ASPxLabel Text="Fonction :" CssClass="label"  runat="server"  Width="30%"  />
                                            <dx:ASPxComboBox ID="NouveauFonction" runat="server" ClientInstanceName="NouveauFonction" 
                                                             DataSourceID="SqlDataSourceFonction"
                                                             ValueField="ID_Fonction"
                                                             TextField="Description"
                                                             CssClass="input"  Width="70%"  />
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>

                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="flex-container">
                                            <dx:ASPxLabel Text="Rôle :" CssClass="label"  runat="server"  Width="30%"  />
                                            <dx:ASPxComboBox ID="NouveauRole" runat="server" ClientInstanceName="NouveauRole" 
                                                             DataSourceID="SqlDataSourceFonction2"
                                                             ValueField="ID_Role"
                                                             TextField="Description"
                                                             CssClass="input"  Width="70%"  />
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                        </Items>
                    </dx:LayoutGroup>

                    <dx:LayoutGroup Caption="Photo" Paddings-Padding="15px">
                        <Items>
                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="flex-container">
                                            <dx:ASPxLabel Text="Photo :" CssClass="label"  runat="server"  Width="30%"  />
                                            <dx:ASPxUploadControl ID="uploadPhoto" runat="server" ClientInstanceName="uploadPhoto"
                                                                  UploadMode="Standard"
                                                                  ShowUploadButton="True"
                                                                  AllowedFileExtensions=".jpg,.jpeg,.png,.bmp"
                                                                  MaxFileSize="5242880"
                                                                  OnFileUploadComplete="uploadPhoto_FileUploadComplete"
                                                                  CssClass="input"  Width="70%" >
                                                <ValidationSettings MaxFileSize="5242880" 
                                                                  MaxFileSizeErrorText="La taille du fichier ne doit pas dépasser 5 MB."
                                                                  NotAllowedFileExtensionErrorText="Seuls les fichiers JPG, JPEG, PNG et BMP sont autorisés." />
                                            </dx:ASPxUploadControl>
                                        </div>
                                        <asp:HiddenField ID="hiddenPhotoData" runat="server" />
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                        </Items>
                    </dx:LayoutGroup>

                    <dx:LayoutGroup>
                        <Items>
                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <dx:ASPxButton ID="btnValidation" runat="server"
                                                       Text="Enregistrer"
                                                       Font-Bold="True"
                                                       BackColor="#187cc2"
                                                       Theme="Metropolis"
                                                       OnClick="btnValidation_Click"
                                                       AutoPostBack="true"
                                                       Width="100%"
                                                       Height="50px"
                                                       ValidationGroup="softic"
                                                       Font-Size="Large">
                                            <ClientSideEvents Click="function(s, e) { if (!validateForm()) e.processOnServer = false; }" />
                                        </dx:ASPxButton>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                        </Items>
                    </dx:LayoutGroup>
                </Items>
            </dx:ASPxFormLayout>
        </div>

        <asp:SqlDataSource ID="SqlDataSourceFonction" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpAppConnectionString %>"
            SelectCommand="SELECT_Fonction" SelectCommandType="StoredProcedure" />
        <asp:SqlDataSource ID="SqlDataSourceFonction2" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpAppConnectionString %>"
            SelectCommand="SELECT_Role" SelectCommandType="StoredProcedure" />
    </form>

    <script type="text/javascript">
        function validateForm() {
            var get = function (ctrl) { return ctrl.GetText ? ctrl.GetText().trim() : ""; };
            var val = function (ctrl) { return ctrl.GetValue ? ctrl.GetValue() : null; };



            if (!get(NouveauNomPrenom)) {
                window.parent.ShowErrorPopup("Le champ Nom et Prénom est obligatoire.");
                return false;
            }


            if (!get(NouveauTel) || !/^\d{8,10}$/.test(get(NouveauTel))) {
                window.parent.ShowErrorPopup("Le téléphone doit être composé de 8 à 10 chiffres.");
                return false;
            }
            if (!get(NouveauEmail) || !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(get(NouveauEmail))) {
                window.parent.ShowErrorPopup("L'email est invalide.");
                return false;
            }

       
            if (!get(NouveauAdresse)) {
                window.parent.ShowErrorPopup("Le champ Adresse est obligatoire.");
                return false;
            }

            if (!val(NouveauDateNaissance)) {
                window.parent.ShowErrorPopup("La date de naissance est obligatoire.");
                return false;
            }

            var birthDate = val(NouveauDateNaissance);
            var today = new Date();
            if (birthDate > today) {
                window.parent.ShowErrorPopup("La date de naissance ne peut pas être dans le futur.");
                return false;
            }

            if (!val(NouveauGenre)) {
                window.parent.ShowErrorPopup("Veuillez sélectionner un genre.");
                return false;
            }

            if (!val(NouveauSituationFamiliale)) {
                window.parent.ShowErrorPopup("Veuillez sélectionner une situation familiale.");
                return false;
            }

            if (!get(NouveauNationalite)) {
                window.parent.ShowErrorPopup("Le champ Nationalité est obligatoire.");
                return false;
            }
            if (!get(NouveauSalaireDeBase)) {
                window.parent.ShowErrorPopup("Le salaire de base est obligatoire.");
                return false;
            }
            var salaire = parseFloat(get(NouveauSalaireDeBase));
            if (isNaN(salaire) || salaire <= 0) {
                window.parent.ShowErrorPopup("Le salaire de base doit être un nombre positif.");
                return false;
            }

            if (!val(NouveauTypeDeContrat)) {
                window.parent.ShowErrorPopup("Veuillez sélectionner un type de contrat.");
                return false;
            }

            if (!get(NouveauSoldeDeConge)) {
                window.parent.ShowErrorPopup("Le solde de congé est obligatoire.");
                return false;
            }
            var soldeConge = parseInt(get(NouveauSoldeDeConge));
            if (isNaN(soldeConge) || soldeConge < 0) {
                window.parent.ShowErrorPopup("Le solde de congé doit être un nombre positif ou zéro.");
                return false;
            }

            if (!get(NouveauLogin)) {
                window.parent.ShowErrorPopup("Le champ Login est obligatoire.");
                return false;
            }

            if (!get(NouveauPassword)) {
                window.parent.ShowErrorPopup("Le mot de passe est obligatoire.");
                return false;
            }

            if (get(NouveauPassword) !== get(NouveauConfirmPassword)) {
                window.parent.ShowErrorPopup("Les mots de passe ne correspondent pas.");
                return false;
            }

            if (!val(NouveauFonction)) {
                window.parent.ShowErrorPopup("Veuillez sélectionner une fonction.");
                return false;
            }

         
            if (!val(NouveauRole)) {
                window.parent.ShowErrorPopup("Veuillez sélectionner un rôle.");
                return false;
            }

            return true;
        }    </script>
</body>
</html>