<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AP_Setting_TechnicalDataMenu.aspx.cs" Inherits="AP_Setting_TechnicalDataMenu" %>

<%@ Register Assembly="DevExpress.Web.v21.2, Version=21.2.8.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>

<%-- 

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>

            <script type="text/javascript">

                function PaneCollPage() {
                    var selectedItemName = nbMain.GetSelectedItem().name;
                    splitter.GetPaneByName('ContentUrlPane').SetContentUrl(selectedItemName);
                }

                function test() {
                    var selectedItemName = nbMain.GetSelectedItem().name;

                }
                function splitter_Init() {

                    var popup = window.parent;
                    popup.window['splitter'] = splitter;
                }

            </script>

            <dx:ASPxSplitter ID="splitter" ClientInstanceName="splitter" runat="server" FullscreenMode="true" Theme="Office365" Width="100%">
                <ClientSideEvents Init="splitter_Init" PaneCollapsed="PaneCollPage" PaneExpanded="PaneCollPage" />
                <Panes>
                    <dx:SplitterPane Size="400px" Collapsed="false" ShowCollapseBackwardButton="True" Name="paneMenu">
                        <ContentCollection>
                            <dx:SplitterContentControl runat="server">
                                <dx:ASPxNavBar ID="navBarSettings" ClientInstanceName="NavBar" runat="server" AllowSelectItem="True" Target="contentUrlPane" Width="100%" Theme="Office365"
                                    EnableAnimation="true">

                                    <Groups>
                                        <dx:NavBarGroup Name="navBarGrpTechnicalData" Expanded="true" Text="Donnée technique Ap Offre">
                                            <HeaderImage IconID="actions_viewsetting_16x16devav">
                                            </HeaderImage>
                                            <Items>
                                                <dx:NavBarItem Name="AP_Function" NavigateUrl="AP_Function.aspx" Text="Function" ClientVisible="true">
                                                    <Image IconID="appearance_localcolorscheme_32x32">
                                                    </Image>
                                                </dx:NavBarItem>
                                                <dx:NavBarItem Name="Status" Text="Status" ClientVisible="true"
                                                    NavigateUrl="AP_Status.aspx">
                                                    <Image IconID="tasks_status_32x32" />
                                                </dx:NavBarItem>
                                                <dx:NavBarItem Name="Position" Text="Position" ClientVisible="true"
                                                    NavigateUrl="AP_Position.aspx">
                                                    <Image IconID="richedit_linenumbering_svg_32x32" Height="32px" Width="32px" />
                                                </dx:NavBarItem>
                                                <dx:NavBarItem Name="Client" Text="Client" ClientVisible="true"
                                                    NavigateUrl="AP_Client.aspx">
                                                    <Image IconID="iconbuilder_shopping_barcode_svg_32x32" Height="32px" Width="32px" />
                                                </dx:NavBarItem>

                                                <dx:NavBarItem Name="Etat" Text="État" ClientVisible="true"
                                                    NavigateUrl="AP_Etat.aspx">
                                                    <Image Height="32px" Width="32px" IconID="xaf_action_statemachine_32x32">
                                                    </Image>
                                                </dx:NavBarItem>
                                            </Items>
                                        </dx:NavBarGroup>
                                    </Groups>

                                    <LoadingPanelImage Url="~/App_Themes/Glass/Web/Loading.gif"></LoadingPanelImage>

                                </dx:ASPxNavBar>
                            </dx:SplitterContentControl>
                        </ContentCollection>
                    </dx:SplitterPane>
                    <dx:SplitterPane Name="ContentUrlPane" ScrollBars="Auto" ContentUrlIFrameName="contentUrlPane" ContentUrl="~/AP_Function.aspx">
                        <ContentCollection>
                            <dx:SplitterContentControl ID="splContentCtrlSettings" runat="server">
                            </dx:SplitterContentControl>
                        </ContentCollection>
                    </dx:SplitterPane>
                </Panes>
            </dx:ASPxSplitter>




        </div>
    </form>
</body>
</html>
--%>


<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>

            <script type="text/javascript">

                function PaneCollPage() {
                    var selectedItemName = nbMain.GetSelectedItem().name;
                    splitter.GetPaneByName('ContentUrlPane').SetContentUrl(selectedItemName);
                }

                function test() {
                    var selectedItemName = nbMain.GetSelectedItem().name;

                }
                function splitter_Init() {

                    var popup = window.parent;
                    popup.window['splitter'] = splitter;
                }

            </script>

            <dx:ASPxSplitter ID="splitter" ClientInstanceName="splitter" runat="server" FullscreenMode="true" Theme="Office365" Width="100%">
                <ClientSideEvents Init="splitter_Init" PaneCollapsed="PaneCollPage" PaneExpanded="PaneCollPage" />
                <Panes>
                    <dx:SplitterPane Size="400px" Collapsed="false" ShowCollapseBackwardButton="True" Name="paneMenu">
                        <ContentCollection>
                            <dx:SplitterContentControl runat="server">

                                <dx:ASPxNavBar ID="navBarSettings" ClientInstanceName="NavBar" runat="server" AllowSelectItem="True" Target="contentUrlPane" Width="100%" Theme="Office365"
                                    EnableAnimation="true">

                                    <Groups>
                                        <dx:NavBarGroup Name="navBarGrpTechnicalData" Expanded="true" Text="Environnement De Travail">
                                            <HeaderImage IconID="actions_viewsetting_16x16devav">
                                            </HeaderImage>
                                            <Items>
                                                <dx:NavBarItem Name="AP_Function" NavigateUrl="Setting_ListeFunction.aspx" Text="Function" ClientVisible="true">
                                                    <Image IconID="appearance_localcolorscheme_32x32">
                                                    </Image>
                                                </dx:NavBarItem>
                                                <dx:NavBarItem Name="Role" Text="Role" ClientVisible="true"
                                                    NavigateUrl="Setting_ListeRole.aspx">
                                                    <Image IconID="tasks_status_32x32" />
                                                </dx:NavBarItem>
                                                <dx:NavBarItem Name="User_session" Text="Session Utilisateur" ClientVisible="true"
                                                    NavigateUrl="Setting_ListeUser_session.aspx">
                                                    <Image IconID="richedit_linenumbering_svg_32x32" Height="32px" Width="32px" />
                                                </dx:NavBarItem>
                                             

                                             
                                            </Items>
                                        </dx:NavBarGroup>
                                    </Groups>

                                    <LoadingPanelImage Url="~/App_Themes/Glass/Web/Loading.gif"></LoadingPanelImage>

                                </dx:ASPxNavBar>


                            </dx:SplitterContentControl>
                        </ContentCollection>
                    </dx:SplitterPane>
                    <dx:SplitterPane Name="ContentUrlPane" ScrollBars="Auto" ContentUrlIFrameName="contentUrlPane" ContentUrl="~/Setting_ListeFunction.aspx">
                        <ContentCollection>
                            <dx:SplitterContentControl ID="splContentCtrlSettings" runat="server">
                            </dx:SplitterContentControl>
                        </ContentCollection>
                    </dx:SplitterPane>
                </Panes>
            </dx:ASPxSplitter>




        </div>
    </form>
</body>
</html>
