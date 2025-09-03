<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AP_ListeAppelOffre.aspx.cs" Inherits="AP_ListeAppelOffre" %>
<%@ Register Assembly="DevExpress.Web.v21.2, Version=21.2.8.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Liste des Appels d'Offre</title>
</head>
<body>
    <form id="form1" runat="server">
 <dx:ASPxGridView ID="ASPxGridView1" runat="server" Width="100%" KeyFieldName="Id">
            <Columns>
                <dx:GridViewDataTextColumn FieldName="Id" Caption="ID" />
                <dx:GridViewDataTextColumn FieldName="Nom" Caption="Nom" />
                <dx:GridViewDataTextColumn FieldName="Date" Caption="Date" />

            </Columns>

         

        </dx:ASPxGridView>
    
    </form>
</body>
</html>

