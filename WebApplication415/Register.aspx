<%@ Page Title="Register" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="WebApplication415.Register" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="StyleSheet1.css" rel="stylesheet" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="registration-form">
        <h1>Registration Page</h1>
        <p>
            Enter Email as your Username:
            <asp:TextBox ID="txtUserName" runat="server" CssClass="input-field"></asp:TextBox>
        </p>
        <p>
            Enter Password:
            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="input-field"></asp:TextBox>
        </p>
        <p>
            <asp:Button ID="btnRegister" runat="server" Text="Register" CssClass="submit-button" OnClick="btnRegister_Click" />
        </p>
        <p>
            <asp:Label ID="lblStatus" runat="server" CssClass="status-label" Text="Status: "></asp:Label>
        </p>
    </div>
</asp:Content>
