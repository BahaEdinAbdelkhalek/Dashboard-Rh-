
<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Test.aspx.cs" Inherits="Test" %>

<%@ Register Assembly="DevExpress.Web.v21.2, Version=21.2.8.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div id="" style="overflow: scroll; height: 660px;">


            <script type="text/javascript">

                function ShowValider() {
                    // Gridview
                    GrdPrpAdministratif.GetRowValues(GrdPrpAdministratif.GetFocusedRowIndex(), 'Id', onCallbackValue);
                }

                function onCallbackValue(value) {
                    alert(value);
                }






            </script>









            <table width="100%">
                <tr>

                    <td>
                        <div style="color: #7092BE; width: 100%; font-family: Segoe UI; font-size: 16pt; font-weight: bold; text-align: left; padding-bottom: 5px;">
                            ASPxSplitter
                        </div>
                    </td>
                    <td width="50%"></td>
                </tr>
            </table>


            <dx:ASPxSplitter ID="spltitter" runat="server"
                FullscreenMode="True" Width="100%" Height="20%" Orientation="Horizontal" Theme="Office365">

                <Panes>
                    <dx:SplitterPane Name="ListBoxContainer" ShowCollapseBackwardButton="True" ShowCollapseForwardButton="True"
                        ShowSeparatorImage="True" Size="34%" MinSize="400px">
                        <ContentCollection>
                            <dx:SplitterContentControl ID="SplitterContentControl1" runat="server">
                            </dx:SplitterContentControl>
                        </ContentCollection>
                    </dx:SplitterPane>
                    <dx:SplitterPane Name="MainContainer" AutoHeight="false" ScrollBars="Vertical">
                        <ContentCollection>
                            <dx:SplitterContentControl ID="splitMain" runat="server">
                            </dx:SplitterContentControl>
                        </ContentCollection>
                    </dx:SplitterPane>
                </Panes>
            </dx:ASPxSplitter>


            <table width="100%">
                <tr>

                    <td>
                        <div style="color: #7092BE; width: 100%; font-family: Segoe UI; font-size: 16pt; font-weight: bold; text-align: left; padding-bottom: 5px;">
                            ASPxFormLayout
                        </div>
                    </td>
                    <td width="50%"></td>
                </tr>
            </table>

            <dx:ASPxFormLayout ID="FormFilter" ClientInstanceName="FormFilter" runat="server" CssClass="formLayout" Theme="Office365">
                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                <Items>
                    <dx:LayoutGroup Caption="Details" GroupBoxStyle-Caption-ForeColor="Black" GroupBoxStyle-Caption-Font-Bold="true" ColumnCount="4" ClientVisible="true">
                        <GroupBoxStyle Caption-OffsetX="1" Caption-BackColor="#edf3f4"></GroupBoxStyle>
                        <Items>
                            <dx:LayoutItem FieldName="lblcompanyfilter" Caption="Etat">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem FieldName="lbZone" Caption="Client">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem FieldName="lbZone" Caption="Status">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem FieldName="lbZone" Caption="Function">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                        </Items>
                    </dx:LayoutGroup>

                    <dx:LayoutGroup ShowCaption="False">

                        <Items>
                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>

                        </Items>
                    </dx:LayoutGroup>

                </Items>
            </dx:ASPxFormLayout>

            <br />
            <br />

            <table width="100%">
                <tr>

                    <td>
                        <div style="color: #7092BE; width: 100%; font-family: Segoe UI; font-size: 16pt; font-weight: bold; text-align: left; padding-bottom: 5px;">
                            ASPx : Boite à outils
                        </div>
                    </td>
                    <td width="50%"></td>
                </tr>
            </table>


            1- ASPxComboBox :
            <br />
            ---------------------  1 ere Methode Items  ------------  
            <dx:ASPxComboBox ID="cmbEtat" ClientInstanceName="cmbEtat" runat="server" SelectedIndex="0"
                Theme="Office365"
                Width="300px" IncrementalFilteringMode="Contains" DropDownStyle="DropDownList">
                <Items>
                    <dx:ListEditItem Text="Tous" />
                    <dx:ListEditItem Text="Brouillon" />
                    <dx:ListEditItem Text="Approuvé" />
                    <dx:ListEditItem Text="Clôturer" />
                    <dx:ListEditItem Text="Annulée" />
                </Items>
            </dx:ASPxComboBox>
            <br />
            <br />
            ---------------------  2 eme Methode DataSourceID  ------------
            <dx:ASPxComboBox ID="cmbClient" ClientInstanceName="cmbClient" runat="server" DataSourceID="sqlClient"
                Theme="Glass" TextField="Client" ValueField="ID"
                Width="300px" IncrementalFilteringMode="Contains" DropDownStyle="DropDownList">
            </dx:ASPxComboBox>

            <asp:SqlDataSource ID="compteUtilisateur" runat="server"
                SelectCommand="compteUtilisateur" SelectCommandType="StoredProcedure"
                ConnectionString="<%$ ConnectionStrings:ErpAppConnectionString %>"></asp:SqlDataSource>
            <br />
            <br />
            2 - ASPxTextBox 

            <dx:ASPxTextBox ID="TxtDiscpline" ClientInstanceName="TxtDiscpline" Theme="Glass" runat="server" Width="300px"></dx:ASPxTextBox>
            <br />
            <br />

            3- ASPxMemo

           <dx:ASPxMemo ID="TxtDescription" ClientInstanceName="TxtDescription" runat="server" Theme="Glass" Height="120px" Width="300px"></dx:ASPxMemo>

            <br />
            <br />
            4- ASPxDateEdit

             <dx:ASPxDateEdit ID="dateEdit" runat="server" EditFormat="Custom" Width="300px">
                 <TimeSectionProperties>
                     <TimeEditProperties EditFormatString="hh:mm tt" />
                 </TimeSectionProperties>
                 <CalendarProperties>
                     <FastNavProperties DisplayMode="Inline" />
                 </CalendarProperties>
             </dx:ASPxDateEdit>


            5- ASPxLabel
             <br />
            <br />
            <dx:ASPxLabel ID="lbfunction" runat="server" Width="300px" Text="Test" Theme="Glass"></dx:ASPxLabel>

            <br />
            <br />
            6- ASPxCheckBox
             <dx:ASPxCheckBox ID="charchive" Text="OUI" runat="server" Theme="Glass"></dx:ASPxCheckBox>

            <br />
            <br />

            7- ASPxGridView

            <dx:ASPxGridView ID="GrdPrpAdministratif" runat="server" AutoGenerateColumns="False" ClientInstanceName="GrdPrpAdministratif" Theme="Glass"
                Width="100%" DataSourceID="sqlPreAdmin" KeyFieldName="Id">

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
                                <ClientSideEvents Click="function(s,e){ GrdPrpAdministratif.AddNewRow();  }" />
                            </dx:ASPxButton>
                        </HeaderTemplate>
                    </dx:GridViewCommandColumn>
                    <dx:GridViewDataTextColumn FieldName="Id" VisibleIndex="0" ReadOnly="True" Visible="false">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="Description" Caption="Description" VisibleIndex="1">
                    </dx:GridViewDataTextColumn>

                    <dx:GridViewDataProgressBarColumn FieldName="Avancement" VisibleIndex="2" Width="300px" />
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

            <asp:SqlDataSource ID="sqlPreAdmin" runat="server"
                SelectCommand="SelectPreparatifAdministratif" SelectCommandType="StoredProcedure"
                InsertCommand="InsertPreparatifAdministratif" InsertCommandType="StoredProcedure"
                ConnectionString="<%$ ConnectionStrings:ErpAppConnectionString %>">
                <SelectParameters>
                    <asp:Parameter Name="Id_Ap" DefaultValue="1" />
                </SelectParameters>

                <InsertParameters>
                    <asp:Parameter Name="Description" />
                    <asp:Parameter Name="Avancement" />
                    <asp:Parameter Name="Id_Ap" DefaultValue="1" />
                </InsertParameters>
            </asp:SqlDataSource>


            8- ASPxButton

            <br />
            <br />
            <dx:ASPxButton ID="btnPrenChaAd" runat="server" Width="300px" ClientInstanceName="btnConfirmGest" Text="Valider" AutoPostBack="false">
                <Image Url="~/image/BO_Users_Large.png" Width="20px"></Image>
                <ClientSideEvents Click="ShowValider" />
            </dx:ASPxButton>
            <br />
            <br />
            9- ASPxCallbackPanel

             <br />
            <br />

            <dx:ASPxCallbackPanel ID="ClbckDetailIntervention" runat="server" Width="100%" ClientInstanceName="ClbckDetailIntervention" Theme="Glass" OnCallback="ClbckDetailIntervention_Callback">
                <PanelCollection>
                    <dx:PanelContent ID="PanelContent2" runat="server">

                        <dx:ASPxTextBox ID="TxtStats" ClientInstanceName="TxtStats" Theme="Glass" runat="server" Width="300px"></dx:ASPxTextBox>

                    </dx:PanelContent>
                </PanelCollection>
            </dx:ASPxCallbackPanel>

            <br />
            <br />
            10- ASPxPageControl
            <br />
            <br />


            <dx:ASPxPageControl ID="pageControl" ClientInstanceName="pageControl" runat="server" Theme="Office365"
                Width="100%" ShowTabs="true" ActiveTabIndex="0" EnableHierarchyRecreation="true"
                CssClass="dxtcFixed dxtcAligned horizontal-center-aligned" TabAlign="Justify" EnableTabScrolling="true">


                <TabPages>
                    <dx:TabPage Name="TabInfoGeneral" Text="Informations générales">
                        <ContentCollection>
                            <dx:ContentControl runat="server" ID="ContentControl1" Width="100%">
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                    <dx:TabPage Name="TabInfoGeneral" Text="Function">
                        <ContentCollection>
                            <dx:ContentControl runat="server" ID="ContentControl2" Width="100%">
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>

                </TabPages>
                <ActiveTabStyle ForeColor="#47A4EB" BorderBottom-BorderColor="#47A4EB"></ActiveTabStyle>
            </dx:ASPxPageControl>



            11- ASPxPopupControl

            <br />
            <br />

            <dx:ASPxPopupControl ID="PopunotifCLt" ClientInstanceName="PopunotifCLt" ShowCloseButton="true" ShowHeader="true" HeaderText="Information"
                Width="400px" PopupVerticalAlign="WindowCenter" PopupHorizontalAlign="WindowCenter"
                runat="server" Theme="Aqua">

                <ContentCollection>
                    <dx:PopupControlContentControl>
                        <table width="100%">
                            <tr>
                                <td align="center">
                                    <dx:ASPxLabel ID="txtEror" ClientInstanceName="txtEror" ForeColor="Maroon" Font-Bold="true" runat="server"></dx:ASPxLabel>
                                    <br />
                                    <br />
                                </td>
                            </tr>
                            <tr>
                                <td align="center">
                                    <dx:ASPxButton ID="ASPxButton2" runat="server" Width="100px" ClientInstanceName="btnok" Text="OK" Theme="Glass" AutoPostBack="false">
                                        <Image Url="~/Image/close.png" Width="20px"></Image>
                                        <ClientSideEvents Click="function(s, e) {
                                                                 PopunotifCLt.Hide();
                                                                  // parent.window.popupWind.Hide(); }" />
                                    </dx:ASPxButton>
                                </td>
                            </tr>
                        </table>
                    </dx:PopupControlContentControl>
                </ContentCollection>



            </dx:ASPxPopupControl>

        </div>





    </form>
</body>
</html>
