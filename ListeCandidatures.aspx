<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ListeCandidatures.aspx.cs" Inherits="ListeCandidatures" %>
<%@ Import Namespace="System.Web" %>
<%@ Import Namespace="System" %>
<%@ Register Assembly="DevExpress.Web.v21.2, Version=21.2.8.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title>Gestion des Candidatures</title>
    <style>
    div[style*="overflow-y: auto"]::-webkit-scrollbar {
        display: none;
    }

    .dxm-item {
        background: #2c5aa0 !important;
        color: #fff !important;
        border-radius: 4px;
        margin: 4px 0;
        padding: 8px 16px !important;
        font-weight: bold;
        transition: background 0.2s;
        cursor: pointer;
        border: none !important;
        display: flex;
        align-items: center;
    }
    .dxm-item:hover {
        background: #7092BE !important;
        color: #fff !important;
    }
    .dxm-image {
        margin-right: 8px;
        vertical-align: middle;
    }

    .status-nouveau { color: #17a2b8; font-weight: bold; }
    .status-preselectionne { color: #ffc107; font-weight: bold; }
    .status-entretien { color: #fd7e14; font-weight: bold; }
    .status-accepte { color: #28a745; font-weight: bold; }
    .status-refuse { color: #dc3545; font-weight: bold; }
    .status-en-attente { color: #6c757d; font-weight: bold; }

    .score-high { color: #28a745; font-weight: bold; }
    .score-medium { color: #ffc107; font-weight: bold; }
    .score-low { color: #dc3545; font-weight: bold; }
.candidate-row {
    transition: opacity 0.2s;
}

.candidate-row[style*="display: none"] {
    opacity: 0.3;
}


.dxgvDataRow td[aria-describedby*="Score"], 
.dxgvDataRow td[data-column="Score"] {
    font-weight: bold;
    color: #1976d2;
    text-align: center;
    font-family: monospace;
}
</style>
</head>

    <script type="text/javascript">
        function filterByScore(minScore) {
            minScore = parseInt(minScore, 10) || 0;
            var rows = document.querySelectorAll('.candidate-row');
            for (var i = 0; i < rows.length; i++) {
                var score = parseInt(rows[i].getAttribute('data-score'), 10) || 0;
                rows[i].style.display = (score >= minScore) ? '' : 'none';
            }
        }

        if (typeof gridCandidates !== "undefined" && gridCandidates.EndCallback) {
            gridCandidates.EndCallback.AddHandler(function () {
                var minScore = cmbScoreFilter.GetValue();
                filterByScore(minScore);
            });
        }

        window.onload = function () {
            if (typeof cmbScoreFilter !== "undefined") {
                filterByScore(cmbScoreFilter.GetValue());
            }
        };
</script>
<script type="text/javascript">
    function popup(url, height, width, title) {
        popupWind.SetSize(height, width);
        popupWind.SetHeaderText(title);
        popupWind.SetContentUrl(url);
        popupWind.Show();
    }

    function onMenuItemClick(s, e) {
        var selectedRows = gridCandidates.GetSelectedRowKeys();
        if (selectedRows.length === 0) {
            alert('Veuillez sélectionner un candidat');
            return;
        }
        var candidatId = selectedRows[0];

        switch (e.item.name) {
            case "viewCandidate":
                VoirCandidat(candidatId);
                break;
            case "scheduleInterview":
                PlanifierEntretien(candidatId);
                break;
            case "acceptCandidate":
                AccepterCandidat(candidatId);
                break;
            case "rejectCandidate":
                RefuserCandidat(candidatId);
                break;
            case "sendEmail":
                EnvoyerEmail(candidatId);
                break;
            case "addNotes":
                AjouterNotes(candidatId);
                break;
        }
    }

    function VoirCandidat(candidatId) {
        parent.popup("DetailCandidat.aspx?CandidatId=" + candidatId, 1000, 700, "Détail du Candidat");
    }

    function PlanifierEntretien(candidatId) {
        parent.popup("PlanifierEntretien.aspx?CandidatId=" + candidatId, 800, 600, "Planifier un Entretien");
    }

    function AccepterCandidat(candidatId) {
        if (confirm('Êtes-vous sûr de vouloir accepter cette candidature?')) {
            __doPostBack('AcceptCandidate', candidatId);
        }
    }

    function RefuserCandidat(candidatId) {
        parent.popup("RefuserCandidat.aspx?CandidatId=" + candidatId, 600, 400, "Refuser la Candidature");
    }

    function EnvoyerEmail(candidatId) {
        parent.popup("EnvoyerEmail.aspx?CandidatId=" + candidatId, 800, 600, "Envoyer un Email");
    }

    function AjouterNotes(candidatId) {
        parent.popup("AjouterNotes.aspx?CandidatId=" + candidatId, 700, 500, "Ajouter des Notes");
    }

    function RefreshCandidateData() {
        gridCandidates.Refresh();
    }

  
</script>
 


<body>
    <form id="form1" runat="server">
        <div style="margin-top:10px;">

            <table width="100%" style="margin-bottom:20px; margin-top:10px;">
                <tr>
                    <td width="70%">
                        <div style="color: #7092BE; width: 100%; font-family: Segoe UI; font-size: 15pt; font-weight: bold; text-align: left; padding-top: 5px; padding-bottom: 5px; padding-left: 10px;">
                            Gestion des Candidatures
                        </div>
                    </td>
                    <td width="15%" style="padding-right:5px;">
                        

                    </td>
                    <td width="10%" style="padding-right:5px;">
                   <dx:ASPxComboBox ID="cmbScoreFilter" runat="server" Theme="Office365" Width="120px" 
    ClientInstanceName="cmbScoreFilter" Caption="Score min:">
    <Items>
        <dx:ListEditItem Text="Tous" Value="0" Selected="true" />
        <dx:ListEditItem Text="80+" Value="80" />
        <dx:ListEditItem Text="60+" Value="60" />
        <dx:ListEditItem Text="40+" Value="40" />
    </Items>
<ClientSideEvents SelectedIndexChanged="function(s,e){ filterByScore(s.GetValue()); }" />

                   </dx:ASPxComboBox>
                    </td>
                    <td width="5%" style="padding-right:10px;">
                        <dx:ASPxPopupMenu ID="PopupMenu1" runat="server" ClientInstanceName="popupMenu"
                            PopupHorizontalAlign="LeftSides" PopupVerticalAlign="Below" Theme="Office365">
                            <ClientSideEvents ItemClick="onMenuItemClick" />
                            <Items>
                                <dx:MenuItem Name="viewCandidate" Text="Voir Détails">
                                    <Image Url="../Image/view.png" Width="16px" Height="16px" />
                                </dx:MenuItem>
                                <dx:MenuItem Name="scheduleInterview" Text="Planifier Entretien">
                                    <Image Url="../Image/calendar.png" Width="16px" Height="16px" />
                                </dx:MenuItem>
                                <dx:MenuItem Name="acceptCandidate" Text="Accepter">
                                    <Image Url="../Image/accept.png" Width="16px" Height="16px" />
                                </dx:MenuItem>
                                <dx:MenuItem Name="rejectCandidate" Text="Refuser">
                                    <Image Url="../Image/reject.png" Width="16px" Height="16px" />
                                </dx:MenuItem>
                                <dx:MenuItem Name="sendEmail" Text="Envoyer Email">
                                    <Image Url="../Image/email.png" Width="16px" Height="16px" />
                                </dx:MenuItem>
                                <dx:MenuItem Name="addNotes" Text="Ajouter Notes">
                                    <Image Url="../Image/notes.png" Width="16px" Height="16px" />
                                </dx:MenuItem>
                            </Items>
                        </dx:ASPxPopupMenu>
                    <div style="width:100%; height:100%; display:flex; flex-direction:column; justify-content:center; align-items:center; background-color:red;">
      <dx:ASPxButton ID="btnAddApplication" runat="server" Text="Ajouter une Candidature" AutoPostBack="False" Theme="Office365" style="">
          <ClientSideEvents Click="function(s,e){ popupAddApplication.Show(); }" />
          <Image Url="../Image/add.png" Width="16px" Height="16px" />
      </dx:ASPxButton>
  </div>
                    </td>
                </tr>
            </table>

<dx:ASPxGridView ID="gridCandidates" runat="server"
    DataSourceID="SqlJobApplications"
    AutoGenerateColumns="False"
    KeyFieldName="ApplicationId"
    ClientInstanceName="gridCandidates"
    OnCustomUnboundColumnData="gridCandidates_CustomUnboundColumnData"
    Theme="Office365"
    Width="100%"
    ShowVerticalLines="False"
    ShowHorizontalLines="False"
        OnRowDataBound="gridCandidates_RowDataBound"
>
                
<Columns>
 
    <dx:GridViewDataTextColumn FieldName="NomPrenom" Caption="Nom &amp; Prénom" Width="25%" />
    <dx:GridViewDataTextColumn FieldName="Email" Caption="Email" Width="20%">
        <CellStyle Font-Names="monospace" />
    </dx:GridViewDataTextColumn>
    <dx:GridViewDataTextColumn FieldName="DateCandidature" Caption="Date" Width="15%" PropertiesTextEdit-DisplayFormatString="dd/MM/yyyy">
        <CellStyle Font-Names="monospace" />
    </dx:GridViewDataTextColumn>
    <dx:GridViewDataTextColumn FieldName="ApplicationStatut" Caption="Statut" Width="12%" />
    <dx:GridViewDataTextColumn FieldName="Score" Caption="Score" Width="10%">
        <CellStyle Font-Names="monospace" />
    </dx:GridViewDataTextColumn>
        <dx:GridViewDataTextColumn Caption="Details:" Width="10%">
    <DataItemTemplate>
  

<dx:ASPxButton ID="btnDetails" runat="server" Text="Détails" CssClass="btn btn-info"  Theme="Metropolis"
    AutoPostBack="False"
    data-jobid='<%# Eval("JobId") %>'
    data-applicationid='<%# Eval("ApplicationId") %>'
    data-candidateid='<%# Eval("CandidateId") %>'>
    <ClientSideEvents Click="function(s,e){
        var btn = s.GetMainElement();
        var url = 'DetailCondidature.aspx?JobId=' + btn.getAttribute('data-jobid') +
                  '&ApplicationId=' + btn.getAttribute('data-applicationid') +
                  '&CandidateId=' + btn.getAttribute('data-candidateid');
        if (parent && parent.parent && parent.parent.popupDetails) {
            parent.parent.popupDetails.SetContentUrl(url);
            parent.parent.popupDetails.Show();
        } else {
            window.open(url, '_blank', 'width=900,height=600,scrollbars=yes,resizable=yes');
        }
    }" />
    <Image Url="../Image/info.png" Width="16px" Height="16px" />
</dx:ASPxButton>
    </DataItemTemplate>
</dx:GridViewDataTextColumn>
<dx:GridViewDataTextColumn Caption="Modifier" Width="10%">
    <DataItemTemplate>
  
<dx:ASPxButton ID="btnEditApplication" runat="server" Text="Modifier" CssClass="btn btn-primary"  Theme="Metropolis"
    AutoPostBack="False"
    data-applicationid='<%# Eval("ApplicationId") %>'
    data-nomprenom='<%# Eval("NomPrenom") %>'
    data-email='<%# Eval("Email") %>'
    data-datecandidature='<%# Eval("DateCandidature", "{0:yyyy-MM-dd}") %>'
    data-statut='<%# Eval("ApplicationStatut") %>'
    data-score='<%# Eval("Score") %>'>
    <ClientSideEvents Click="function(s,e){
        var btn = s.GetMainElement();
        var url = 'ModificationCandidature.aspx?ApplicationId=' + btn.getAttribute('data-applicationid') +
                  '&NomPrenom=' + encodeURIComponent(btn.getAttribute('data-nomprenom')) +
                  '&Email=' + encodeURIComponent(btn.getAttribute('data-email')) +
                  '&DateCandidature=' + btn.getAttribute('data-datecandidature') +
                  '&Statut=' + encodeURIComponent(btn.getAttribute('data-statut')) +
                  '&Score=' + btn.getAttribute('data-score');
        if(typeof parent.popup === 'function') {
            parent.parent.popup(url, 700, 500, 'Modifier Candidature');
        } else {
            window.open(url, '_blank', 'width=700,height=500,scrollbars=yes,resizable=yes');
        }
    }" />
    <Image Url="../Image/edit_file.png" Width="16px" Height="16px" />
</dx:ASPxButton>

    </DataItemTemplate>
</dx:GridViewDataTextColumn>

    


</Columns>

                <Settings ShowColumnHeaders="True" ShowFilterRow="False" ShowGroupPanel="False" />
                <SettingsBehavior AllowSelectByRowClick="True" AllowSelectSingleRowOnly="True" />
                
                <Styles>
                    <Header Font-Bold="True" ForeColor="#2c5aa0" />
                    <Row BackColor="White" />
                    <RowHotTrack BackColor="#f0f8ff" />
                    <SelectedRow BackColor="#e3f2fd" ForeColor="#1976d2" />
                </Styles>
                
            </dx:ASPxGridView>

            <dx:ASPxPopupControl ID="PopupCandidate" runat="server"
                ClientInstanceName="popupWind"
                Theme="Office365"
                Width="700px"
                Height="380px"
                HeaderText="Gestion des Candidatures"
                Modal="True"
                AutoUpdatePosition="false"
                PopupHorizontalAlign="WindowCenter"
                PopupVerticalAlign="TopSides"
                ShowCloseButton="True"
                AllowDragging="True"
                ZIndex="99999">
            </dx:ASPxPopupControl>

            <asp:SqlDataSource ID="SqlJobApplications" runat="server" 
                ConnectionString="<%$ ConnectionStrings:ErpAppConnectionString %>"
                SelectCommand="SELECT_ALL_JOBAPPLICATIONS" SelectCommandType="StoredProcedure"
                InsertCommand="INSERT_JOBAPPLICATION" InsertCommandType="StoredProcedure"
                UpdateCommand="UPDATE_JOBAPPLICATION" UpdateCommandType="StoredProcedure"
                DeleteCommand="DELETE_JOBAPPLICATION" DeleteCommandType="StoredProcedure">
             <SelectParameters>
    <asp:QueryStringParameter Name="JobId" QueryStringField="JobId" Type="Int32" DefaultValue="" />
</SelectParameters>
                <InsertParameters>
                    <asp:Parameter Name="JobId" Type="Int32" />
                    <asp:Parameter Name="CandidateId" Type="Int32" />
                    <asp:Parameter Name="ApplicationDate" Type="DateTime" />
                    <asp:Parameter Name="Statut" Type="String" />
                    <asp:Parameter Name="Score" Type="Int32" />
                    <asp:Parameter Name="Notes" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="ApplicationId" Type="Int32" />
                    <asp:Parameter Name="JobId" Type="Int32" />
                    <asp:Parameter Name="CandidateId" Type="Int32" />
                    <asp:Parameter Name="ApplicationDate" Type="DateTime" />
                    <asp:Parameter Name="Statut" Type="String" />
                    <asp:Parameter Name="Score" Type="Int32" />
                    <asp:Parameter Name="Notes" Type="String" />
                </UpdateParameters>
                <DeleteParameters>
                    <asp:Parameter Name="ApplicationId" Type="Int32" />
                </DeleteParameters>
            </asp:SqlDataSource>

        </div>


                <dx:ASPxPopupControl ID="popupEditApplication" runat="server"
    ClientInstanceName="popupEditApplication"
    Theme="Office365"
    Width="500px"
    Height="400px"
    HeaderText="Modifier Candidature"
    Modal="True"
    ShowCloseButton="True"
    AllowDragging="True"
    PopupHorizontalAlign="WindowCenter"
    PopupVerticalAlign="WindowCenter">
    <ContentCollection>
        <dx:PopupControlContentControl runat="server">
            <dx:ASPxLabel ID="lblEditInfo" runat="server" Text="Formulaire de modification ici..." />
        </dx:PopupControlContentControl>
    </ContentCollection>
</dx:ASPxPopupControl>




  

<dx:ASPxPopupControl ID="popupAddApplication" runat="server"
    ClientInstanceName="popupAddApplication"
    Theme="Office365"
    Width="500px"
    Height="400px"
    HeaderText="Nouvelle Candidature"
    Modal="True"
    ShowCloseButton="True"
    AllowDragging="True"
    PopupHorizontalAlign="WindowCenter"
    PopupVerticalAlign="WindowCenter"

    >
    <ContentCollection>
        <dx:PopupControlContentControl runat="server">
            <dx:ASPxFormLayout ID="formAddApplication" runat="server" Theme="Office365">
    <Items>
        <dx:LayoutItem Caption="Offre d'emploi">
            <LayoutItemNestedControlCollection>
                <dx:LayoutItemNestedControlContainer>
                    <dx:ASPxComboBox ID="cmbJob" runat="server" DataSourceID="SqlJobs" ValueField="JobId" TextField="Titre" Width="100%" />
                </dx:LayoutItemNestedControlContainer>
            </LayoutItemNestedControlCollection>
        </dx:LayoutItem>
        <dx:LayoutItem Caption="Nom et Prénom">
            <LayoutItemNestedControlCollection>
                <dx:LayoutItemNestedControlContainer>
                    <dx:ASPxTextBox ID="txtNomPrenom" runat="server" Width="100%" />
                </dx:LayoutItemNestedControlContainer>
            </LayoutItemNestedControlCollection>
        </dx:LayoutItem>
        <dx:LayoutItem Caption="Email">
            <LayoutItemNestedControlCollection>
                <dx:LayoutItemNestedControlContainer>
                    <dx:ASPxTextBox ID="txtEmail" runat="server" Width="100%" />
                </dx:LayoutItemNestedControlContainer>
            </LayoutItemNestedControlCollection>
        </dx:LayoutItem>
        <dx:LayoutItem Caption="Téléphone">
            <LayoutItemNestedControlCollection>
                <dx:LayoutItemNestedControlContainer>
                    <dx:ASPxTextBox ID="txtTelephone" runat="server" Width="100%" />
                </dx:LayoutItemNestedControlContainer>
            </LayoutItemNestedControlCollection>
        </dx:LayoutItem>
        <dx:LayoutItem Caption="Formation">
            <LayoutItemNestedControlCollection>
                <dx:LayoutItemNestedControlContainer>
                    <dx:ASPxTextBox ID="txtFormation" runat="server" Width="100%" />
                </dx:LayoutItemNestedControlContainer>
            </LayoutItemNestedControlCollection>
        </dx:LayoutItem>
        <dx:LayoutItem Caption="Expérience (années)">
            <LayoutItemNestedControlCollection>
                <dx:LayoutItemNestedControlContainer>
                    <dx:ASPxSpinEdit ID="spinExperience" runat="server" MinValue="0" MaxValue="100" Width="100%" />
                </dx:LayoutItemNestedControlContainer>
            </LayoutItemNestedControlCollection>
        </dx:LayoutItem>
        <dx:LayoutItem Caption="Compétences">
            <LayoutItemNestedControlCollection>
                <dx:LayoutItemNestedControlContainer>
                    <dx:ASPxTextBox ID="txtCompetences" runat="server" Width="100%" />
                </dx:LayoutItemNestedControlContainer>
            </LayoutItemNestedControlCollection>
        </dx:LayoutItem>
        <dx:LayoutItem Caption="Salaire">
            <LayoutItemNestedControlCollection>
                <dx:LayoutItemNestedControlContainer>
                    <dx:ASPxTextBox ID="txtSalaire" runat="server" Width="100%" />
                </dx:LayoutItemNestedControlContainer>
            </LayoutItemNestedControlCollection>
        </dx:LayoutItem>
        <dx:LayoutItem Caption="CV (PDF)">
            <LayoutItemNestedControlCollection>
                <dx:LayoutItemNestedControlContainer>
                    <dx:ASPxUploadControl ID="uploadCV" runat="server" UploadMode="Auto" ShowUploadButton="False" ShowProgressPanel="True" FileUploadMode="OnPageLoad" />
                </dx:LayoutItemNestedControlContainer>
            </LayoutItemNestedControlCollection>
        </dx:LayoutItem>
        <dx:LayoutItem Caption="Date de Candidature">
            <LayoutItemNestedControlCollection>
                <dx:LayoutItemNestedControlContainer>
                    <dx:ASPxDateEdit ID="dateApplication" runat="server" Width="100%" Value='<%# DateTime.Now %>' />
                </dx:LayoutItemNestedControlContainer>
            </LayoutItemNestedControlCollection>
        </dx:LayoutItem>
        <dx:LayoutItem Caption="Statut">
            <LayoutItemNestedControlCollection>
                <dx:LayoutItemNestedControlContainer>
                    <dx:ASPxComboBox ID="cmbStatut" runat="server" Width="100%">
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
        <dx:LayoutItem Caption="Score">
            <LayoutItemNestedControlCollection>
                <dx:LayoutItemNestedControlContainer>
                    <dx:ASPxSpinEdit ID="spinScore" runat="server" MinValue="0" MaxValue="100" Width="100%" />
                </dx:LayoutItemNestedControlContainer>
            </LayoutItemNestedControlCollection>
        </dx:LayoutItem>
        <dx:LayoutItem Caption="Notes">
            <LayoutItemNestedControlCollection>
                <dx:LayoutItemNestedControlContainer>
                    <dx:ASPxMemo ID="txtNotes" runat="server" Width="100%" Height="60px" />
                </dx:LayoutItemNestedControlContainer>
            </LayoutItemNestedControlCollection>
        </dx:LayoutItem>
        <dx:LayoutItem ShowCaption="False">
            <LayoutItemNestedControlCollection>
                <dx:LayoutItemNestedControlContainer>
                    <dx:ASPxButton ID="btnSaveApplication" runat="server" Text="Enregistrer" AutoPostBack="True" OnClick="btnSaveApplication_Click" Theme="Office365" Width="100%" />
                </dx:LayoutItemNestedControlContainer>
            </LayoutItemNestedControlCollection>
        </dx:LayoutItem>
    </Items>
</dx:ASPxFormLayout>
        </dx:PopupControlContentControl>
    </ContentCollection>
</dx:ASPxPopupControl>


<dx:ASPxPopupControl ID="popupDetails" runat="server"
    ClientInstanceName="popupDetails"
    Theme="Office365"
    Width="700px"
    Height="600px"
    HeaderText="Détails de la Candidature"
    Modal="True"
    ShowCloseButton="True"
    AllowDragging="True"
    PopupHorizontalAlign="WindowCenter"
    PopupVerticalAlign="WindowCenter">
</dx:ASPxPopupControl>
  


<asp:SqlDataSource ID="SqlJobs" runat="server"
    ConnectionString="<%$ ConnectionStrings:ErpAppConnectionString %>"
    SelectCommand="SELECT JobId, Titre FROM Jobs" />

<asp:SqlDataSource ID="SqlCandidatesList" runat="server"
    ConnectionString="<%$ ConnectionStrings:ErpAppConnectionString %>"
    SelectCommand="SELECT CandidateId, NomPrenom FROM Candidates" />



    </form>
</body>
</html>