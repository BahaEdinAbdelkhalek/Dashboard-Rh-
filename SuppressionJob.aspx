<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SuppressionJob.aspx.cs" Inherits="SuppressionJob" %>
<%@ Register Assembly="DevExpress.Web.v21.2, Version=21.2.8.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Suppression d'un Job</title>
    <style>
        .flex-container { display: flex; align-items: center; gap: 0px; margin-bottom: 10px; }
        .label { width: fit-content; font-size: medium; }
        .input { width: 100% !important; }
        /* Remove border from form layout and its children */
        .formLayout, .formLayout .dxflGroupBox_Office365, .formLayout .dxflGroupBox, .formLayout .dxflGroupBoxCaption, .formLayout .dxflGroupBoxCaption_Office365 {
            border: none !important;
            box-shadow: none !important;
            background: transparent !important;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <dx:ASPxFormLayout ID="FormDeleteJob" runat="server" CssClass="formLayout" Theme="Office365">
                <Items>
                    <dx:LayoutGroup ShowCaption="False" Paddings-Padding="15px" ColumnCount="2">
                        <Items>
                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="flex-container">
                                            <dx:ASPxLabel Text="Sélectionner le Job à supprimer :" CssClass="label" runat="server" Width="40%" />
                                            <dx:ASPxComboBox ID="JobIdCombo" runat="server" ClientInstanceName="JobIdCombo" CssClass="input" Width="60%" DropDownStyle="DropDownList" />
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
                                        <dx:ASPxButton ID="btnValidation" runat="server"
                                                       Text="Supprimer"
                                                       Font-Bold="True"
                                                       BackColor="#c21818"
                                                       Theme="Metropolis"
                                                       OnClick="btnValidation_Click"
                                                       AutoPostBack="true"
                                                       Width="100%"
                                                       Height="50px"
                                                       ValidationGroup="softic"
                                                       Font-Size="Large">
                                            <ClientSideEvents Click="function(s, e) { if (!validateForm()) e.processOnServer = false; }" />
                                        </dx:ASPxButton>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                        </Items>
                    </dx:LayoutGroup>
                </Items>
            </dx:ASPxFormLayout>
        </div>
    </form>
    <script type="text/javascript">
        function validateForm() {
            var val = function (ctrl) { return ctrl.GetValue ? ctrl.GetValue() : null; };
            if (!val(JobIdCombo)) {
                window.parent.ShowErrorPopup("Veuillez sélectionner un job à supprimer.");
                return false;
            }
            return true;
        }
    </script>
</body>
</html>