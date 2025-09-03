<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Pagehomes.aspx.cs" Inherits="Pagehomes" %>
<%@ Register Assembly="DevExpress.Web.v21.2, Version=21.2.8.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<%@ Register Assembly="DevExpress.XtraCharts.v21.2.Web, Version=21.2.8.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register Assembly="DevExpress.XtraCharts.v21.2, Version=21.2.8.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts" TagPrefix="cc1" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Tableau de bord RH</title>
    <style>
        .dashboard-table td {
            padding: 20px;
            vertical-align: top;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
             <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
         <Items>
             <dx:LayoutGroup Caption="Options du graphique">
                 <Items>
                     <dx:LayoutItem Caption="Type de graphique">
                         <LayoutItemNestedControlCollection>
                             <dx:LayoutItemNestedControlContainer>
                                 <dx:ASPxComboBox ID="cbChartType" runat="server" ClientInstanceName="cbChartType" 
                                     AutoPostBack="True" OnSelectedIndexChanged="cbChartType_SelectedIndexChanged">
                                     <Items>
                                         <dx:ListEditItem Text="Barres" Value="Bar" />
                                         <dx:ListEditItem Text="Lignes" Value="Line" />
                                     </Items>
                                 </dx:ASPxComboBox>
                             </dx:LayoutItemNestedControlContainer>
                         </LayoutItemNestedControlCollection>
                     </dx:LayoutItem>
                 </Items>
             </dx:LayoutGroup>
         </Items>
     </dx:ASPxFormLayout>
        <table class="dashboard-table" style="width:100%;">
            <tr>
                <td>
                    <dx:WebChartControl ID="WebChartControlFonction" runat="server" Height="400px" Width="700px" RenderFormat="Svg" />
                </td>
                <td>
                    <dx:WebChartControl ID="WebChartControlRole" runat="server" Height="400px" Width="700px" RenderFormat="Svg" />
                </td>
            </tr>
            <tr>
                <td>
    <dx:WebChartControl ID="WebChartControlConge" runat="server" Height="400px" Width="700px" RenderFormat="Svg">
        <Legend AlignmentHorizontal="Right" AlignmentVertical="TopOutside" Direction="TopToBottom" />
    </dx:WebChartControl>               

                </td>
                <td>
                    <dx:WebChartControl ID="WebChartControlCandidatures" runat="server" Height="400px" Width="700px" RenderFormat="Svg" />
                </td>
            </tr>
        </table>
        <div>
       
        </div>
    </form>
</body>
</html>