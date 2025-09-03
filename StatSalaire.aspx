<%@ Page Language="C#" AutoEventWireup="true" CodeFile="StatSalaire.aspx.cs" Inherits="StatSalaire" %>
<%@ Register Assembly="DevExpress.Web.v21.2, Version=21.2.8.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<%@ Register Assembly="DevExpress.XtraCharts.v21.2.Web, Version=21.2.8.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Statistiques Salaires</title>
    <style>
        .chart-row { width: 100%; display: flex; }
        .chart-cell { flex: 1; padding: 10px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="chart-row">
            <div class="chart-cell">
                <dx:WebChartControl ID="WebChartControlFonction" runat="server" Height="350px" Width="700px" RenderFormat="Svg" />
            </div>
            <div class="chart-cell">
                <dx:WebChartControl ID="WebChartControlRole" runat="server" Height="350px" Width="700px" RenderFormat="Svg" />
            </div>
        </div>
        <div class="chart-row">
            <div class="chart-cell">
                <dx:WebChartControl ID="WebChartControlTotalSalaire" runat="server" Height="350px" Width="700px" RenderFormat="Svg" />
            </div>
            <div class="chart-cell">
                <dx:WebChartControl ID="WebChartControlCountFonction" runat="server" Height="350px" Width="700px"  RenderFormat="Svg" />
            </div>
        </div>
    </form>
</body>
</html>