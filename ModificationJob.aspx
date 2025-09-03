<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ModificationJob.aspx.cs" Inherits="ModificationJob" %>
<%@ Register Assembly="DevExpress.Web.v21.2, Version=21.2.8.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Modifier un Job</title>
    <style>
        .flex-container { display: flex; align-items: center; gap: 0px; margin-bottom: 10px; }
        .label { width: fit-content; font-size: medium; }
        .input { width: 100% !important; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:HiddenField ID="JobId" runat="server" />
        <div>
            <dx:ASPxFormLayout ID="FormJob" runat="server" CssClass="formLayout" Theme="Office365">
                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                <Items>
                    <dx:LayoutGroup Caption="Détails du Job" GroupBoxStyle-Caption-Font-Bold="true" ColumnCount="2" Paddings-Padding="15px">
                        <Items>
                            <dx:LayoutItem ColumnSpan="2" ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="flex-container">
                                            <dx:ASPxLabel Text="Titre du Job :" CssClass="label" runat="server" Width="30%" />
                                            <dx:ASPxTextBox ID="JobTitle" runat="server" ClientInstanceName="JobTitle" CssClass="input" Width="70%" />
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="flex-container">
                                            <dx:ASPxLabel Text="Description :" CssClass="label" runat="server" Width="30%" />
                                            <dx:ASPxMemo ID="JobDescription" runat="server" ClientInstanceName="JobDescription" CssClass="input" Width="70%" Rows="4" />
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="flex-container">
                                            <dx:ASPxLabel Text="Type de Contrat :" CssClass="label" runat="server" Width="30%" />
                                            <dx:ASPxComboBox ID="JobType" runat="server" ClientInstanceName="JobType" CssClass="input" Width="70%">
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
                                            <dx:ASPxLabel Text="Salaire :" CssClass="label" runat="server" Width="30%" />
                                            <dx:ASPxTextBox ID="JobSalary" runat="server" ClientInstanceName="JobSalary" CssClass="input" Width="70%" />
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="flex-container">
                                            <dx:ASPxLabel Text="Localisation :" CssClass="label" runat="server" Width="30%" />
                                            <dx:ASPxTextBox ID="JobLocation" runat="server" ClientInstanceName="JobLocation" CssClass="input" Width="70%" />
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="flex-container">
                                            <dx:ASPxLabel Text="Date d'expiration :" CssClass="label" runat="server" Width="30%" />
                                            <dx:ASPxDateEdit ID="JobExpiration" runat="server" ClientInstanceName="JobExpiration" CssClass="input" Width="70%" />
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="flex-container">
                                            <dx:ASPxLabel Text="Compétences :" CssClass="label" runat="server" Width="30%" />
                                            <dx:ASPxTextBox ID="JobSkills" runat="server" ClientInstanceName="JobSkills" CssClass="input" Width="70%" />
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="flex-container">
                                            <dx:ASPxLabel Text="Expérience :" CssClass="label" runat="server" Width="30%" />
                                            <dx:ASPxTextBox ID="JobExperience" runat="server" ClientInstanceName="JobExperience" CssClass="input" Width="70%" />
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                       <dx:LayoutItem ShowCaption="False">
    <LayoutItemNestedControlCollection>
        <dx:LayoutItemNestedControlContainer>
            <div class="flex-container">
                <dx:ASPxLabel Text="Statut :" CssClass="label" runat="server" Width="30%" />
                <dx:ASPxComboBox ID="JobStatus" runat="server" ClientInstanceName="JobStatus" CssClass="input" Width="70%">
                    <Items>
                        <dx:ListEditItem Text="Actif" Value="Actif" />
                        <dx:ListEditItem Text="Expiré" Value="Expiré" />
                        <dx:ListEditItem Text="Suspendu" Value="Suspendu" />
                        <dx:ListEditItem Text="Brouillon" Value="Brouillon" />
                    </Items>
                </dx:ASPxComboBox>
            </div>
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
    </form>
    <script type="text/javascript">
        function validateForm() {
            var get = function (ctrl) { return ctrl.GetText ? ctrl.GetText().trim() : ""; };
            var val = function (ctrl) { return ctrl.GetValue ? ctrl.GetValue() : null; };

            if (!get(JobTitle)) { window.parent.ShowErrorPopup("Le titre du job est obligatoire."); return false; }
            if (!get(JobDescription)) { window.parent.ShowErrorPopup("La description est obligatoire."); return false; }
            if (!val(JobType)) { window.parent.ShowErrorPopup("Veuillez sélectionner un type de contrat."); return false; }
            if (!get(JobSalary)) { window.parent.ShowErrorPopup("Le salaire est obligatoire."); return false; }
            if (!get(JobLocation)) { window.parent.ShowErrorPopup("La localisation est obligatoire."); return false; }
            if (!val(JobExpiration)) { window.parent.ShowErrorPopup("La date d'expiration est obligatoire."); return false; }
            if (!get(JobSkills)) { window.parent.ShowErrorPopup("Les compétences sont obligatoires."); return false; }
            if (!get(JobExperience)) { window.parent.ShowErrorPopup("L'expérience est obligatoire."); return false; }
            if (!get(JobStatus)) { window.parent.ShowErrorPopup("Le statut est obligatoire."); return false; }
            return true;
        }
    </script>
</body>
</html>