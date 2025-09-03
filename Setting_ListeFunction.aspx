<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Setting_ListeFunction.aspx.cs" Inherits="Setting_ListeFunction" %>
<%@ Register Assembly="DevExpress.Web.v21.2, Version=21.2.8.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>

            <dx:ASPxGridView ID="GridFunction" ClientInstanceName="GridFunction" runat="server"
    AutoGenerateColumns="False" Theme="Office365"
    Width="100%" DataSourceID="SqlFunction" KeyFieldName="ID_Fonction"  >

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
        <dx:GridViewDataTextColumn FieldName="ID_Fonction" VisibleIndex="0" ReadOnly="True" Visible="false">
        </dx:GridViewDataTextColumn>
        <dx:GridViewDataTextColumn FieldName="Description" Caption="Description" VisibleIndex="1">
        </dx:GridViewDataTextColumn>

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
            <asp:SqlDataSource ID="SqlFunction" runat="server" ConnectionString="<%$ ConnectionStrings:ErpAppConnectionString %>"
    SelectCommand="SELECT_Fonction" SelectCommandType="StoredProcedure"
    InsertCommand="INSERT_Fonction" InsertCommandType="StoredProcedure"
    DeleteCommand="DELETE_Fonction" DeleteCommandType="StoredProcedure"
    UpdateCommand="UPDATE_Fonction" UpdateCommandType="StoredProcedure">
    <InsertParameters>
        <asp:Parameter Name="Description" />
    </InsertParameters>

    <DeleteParameters>
        <asp:Parameter Name="ID_Fonction" />

    </DeleteParameters>
    <UpdateParameters>
        <asp:Parameter Name="ID_Fonction" />
        <asp:Parameter Name="Description" />
    </UpdateParameters>
</asp:SqlDataSource>
        </div>
    </form>
</body>
</html>

