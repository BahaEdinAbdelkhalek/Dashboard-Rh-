<%@ Page Language="C#" AutoEventWireup="true" CodeFile="chpasswordEmployer.aspx.cs" Inherits="chpasswordEmployer" %>
<%@ Register Assembly="DevExpress.Web.v21.2, Version=21.2.8.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Réinitialiser Mot de passe</title>
   <style>
    .popup-red-theme {
        color: #fff;
        background-color: coral;
        font-size: 1.2em;
        padding: 20px;
       
        text-align: center;
    }
    .popup-red-theme .dxbButton {
        background: #fff !important;
        color: coral !important;
        font-weight: bold;
        font-size: 1.1em;
        border-radius: 4px;
        margin-top: 10px;
    }
</style>
</head>
<body>
    <form id="form1" runat="server">
        <dx:ASPxFormLayout ID="FormFilter" runat="server" CssClass="formLayout" Theme="Office365">
            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
            <Items>
                <dx:LayoutGroup Caption="Réinitialiser Mot de passe :" GroupBoxStyle-Caption-Font-Bold="true" GroupBoxStyle-Caption-Font-Size="X-Large" ColumnCount="2" ClientVisible="true" Paddings-Padding="10px">
                    <Items>
                <dx:LayoutItem ShowCaption="False" Width="100%">
    <LayoutItemNestedControlCollection>
        <dx:LayoutItemNestedControlContainer ID="loginStep" runat="server" Width="100%">
            <div style="width:100%; display:flex;">
                <dx:ASPxLabel ID="lblemail" runat="server" Text="Donner votre Email:" Width="30%" />
                <dx:ASPxTextBox ID="email" runat="server" Width="70%" ClientInstanceName="email" />
            </div>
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
                                    <dx:ASPxButton ID="btnOKK"
                                        runat="server"
                                        Text="Envoyer"
                                        Font-Bold="True"
                                        BackColor="#187cc2"
                                        Theme="Metropolis"
                                        OnClick="btnOKK_Click"
                                        AutoPostBack="true"
                                        Width="100%"
                                        Height="50px"
                                        Font-Size="Large"
                                        ClientInstanceName="btnOKK" />
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                    </Items>
                </dx:LayoutGroup>
            </Items>
        </dx:ASPxFormLayout>
<dx:ASPxPopupControl 
    ID="PopupMessage" 
    runat="server" 
    ClientInstanceName="PopupMessage" 
    Modal="True" 
    ShowCloseButton="True" 
    Width="400px"
    PopupHorizontalAlign="WindowCenter"
    PopupVerticalAlign="WindowCenter"
    ContentStyle-CssClass="popup-red-theme"
    HeaderText="Info"  
>
    <ContentCollection>
        <dx:PopupControlContentControl runat="server">
            <asp:Label ID="lblPopupMessage" runat="server" />
            <br /><br />
            <dx:ASPxButton ID="btnPopupOk" runat="server" Text="OK" AutoPostBack="false" ClientInstanceName="btnPopupOk" />
        </dx:PopupControlContentControl>
    </ContentCollection>
</dx:ASPxPopupControl>
          <div id="matriculeList" style="display:none;">
    <asp:Repeater ID="RepeaterMatricules" runat="server" DataSourceID="SqlDataSourceFonction3">
        <ItemTemplate>
            <%# Eval("Matricule") %>,
             <%# Eval("E_mail") %>
        </ItemTemplate>
    </asp:Repeater>
</div>
                <asp:SqlDataSource ID="SqlDataSourceFonction3" runat="server" ConnectionString="<%$ ConnectionStrings:ErpAppConnectionString%>" SelectCommand="CompteUtilisateur" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
            <asp:HiddenField ID="hfMatricule" runat="server" ClientIDMode="Static" />

    </form>
    <script type="text/javascript">
        var emailToMatricule = {};
    <% 
    var dataSource = ((System.Data.DataView)SqlDataSourceFonction3.Select(DataSourceSelectArguments.Empty)).Table;
    for (int i = 0; i < dataSource.Rows.Count; i++)
    {
        var matricule = dataSource.Rows[i]["Matricule"].ToString().Replace("'", "\\'");
        var email = dataSource.Rows[i]["E_mail"].ToString().Replace("'", "\\'");
    %>
        emailToMatricule['<%= email.ToLower() %>'] = '<%= matricule %>';
    <% } %>
</script>

    <script type="text/javascript">
        function setMatriculeFromEmail() {
            var enteredEmail = email.GetText().trim();
            var matricule = emailToMatricule[enteredEmail] || '';
            document.getElementById('hfMatricule').value = matricule;
            if (!matricule) {
                lblPopupMessage.SetText('Aucun Employer dispose cette email.');
                PopupMessage.Show();
                return false;
            }
            return true;
        }

        document.addEventListener('DOMContentLoaded', function () {
            if (typeof btnOKK !== "undefined") {
                btnOKK.Click.AddHandler(function (s, e) {
                    if (!setMatriculeFromEmail()) {
                        e.processOnServer = false;
                    }
                });
            }
        });
</script>


    <script type="text/javascript">
        document.addEventListener('DOMContentLoaded', function () {
            if (typeof btnPopupOk !== "undefined") {
                btnPopupOk.Click.AddHandler(function () {
                    PopupMessage.Hide();
                });
            }
        });
</script>
</body>
</html>