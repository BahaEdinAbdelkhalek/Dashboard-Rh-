<%@ Page Language="C#" AutoEventWireup="true" CodeFile="GestionConge.aspx.cs" Inherits="GestionConge" %>

<%@ Import Namespace="System.Web" %>
<%@ Import Namespace="System" %>
<%@ Register Assembly="DevExpress.Web.v21.2, Version=21.2.8.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title></title>
        <style>

</style>
</head>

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
      
    }
  


    function CreerDemendeConge() {
        parent.popup("CreerDemendeConge.aspx", 880, 550, "Demande de conge :");

    }

    function RefreshEmployeeData() {
        __doPostBack('RepeaterEmployes', '');
    }

    function RefreshLeftSplitter() {
        location.reload();
    }

  
    
    window.addEventListener("load", function () {
        var matrecules = document.getElementsByClassName("matrecules");
        if (matrecules.length === 0) return;
        var grandParent = matrecules[0].parentElement && matrecules[0].parentElement.parentElement;
       
            grandParent.click();
        
    });
    function ColorStatus(cellElement) {
        var status = cellElement.textContent.trim().toLowerCase();
        cellElement.classList.remove('status-valider', 'status-refuser', 'status-attente', 'status-actif');
        switch (status) {
            case "valider":
            case "validé":
            case "valide":
                cellElement.classList.add('status-valider');
                console.log("valide")
                break;
            case "refuser":
            case "refusé":
                cellElement.classList.add('status-refuser');
                break;
            case "attente":
            case "en attente":
                cellElement.classList.add('status-attente');
                break;
            case "actif":
                cellElement.classList.add('status-actif');
                break;
        }
    }
    function applyStatusColors() {
        var grid = GridViewEmployes; 
        var colIndex = grid.GetColumnByField("Statut").index;
        for (var i = 0; i < grid.GetVisibleRowsOnPage(); i++) {
            var row = grid.GetRow(i);
            if (row && row.cells && row.cells.length > colIndex) {
                var cell = row.cells[colIndex];
                if (cell) ColorStatus(cell);
            }
        }
    }

</script>
    <style>
     .status-valider { color: #28a745; }
.status-refuser { color: #dc3545; }
.status-attente { color: #ffc107; }
.status-actif { color: #007bff; }
        div[style*="overflow-y: auto"]::-webkit-scrollbar {
    display: None;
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
        border: None !important;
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
    </style>

<body>
    <form id="form1" runat="server">
        <div style="margin-top:10px;">
   


                                            <table width="100%" style="margin-bottom:20px; margin-top:10px;" >
                <tr>

                    <td width="95%">
                        <div style="color: #7092BE; width: 100%; font-family: Segoe UI; font-size: 15pt; font-weight: bold; text-align: left; padding-top: 5px; padding-bottom: 5px; padding-left: 10px;">
                            Liste demande de conge :
                        </div>
                    </td>
                    <td  width="5%" style="padding-right:10px;">
  <dx:ASPxButton ID="btnAddEmployer" runat="server" Text="Ajouter une demende" Theme="Office365" AutoPostBack="False">
    <Image Url="../Image/add.png" Width="16px" Height="16px" />
    <ClientSideEvents Click="function(s,e){ CreerDemendeConge(); }" />
</dx:ASPxButton>
                        <%-- 
<dx:ASPxButton ID="btnEditEmployer" runat="server" Text="Modifier Employer" Theme="Office365" AutoPostBack="False">
    <Image Url="../Image/edit_file.png" Width="16px" Height="16px" />
    <ClientSideEvents Click="function(s,e){ ModificationEmployer(); }" />
</dx:ASPxButton>
<dx:ASPxButton ID="btnDeleteEmployer" runat="server" Text="Effacer Employer" Theme="Office365" AutoPostBack="False">
    <Image Url="../Image/Delete_32x32.png" Width="16px" Height="16px" />
    <ClientSideEvents Click="function(s,e){ SuppressionEmployer(); }" />
</dx:ASPxButton>
<dx:ASPxButton ID="btnChPasswordEmployer" runat="server" Text="Changer Mot de passe Employer" Theme="Office365" AutoPostBack="False">
    <Image Url="../Image/edit_file.png" Width="16px" Height="16px" />
    <ClientSideEvents Click="function(s,e){ chpasswordEmployer(); }" />
</dx:ASPxButton>

<dx:ASPxButton ID="btnShowMenu" runat="server" Text="Modifier " AutoPostBack="False"  Theme="Office365" >
    <ClientSideEvents Click="function(s,e){ popupMenu.ShowAtElement(s.GetMainElement()); }" />
            <Image Url="../Image/edit_file.png" Width="16px" Height="16px" />

</dx:ASPxButton>
                                    --%>

 

                    </td>
                    
                </tr>
            </table>
<dx:ASPxGridView ID="GridViewEmployes" runat="server"
    AutoGenerateColumns="False"
    KeyFieldName="DemandeCongeID"
    OnCustomUnboundColumnData="GridViewEmployes_CustomUnboundColumnData"
    Theme="Office365"
    CssClass="employee-item"
    Width="100%"
     ClientInstanceName="GridViewEmployes"
    ShowVerticalLines="False"
    ShowHorizontalLines="False">
    <Columns>
        <dx:GridViewDataTextColumn HeaderStyle-BorderRight-BorderStyle="None" CellStyle-BorderBottom-BorderStyle="Solid" BatchEditModifiedCellStyle-BorderBottom-BorderStyle="None"  BatchEditModifiedCellStyle-BorderRight-BorderStyle="None" CellStyle-BorderRight-BorderStyle="None" FieldName="NomPrenom" Caption="Nom &amp; Prénom" Width="20%" UnboundType="String" />
        <dx:GridViewDataTextColumn  HeaderStyle-BorderRight-BorderStyle="None" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Center" CellStyle-BorderBottom-BorderStyle="Solid" BatchEditModifiedCellStyle-BorderBottom-BorderStyle="None"  BatchEditModifiedCellStyle-BorderRight-BorderStyle="None" CellStyle-BorderRight-BorderStyle="None" FieldName="TypeConge" Caption="Type Congé" Width="16%">
            <CellStyle Font-Names="monospace" />
        </dx:GridViewDataTextColumn>
        <dx:GridViewDataTextColumn HeaderStyle-BorderRight-BorderStyle="None" HeaderStyle-HorizontalAlign="Center"  CellStyle-HorizontalAlign="Center"  CellStyle-BorderBottom-BorderStyle="Solid" BatchEditModifiedCellStyle-BorderBottom-BorderStyle="None"  BatchEditModifiedCellStyle-BorderRight-BorderStyle="None" CellStyle-BorderRight-BorderStyle="None" FieldName="DateDebut" Caption="Du" Width="16%" PropertiesTextEdit-DisplayFormatString="yyyy-MM-dd">
            <CellStyle Font-Names="monospace" />
        </dx:GridViewDataTextColumn>
        <dx:GridViewDataTextColumn HeaderStyle-BorderRight-BorderStyle="None" HeaderStyle-HorizontalAlign="Center"  CellStyle-HorizontalAlign="Center"  CellStyle-BorderBottom-BorderStyle="Solid" BatchEditModifiedCellStyle-BorderBottom-BorderStyle="None"  BatchEditModifiedCellStyle-BorderRight-BorderStyle="None" CellStyle-BorderRight-BorderStyle="None" FieldName="DateFin" Caption="Au" Width="16%" PropertiesTextEdit-DisplayFormatString="yyyy-MM-dd">
            <CellStyle Font-Names="monospace" />
        </dx:GridViewDataTextColumn>
        <dx:GridViewDataTextColumn HeaderStyle-BorderRight-BorderStyle="None" HeaderStyle-HorizontalAlign="Center"  CellStyle-HorizontalAlign="Center"  CellStyle-BorderBottom-BorderStyle="Solid" BatchEditModifiedCellStyle-BorderBottom-BorderStyle="None"  BatchEditModifiedCellStyle-BorderRight-BorderStyle="None" CellStyle-BorderRight-BorderStyle="None" FieldName="Statut" Caption="Statut" Width="16%">
            <CellStyle Font-Names="monospace" Font-Bold="true" />
        </dx:GridViewDataTextColumn>
<dx:GridViewDataTextColumn  HeaderStyle-BorderRight-BorderStyle="None" HeaderStyle-HorizontalAlign="Center"  CellStyle-HorizontalAlign="Center"  CellStyle-BorderBottom-BorderStyle="Solid" BatchEditModifiedCellStyle-BorderBottom-BorderStyle="None"  BatchEditModifiedCellStyle-BorderRight-BorderStyle="None" CellStyle-BorderRight-BorderStyle="None"  Caption="Action" Width="10%" >
    <DataItemTemplate>
        <dx:ASPxButton ID="btnAction" runat="server" Text="Action" CssClass="btn btn-primary" Theme="Office365"
            AutoPostBack="False"
            data-id='<%# Eval("DemandeCongeID") %>'
            data-employe='<%# Eval("EmployeID") %>'
            data-datedemande='<%# Eval("DateDemande", "{0:yyyy-MM-dd}") %>'
            data-datedebut='<%# Eval("DateDebut", "{0:yyyy-MM-dd}") %>'
            data-datefin='<%# Eval("DateFin", "{0:yyyy-MM-dd}") %>'
            data-typeconge='<%# Eval("TypeConge") %>'
            data-statut='<%# Eval("Statut") %>'
            data-decision='<%# Eval("Decision") %>'>
            <ClientSideEvents Click="function(s,e){
                var btn = s.GetMainElement();
                var url = 'ModifyDemandeConge.aspx?DemandeCongeID=' + btn.getAttribute('data-id') + 
                         '&EmployeID=' + btn.getAttribute('data-employe') +
                         '&DateDemande=' + btn.getAttribute('data-datedemande') +
                         '&DateDebut=' + btn.getAttribute('data-datedebut') +
                         '&DateFin=' + btn.getAttribute('data-datefin') +
                         '&TypeConge=' + encodeURIComponent(btn.getAttribute('data-typeconge')) +
                         '&Statut=' + encodeURIComponent(btn.getAttribute('data-statut')) +
                         '&Decision=' + encodeURIComponent(btn.getAttribute('data-decision'));
                if(typeof parent.popup === 'function') {
                    parent.popup(url, 880, 550, 'Modifier Demande de conge :');
                } else {
                    window.open(url, '_blank', 'width=880,height=550,scrollbars=yes,resizable=yes');
                }
            }" />
        </dx:ASPxButton>
    </DataItemTemplate>
</dx:GridViewDataTextColumn>
    </Columns>
    <Settings ShowColumnHeaders="True" ShowFilterRow="False" ShowGroupPanel="False" />
    <Styles>
        <Header Font-Bold="True" ForeColor="#2c5aa0"  />
        <Row  BackColor="White"  />
        <RowHotTrack BackColor="#f0f8ff"  />
    </Styles>
    <ClientSideEvents 
    Init="function(s, e) { setTimeout(applyStatusColors, 0); }"
    EndCallback="function(s, e) { setTimeout(applyStatusColors, 0); }" />
</dx:ASPxGridView>


                                </div>

                            
                                








<div id="matriculeList" style="display:None;">
    <asp:Repeater ID="RepeaterMatricules" runat="server" DataSourceID="SqlDataSourceFonction3">
        <ItemTemplate>
            <%# Eval("Matricule") %>|<%# Eval("NomPrenom") %>,
        </ItemTemplate>
    </asp:Repeater>
</div>
                        <asp:SqlDataSource ID="SqlDataSourceFonction3" runat="server" ConnectionString="<%$ ConnectionStrings:ErpAppConnectionString%>" SelectCommand="CompteUtilisateur" SelectCommandType="StoredProcedure"></asp:SqlDataSource>

            <asp:SqlDataSource ID="SqlFunction" runat="server" ConnectionString="<%$ ConnectionStrings:ErpAppConnectionString %>"
                SelectCommand="SELECT_DEMANDE_CONGE" SelectCommandType="StoredProcedure"
                InsertCommand="INSERT_DEMANDE_CONGE" InsertCommandType="StoredProcedure"
                DeleteCommand="DELETE_DEMANDE_CONGE" DeleteCommandType="StoredProcedure"
                UpdateCommand="UPDATE_DEMANDE_CONGE" UpdateCommandType="StoredProcedure">
                <InsertParameters>
          
                    <asp:Parameter Name="EmployeID" />
                    <asp:Parameter Name="DateDemande" />
                    <asp:Parameter Name="DateDebut" />
                    <asp:Parameter Name="DateFin" />
                    <asp:Parameter Name="TypeConge" />
                    <asp:Parameter Name="Statut" />
                       <asp:Parameter Name="Decision" />
                
                 
                </InsertParameters>

                <DeleteParameters>
                    <asp:Parameter Name="DemandeCongeID" />

                </DeleteParameters>
                <UpdateParameters>
                    <asp:Parameter Name="DemandeCongeID" />
                    <asp:Parameter Name="EmployeID" />
                    <asp:Parameter Name="DateDemande" />
                    <asp:Parameter Name="DateDebut" />
                    <asp:Parameter Name="DateFin" />
                    <asp:Parameter Name="TypeConge" />
                    <asp:Parameter Name="Statut" />
                      <asp:Parameter Name="Decision" />

                </UpdateParameters>
            </asp:SqlDataSource>






        </div>
    </form>
</body>
</html>






