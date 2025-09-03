<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ChangMotsPass.aspx.cs" Inherits="ChangMotsPass" %>
<%@ Register Assembly="DevExpress.Web.v21.2, Version=21.2.8.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Change Password</title>
    <script type="text/javascript">
        var lastStatus = null, busy = false;
        function callchange() {
            if (busy) return;
            if (!ASPxClientEdit.ValidateGroup('softic')) return;
            busy = true;
            if (typeof btnOK !== 'undefined') btnOK.SetEnabled(false);
            CallbackChangePass.PerformCallback();
        }
        function ValidationChangePassCallback(s, e) {
         
            var status = s.cp_Inser;
            if (status === 'add') {
           
                    labelError.SetText('Password changed.');
                    popupValidation.Show();
       
             
            }
            if (status === 'Error') {
                var serverMsg = getServerLabelText();
                labelError.SetText(serverMsg || 'Password change failed. Please re-enter your values and try again.');
                popupValidation.Show();
            }
        }
        function getServerLabelText() {
            var el = document.getElementById('Msg');
            return el ? (el.innerText || el.textContent) : '';
        }
        function ValidationminPassw(s, e) {
            if (PasswordTextbox.GetText() === txtOldPassword.GetText()) {
                e.isValid = false;
                e.errorText = "Please choose a password that you haven't used before";
            }
        }
    </script>
    <style>
        /* ... keep your styles ... */
    </style>
</head>
<body>
<form id="form1" runat="server">
    <div style="width: 100%; margin-top: 50px;">
        <div class="card card-container">
            <table width="100%" align="center">
                <tr>
                    <td align="center" colspan="2">
                        <dx:ASPxImage runat="server" ID="imgPass" ClientInstanceName="imgPass" Width="100px" Height="100px" ImageUrl="~/image/secure.png" />
                    </td>
                </tr>
                <tr><td align="center" colspan="2"><h4>Change Password</h4></td></tr>
                <tr><td height="30px" colspan="2"></td></tr>
                <tr>
                    <td colspan="2" align="center">
                        <dx:ASPxTextBox ID="txtSession" ClientInstanceName="txtSession" runat="server" NullText="User Name" Enabled="false" Height="40px" Width="400px" />
                    </td>
                </tr>
                <tr><td height="10px" colspan="2"></td></tr>
                <tr>
                    <td colspan="2" align="center">
                        <dx:ASPxTextBox ID="txtOldPassword" ClientInstanceName="txtOldPassword" runat="server" NullText="Old Password" Password="true" Height="40px" Width="400px">
                            <ValidationSettings Display="Static" SetFocusOnError="True" ErrorTextPosition="Bottom" ValidationGroup="softic" EnableCustomValidation="true">
                                <RequiredField IsRequired="true" />
                            </ValidationSettings>
                        </dx:ASPxTextBox>
                    </td>
                </tr>
                <tr><td height="10px" colspan="2"></td></tr>
                <tr>
                    <td colspan="2" align="center">
                        <dx:ASPxTextBox ID="PasswordTextbox" ClientInstanceName="PasswordTextbox" Password="true" runat="server" NullText="New Password" Height="40px" Width="400px">
                            <ClientSideEvents Validation="ValidationminPassw" />
                            <ValidationSettings ErrorTextPosition="Bottom" ErrorDisplayMode="Text" Display="Static" SetFocusOnError="true" ValidationGroup="softic">
                                <RequiredField IsRequired="True" ErrorText="The value is required" />
                            </ValidationSettings>
                        </dx:ASPxTextBox>
                    </td>
                </tr>
                <tr>
                    <td colspan="2" align="center">
                        <dx:ASPxTextBox ID="PasswordConfirmTextbox" ClientInstanceName="PasswordConfirmTextbox" Password="true" runat="server" NullText="Confirm Password" Height="40px" Width="400px">
                            <ValidationSettings ErrorTextPosition="Bottom" ErrorDisplayMode="Text" Display="Static" SetFocusOnError="true" ValidationGroup="softic">
                                <RequiredField IsRequired="True" ErrorText="The value is required" />
                            </ValidationSettings>
                        </dx:ASPxTextBox>
                    </td>
                </tr>
                <tr>
                    <td align="center" colspan="2">
                        <dx:ASPxButton ID="btnOK" ClientInstanceName="btnOK" Text="Change Password" Font-Bold="True" BackColor="#187cc2" runat="server" Theme="Metropolis"
                                       AutoPostBack="false" Width="400px" ValidationGroup="softic" Height="50px" Font-Size="Large">
                            <ClientSideEvents Click="callchange" />
                        </dx:ASPxButton>
                    </td>
                </tr>
                <tr>
                    <td align="center">
                        <asp:Label ID="Msg" ClientIDMode="Static" ForeColor="maroon" runat="server" />
                    </td>
                </tr>
            </table>
            <asp:RequiredFieldValidator ID="PasswordConfirmRequiredValidator" runat="server" ControlToValidate="PasswordConfirmTextbox" ForeColor="red"
                                        Display="Static" ErrorMessage="Required" />
            <asp:CompareValidator ID="PasswordConfirmCompareValidator" runat="server" ControlToValidate="PasswordConfirmTextbox" ForeColor="red"
                                   Display="Static" ControlToCompare="PasswordTextbox" ErrorMessage="Confirm password must match password." />
        </div>
    </div>
    <dx:ASPxPopupControl ID="popupValidation" runat="server" Theme="Metropolis" HeaderText="Notification" ClientInstanceName="popupValidation"
    PopupHorizontalAlign="WindowCenter" CloseAction="OuterMouseClick" ShowCloseButton="false"
    PopupVerticalAlign="WindowCenter" Modal="True" Width="320px" Height="100px">
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <table style="width: 100%">
                    <tr>
                        <td style="text-align: center">
                            <dx:ASPxLabel ID="labelError" runat="server" ClientInstanceName="labelError" Theme="Aqua" Width="100%" />
                        </td>
                    </tr>
                    <tr>
                        <td align="center">
<dx:ASPxButton ID="btnValidation" runat="server" AutoPostBack="False" Height="19px" Text="OK" Theme="Metropolis" Width="100px"
    OnClick="btnValidation_Click">
    <ClientSideEvents Click="function() { popupValidation.Hide(); }" />
</dx:ASPxButton>

                        </td>
                    </tr>
                </table>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>
    <dx:ASPxCallback ID="CallbackChangePass" runat="server" ClientInstanceName="CallbackChangePass" OnCallback="CallbackChangePass_Callback">
        <ClientSideEvents CallbackComplete="function(s,e){ValidationChangePassCallback(s,e);}" />
    </dx:ASPxCallback>
</form>
</body>
</html>