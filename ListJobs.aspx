<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ListJobs.aspx.cs" Inherits="ListJobs" %>

<%@ Import Namespace="System.Web" %>
<%@ Import Namespace="System" %>
<%@ Register Assembly="DevExpress.Web.v21.2, Version=21.2.8.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title>Gestion des Offres d'Emploi</title>
</head>
<script type="text/javascript">


    window.addEventListener("load", function () {
        setTimeout(function () {
            var jobItems = document.getElementsByClassName("job-item");
            if (jobItems.length === 0) return;

            var firstJob = jobItems[0];
            var onclickAttr = firstJob.getAttribute("onclick");
            if (!onclickAttr) return;

            var match = onclickAttr.match(/onJobClick\(\s*'([^']+)'/);
            if (!match) return;
            var firstJobId = match[1];

            if (window.hiddenJobId && typeof window.hiddenJobId.Set === "function") {
                window.hiddenJobId.Set('value', firstJobId);
            }

            var splitter = ASPxClientSplitter.Cast('spltitter');
            var rightPane = splitter.GetPaneByName('MainContainer');
            rightPane.SetContentUrl('ListeCandidatures.aspx?JobId=' + firstJobId);
        }, 200); 
    });






    function popup(url, height, width, title) {
        popupWind.SetSize(height, width);
        popupWind.SetHeaderText(title);
        popupWind.SetContentUrl(url);
        popupWind.Show();
    }

    function onJobClick(JobId, Titre, Description, TypeContrat, Salaire, Localisation, 
        DatePublication, DateExpiration, Statut, NombreCandidatures, Competences, Experience) {
/*
        lblTitreJob.SetText(Titre);
        lblDescriptionJob.SetText(Description);
        lblTypeContratJob.SetText(TypeContrat);
        lblSalaireJob.SetText(Salaire);
        lblLocalisationJob.SetText(Localisation);
        lblDatePublicationJob.SetText(DatePublication);
        lblDateExpirationJob.SetText(DateExpiration);
        lblStatutJob.SetText(Statut);
        lblNombreCandidaturesJob.SetText(NombreCandidatures + ' candidatures');
        lblCompetencesJob.SetText(Competences);
        lblExperienceJob.SetText(Experience);
        */
        hiddenJobId.Set('value', JobId);
 
        var splitter = ASPxClientSplitter.Cast('spltitter');
        var rightPane = splitter.GetPaneByName('MainContainer');
        console.log(JobId);
        rightPane.SetContentUrl('ListeCandidatures.aspx?JobId=' + JobId);
    }

    function onMenuItemClick(s, e) {
        switch (e.item.name) {
            case "addJob":
                CreationJob();
                break;
            case "editJob":
                ModificationJob();
                break;
            case "deleteJob":
                SuppressionJob();
                break;
        
        
        }
    }

    function CreationJob() {
        parent.popup("AjoutJob.aspx", 900, 650, "Création d'Offre d'Emploi");
    }

    function ModificationJob() {
        var jobId = hiddenJobId.Get('value');
        if (!jobId) {
            alert('Veuillez sélectionner un poste à modifier');
            return;
        }
        parent.popup("ModificationJob.aspx?JobId=" + jobId, 900, 650, "Modification d'Offre d'Emploi");
    }

    function SuppressionJob() {
        var jobId = hiddenJobId.Get('value');
        if (!jobId) {
            alert('Veuillez sélectionner un poste à supprimer');
            return;
        }
        parent.popup("SuppressionJob.aspx?JobId=" + jobId, 580, 300, "Suppression d'Offre d'Emploi");
    }

 

  

    function RefreshJobData() {
        __doPostBack('RepeaterJobs', '');
    }

    function RefreshLeftSplitter() {
        location.reload();
    }

    window.addEventListener("load", function () {
        var jobItems = document.getElementsByClassName("job-reference");
        if (jobItems.length === 0) return;
        var grandParent = jobItems[0].parentElement && jobItems[0].parentElement.parentElement;
        if (grandParent) {
            grandParent.click();
        }
    });

    function filterByStatus(status) {
        var jobItems = document.getElementsByClassName("job-item");
        for (var i = 0; i < jobItems.length; i++) {
            var jobStatus = jobItems[i].getAttribute('data-status');
            if (status === 'all' || jobStatus === status) {
                jobItems[i].style.display = 'block';
            } else {
                jobItems[i].style.display = 'none';
            }
        }
    }
</script>

<style>
    .formLayout, .formLayout * {
        padding-left: 0px;
    }
    .formLayout .dxflGroupBox_Office365 {
        padding-left: 0 !important;
    }
    .dxflNestedControlCell_Office365 {
        padding-left: 0 !important;
    }
    .scroll-hide {
        overflow-y: auto;
        -ms-overflow-style: none;
        scrollbar-width: none;
    }
    .scroll-hide::-webkit-scrollbar {
        display: none;
    }
    .status-actif { color: #28a745; font-weight: bold; }
    .status-expire { color: #dc3545; font-weight: bold; }
    .status-brouillon { color: #ffc107; font-weight: bold; }
    .status-suspendu { color: #6c757d; font-weight: bold; }
</style>

<body>
    <form id="form1" runat="server">
        <div style="margin-top:10px;">
                <div style="color: #7092BE; width: 100%; font-family: Segoe UI; font-size: 15pt; font-weight: bold; text-align: left; padding-top: 5px; padding-bottom: 5px; padding-left: 10px;">
        Gestion des Offres d'Emploi
    </div>
            <dx:ASPxHiddenField ID="hiddenJobId" runat="server" ClientInstanceName="hiddenJobId"></dx:ASPxHiddenField>

            <dx:ASPxSplitter ID="spltitter" runat="server"
                FullscreenMode="True" Width="100%" Height="800px" Orientation="Horizontal" Theme="Office365">

                <Panes>
                    <dx:SplitterPane Name="ListBoxContainer" ShowCollapseBackwardButton="True" ShowCollapseForwardButton="True"
                        ShowSeparatorImage="True" Size="34%" MinSize="400px" ScrollBars="None" PaneStyle-Paddings-PaddingLeft="10px">
                        <ContentCollection>
                            <dx:SplitterContentControl ID="SplitterContentControl1" runat="server">
                                
                                <div style="margin-bottom:20px; margin-top:20px; display:flex; flex-direction:column; align-items:center; justify-content:space-between; padding:10px; background:white; ">
    <div style="width:100%; display:flex; align-items:center; justify-content:space-between;">
        <div >
            <dx:ASPxComboBox ID="cmbStatusFilter" runat="server" Theme="Office365" Width="150px" 
                ClientInstanceName="cmbStatusFilter" Caption="Statut:">
                <Items>
                    <dx:ListEditItem Text="Tous" Value="all" Selected="true" />
                    <dx:ListEditItem Text="Actif" Value="Actif" />
                    <dx:ListEditItem Text="Expiré" Value="Expiré" />
                    <dx:ListEditItem Text="Brouillon" Value="Brouillon" />
                    <dx:ListEditItem Text="Suspendu" Value="Suspendu" />
                </Items>
                <ClientSideEvents SelectedIndexChanged="function(s,e){ filterByStatus(s.GetValue()); }" />
            </dx:ASPxComboBox>
        </div>
        <div width="5%" style="padding-left:18px;">
            <dx:ASPxPopupMenu ID="PopupMenu1" runat="server" ClientInstanceName="popupMenu"
                PopupHorizontalAlign="LeftSides" PopupVerticalAlign="Below" Theme="Office365">
                <ClientSideEvents ItemClick="onMenuItemClick" />
                <Items>
                    <dx:MenuItem Name="addJob" Text="Créer Offre d'Emploi">
                        <Image Url="../Image/add.png" Width="16px" Height="16px" />
                    </dx:MenuItem>
                    <dx:MenuItem Name="editJob" Text="Modifier Offre">
                        <Image Url="../Image/edit_file.png" Width="16px" Height="16px" />
                    </dx:MenuItem>
                    <dx:MenuItem Name="deleteJob" Text="Supprimer Offre">
                        <Image Url="../Image/Delete_32x32.png" Width="16px" Height="16px" />
                    </dx:MenuItem>
              
                    
                </Items>
            </dx:ASPxPopupMenu>
            <div >
                <dx:ASPxButton ID="btnShowMenu" runat="server" Text="Actions" AutoPostBack="False" Theme="Office365" >
                    <ClientSideEvents Click="function(s,e){ popupMenu.ShowAtElement(s.GetMainElement()); }" />
                    <Image Url="../Image/edit_file.png" Width="16px" Height="16px" />
                </dx:ASPxButton>
            </div>
        </div>
    </div>
</div>

                                <div class="scroll-hide" style="height: 100%; padding: 5px;">
                                    <asp:Repeater ID="RepeaterJobs" runat="server" DataSourceID="SqlJobs">
                                        <ItemTemplate>
                                            <div class="job-item dx-theme-accent-as-background-color" 
                                                 data-status='<%# Eval("Statut") %>'
                                                 onclick="onJobClick(
                                                    '<%# Eval("JobId") %>',
                                                    '<%# HttpUtility.JavaScriptStringEncode(Eval("Titre").ToString()) %>',
                                                    '<%# HttpUtility.JavaScriptStringEncode(Eval("Description").ToString()) %>',
                                                    '<%# HttpUtility.JavaScriptStringEncode(Eval("TypeContrat").ToString()) %>',
                                                    '<%# HttpUtility.JavaScriptStringEncode(Eval("Salaire").ToString()) %>',
                                                    '<%# HttpUtility.JavaScriptStringEncode(Eval("Localisation").ToString()) %>',
                                                    '<%# Eval("DatePublication") != DBNull.Value ? ((DateTime)Eval("DatePublication")).ToString("dd/MM/yyyy") : "Non défini" %>',
                                                    '<%# Eval("DateExpiration") != DBNull.Value ? ((DateTime)Eval("DateExpiration")).ToString("dd/MM/yyyy") : "Non défini" %>',
                                                    '<%# HttpUtility.JavaScriptStringEncode(Eval("Statut").ToString()) %>',
                                                    '<%# Eval("NombreCandidatures") != DBNull.Value ? Eval("NombreCandidatures").ToString() : "0" %>',
                                                    '<%# HttpUtility.JavaScriptStringEncode(Eval("Competences").ToString()) %>',
                                                    '<%# HttpUtility.JavaScriptStringEncode(Eval("Experience").ToString()) %>'
                                                 )"
                                                 style="cursor: pointer; border: 1px solid #d4d4d4; padding: 15px; margin-bottom: 8px; background: white; box-shadow: 0 1px 3px rgba(0,0,0,0.1); transition: all 0.2s ease;"
                                                 onmouseover="this.style.backgroundColor='#f0f8ff'; this.style.borderColor='#7092BE';"
                                                 onmouseout="this.style.backgroundColor='white'; this.style.borderColor='#d4d4d4';">

                                                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 10px;">
                                                    <h5 style="color: #2c5aa0; font-size: 16px; margin: 0;">
                                                        <%# Eval("Titre") %>
                                                    </h5>
                                                    <span style="color: #666; font-size: 13px;" class="job-reference">
                                                        Réf: <%# Eval("JobId") %>
                                                    </span>
                                                </div>

                                                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 8px;">
                                                    <span style="color: #666; font-size: 12px;">
                                                        <%# Eval("TypeContrat") %> - <%# Eval("Localisation") %>
                                                    </span>
                                                    <span class="status-<%# Eval("Statut").ToString().ToLower().Replace("é", "e") %>" style="font-size: 12px; ">
                                                        <%# Eval("Statut") %>
                                                    </span>
                                                </div>

                                                <div style="color: #888; font-size: 11px;">
                                                    Publié: <%# Eval("DatePublication") != DBNull.Value ? ((DateTime)Eval("DatePublication")).ToString("dd/MM/yyyy") : "Non défini" %> |
                                                    Candidatures: <%# Eval("NombreCandidatures") != DBNull.Value ? Eval("NombreCandidatures").ToString() : "0" %>
                                                </div>
                                            </div>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </div>

                            </dx:SplitterContentControl>
                        </ContentCollection>
                    </dx:SplitterPane>

                    <dx:SplitterPane Name="MainContainer" AutoHeight="false" ScrollBars="Vertical" ContentUrl="ListeCandidatures.aspx"  >
                        <ContentCollection>
                            <dx:SplitterContentControl ID="splitMain" runat="server">

                                <%--<dx:ASPxFormLayout ID="FormFilter" ClientInstanceName="FormFilter" runat="server" 
                                    CssClass="formLayout" Theme="Office365" Paddings-Padding="30px" Paddings-PaddingTop="49px">
                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                    
                                    <Items>
                                        <dx:LayoutGroup 
                                            Caption="Détails de l'Offre d'Emploi"
                                            GroupBoxDecoration="Box"
                                            GroupBoxStyle-Caption-Font-Bold="true"
                                            GroupBoxStyle-Caption-Font-Size="XX-Large"
                                            ColumnCount="2"
                                            ClientVisible="true">

                                            <Items>
                                                <dx:LayoutItem 
                                                    FieldName="Titre"
                                                    ColumnSpan="2"
                                                    Caption="Titre du Poste"
                                                    CaptionStyle-Font-Size="Medium"
                                                    Paddings-PaddingBottom="12px">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxLabel ID="lblTitreJob" runat="server" ClientInstanceName="lblTitreJob">
                                                                <Font Size="Large" Bold="true" />
                                                            </dx:ASPxLabel>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem 
                                                    FieldName="TypeContrat"
                                                    Caption="Type de Contrat"
                                                    CaptionStyle-Font-Size="Medium"
                                                    Paddings-PaddingBottom="10px">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxLabel ID="lblTypeContratJob" runat="server" ClientInstanceName="lblTypeContratJob">
                                                                <Font Size="Medium" />
                                                            </dx:ASPxLabel>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem 
                                                    FieldName="Salaire"
                                                    Caption="Salaire"
                                                    CaptionStyle-Font-Size="Medium"
                                                    Paddings-PaddingBottom="10px">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxLabel ID="lblSalaireJob" runat="server" ClientInstanceName="lblSalaireJob">
                                                                <Font Size="Medium" />
                                                            </dx:ASPxLabel>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem 
                                                    FieldName="Localisation"
                                                    Caption="Localisation"
                                                    CaptionStyle-Font-Size="Medium"
                                                    Paddings-PaddingBottom="10px">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxLabel ID="lblLocalisationJob" runat="server" ClientInstanceName="lblLocalisationJob">
                                                                <Font Size="Medium" />
                                                            </dx:ASPxLabel>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem 
                                                    FieldName="DatePublication"
                                                    Caption="Date de Publication"
                                                    CaptionStyle-Font-Size="Medium"
                                                    Paddings-PaddingBottom="10px">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxLabel ID="lblDatePublicationJob" runat="server" ClientInstanceName="lblDatePublicationJob">
                                                                <Font Size="Medium" />
                                                            </dx:ASPxLabel>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem 
                                                    FieldName="DateExpiration"
                                                    Caption="Date d'Expiration"
                                                    CaptionStyle-Font-Size="Medium"
                                                    Paddings-PaddingBottom="10px">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxLabel ID="lblDateExpirationJob" runat="server" ClientInstanceName="lblDateExpirationJob">
                                                                <Font Size="Medium" />
                                                            </dx:ASPxLabel>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem 
                                                    FieldName="Statut"
                                                    Caption="Statut"
                                                    CaptionStyle-Font-Size="Medium"
                                                    Paddings-PaddingBottom="10px">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxLabel ID="lblStatutJob" runat="server" ClientInstanceName="lblStatutJob">
                                                                <Font Size="Medium" Bold="true" />
                                                            </dx:ASPxLabel>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem 
                                                    FieldName="NombreCandidatures"
                                                    Caption="Nombre de Candidatures"
                                                    CaptionStyle-Font-Size="Medium"
                                                    Paddings-PaddingBottom="10px">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxLabel ID="lblNombreCandidaturesJob" runat="server" ClientInstanceName="lblNombreCandidaturesJob">
                                                                <Font Size="Medium" Bold="true" />
                                                            </dx:ASPxLabel>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                            </Items>
                                        </dx:LayoutGroup>

                                        <dx:LayoutGroup Caption="Description du Poste">
                                            <Items>
                                                <dx:LayoutItem ShowCaption="False">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxMemo ID="memoDescriptionJob" runat="server" ClientInstanceName="lblDescriptionJob" 
                                                                ReadOnly="true" Height="150px" Width="100%" Theme="Office365">
                                                                <Border BorderStyle="None" />
                                                            </dx:ASPxMemo>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                            </Items>
                                        </dx:LayoutGroup>

                                        <dx:LayoutGroup Caption="Compétences Requises">
                                            <Items>
                                                <dx:LayoutItem ShowCaption="False">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxLabel ID="lblCompetencesJob" runat="server" ClientInstanceName="lblCompetencesJob">
                                                                <Font Size="Medium" />
                                                            </dx:ASPxLabel>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                            </Items>
                                        </dx:LayoutGroup>

                                        <dx:LayoutGroup Caption="Expérience Requise">
                                            <Items>
                                                <dx:LayoutItem ShowCaption="False">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxLabel ID="lblExperienceJob" runat="server" ClientInstanceName="lblExperienceJob">
                                                                <Font Size="Medium" />
                                                            </dx:ASPxLabel>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                            </Items>
                                        </dx:LayoutGroup>

                                    </Items>
                                </dx:ASPxFormLayout>--%>

                            </dx:SplitterContentControl>
                        </ContentCollection>
                    </dx:SplitterPane>
                </Panes>
            </dx:ASPxSplitter>

            <dx:ASPxPopupControl ID="PopupJob" runat="server"
                ClientInstanceName="popupWind"
                Theme="Office365"
                Width="700px"
                Height="380px"
                HeaderText="Gestion des Emplois"
                Modal="True"
                AutoUpdatePosition="false"
                PopupHorizontalAlign="WindowCenter"
                PopupVerticalAlign="TopSides"
                ShowCloseButton="True"
                AllowDragging="True"
                ZIndex="99999">
            </dx:ASPxPopupControl>

            <asp:SqlDataSource ID="SqlJobs" runat="server" 
                ConnectionString="<%$ ConnectionStrings:ErpAppConnectionString %>"
                SelectCommand="SELECT_ALL_JOBS" SelectCommandType="StoredProcedure"
                InsertCommand="INSERT_JOB" InsertCommandType="StoredProcedure"
                DeleteCommand="DELETE_JOB" DeleteCommandType="StoredProcedure"
                UpdateCommand="UPDATE_JOB" UpdateCommandType="StoredProcedure">
                
                <InsertParameters>
                    <asp:Parameter Name="Titre" />
                    <asp:Parameter Name="Description" />
                    <asp:Parameter Name="TypeContrat" />
                    <asp:Parameter Name="Salaire" />
                    <asp:Parameter Name="Localisation" />
                    <asp:Parameter Name="DateExpiration" />
                    <asp:Parameter Name="Competences" />
                    <asp:Parameter Name="Experience" />
                    <asp:Parameter Name="Statut" />
                </InsertParameters>

                <DeleteParameters>
                    <asp:Parameter Name="JobId" />
                </DeleteParameters>

                <UpdateParameters>
                    <asp:Parameter Name="JobId" />
                    <asp:Parameter Name="Titre" />
                    <asp:Parameter Name="Description" />
                    <asp:Parameter Name="TypeContrat" />
                    <asp:Parameter Name="Salaire" />
                    <asp:Parameter Name="Localisation" />
                    <asp:Parameter Name="DateExpiration" />
                    <asp:Parameter Name="Competences" />
                    <asp:Parameter Name="Experience" />
                    <asp:Parameter Name="Statut" />
                </UpdateParameters>
            </asp:SqlDataSource>

        </div>
    </form>
</body>
</html>