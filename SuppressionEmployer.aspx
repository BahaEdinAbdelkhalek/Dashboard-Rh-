<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SuppressionEmployer.aspx.cs" Inherits="SuppressionEmployer" %>
<%@ Register Assembly="DevExpress.Web.v21.2, Version=21.2.8.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>



<!DOCTYPE html>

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
                    <dx:LayoutGroup Caption="Suppression :" GroupBoxStyle-Caption-Font-Bold="true" GroupBoxStyle-Caption-Font-Size="X-Large" ColumnCount="2" ClientVisible="true" Paddings-Padding="10px">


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



                        </Items>
                    </dx:LayoutGroup>


                    
                    <dx:LayoutGroup ShowCaption="False">

                        <Items>
                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer ID="RoleeDescription" CaptionStyle-Font-Size="Medium">

                 <dx:ASPxButton ID="btnOKK"
    runat="server"
    Text="Supprimer"
    Font-Bold="True"
    BackColor="#187cc2"
    Theme="Metropolis"
    OnClick="btnValidation_Click"
    AutoPostBack="true"
    Width="100%"
    Height="50px"
    ValidationGroup="softic"
    Font-Overline="False"
    Font-Size="Large"
    ClientInstanceName="btnOKK"> 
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
<div id="matriculeList" style="display:none;">
    <asp:Repeater ID="RepeaterMatricules" runat="server" DataSourceID="SqlDataSourceFonction3">
        <ItemTemplate>
            <%# Eval("Matricule") %>,
        </ItemTemplate>
    </asp:Repeater>
</div>
        <dx:ASPxPopupControl ID="PopupConfirmDelete" runat="server"
    ClientInstanceName="PopupConfirmDelete"
    Modal="True"
    ShowCloseButton="True"
    PopupHorizontalAlign="WindowCenter"
    PopupVerticalAlign="WindowCenter"
    Width="400px"
    HeaderText="Confirmation de suppression">
    <ContentCollection>
        <dx:PopupControlContentControl runat="server">
            <div style="padding:20px; text-align:center;">
                <span id="confirmMessage" style="font-size:16px;">
                    Êtes-vous sûr de vouloir supprimer cet employé? Cette action est irréversible.
                </span>
                <br /><br />
                <dx:ASPxButton ID="btnConfirmDelete" runat="server" AutoPostBack="false" Text="Oui, supprimer" Theme="Office365" ClientInstanceName="btnConfirmDelete" />
                <dx:ASPxButton ID="btnCancelDelete" runat="server" AutoPostBack="false" Text="Annuler" Theme="Default" ClientInstanceName="btnCancelDelete" />
            </div>
        </dx:PopupControlContentControl>
    </ContentCollection>
</dx:ASPxPopupControl>
           <asp:SqlDataSource ID="SqlDataSourceFonction" runat="server"
       ConnectionString="<%$ ConnectionStrings:ErpAppConnectionString%>"
       DeleteCommand="DELETE_EMPLOYE"
       SelectCommandType="StoredProcedure"></asp:SqlDataSource>
   <asp:SqlDataSource ID="SqlDataSourceFonction2" runat="server"
       ConnectionString="<%$ ConnectionStrings:ErpAppConnectionString%>"
       SelectCommand="SELECT_Role"
       SelectCommandType="StoredProcedure"></asp:SqlDataSource>
        <asp:SqlDataSource ID="SqlDataSourceFonction3" runat="server" ConnectionString="<%$ ConnectionStrings:ErpAppConnectionString%>" SelectCommand="CompteUtilisateur" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
      
    </form>
<script>
    function getAvailableMatricules() {
        var raw = document.getElementById('matriculeList').innerText || "";
        var arr = raw.replace(/\s+/g, '').replace(/,+$/, '').split(',');
        return arr.filter(x => x !== "").map(x => parseInt(x, 10));
    }

    var deleteConfirmed = false;

    function validateForm() {
        var Matricule = NouveauMatricule.GetText().trim();

        if (!Matricule) {
            window.parent.ShowErrorPopup("Le champ Matricule est obligatoire.");
            return false;
        }

        var matriculePattern = /^\d+$/;
        if (!matriculePattern.test(Matricule)) {
            window.parent.ShowErrorPopup("La Matricule doit contenir uniquement des chiffres");
            return false;
        }

        var matriculeInt = parseInt(Matricule, 10);
        var availableMatricules = getAvailableMatricules();

        if (availableMatricules.length === 0) {
            window.parent.ShowErrorPopup("Erreur: Liste des matricules non chargée. Veuillez rafraîchir la page.");
            return false;
        }

        if (availableMatricules.indexOf(matriculeInt) === -1) {
            window.parent.ShowErrorPopup("Matricule non trouvé. Cet employé n'existe pas dans la base de données.");
            return false;
        }

        if (!deleteConfirmed) {
            PopupConfirmDelete.Show();
            return false;
        } else {
            
            deleteConfirmed = false;
            return true;
        }
    }

    window.onload = function () {
        if (typeof btnConfirmDelete !== "undefined" && typeof btnCancelDelete !== "undefined") {
            btnConfirmDelete.Click.AddHandler(function (s, e) {
                deleteConfirmed = true;
                PopupConfirmDelete.Hide();
                setTimeout(function () {
                    btnOKK.DoClick();
                }, 100);
            });
            btnCancelDelete.Click.AddHandler(function (s, e) {
                PopupConfirmDelete.Hide();
            });
        }
    };
</script>   
</body>
</html>