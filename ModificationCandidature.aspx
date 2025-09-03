<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ModificationCandidature.aspx.cs" Inherits="ModificationCandidature" %>
<%@ Register Assembly="DevExpress.Web.v21.2, Version=21.2.8.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Modifier Candidature</title>
    <style>
        .formLayout { width:100%; }
        .flex-container { display: flex; align-items: center; gap: 16px; margin-bottom: 18px; }
        .label { width: 180px; font-size: 1.08em; font-weight: 600; color: #187cc2; }
        .input { width: 100% !important; }
        .dxTextBox[readonly] { background: #f0f0f0; color: #888; }
        .form-title { font-size: 1.5em; font-weight: bold; color: #187cc2; margin-bottom: 24px; text-align: center; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <div class="form-title">Modifier Candidature</div>
            <asp:HiddenField ID="hiddenApplicationId" runat="server" />
<asp:HiddenField ID="hiddenJobId" runat="server" />
<asp:HiddenField ID="hiddenCandidateId" runat="server" />
<asp:HiddenField ID="hiddenApplicationDate" runat="server" />
<asp:HiddenField ID="hiddenScore" runat="server" />

<dx:ASPxFormLayout ID="FormCandidature" runat="server" CssClass="formLayout" Theme="Office365">
    <Items>
        <dx:LayoutItem Caption="Statut">
            <LayoutItemNestedControlCollection>
                <dx:LayoutItemNestedControlContainer>
                    <dx:ASPxComboBox ID="cmbStatut" runat="server" CssClass="input" Width="100%">
                        <Items>
                            <dx:ListEditItem Text="Nouveau" Value="Nouveau" />
                            <dx:ListEditItem Text="Présélectionné" Value="Preselectionne" />
                            <dx:ListEditItem Text="Entretien" Value="Entretien" />
                            <dx:ListEditItem Text="Accepté" Value="Accepte" />
                            <dx:ListEditItem Text="Refusé" Value="Refuse" />
                        </Items>
                    </dx:ASPxComboBox>
                </dx:LayoutItemNestedControlContainer>
            </LayoutItemNestedControlCollection>
        </dx:LayoutItem>
        <dx:LayoutItem ShowCaption="False">
            <LayoutItemNestedControlCollection>
                <dx:LayoutItemNestedControlContainer>
                    <div style="text-align:center; margin-top:24px;">
                        <dx:ASPxButton ID="btnSave" runat="server"
                            Text="Enregistrer"
                            Font-Bold="True"
                            Theme="Metropolis"
                            OnClick="btnSave_Click"
                            AutoPostBack="true"
                            Width="60%"
                            Height="45px"
                            Font-Size="Large" />
                    </div>
                </dx:LayoutItemNestedControlContainer>
            </LayoutItemNestedControlCollection>
        </dx:LayoutItem>
    </Items>
</dx:ASPxFormLayout>
        </div>
    </form>
</body>
</html>