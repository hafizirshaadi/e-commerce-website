<%@ Page Title="" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="WebApplication415.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="StyleSheet1.css" rel="stylesheet" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="login-register">
        <h1>Login Page</h1>
        <p>
            Enter Email as your Username:
        <asp:TextBox ID="txtUserName" runat="server" CssClass="input-field"></asp:TextBox>
        </p>
        <p>
            Enter Password:
        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="input-field"></asp:TextBox>
        </p>
        <p>
            <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="submit-button" OnClick="btnLogin_Click" />
        </p>
        <p>
            <asp:Label ID="lblStatus" runat="server" CssClass="status-label" Text="Status: "></asp:Label>
        </p>
    </div>
</asp:Content>
