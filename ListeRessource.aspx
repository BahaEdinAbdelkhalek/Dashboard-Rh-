<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ListeRessource.aspx.cs" Inherits="ListeRessource" %>
<%@ Import Namespace="System.Web" %>
<%@ Import Namespace="System" %>
<%@ Register Assembly="DevExpress.Web.v21.2, Version=21.2.8.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title></title>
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
    function onEmployeeClick(NomPrenom, Tel, E_mail, adresse, FonctionDescription, RoleDescription,
        DateDeNaissance, Genre, SituationFamiliale, Nationalite, TypeDeContrat, SalaireDeBase, SoldeDeConge, PhotoBase64) {

        lblNomPrenomClient.SetText(NomPrenom);
        lblTelClient.SetText(Tel);
        lblE_mailClient.SetText(E_mail);
        lblAdresseClient.SetText(adresse);
        lblFonctionDescriptionClient.SetText(FonctionDescription);
        lblRoleDescriptionClient.SetText(RoleDescription);
        lblDateDeNaissanceClient.SetText(DateDeNaissance);
        lblGenreClient.SetText(Genre);
        lblSituationFamilialeClient.SetText(SituationFamiliale);
        lblNationaliteClient.SetText(Nationalite);
        lblTypeDeContratClient.SetText(TypeDeContrat);
        lblSalaireDeBaseClient.SetText(SalaireDeBase + ' €');
        lblSoldeDeCongeClient.SetText(SoldeDeConge + ' jours');
        var photoImg = document.getElementById('employeePhoto');
        if (PhotoBase64 && PhotoBase64.length > 0) {
            photoImg.src = 'data:image/jpeg;base64,' + PhotoBase64;
            photoImg.style.display = 'block';
        } else {
            photoImg.src = '../Image/default-avatar.png';
            photoImg.style.display = 'block';
        }
    }
    function onMenuItemClick(s, e) {
        switch (e.item.name) {
            case "addEmployer":
                CreationEmployer();
                break;
            case "editEmployer":
                ModificationEmployer();
               
                break;
            case "deleteEmployer":
                SuppressionEmployer();
                break;
            case "chpasswordEmployer":
                chpasswordEmployer();
                break;
                
        }
    }

    function CreationEmployer() {
        parent.popup("AjoutEmployer.aspx", 880, 550, "Ajout  de l'Employer");

    }
    function ModificationEmployer() {
        parent.popup("ModificationEmployer.aspx", 780, 600, "Modification  de l'Employer");

    }
    function SuppressionEmployer() {
        parent.popup("SuppressionEmployer.aspx", 580, 300, "Suppression  de l'Employer");

    }
    function chpasswordEmployer() {
        parent.popup("chpasswordEmployer.aspx", 1080, 350, "Change le mot de passe  de l'Employer");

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
    </style>
<link rel="stylesheet" href="../Content/css/ListeRessources.css" />

<body>
    <form id="form1" runat="server">
        <div style="margin-top:10px;">
            


            <dx:ASPxSplitter ID="spltitter" runat="server"
                FullscreenMode="True" Width="100%" Height="800px" Orientation="Horizontal" Theme="Office365" >

                <Panes>
                    <dx:SplitterPane Name="ListBoxContainer" ShowCollapseBackwardButton="True" ShowCollapseForwardButton="True"
                        ShowSeparatorImage="True" Size="34%" MinSize="400px" ScrollBars="None" PaneStyle-Paddings-PaddingLeft="10px">
                        <ContentCollection>
                            <dx:SplitterContentControl ID="SplitterContentControl1" runat="server">
                                            <table width="100%" style="margin-bottom:20px; margin-top:10px;" >
                <tr>

                    <td width="95%">
                        <div style="color: #7092BE; width: 100%; font-family: Segoe UI; font-size: 15pt; font-weight: bold; text-align: left; padding-top: 5px; padding-bottom: 5px; padding-left: 10px;">
                            Liste Ressources
                        </div>
                    </td>
                    <td  width="5%" style="padding-right:10px;">
   <dx:ASPxPopupMenu ID="PopupMenu1" runat="server" ClientInstanceName="popupMenu"
    PopupHorizontalAlign="LeftSides" PopupVerticalAlign="Below" ItemStyle-Width="100%" Width="100%" Height="100%"    ItemImage-IconID="iconbuilder_actions_edit_svg_16x16" Theme="Office365">


    <ClientSideEvents ItemClick="onMenuItemClick" />

    <Items>
        <dx:MenuItem Name="addEmployer" Text="Ajouter Employer" ItemStyle-Width="100%">
            <Image Url="../Image/add.png" Width="16px" Height="16px" />
        </dx:MenuItem>

        <dx:MenuItem Name="editEmployer" Text="Modifier Employer">
            <Image Url="../Image/edit_file.png" Width="16px" Height="16px" />
        </dx:MenuItem>

        <dx:MenuItem Name="deleteEmployer" Text="Effacer Employer">
            <Image Url="../Image/Delete_32x32.png" Width="16px" Height="16px" />
        </dx:MenuItem>
         <dx:MenuItem Name="chpasswordEmployer" Text="Changer Mot de passe  Employer">
     <Image Url="../Image/edit_file.png" Width="16px" Height="16px" />
 </dx:MenuItem>
    </Items>
</dx:ASPxPopupMenu>

<dx:ASPxButton ID="btnShowMenu" runat="server" Text="Modifier " AutoPostBack="False"  Theme="Office365" >
    <ClientSideEvents Click="function(s,e){ popupMenu.ShowAtElement(s.GetMainElement()); }" />
            <Image Url="../Image/edit_file.png" Width="16px" Height="16px" />

</dx:ASPxButton>

 

                    </td>
                    
                </tr>
            </table>
<div class="scroll-hide" style="height: 100%; padding: 5px;">
                                    <asp:Repeater ID="RepeaterEmployes" runat="server" DataSourceID="SqlFunction" >
                                        <ItemTemplate>
        <div  onclick="onEmployeeClick(
    '<%# HttpUtility.JavaScriptStringEncode(Eval("NomPrenom").ToString()) %>',
    '<%# HttpUtility.JavaScriptStringEncode(Eval("Tel").ToString()) %>',
    '<%# HttpUtility.JavaScriptStringEncode(Eval("E_mail").ToString()) %>',
    '<%# HttpUtility.JavaScriptStringEncode(Eval("adresse").ToString()) %>',
    '<%# HttpUtility.JavaScriptStringEncode(Eval("FonctionDescription").ToString()) %>',
    '<%# HttpUtility.JavaScriptStringEncode(Eval("RoleDescription").ToString()) %>',
    '<%# Eval("DateDeNaissance") != DBNull.Value ? ((DateTime)Eval("DateDeNaissance")).ToString("yyyy-MM-dd") : "Non défini" %>',
    '<%# HttpUtility.JavaScriptStringEncode(Eval("Genre").ToString()) %>',
    '<%# HttpUtility.JavaScriptStringEncode(Eval("SituationFamiliale").ToString()) %>',
    '<%# HttpUtility.JavaScriptStringEncode(Eval("Nationalite").ToString()) %>',
    '<%# HttpUtility.JavaScriptStringEncode(Eval("TypeDeContrat").ToString()) %>',
    '<%# Eval("SalaireDeBase") != DBNull.Value ? Eval("SalaireDeBase").ToString() : "Non défini" %>',
    '<%# Eval("SoldeDeConge") != DBNull.Value ? Eval("SoldeDeConge").ToString() : "0" %>',
            '<%# Eval("Photo") != DBNull.Value ? Convert.ToBase64String((byte[])Eval("Photo")) : "" %>'
)" 
                         class="employee-item dx-theme-accent-as-background-color"
                                                style="cursor: pointer; border: 1px solid #d4d4d4; padding: 10px; margin-bottom: 8px; background: white; box-shadow: 0 1px 3px rgba(0,0,0,0.1); transition: all 0.2s ease;"
                                                onmouseover="this.style.backgroundColor='#f0f8ff'; this.style.borderColor='#7092BE';"
                                                onmouseout="this.style.backgroundColor='white'; this.style.borderColor='#d4d4d4';">

                                                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 10px;">

                                                    <h5 style="color: #2c5aa0; font-size: 16px;">
                                                        <%# Eval("NomPrenom") %>
                                                    </h5>

                                                    <span style="color: #666; font-size: 13px;" class="matrecules">Matricule: <%# Eval("Matricule") %></span>
                            

                                                </div>



                                            </div>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </div>

                                <%--
                           <dx:ASPxGridView ID="GridFunction" ClientInstanceName="GridFunction" runat="server"
                                    AutoGenerateColumns="False" Theme="Glass"
                                    Width="100%" DataSourceID="SqlFunction" KeyFieldName="Matricule">

                                    <Columns>
                                        <dx:GridViewCommandColumn ButtonType="Image" Caption=" " Width="30px"
                                            ShowSelectCheckbox="false" Visible="true" VisibleIndex="0"
                                            ShowEditButton="false"
                                            ShowUpdateButton="true"
                                            ShowDeleteButton="true"
                                            ShowCancelButton="true">
                                            <HeaderTemplate>
                                                <dx:ASPxButton HorizontalAlign="Center" runat="server" Text=" " RenderMode="Link" AutoPostBack="false">
                                                    <Image IconID="iconbuilder_actions_add_svg_16x16" Width="16px"></Image>
                                                    <ClientSideEvents Click="function(s,e){ GridFunction.AddNewRow();  }" />
                                                </dx:ASPxButton>
                                            </HeaderTemplate>
                                        </dx:GridViewCommandColumn>
                                          <dx:GridViewDataTextColumn FieldName="Matricule" Caption="Matricule" VisibleIndex="0" ReadOnly="True" Visible="false" />
<dx:GridViewDataTextColumn FieldName="NomPrenom" Caption="Nom et Prénom" VisibleIndex="1" />
<dx:GridViewDataTextColumn FieldName="Tel" Caption="Téléphone" VisibleIndex="2" />
<dx:GridViewDataTextColumn FieldName="E_mail" Caption="Email" VisibleIndex="3" />
<dx:GridViewDataTextColumn FieldName="adresse" Caption="Adresse" VisibleIndex="4" />
<dx:GridViewDataTextColumn FieldName="login" Caption="Login" VisibleIndex="5" />
<dx:GridViewDataTextColumn FieldName="Password" Caption="Mot de Passe" VisibleIndex="6" />
<dx:GridViewDataTextColumn FieldName="FonctionDescription" Caption="Fonction" VisibleIndex="7" />
<dx:GridViewDataTextColumn FieldName="RoleDescription" Caption="Rôle" VisibleIndex="8" /> 
                                    </Columns>
                                    <SettingsEditing Mode="Batch"></SettingsEditing>
                                    <SettingsCommandButton>
                                        <EditButton>
                                            <Image IconID="iconbuilder_actions_edit_svg_16x16" Width="16px">
                                            </Image>
                                        </EditButton>
                                        <DeleteButton>
                                            <Image IconID="iconbuilder_actions_delete_svg_16x16" Width="16px">
                                            </Image>
                                        </DeleteButton>
                                        <CancelButton>
                                            <Image IconID="iconbuilder_actions_undo_svg_16x16" Width="16px">
                                            </Image>
                                        </CancelButton>
                                        <UpdateButton>
                                            <Image IconID="iconbuilder_actions_edit_svg_16x16" Width="16px">
                                            </Image>
                                        </UpdateButton>
                                    </SettingsCommandButton>
                                    <SettingsResizing ColumnResizeMode="NextColumn" />
                                    <SettingsSearchPanel Visible="false" />
                                    <SettingsBehavior AllowFocusedRow="True" EnableCustomizationWindow="true" AutoExpandAllGroups="true" />
                                    <SettingsPager Visible="True" PageSize="50">
                                        <PageSizeItemSettings ShowAllItem="True" Visible="True">
                                        </PageSizeItemSettings>
                                    </SettingsPager>
                                    <Settings ShowTitlePanel="true" ShowGroupPanel="false" ShowColumnHeaders="true" ShowFilterRow="false"
                                        VerticalScrollBarMode="Visible" VerticalScrollableHeight="350" />
                                </dx:ASPxGridView>
                       
<%--
<dx:ASPxDataView ID="DataViewEmployes" runat="server"
    DataSourceID="SqlFunction"
    KeyFieldName="Matricule"
    ClientInstanceName="DataViewEmployes"
    Width="100%"
    Height="100%"
    ItemsPerRow="1"
    ItemStyle-VerticalAlign="Top"
    ItemStyle-CssClass="employeeItemCell"
    ItemSpacing="10"
   >
    
    <ItemTemplate>
        <div onclick="onEmployeeClick('<%# Eval("Matricule") %>')" 
             style="cursor:pointer; border:1px solid #ccc; border-radius:5px; width:100%;">
            <b><%# Eval("NomPrenom") %></b>
            <br />
            Matricule: <%# Eval("Matricule") %>
        </div>
    </ItemTemplate>
</dx:ASPxDataView>  
                                <dx:ASPxDataView ID="ASPxDataView1" runat="server" DataSourceID="SqlFunction" KeyFieldName="Matricule" >
                                     <dx:ItemTemplate>
                                         hello
                                     </dx:ItemTemplate>
                                </dx:ASPxDataView>
                                --%>
                            </dx:SplitterContentControl>
                        </ContentCollection>
                    </dx:SplitterPane>
                    <dx:SplitterPane Name="MainContainer" AutoHeight="false" ScrollBars="Vertical">
                        <ContentCollection>
                            <dx:SplitterContentControl ID="splitMain" runat="server">

                                <dx:ASPxFormLayout ID="FormFilter" ClientInstanceName="FormFilter" runat="server" CssClass="formLayout" Theme="Office365" Paddings-Padding="30px"  Paddings-PaddingTop="49px" >
                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                    <Items>
                                        <dx:LayoutGroup 
    Caption="Détails de l'employé"
    GroupBoxDecoration="Box"
    GroupBoxStyle-Caption-Font-Bold="true"
    GroupBoxStyle-Caption-Font-Size="XX-Large"
    ColumnCount="2"
    ClientVisible="true"
    >
    
    

    <Items>
          <dx:LayoutItem ShowCaption="False" ColumnSpan="2" Paddings-PaddingBottom="10px">
    <LayoutItemNestedControlCollection>
        <dx:LayoutItemNestedControlContainer>
            <div style="display: flex; justify-content: space-between; align-items: flex-start;">
                <div style="flex: 1; padding: 0;">
                   <dx:ASPxFormLayout ID="ASPxFormLayout1" ClientInstanceName="FormFilter" runat="server" CssClass="" Theme="Office365">
    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
    <Items>
        <dx:LayoutGroup 
            ColumnCount="1"
            ClientVisible="true"
            GroupBoxDecoration="None"
            Paddings-Padding="0"
            Paddings-PaddingLeft="0"
            Paddings-PaddingRight="0"
            Paddings-PaddingTop="0"
            Paddings-PaddingBottom="0">
            <Items>
                <dx:LayoutItem 
                    FieldName="NomPrenom"
                    ColumnSpan="1"
                    Caption="Nom et Prénom"
                    CaptionStyle-Font-Size="Medium"
                    Paddings-PaddingBottom="12px"
                    Paddings-PaddingLeft="0">
                    <LayoutItemNestedControlCollection>
                        <dx:LayoutItemNestedControlContainer ID="containerNomPrenom">
                            <dx:ASPxLabel ID="ASPxLabel1" runat="server" ClientInstanceName="lblNomPrenomClient">
                                <Font Size="Large" />
                            </dx:ASPxLabel>
                        </dx:LayoutItemNestedControlContainer>
                    </LayoutItemNestedControlCollection>
                </dx:LayoutItem>
                <dx:LayoutItem 
                    FieldName="Tel"
                    Caption="Téléphone"
                    CaptionStyle-Font-Size="Medium"
                    Paddings-PaddingBottom="10px"
                    Paddings-PaddingLeft="0">
                    <LayoutItemNestedControlCollection>
                        <dx:LayoutItemNestedControlContainer ID="containerTel">
                            <dx:ASPxLabel ID="ASPxLabel2" runat="server" ClientInstanceName="lblTelClient">
                                <Font Size="Medium" />
                            </dx:ASPxLabel>
                        </dx:LayoutItemNestedControlContainer>
                    </LayoutItemNestedControlCollection>
                </dx:LayoutItem>
                <dx:LayoutItem 
                    FieldName="E_mail"
                    Caption="E-mail"
                    CaptionStyle-Font-Size="Medium"
                    Paddings-PaddingBottom="10px"
                    Paddings-PaddingLeft="0">
                    <LayoutItemNestedControlCollection>
                        <dx:LayoutItemNestedControlContainer ID="containerEmail">
                            <dx:ASPxLabel ID="ASPxLabel3" runat="server" ClientInstanceName="lblE_mailClient">
                                <Font Size="Medium" />
                            </dx:ASPxLabel>
                        </dx:LayoutItemNestedControlContainer>
                    </LayoutItemNestedControlCollection>
                </dx:LayoutItem>

                        <dx:LayoutItem 
            FieldName="adresse"
            Caption="Adresse"
            CaptionStyle-Font-Size="Medium"
            Paddings-PaddingBottom="10px">
            <LayoutItemNestedControlCollection>
                <dx:LayoutItemNestedControlContainer ID="containerAdresse">
                    <dx:ASPxLabel ID="lblAdresseClient" runat="server" ClientInstanceName="lblAdresseClient">
                        <Font Size="Medium" />
                    </dx:ASPxLabel>
                </dx:LayoutItemNestedControlContainer>
            </LayoutItemNestedControlCollection>
        </dx:LayoutItem>
                
       
        <dx:LayoutItem 
            FieldName="DateDeNaissance"
            Caption="Date de naissance"
            CaptionStyle-Font-Size="Medium"
            >
            <LayoutItemNestedControlCollection>
                <dx:LayoutItemNestedControlContainer ID="containerDateNaissance">
                    <dx:ASPxLabel ID="lblDateDeNaissanceClient" runat="server" ClientInstanceName="lblDateDeNaissanceClient">
                        <Font Size="Medium" />
                    </dx:ASPxLabel>
                </dx:LayoutItemNestedControlContainer>
            </LayoutItemNestedControlCollection>
        </dx:LayoutItem>
            </Items>
        </dx:LayoutGroup>
    </Items>
</dx:ASPxFormLayout>
                </div>
                <div style="flex-shrink: 1; margin-right: 50px; ">
                    <img id="employeePhoto" 
                         src="../Image/default-avatar.png" 
                         alt="Photo employé"
                         style="width: 220px; height: 200px; border: 2px solid #ddd;  object-fit: cover; display: none; " />
                </div>
            </div>
        </dx:LayoutItemNestedControlContainer>
    </LayoutItemNestedControlCollection>
</dx:LayoutItem>
<%-- 
        <dx:LayoutItem 
            FieldName="NomPrenom"
            ColumnSpan="1"
            Caption="Nom et Prénom"
            CaptionStyle-Font-Size="Medium"
            Paddings-PaddingBottom="12px">
            <LayoutItemNestedControlCollection>
                <dx:LayoutItemNestedControlContainer ID="containerNomPrenom">
                    <dx:ASPxLabel ID="lblNomPrenomClient" runat="server" ClientInstanceName="lblNomPrenomClient">
                        <Font Size="Large" />
                    </dx:ASPxLabel>
                </dx:LayoutItemNestedControlContainer>
            </LayoutItemNestedControlCollection>
        </dx:LayoutItem>


        <dx:LayoutItem 
            FieldName="Tel"
            Caption="Téléphone"
            CaptionStyle-Font-Size="Medium"
            Paddings-PaddingBottom="10px">
            <LayoutItemNestedControlCollection>
                <dx:LayoutItemNestedControlContainer ID="containerTel">
                    <dx:ASPxLabel ID="lblTelClient" runat="server" ClientInstanceName="lblTelClient">
                        <Font Size="Medium" />
                    </dx:ASPxLabel>
                </dx:LayoutItemNestedControlContainer>
            </LayoutItemNestedControlCollection>
        </dx:LayoutItem>

        <dx:LayoutItem 
            FieldName="E_mail"
            Caption="E-mail"
            CaptionStyle-Font-Size="Medium"
            Paddings-PaddingBottom="10px">
            <LayoutItemNestedControlCollection>
                <dx:LayoutItemNestedControlContainer ID="containerEmail">
                    <dx:ASPxLabel ID="lblE_mailClient" runat="server" ClientInstanceName="lblE_mailClient">
                        <Font Size="Medium" />
                    </dx:ASPxLabel>
                </dx:LayoutItemNestedControlContainer>
            </LayoutItemNestedControlCollection>
        </dx:LayoutItem>
    --%>
     



      
        <dx:LayoutItem 
            FieldName="Genre"
            Caption="Genre"
            CaptionStyle-Font-Size="Medium"
            Paddings-PaddingBottom="10px" Paddings-PaddingTop="10px">
            <LayoutItemNestedControlCollection>
                <dx:LayoutItemNestedControlContainer ID="containerGenre">
                    <dx:ASPxLabel ID="lblGenreClient" runat="server" ClientInstanceName="lblGenreClient">
                        <Font Size="Medium" />
                    </dx:ASPxLabel>
                </dx:LayoutItemNestedControlContainer>
            </LayoutItemNestedControlCollection>
        </dx:LayoutItem>

  
        <dx:LayoutItem 
            FieldName="SituationFamiliale"
            Caption="Situation familiale"
            CaptionStyle-Font-Size="Medium"
            Paddings-PaddingBottom="10px">
            <LayoutItemNestedControlCollection>
                <dx:LayoutItemNestedControlContainer ID="containerSituationFamiliale">
                    <dx:ASPxLabel ID="lblSituationFamilialeClient" runat="server" ClientInstanceName="lblSituationFamilialeClient">
                        <Font Size="Medium" />
                    </dx:ASPxLabel>
                </dx:LayoutItemNestedControlContainer>
            </LayoutItemNestedControlCollection>
        </dx:LayoutItem>

      
        <dx:LayoutItem 
            FieldName="Nationalite"
            Caption="Nationalité"
            CaptionStyle-Font-Size="Medium"
            Paddings-PaddingBottom="10px">
            <LayoutItemNestedControlCollection>
                <dx:LayoutItemNestedControlContainer ID="containerNationalite">
                    <dx:ASPxLabel ID="lblNationaliteClient" runat="server" ClientInstanceName="lblNationaliteClient">
                        <Font Size="Medium" />
                    </dx:ASPxLabel>
                </dx:LayoutItemNestedControlContainer>
            </LayoutItemNestedControlCollection>
        </dx:LayoutItem>

        
        <dx:LayoutItem 
            FieldName="TypeDeContrat"
            Caption="Type de contrat"
            CaptionStyle-Font-Size="Medium"
            Paddings-PaddingBottom="10px">
            <LayoutItemNestedControlCollection>
                <dx:LayoutItemNestedControlContainer ID="containerTypeContrat">
                    <dx:ASPxLabel ID="lblTypeDeContratClient" runat="server" ClientInstanceName="lblTypeDeContratClient">
                        <Font Size="Medium" />
                    </dx:ASPxLabel>
                </dx:LayoutItemNestedControlContainer>
            </LayoutItemNestedControlCollection>
        </dx:LayoutItem>

       
        <dx:LayoutItem 
            FieldName="SalaireDeBase"
            Caption="Salaire de base"
            CaptionStyle-Font-Size="Medium"
            Paddings-PaddingBottom="10px">
            <LayoutItemNestedControlCollection>
                <dx:LayoutItemNestedControlContainer ID="containerSalaire">
                    <dx:ASPxLabel ID="lblSalaireDeBaseClient" runat="server" ClientInstanceName="lblSalaireDeBaseClient">
                        <Font Size="Medium" />
                    </dx:ASPxLabel>
                </dx:LayoutItemNestedControlContainer>
            </LayoutItemNestedControlCollection>
        </dx:LayoutItem>

   
        <dx:LayoutItem 
            FieldName="SoldeDeConge"
            Caption="Solde de congé (jours)"
            CaptionStyle-Font-Size="Medium"
            Paddings-PaddingBottom="10px">
            <LayoutItemNestedControlCollection>
                <dx:LayoutItemNestedControlContainer ID="containerSoldeConge">
                    <dx:ASPxLabel ID="lblSoldeDeCongeClient" runat="server" ClientInstanceName="lblSoldeDeCongeClient">
                        <Font Size="Medium" />
                    </dx:ASPxLabel>
                </dx:LayoutItemNestedControlContainer>
            </LayoutItemNestedControlCollection>
        </dx:LayoutItem>
    </Items>
</dx:LayoutGroup>

                                        <dx:LayoutGroup Caption="Function">

                                            <Items>
                                                <dx:LayoutItem ShowCaption="False" >
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer ID="FonctionDescription" CaptionStyle-Font-Size="Medium" CaptionStyle-Font-Bold="true">
                                                                                                                        <dx:ASPxLabel ID="ASPxLabel4" runat="server" ClientInstanceName="lblFonctionDescriptionClient">
    <Font Size="Medium"  />
</dx:ASPxLabel>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                            </Items>
                                        </dx:LayoutGroup>

                                        <dx:LayoutGroup Caption="Role">

                                            <Items>
                                                <dx:LayoutItem ShowCaption="False">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer ID="RoleDescription" CaptionStyle-Font-Size="Medium" CaptionStyle-Font-Bold="true">
                                                                                                       
                                                                                                                        <dx:ASPxLabel ID="ASPxLabel5" runat="server" ClientInstanceName="lblRoleDescriptionClient">
    <Font Size="Medium"  />
</dx:ASPxLabel>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                            </Items>
                                        </dx:LayoutGroup>

                                    </Items>
                                </dx:ASPxFormLayout>



                                <%--       <dx:ASPxButton ID="btnFermer" runat="server" Theme="Glass" Width="150px" Text="Fermer"></dx:ASPxButton>
 <dx:ASPxButton ID="ASPxButton1" runat="server" Text="ASPxButton"></dx:ASPxButton>
 <dx:ASPxDateEdit ID="btnDate" runat="server" Theme="Aqua" Width="150px"></dx:ASPxDateEdit>


 <dx:ASPxComboBox ID="cmbEmploy" runat="server" ValueField="ID" TextField="Nom_Prenom" Theme="Aqua" Width="150px" DataSourceID="sqlRessource">
 </dx:ASPxComboBox>
 <asp:SqlDataSource ID="sqlRessource" runat="server" ConnectionString="<%$ ConnectionStrings:ErpConnectionString %>"
     SelectCommand="select_Employer" SelectCommandType="StoredProcedure"></asp:SqlDataSource>--%>
                            </dx:SplitterContentControl>
                        </ContentCollection>
                    </dx:SplitterPane>
                </Panes>
            </dx:ASPxSplitter>









            <%--<dx:ASPxGridView ID="griFunction" runat="server" Width="100%" Theme="Aqua" 
                DataSourceID="SqlFunction">
            
            <Columns>
                 <dx:GridViewDataTextColumn FieldName="Id" Visible="false"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="Description"></dx:GridViewDataTextColumn>
            </Columns>
            </dx:ASPxGridView>--%>


<%-- <dx:ASPxPopupControl ID="PopupEmployer" runat="server"
    ClientInstanceName="popupWind"
    Theme="Glass"
    Width="700px"
    Height="380px"
    HeaderText="Remarque de client"
    Modal="True"
    AutoUpdatePosition="false"
    PopupHorizontalAlign="WindowCenter"
    PopupVerticalAlign="TopSides"
    ShowCloseButton="True"
    AllowDragging="True"
    ZIndex="99999">
</dx:ASPxPopupControl>
--%>




            <asp:SqlDataSource ID="SqlFunction" runat="server" ConnectionString="<%$ ConnectionStrings:ErpAppConnectionString %>"
                SelectCommand="SELECT_ALL_INFO_ABOUT_EMPLOYE" SelectCommandType="StoredProcedure"
                InsertCommand="INSERT_EMPLOYE" InsertCommandType="StoredProcedure"
                DeleteCommand="DELETE_EMPLOYE" DeleteCommandType="StoredProcedure"
                UpdateCommand="UPDATE_EMPLOYE" UpdateCommandType="StoredProcedure">
                <InsertParameters>

                    <asp:Parameter Name="NomPrenom" />
                    <asp:Parameter Name="Tel" />
                    <asp:Parameter Name="E_mail" />
                    <asp:Parameter Name="adresse" />
                    <asp:Parameter Name="login" />
                    <asp:Parameter Name="Password" />
                       <asp:Parameter Name="ID_Role" />
                    <asp:Parameter Name="ID_Fonction" />
                 
                </InsertParameters>

                <DeleteParameters>
                    <asp:Parameter Name="Matricule" />

                </DeleteParameters>
                <UpdateParameters>
                    <asp:Parameter Name="Matricule" />
                    <asp:Parameter Name="NomPrenom" />
                    <asp:Parameter Name="Tel" />
                    <asp:Parameter Name="E_mail" />
                    <asp:Parameter Name="adresse" />
                    <asp:Parameter Name="ID_Role" />
                    <asp:Parameter Name="ID_Fonction" />




                </UpdateParameters>
            </asp:SqlDataSource>






        </div>
    </form>
</body>
</html>






