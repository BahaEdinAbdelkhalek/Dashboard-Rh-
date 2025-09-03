<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ModificationEmployer.aspx.cs" Inherits="ModificationEmployer" %>
<%@ Register Assembly="DevExpress.Web.v21.2, Version=21.2.8.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>


<%--<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style>
        .flex-container {
            height: 100%;
            width: 100%;
            display: flex;
            flex-direction: row;
            justify-content: flex-start;
            align-items: center;
        }

        .inputt {
        }
    </style>

</head>
<body>
    <form id="form1" runat="server">
        <div>
            <dx:ASPxFormLayout ID="FormFilter" ClientInstanceName="FormFilter" runat="server" CssClass="formLayout" Theme="Office365">
                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                <Items>
                    <dx:LayoutGroup Caption="Modification : " GroupBoxStyle-Caption-Font-Bold="true" GroupBoxStyle-Caption-Font-Size="X-Large" ColumnCount="2" ClientVisible="true" Paddings-Padding="10px">


                        <Items>
                                   <dx:LayoutItem FieldName="lblcompanyfilter" ColumnSpan="2" Caption="Matricule :" CaptionStyle-Font-Size="Medium" CssClass="flex-container" ShowCaption="False">
           <LayoutItemNestedControlCollection>
               <dx:LayoutItemNestedControlContainer ID="kMatricule" Width="25%">
                   <div class="flex-container ">
                       <dx:ASPxLabel ID="ASPxLabel5" runat="server" ClientInstanceName="lblNomPrenomClient" Text="Matricule :" Width="25%">
                           <font size="Medium" />
                       </dx:ASPxLabel>

                       <dx:ASPxTextBox ID="NouveauMatricule" runat="server" Width="80%" ClientInstanceName="NouveauMatricule" />
                   </div>
               </dx:LayoutItemNestedControlContainer>

           </LayoutItemNestedControlCollection>
       </dx:LayoutItem>


                            <dx:LayoutItem FieldName="lblcompanyfilter" ColumnSpan="2" Caption="Nom et Prénom" CaptionStyle-Font-Size="Medium" CssClass="flex-container" ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer ID="kdNomPrenom" Width="25%">
                                        <div class="flex-container ">
                                            <dx:ASPxLabel ID="NomPrenom" runat="server" ClientInstanceName="lblNomPrenomClient" Text="Nom et Prénom:" Width="25%">
                                                <font size="Medium" />
                                            </dx:ASPxLabel>

                                            <dx:ASPxTextBox ID="NouveauNomPrenom" runat="server" Width="80%" ClientInstanceName="NouveauNomPrenom" />
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>

                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>


                            <dx:LayoutItem FieldName="lbZone" Caption="Tel" CaptionStyle-Font-Size="Medium" ColumnSpan="2" Paddings-PaddingBottom="15px" ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer Font-Size="Medium" ID="Tel">
                                        <div class="flex-container ">
                                            <dx:ASPxLabel ID="ASPxLabel1" runat="server" ClientInstanceName="lblTelClient" Text="Tel :" Width="25%">
                                                <font size="Medium" />
                                            </dx:ASPxLabel>
                                            <dx:ASPxTextBox ID="NouveauTel" runat="server" CssClass="inputt" Width="80%" ClientInstanceName="NouveauTel"></dx:ASPxTextBox>
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem FieldName="lbZone" Caption="E-mail" CaptionStyle-Font-Size="Medium" Paddings-PaddingBottom="15px" ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer ID="E_mail">
                                        <div class="flex-container">
                                            <dx:ASPxLabel ID="ASPxLabel2" runat="server" ClientInstanceName="lblE_mailClient" Text="E-mail : " Width="25%">
                                                <font size="Medium" />
                                            </dx:ASPxLabel>
                                            <dx:ASPxTextBox ID="NouveauEmail" runat="server" CssClass="inputt" Width="80%" ClientInstanceName="NouveauEmail"></dx:ASPxTextBox>
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem FieldName="lbZone" Caption="Adresse" CaptionStyle-Font-Size="Medium" Paddings-PaddingBottom="15px" ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer ID="adresse">
                                        <div class="flex-container">
                                            <dx:ASPxLabel ID="ASPxLabel3" runat="server" ClientInstanceName="lblAdresseClient" Text="Adresse : " Width="30%">
                                                <font size="Medium" />
                                            </dx:ASPxLabel>
                                            <dx:ASPxTextBox ID="NouveauAdresse" runat="server" CssClass="inputt" Width="80%" ClientInstanceName="NouveauAdresse"></dx:ASPxTextBox>
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem FieldName="lblcompanyfilter" ColumnSpan="2" Caption="Login :" CaptionStyle-Font-Size="Medium" Paddings-PaddingBottom="15px" ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer ID="kLogin">
                                        <div class="flex-container">

                                            <dx:ASPxLabel ID="NouveauLogin1" runat="server" ClientInstanceName="lblLoginClient" Text="Login : " Width="25%">
                                                <font size="Medium" />
                                            </dx:ASPxLabel>
                                            <dx:ASPxTextBox ID="NouveauLogin" runat="server" CssClass="inputt" Width="80%" ClientInstanceName="NouveauLogin"></dx:ASPxTextBox>
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem FieldName="lblcompanyfilter" ColumnSpan="2" Caption="Password :" CaptionStyle-Font-Size="Medium" Paddings-PaddingBottom="15px" ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer ID="kPassword">
                                        <div class="flex-container">
                                            <dx:ASPxLabel ID="NouveauPassword1" runat="server" ClientInstanceName="lblPasswordClient" Text="Nouveau Mot de Passe :" Width="25%">
                                                <font size="Medium" />
                                            </dx:ASPxLabel>
                                            <dx:ASPxTextBox ID="NouveauPassword" runat="server" Password="True" CssClass="inputt" Width="80%" ClientInstanceName="NouveauPassword" EnablePasswordToggle="True">
                                            </dx:ASPxTextBox>
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem FieldName="lblcompanyfilter" ColumnSpan="2" Caption="Confirm Password : " CaptionStyle-Font-Size="Medium" Paddings-PaddingBottom="15px" ShowCaption="False">

                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer ID="kConfirmPassword">
                                        <div class="flex-container">
                                            <dx:ASPxLabel ID="NouveauConfirmPassword1" runat="server" ClientInstanceName="lblConfirmPasswordClient" Text="Confirmer le mot de passe :" Width="25%">
                                                <font size="Medium" />
                                            </dx:ASPxLabel>
                                            <dx:ASPxTextBox ID="NouveauConfirmPassword" runat="server" Password="True" CssClass="inputt" Width="80%" ClientInstanceName="NouveauConfirmPassword" EnablePasswordToggle="True">
                                            </dx:ASPxTextBox>
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>

                        </Items>
                    </dx:LayoutGroup>

                    <dx:LayoutGroup Caption="Function">

                        <Items>
                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer ID="FonctionDescription" CaptionStyle-Font-Size="Medium">
                                        <dx:ASPxLabel ID="ASPxLabel4" runat="server" ClientInstanceName="lblFonctionDescriptionClient" Width="25%">
                                            <font size="Medium" />
                                        </dx:ASPxLabel>
                                        <dx:ASPxComboBox ID="NouveauFonction" ClientInstanceName="NouveauFonction" runat="server"
                                            DataSourceID="SqlDataSourceFonction"
                                            ValueField="ID_Fonction"
                                            TextField="Description"
                                            Width="100%"
                                            NullText="Select a function">
                                        </dx:ASPxComboBox>

                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>

                        </Items>
                    </dx:LayoutGroup>

                    <dx:LayoutGroup Caption="Role">

                        <Items>
                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer ID="RoleDescription" CaptionStyle-Font-Size="Medium">

                                        <dx:ASPxLabel ID="NouveauRole1" runat="server" ClientInstanceName="lblRoleDescriptionClient" Width="25%">
                                            <font size="Medium" />
                                        </dx:ASPxLabel>
                                        <dx:ASPxComboBox ID="NouveauRole" ClientInstanceName="NouveauRole" runat="server"
                                            DataSourceID="SqlDataSourceFonction2"
                                            ValueField="ID_Role"
                                            TextField="Description"
                                            Width="100%"
                                            NullText="Select a function">
                                        </dx:ASPxComboBox>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>

                        </Items>
                    </dx:LayoutGroup>

                    
                    <dx:LayoutGroup Caption="Role">

                        <Items>
                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer ID="RoleeDescription" CaptionStyle-Font-Size="Medium">

                 <dx:ASPxButton ID="btnOKK"
    runat="server"
    Text="Enregistrer"
    Font-Bold="True"
    BackColor="#187cc2"
    Theme="Metropolis"
    OnClick="btnValidation_Click"
    AutoPostBack="true"
    Width="100%"
    Height="50px"
    ValidationGroup="softic"
    Font-Overline="False"
    Font-Size="Large">

<ClientSideEvents Click="function(s, e) {
        if (!validateForm()) {
            e.processOnServer = false; 
        }
    }" />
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
            ConnectionString="<%$ ConnectionStrings:ErpAppConnectionString%>"
            SelectCommand="SELECT_Fonction"
            SelectCommandType="StoredProcedure"></asp:SqlDataSource>
        <asp:SqlDataSource ID="SqlDataSourceFonction2" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpAppConnectionString%>"
            SelectCommand="SELECT_Role"
            SelectCommandType="StoredProcedure"></asp:SqlDataSource>
    </form>
        <script>
   

            function validateForm() {
                var Matricule = NouveauMatricule.GetText().trim();

                var NomPrenom = NouveauNomPrenom.GetText().trim();
                var Tel = NouveauTel.GetText().trim();
                var Email = NouveauEmail.GetText().trim();
                var Adresse = NouveauAdresse.GetText().trim(); 
                var Login = NouveauLogin.GetText().trim();
                var Password = NouveauPassword.GetText();
                var ConfirmPassword = NouveauConfirmPassword.GetText();
                var Fonction = NouveauFonction.GetValue();
                var Role = NouveauRole.GetValue();
                if (!Matricule) {
                    window.parent.ShowErrorPopup("Le champ Matricule est obligatoire.");
                    return false;
                }
                var Matriculepatern = /^\d+$/;
                if (!Matriculepatern.test(Matricule)) {
                    window.parent.ShowErrorPopup("La Matricule doit contenir uniquement des chiffres");
                    return false;
                }
        
                if (!NomPrenom) {
                    window.parent.ShowErrorPopup("Le champ Nom et Prénom est obligatoire.");
                    return false;
                }

                if (!Tel ){
                    window.parent.ShowErrorPopup("Le champ Téléphone est obligatoire.");
                    return false;
                }
                var telPattern = /^\d+$/;
                if (!telPattern.test(Tel) || Tel.length !== 8) {
                    window.parent.ShowErrorPopup("Le numéro de téléphone doit contenir uniquement des chiffres et être de longueur 8 chiffres.");
                    return false;
                }


         
                if (!Email) {
                    window.parent.ShowErrorPopup("Le champ Email est obligatoire.");
                    return false;
                }

                var emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
                if (!emailPattern.test(Email)) {
                    window.parent.ShowErrorPopup("Le format de l'email est invalide.");
                    return false;
                }


                if (!Login) {
                    window.parent.ShowErrorPopup("Le champ Login est obligatoire.");
                    return false;
                }

             
                if (!Password) {
                    window.parent.ShowErrorPopup("Le champ Mot de Passe est obligatoire.");
                    return false;
                }

                  if (Password !== ConfirmPassword) {
                    window.parent.ShowErrorPopup("Les mots de passe ne correspondent pas.");
                    return false;
                }

                if (!Fonction) {
                    window.parent.ShowErrorPopup("Veuillez sélectionner une fonction.");
                    return false;
                }

                if (!Role) {
                    window.parent.ShowErrorPopup("Veuillez sélectionner un rôle.");
                    return false;
                }

                return true;
            }

        </script>
</body>
</html>--%>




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
                    <dx:LayoutGroup Caption="Modifier un Employer :" GroupBoxStyle-Caption-Font-Bold="true" ColumnCount="2" Paddings-Padding="15px">
                        <Items>
               
                              <dx:LayoutItem ColumnSpan="2" ShowCaption="False">
      <LayoutItemNestedControlCollection>
          <dx:LayoutItemNestedControlContainer ID="kMatricule">
              <div class="flex-container">
                  <dx:ASPxLabel Text="Matricule:" CssClass="label"  runat="server"  Width="30%"  />
                  <dx:ASPxTextBox ID="NouveauMatricule" runat="server" ClientInstanceName="NouveauMatricule" CssClass="input"  Width="70%"  />
              </div>
          </dx:LayoutItemNestedControlContainer>
      </LayoutItemNestedControlCollection>
  </dx:LayoutItem>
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
                <asp:SqlDataSource ID="SqlDataSourceFonction3" runat="server" ConnectionString="<%$ ConnectionStrings:ErpAppConnectionString%>" SelectCommand="CompteUtilisateur" SelectCommandType="StoredProcedure"></asp:SqlDataSource>

    </form>
    <div id="matriculeList" style="display:none;">
    <asp:Repeater ID="RepeaterMatricules" runat="server" DataSourceID="SqlDataSourceFonction3">
        <ItemTemplate>
            <%# Eval("Matricule") %>,
        </ItemTemplate>
    </asp:Repeater>
</div>

    <script type="text/javascript">
        function getAvailableMatricules() {
            var raw = document.getElementById('matriculeList').innerText || "";
            var arr = raw.replace(/\s+/g, '').replace(/,+$/, '').split(',');
            return arr.filter(x => x !== "").map(x => parseInt(x, 10));
        }

        function validateForm() {
            var get = function (ctrl) { return ctrl.GetText ? ctrl.GetText().trim() : ""; };
            var val = function (ctrl) { return ctrl.GetValue ? ctrl.GetValue() : null; };

            var Matriculepatern = /^\d+$/;
            var Matricule = NouveauMatricule.GetText().trim();
            var matriculeInt = parseInt(Matricule, 10);

            console.log(Matricule)
            if (!Matriculepatern.test(Matricule)) {
                window.parent.ShowErrorPopup("La Matricule doit contenir uniquement des chiffres");
                return false;
            }

            var availableMatricules = getAvailableMatricules();

            if (availableMatricules.length === 0) {
                window.parent.ShowErrorPopup("Erreur: Liste des matricules non chargée. Veuillez rafraîchir la page.");
                return false;
            }

            if (availableMatricules.indexOf(matriculeInt) === -1) {
                window.parent.ShowErrorPopup("Matricule non trouvé. Cet employé n'existe pas dans la base de données.");
                return false;
            }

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