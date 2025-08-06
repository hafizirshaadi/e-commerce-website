<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="LoginStatus.ascx.cs" Inherits="WebApplication415.UserControls.LoginStatus" %>

<asp:HyperLink ID="HyperLinkHome" runat="server" NavigateUrl="~/Default.aspx">Home</asp:HyperLink>
&nbsp;&nbsp;
<asp:HyperLink ID="HyperLinkLogin" runat="server" NavigateUrl="~/Login.aspx">Login</asp:HyperLink>
&nbsp;&nbsp;
<asp:HyperLink ID="HyperLinkRegister" runat="server" NavigateUrl="~/Register.aspx">Register</asp:HyperLink>
&nbsp;&nbsp;
<asp:Label ID="lblLoginStatus" runat="server" Text="lblLoginStatus"></asp:Label>&nbsp;&nbsp;
<asp:Button ID="btnLogOut" runat="server" Text="Log Out" OnClick="btnLogOut_Click" />