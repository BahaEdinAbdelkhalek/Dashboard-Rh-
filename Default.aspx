
<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>

<%@ Register Assembly="DevExpress.Web.v21.2, Version=21.2.8.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>

 
<%@ Register Assembly="OfficeWebUI" Namespace="OfficeWebUI.Ribbon" TagPrefix="cc1" %>

<asp:Content ID="ContentPlaceHolder1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    


    <link href="Theme/Theme.css" rel="stylesheet" type="text/css" />
    <link href="Content/css/FullscreenSample.css" rel="stylesheet" />

    <script type="text/javascript">
        function popup(url, height, width, title) {
            popupWind.SetSize(height, width);
            popupWind.SetHeaderText(title);
            popupWind.SetContentUrl(url);
            popupWind.Show();
        }

        function endCallMotsPass(s, e) {

            var errPoin = s.cp_Ress;
            lblErr.SetText(errPoin);
            //PopupAlert.Show();
        }

        function ChangePasswrd() {
            //          txtMotsPass.SetText('');
            //          txtConfirMotsPass.SetText('');
            //          Modifier votre mot de passe
            //          PopupMotPass.Show();
            popup("ChangMotsPass.aspx", 580, 700, "Modifier votre mot de passe");
        }


        function AffectationRessourceProj() {
            popup("AffectePermission.aspx", 800, 400, "AFFECTATIONS");

        }




        function CallMenOrgTravPlanif() {
            GridDCR.GetRowValues(GridDCR.GetFocusedRowIndex(), 'CodeDocumentOld', SelectOrigPlani);
        }

        function SelectOrigPlani(value) {

            popup("TravauxByCodDocOriginal.aspx?CodeDocument=" + value, 1000, 550, "Travaux");
        }

        function CallMenOrigQualiProj() {
            GridDCR.GetRowValues(GridDCR.GetFocusedRowIndex(), 'CodeDocumentOld', SelectOrigPCQP);
        }


        function SelectOrigPCQP(value) {

            popup("PCQPbyCodDoc.aspx?CodeDocument=" + value, 1200, 700, "PCQP");
        }

        function CallMenOrgPrioritePla() {
            GridDCR.GetRowValues(GridDCR.GetFocusedRowIndex(), 'CodeDocumentOld', SelectOrigPriorite);
        }


        function CallMenOrgPrioritePlaOrg() {
            GridDCR.GetRowValues(GridDCR.GetFocusedRowIndex(), 'CodeDocumentOld', SelectOrigPrioriteOrg);
        }

        function SelectOrigPrioriteOrg(value) {
            popup("PriorityOriginal.aspx?CodeDocument=" + value, 1000, 700, "Priority");
        }

        function SelectOrigPriorite(value) {
            popup("Priority.aspx?CodeDocument=" + value, 800, 500, "Priority");
        }

        function CallMenPCQP() {
            GridDCR.GetRowValues(GridDCR.GetFocusedRowIndex(), 'CodeDocument', SelectPCQP);
        }

        function SelectPCQP(valusindec) {
            popup("PCQPbyCodDocUser.aspx?CodDoc=" + valusindec, 1500, 700, "Controle qualite projet");
        }
        function CallMenuTravaux() {
            GridDCR.GetRowValues(GridDCR.GetFocusedRowIndex(), 'CodeDocument', SelectTravaux);
        }

        function SelectTravaux(valusindec) {
            popup("TravauxUser.aspx?CodDoc=" + valusindec, 1200, 700, "Travaux planifié");
        }

        function CallMenPriorite() {
            GridDCR.GetRowValues(GridDCR.GetFocusedRowIndex(), 'CodeDocument', SelectPriorite);
        }

        function SelectPriorite(valusindec) {
            popup("PriorityUser.aspx?CodDoc=" + valusindec, 900, 700, "Priorité");
        }


        function CallMenRemarqProj() {
            GridDCR.GetRowValues(GridDCR.GetFocusedRowIndex(), 'ReferenceOld', SelectRemarqProj);
        }

        function SelectRemarqProj(valusindec) {
            popup("RemarqProjetUser.aspx?References=" + valusindec, 800, 550, "Remarque à projet");
        }

        function CallMenRemarqCodeDoc() {
            GridDCR.GetRowValues(GridDCR.GetFocusedRowIndex(), 'CodeDocument', SelectRemarqCodeDoc);
        }

        function SelectRemarqCodeDoc(valusindec) {
            popup("RemarqCodeDocUser.aspx?CodDoc=" + valusindec, 800, 550, "Remarque à code document");
        }


        function CallMenRemarqClient() {
            GridDCR.GetRowValues(GridDCR.GetFocusedRowIndex(), 'ReferenceOld', SelectRemarqClientc);
        }

        function SelectRemarqClientc(valusindec) {
            popup("RemarqClient.aspx?References=" + valusindec, 800, 550, "Remarque de client");
        }




        function CallMenDetailProjet() {
            GridDCR.GetRowValues(GridDCR.GetFocusedRowIndex(), 'ReferenceOld', SelectDetailProj);
        }

        function SelectDetailProj(valusindec) {
            popup("DetailProjetbyReference.aspx?References=" + valusindec, 1300, 750, "Détail Projet");
        }


        function CallMenDetailCodeDoc() {
            GridDCR.GetRowValues(GridDCR.GetFocusedRowIndex(), 'CodeDocumentOld', SelectDetaicodd);
        }

        function SelectDetaicodd(valusindec) {
            popup("DetailCodeDocument.aspx?CodDoc=" + valusindec, 1100, 550, "Détail code document");
        }




        function AddFicheEvaliation() {
            popup("AP_AddFicheEvaliation.aspx", 1000, 600, "Ajouter Appels d'offres");
        }

        function AtelierRessourceFunction(values) {
            var ID = values.split(';')[0];
            var Matricule = values.split(';')[1];

            popup("AP_AtelierRessourceFunction.aspx?IDAP=" + ID + "&Matricule=" + Matricule, 1400, 700, "Suivi d'atelier");
        }


        function EditFicheEvaliation(values) {

            popup("AP_EditFicheEvaliation.aspx?IDAP=" + values, 1000, 600, "Modifier Appels d'offres ");
        }

        function AccepterAP(values) {

            popup("AP_Accepter.aspx?IDAP=" + values, 800, 500, "Accepter Appels d'offres ");
        }

        function DetailNotification() {

            popup("AP_DetailNotification.aspx", 900, 550, "Délai Commission");
        }


        function DetailFilter() {

            popup("AP_DetailFilter.aspx", 1000, 650, "Filtre");
        }


        function Ajouter() {
            ASPxPopupAddPermision.Show();
        }


        function AjouterIntroduction() {
            PopupControl.Show();
            popup("OrganisationProjet.aspx", 1500, 900, "");
        }

        function GetAddRessouAff() {
            popup("AddRessourceOrgan.aspx", 1500, 900, "");


        }
        function GetListnonJus() {
            popup("ListepointgageNonJustifier.aspx", 1500, 900, "");


        }







        function Ajouterhome() {
            popup("Pagehome.aspx", 1000, 500, "");
        }





        function ModifierIntroduction() {
            popup("PopupAvancemant.aspx", 1000, 500, "");
        }

        function ProblematiqueRemarque() {
            var proj = CmbProject.GetText();
            popup("ProblematiqueRemarque.aspx?proj=" + proj, 1300, 800, "");
        }

        function ShudowPopupAnalyse() {
            var proj = CmbProject.GetText();
            popup("DetailAnalyse.aspx?proj=" + proj, 1300, 800, "");
        }


        function ShudowPopupFaitMar() {
            var proj = CmbProject.GetText();
            popup("DetailFaiMarq.aspx?proj=" + proj, 1300, 800, "");
        }




        function ShudowPopupApprise() {
            var proj = CmbProject.GetText();
            popup("DetailLeconapprise.aspx?proj=" + proj, 1300, 800, "");
        }


        function ShudowPopupAction() {
            var proj = CmbProject.GetText();
            popup("DetailAction.aspx?proj=" + proj, 1300, 800, "");
        }


        function showPCQP(value) {

            popup("PCQPbyCodDoc.aspx?CodeDocument=" + value, 1500, 800, "PCQP");
        }
        function showPriorite(value) {
            popup("Priority.aspx?CodeDocument=" + value, 800, 500, "Priority");
        }


        function ImportNouvDCR() {
            PupImportPDoc.Show()
        }

        function ImportControlQualite() {
            PupImportQualite.Show()
        }

        function ImportTravaux() {
            PupImportTravaux.Show()
        }

        function ImportPriorite() {
            PupImportPriority.Show()
        }



        function GetInfocercuit() {
            popup("Infosecrcuits.aspx", 1000, 650, "Informations");
        }

        function PermissionRessourceAllProj() {
            popup("Permission.aspx", 600, 500, "Permission administrateur");

        }
        function ShowErrorPopup(message) {
            var label = document.getElementById('ErrorMessageLabel');
            if (label) {
                label.innerText = message;
            }
            if (ErrorPopup) {
                ErrorPopup.Show();
            }
        }

    </script>

  
    <script>
        function MainMenuRibbon_ActiveTabChanged(s, e) {
            try {
                switch (e.tab.name) {
                    case "tabTableauBord":
                        SetSplitterPane('Pagehomes.aspx');
                        break;
                    case "tabGestWorkflow":
                        SetSplitterPane('ListeRessource.aspx');
                        break;
                   

                    case "tabManagmant":
                        SetSplitterPane('AP_Archives.aspx');
                        break;
                    case "tabSettings":
                        SetSplitterPane('AP_Setting_TechnicalDataMenu.aspx');
                        break;
                    case "tabShowReports":
                        SetSplitterPane('PermissionProjet.aspx');
                        break;
                    default:
                        break;
                }
            } catch (e) { }
        }
        function MainMenuRibbon_CommandExecuted(s, e) {
            try {
                var itemId = e.item.name;
                if (e.item.selectedValue != undefined) itemId = e.item.selectedValue;
                switch (itemId) {
                    case "LargeSuiviEq":
                        SetSplitterPane('ListeRessource.aspx');
                        break;
                    case "LargePlanInter":
                        SetSplitterPane('GestionConge.aspx');
                        break;
                    case "LargeJob":
                        SetSplitterPane('ListJobs.aspx');
                        break;
                    case "LargeStatSalaire":
                        SetSplitterPane('StatSalaire.aspx');
                        break;
                    case "LargeStatConge":
                        SetSplitterPane('StatConge.aspx');
                        break;
                    case "LargeStatOffreEmploi":
                        SetSplitterPane('StatOffreEmploi.aspx');
                        break;
                  
                    default:
                        break;
                }
            } catch (e) { }
        }


        function MainMenuRibbon_CommandExecuted1(s, e) {
            try {
                var itemId = e.item.name;
                if (e.item.selectedValue != undefined) itemId = e.item.selectedValue;
                switch (itemId) {
                    case "LargeStatSalaire":
                        SetSplitterPane('StatSalaire.aspx');
                        break;
                    case "LargeStatConge":
                        SetSplitterPane('StatConge.aspx');
                        break;
                    case "LargeStatOffreEmploi":
                        SetSplitterPane('StatOffreEmploi.aspx');
                        break;
                    default:
                        break;
                }
            } catch (e) { }
        }

    </script>

    
    
                 
                <table width="100%">
                    <tr>
                        <td align="center">
                            <div class="navbar navbar-inverse navbar-fixed-top">
                                <div class="container">
                                    <div class="navbar-collapse collapse">


                                        <table style="width: 100%; font-size: 1px;">

                                <tr>

                                    <td>
                                        <div class="logo">
                                            <div class="text">Gestion des  Resources Humaines </div>
                                        </div>

                                    </td>
                                    <td  >
                                        <a style="text-align: right; left: 50px; color:white;font-size:10px " href="javascript: ChangePasswrd();">
                                            <div class="text"  runat="server" id="lblNomSession"  >
                                            </div>
                                        </a>
                                    </td>
                                    <td align="right" width="2px">
                                        <dx:ASPxComboBox ID="LanguageComboBox" runat="server" AutoPostBack="True" Visible="false" meta:resourcekey="ASPxComboBoxResource1" Theme="Glass" Width="70px" ClientVisible="true">
                                            <Items>
                                                <dx:ListEditItem Text="Francais" Value="FR" meta:resourcekey="users_Francais" Selected="true" />
                                                <dx:ListEditItem Text="English" Value="en" meta:resourcekey="users_English" />
                                                <dx:ListEditItem Text="Arabic" Value="AR" meta:resourcekey="users_Arabic" />
                                            </Items>
                                        </dx:ASPxComboBox>
                                    </td>
                                </tr>
                            </table>
                                        
                                    </div>
                                </div>
                            </div>

                           </td>
                        </tr> 
                    <tr>
                        <td>
                            

                            <table style="width: 100%; font-size: 1px;" >
                                <tr >
                                    <td id="ribbonPanel" >
                                      <dx:ASPxRibbon StylesTabControl-Tab-Width="300px" ID="ASPxRibbon1" ClientInstanceName="MainMenuRibbon" runat="server" Width="100%" FileTabText="Gestion des Resources" Font-Size="12px" Styles-TabContent-Height="100px" Styles-GroupLabel-Font-Size="11px" Styles-GroupLabel-Font-Bold="false" Styles-FileTab-Height="30px" StylesTabControl-Tab-Height="30px" Styles-GroupLabel-ForeColor="#888888" Theme="Office365">
                                               
        <Tabs>
            <dx:RibbonTab Name="tabTableauBord" runat="server" Text="Statistiques et Données:" >
                          <Groups>

    <dx:RibbonGroup  Name="RibbonSuiviStats" runat="server"   >
        <Items>
<dx:RibbonButtonItem Size="Large" Name="LargeStatSalaire" runat="server" Text="Statistiques Salaire " LargeImage-IconID="xaf_action_organizedashboard_32x32"></dx:RibbonButtonItem>
<dx:RibbonButtonItem Size="Large" Name="LargeStatConge" runat="server" Text="Statistiques de Conge"  LargeImage-IconID="scheduling_time_16x16office2013"></dx:RibbonButtonItem>
<dx:RibbonButtonItem Size="Large" Name="LargeStatOffreEmploi" runat="server" Text="Statistiques Offre d'emploi" LargeImage-IconID="xaf_action_organizedashboard_32x32"></dx:RibbonButtonItem>            </Items>
    </dx:RibbonGroup>

</Groups>

            </dx:RibbonTab>
      

            <dx:RibbonTab TabStyle-Width="300px"    Name="tabGestWorkflow" runat="server" Text="Gestion des workflows">
                <Groups>

                    <dx:RibbonGroup  Name="RibbonSuiviEq" runat="server" Text="Suivi Des Employer"  >
                        <Items>
                            <dx:RibbonButtonItem Size="Large" Name="LargeSuiviEq" runat="server" Text="Employer" LargeImage-IconID="xaf_action_organizedashboard_32x32"></dx:RibbonButtonItem>
                            <dx:RibbonButtonItem Size="Large" Name="LargePlanInter" runat="server" Text="Gestion de Conge"  LargeImage-IconID="scheduling_time_16x16office2013"></dx:RibbonButtonItem>
                        </Items>
                    </dx:RibbonGroup>
                    <dx:RibbonGroup Name="RibbonSuiviAgent" runat="server" Text="Suivi d'offre d'emploi">
                        <Items>
                            <dx:RibbonButtonItem Size="Large" Name="LargeJob" Text="Gestion de d'offre d'emploi" runat="server" Visible="true" LargeImage-IconID="scheduling_groupbyresource_32x32"></dx:RibbonButtonItem>
                        </Items>
                    </dx:RibbonGroup>
                </Groups>
            </dx:RibbonTab>
          
            <dx:RibbonTab Name="tabSettings" runat="server" Text="Paramétrages">
            </dx:RibbonTab>
         
        </Tabs>
        <ClientSideEvents ActiveTabChanged="MainMenuRibbon_ActiveTabChanged" CommandExecuted="MainMenuRibbon_CommandExecuted"></ClientSideEvents>
    </dx:ASPxRibbon> 
                                    </td>
                                </tr>
                               
                            </table>
                                
                        </td>
                    </tr>

                </table>
            <div style="padding-right: 2px;">
                    <iframe name="ifrDetails" src="StatSalaire.aspx" style="border-right: 1px solid #C0C0C0; border-left: 1px solid #C0C0C0; border-bottom: 1px solid #C0C0C0; background-color: Transparent;" width="100%" height="950px" frameborder="1" scrolling="no" id="Iframe1"></iframe>
                </div>
         

    
    <dx:ASPxPopupControl ID="PopupEmployer" runat="server"
    ClientInstanceName="popupWind"
  Theme="Office365"
    Width="700px"
    Height="580px"
    HeaderText="Remarque de client"
    Modal="True"
    PopupHorizontalAlign="WindowCenter"
    PopupVerticalAlign="WindowCenter"
    ShowCloseButton="True"
    AllowDragging="True"
    ZIndex="99999">
</dx:ASPxPopupControl>

    <dx:ASPxPopupControl ID="PopupMotPass" ClientInstanceName="PopupMotPass" AutoUpdatePosition="false" runat="server" Theme="Glass" Width="400px"
        HeaderText="Modifier votre mot de passe"
        Modal="True"
        PopupHorizontalAlign="WindowCenter"
        PopupVerticalAlign="WindowCenter">


        <HeaderImage Url="~/Image/Session.jpg" Width="25">
        </HeaderImage>

        <ContentCollection>
            <dx:PopupControlContentControl ID="PopupControlContentControl1" runat="server">

                <dx:ASPxCallbackPanel ID="cpPopup" runat="server" ClientInstanceName="cpPopup" Theme="Office2010Blue">
                    <ClientSideEvents EndCallback="endCallMotsPass" />
                    <PanelCollection>

                        <dx:PanelContent ID="PanelContent2" runat="server">
                            <table widht="100%">
                                <tr>
                                    <td>
                                        <dx:ASPxLabel ID="LblMot" runat="server" Text="Nouveau Mot de passe">
                                        </dx:ASPxLabel>
                                    </td>
                                    <td>
                                        <dx:ASPxTextBox ID="txtMotsPass" ClientInstanceName="txtMotsPass" Password="true" Theme="Glass" runat="server" Width="170px"></dx:ASPxTextBox>
                                    </td>
                                </tr>

                                <tr>
                                    <td>
                                        <dx:ASPxLabel ID="LblCon" runat="server" Text="Confirmez le mot de passe"></dx:ASPxLabel>
                                    </td>
                                    <td>
                                        <dx:ASPxTextBox ID="txtConfirMotsPass" ClientInstanceName="txtConfirMotsPass" Password="true" Theme="Glass" runat="server" Width="170px"></dx:ASPxTextBox>
                                    </td>
                                </tr>
                            </table>
                            <table border="0" width="100%">
                                <tr>
                                    <td align="right" width="80%">
                                        <dx:ASPxButton ID="buttonOk" runat="server" Text="Ok" Width="100px" Theme="Glass"
                                            AutoPostBack="false">
                                            <ClientSideEvents Click="function(s, e) {

                                                       cpPopup.PerformCallback();
                                                     //  PopupMotPass.Hide();

                                  }"></ClientSideEvents>
                                        </dx:ASPxButton>
                                    </td>
                                    <td>
                                        <dx:ASPxButton ID="ButtonAnnuler" runat="server" Text="Annuler" Width="100px" Theme="Glass"
                                            AutoPostBack="false">
                                            <ClientSideEvents Click="function(s, e) {PopupMotPass.Hide();}" />
                                        </dx:ASPxButton>
                                    </td>
                                </tr>
                            </table>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>
    <dx:ASPxPopupControl ID="ErrorPopup" runat="server" ClientInstanceName="ErrorPopup" AutoUpdatePosition="false"
        runat="server" Theme="Office365" Width="400px" 
         Height="300px"
        Modal="True"
        PopupHorizontalAlign="WindowCenter"
        PopupVerticalAlign="WindowCenter">
    <ContentCollection>
        <dx:PopupControlContentControl>
            <asp:Label ID="ErrorMessageLabel" runat="server" ClientIDMode="Static" Text=""></asp:Label>
        </dx:PopupControlContentControl>
    </ContentCollection>
</dx:ASPxPopupControl>

    <dx:ASPxPopupControl ID="PopupAlert" ClientInstanceName="PopupAlert" AutoUpdatePosition="false"
        runat="server" Theme="Glass" Width="400px" HeaderText="Information"
        Modal="True"
        PopupHorizontalAlign="WindowCenter"
        PopupVerticalAlign="WindowCenter">
        <HeaderImage Url="~/Image/Session.jpg" Width="25">
        </HeaderImage>

        <ContentCollection>
            <dx:PopupControlContentControl ID="PopupControlContentControl2" runat="server">




                <table width="100%">
                    <tr align="center">

                        <td>
                            <dx:ASPxLabel ID="lblErr" runat="server" ClientInstanceName="lblErr" ForeColor="Red"></dx:ASPxLabel>
                        </td>

                    </tr>

                    <tr>
                        <td align="right">
                            <dx:ASPxButton ID="ASPxButton14" runat="server" Text="Fermer" Width="100%" AutoPostBack="False"
                                Theme="Glass">
                                <ClientSideEvents Click="function(s, e) {
                                                   PopupAlert.Hide();  	
                                                   }"></ClientSideEvents>
                            </dx:ASPxButton>
                        </td>
                    </tr>
                </table>
            </dx:PopupControlContentControl>

        </ContentCollection>
    </dx:ASPxPopupControl>


    <dx:ASPxPopupControl ID="PopupMessage" runat="server" ClientInstanceName="PopupMessage" Modal="True" ShowCloseButton="True" Width="400px">
    <ContentCollection>
        <dx:PopupControlContentControl runat="server">
            <span id="lblPopupMessageClient" style="color: #333;"></span>
            <br /><br />
            <dx:ASPxButton ID="btnPopupOk" runat="server" Text="OK" AutoPostBack="false" ClientInstanceName="btnPopupOk" />
        </dx:PopupControlContentControl>
    </ContentCollection>
</dx:ASPxPopupControl>







    <dx:ASPxPopupControl ID="popupDetails" runat="server"
    ClientInstanceName="popupDetails"
    Theme="Office365"
    Width="1200px"
    Height="700"
    HeaderText="Détails de la Candidature"
    Modal="True"
    ShowCloseButton="True"
    AllowDragging="True"
    PopupHorizontalAlign="WindowCenter"
    PopupVerticalAlign="WindowCenter">
</dx:ASPxPopupControl>

</asp:Content>
