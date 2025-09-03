<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ModifyDemandeConge.aspx.cs" Inherits="ModifyDemandeConge" %>

<%@ Register Assembly="DevExpress.Web.v21.2, Version=21.2.8.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Nouvelle Demande de Congé</title>
    <style>
        body {
           
        }
        .formLayout {
            width:100%;
        
        
        }
        .flex-container {
            display: flex;
            align-items: center;
            gap: 16px;
            margin-bottom: 18px;
        }
        .label {
            width: 180px;
            font-size: 1.08em;
            font-weight: 600;
            color: #187cc2;
        }
        .input {
            width: 100% !important;
        }
        .dxTextBox[readonly] {
            background: #f0f0f0;
            color: #888;
        }
        .dxButton, .dxButton input[type="button"] {
            transition: background 0.2s;
        }
        .dxButton:hover, .dxButton input[type="button"]:hover {
            background: #145a96 !important;
        }
        .form-title {
            font-size: 1.5em;
            font-weight: bold;
            color: #187cc2;
            margin-bottom: 24px;
            text-align: center;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            
            <dx:ASPxFormLayout ID="FormDemandeConge" runat="server" CssClass="formLayout" Theme="Office365">
                <Items>
                    <dx:LayoutGroup   Caption="" ShowCaption="False" GroupBoxStyle-Caption-Font-Bold="true" ColumnCount="1" >
                        <Items>
                            <dx:LayoutItem  ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="flex-container " style="display:none;">
                                            <dx:ASPxLabel Text="Matricule employé :" CssClass="label" runat="server" />
                                            <dx:ASPxTextBox ID="EmployeID" runat="server" ClientInstanceName="EmployeID" CssClass="input"  />
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="flex-container">
                                            <dx:ASPxLabel Text="Date de la demande :" CssClass="label" runat="server" />
<dx:ASPxDateEdit ID="DateDemande" runat="server" ClientInstanceName="DateDemande" CssClass="input" Width="100%"  ReadOnly="true" />                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="flex-container">
                                            <dx:ASPxLabel Text="Date de début :" CssClass="label" runat="server" />
<dx:ASPxDateEdit ID="DateDebut" runat="server" ClientInstanceName="DateDebut" CssClass="input" Width="100%" MinDate='<%# DateTime.Today %>' />                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="flex-container">
                                            <dx:ASPxLabel Text="Date de fin :" CssClass="label" runat="server" />
                                            <dx:ASPxDateEdit ID="DateFin" runat="server" ClientInstanceName="DateFin" CssClass="input" Width="100%" />
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="flex-container">
                                            <dx:ASPxLabel Text="Type de congé :" CssClass="label" runat="server" />
                                            <dx:ASPxComboBox ID="TypeConge" runat="server" ClientInstanceName="TypeConge" CssClass="input" Width="100%">
                                                <Items>
                                                    <dx:ListEditItem Text="Annuel" Value="Annuel" />
                                                    <dx:ListEditItem Text="Maladie" Value="Maladie" />
                                                    <dx:ListEditItem Text="Sans solde" Value="Sans solde" />
                                                    <dx:ListEditItem Text="Exceptionnel" Value="Exceptionnel" />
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
                                            <dx:ASPxLabel Text="Statut :" CssClass="label" runat="server" />
                                            <dx:ASPxComboBox ID="Statut" runat="server" ClientInstanceName="Statut" CssClass="input" Width="100%">
                                                <Items>
                                                    <dx:ListEditItem Text="En attente" Value="En attente" />
                                                    <dx:ListEditItem Text="Validé" Value="Validé" />
                                                    <dx:ListEditItem Text="Refusé" Value="Refusé" />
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
                                            <dx:ASPxLabel Text="Décision :" CssClass="label" runat="server" />
                                            <dx:ASPxTextBox ID="Decision" runat="server" ClientInstanceName="Decision" CssClass="input" Width="100%" />
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div style="text-align:center; margin-top:24px;">
                                            <dx:ASPxButton ID="btnValidation" runat="server"
                                                           Text="Enregistrer"
                                                           Font-Bold="True"
                                                           BackColor="#187cc2"
                                                           Theme="Metropolis"
                                                           OnClick="btnValidation_Click"
                                                           AutoPostBack="true"
                                                           Width="60%"
                                                           Height="45px"
                                                           ValidationGroup="softic"
                                                           Font-Size="Large">
                                                <ClientSideEvents Click="function(s, e) { if (!validateForm()) e.processOnServer = false; }" />
                                            </dx:ASPxButton>
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                        </Items>
                    </dx:LayoutGroup>
                </Items>
            </dx:ASPxFormLayout>
        </div>
        <dx:ASPxPopupControl ID="ErrorPopup" runat="server" ClientInstanceName="ErrorPopup"
    ShowCloseButton="true" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter"
    AllowDragging="true" Modal="true" Width="350px" HeaderText="Erreur de validation">
    <ContentCollection>
        <dx:PopupControlContentControl>
            <dx:ASPxLabel ID="lblError" runat="server" ClientInstanceName="lblError" Text="" />
        </dx:PopupControlContentControl>
    </ContentCollection>
</dx:ASPxPopupControl>
<div id="matriculeList" style="display:none;">
    <asp:Repeater ID="RepeaterMatricules" runat="server" DataSourceID="SqlDataSourceFonction3">
        <ItemTemplate>
            <%# Eval("Matricule") %>,
        </ItemTemplate>
    </asp:Repeater>
</div>
                <asp:SqlDataSource ID="SqlDataSourceFonction3" runat="server" ConnectionString="<%$ ConnectionStrings:ErpAppConnectionString%>" SelectCommand="CompteUtilisateur" SelectCommandType="StoredProcedure"></asp:SqlDataSource>

    </form>
</body>
    <script type="text/javascript">
        function getMatriculeArray() {
            var text = document.getElementById('matriculeList').innerText || document.getElementById('matriculeList').textContent;
            var arr = text.replace(/\s+/g, '').replace(/,+$/, '').split(',');
            return arr.filter(function (x) { return x.length > 0; });
        }
</script>
    <script type="text/javascript">
        function showErrorPopup(message) {
            lblError.SetText(message);
            ErrorPopup.Show();
        }
        function validateForm() {
            var get = function (ctrl) { return ctrl.GetText ? ctrl.GetText().trim() : ""; };
            var val = function (ctrl) { return ctrl.GetValue ? ctrl.GetValue() : null; };

            var matricule = get(EmployeID);
            if (!matricule || isNaN(matricule)) {
                showErrorPopup("Le matricule employé est obligatoire et doit être un nombre.");
                return false;
            }

            var matriculeList = getMatriculeArray();
            if (matriculeList.indexOf(matricule) === -1) {
                showErrorPopup("Le matricule employé n'existe pas.");
                return false;
            }

            if (!val(DateDemande)) {
                showErrorPopup("La date de la demande est obligatoire.");
                return false;
            }
            if (!val(DateDebut)) {
                showErrorPopup("La date de début est obligatoire.");
                return false;
            }
            if (!val(DateFin)) {
                showErrorPopup("La date de fin est obligatoire.");
                return false;
            }

            var today = new Date();
            today.setHours(0, 0, 0, 0); 

            var dateDemande = new Date(val(DateDemande));
            var dateDebut = new Date(val(DateDebut));
            var dateFin = new Date(val(DateFin));

            if (dateDemande < today) {
                showErrorPopup("La date de la demande doit être aujourd'hui ou une date future.");
                return false;
            }
            if (dateDebut < today) {
                showErrorPopup("La date de début doit être aujourd'hui ou une date future.");
                return false;
            }
            if (dateDebut > dateFin) {
                showErrorPopup("La date de début doit être antérieure ou égale à la date de fin.");
                return false;
            }
            if (!get(TypeConge)) {
                showErrorPopup("Le type de congé est obligatoire.");
                return false;
            }
            if (!get(Statut)) {
                showErrorPopup("Le statut est obligatoire.");
                return false;
            }

            return true;
        }
    </script>
</html>