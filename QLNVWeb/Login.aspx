<%@ Page Title="Đăng nhập" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="QLNVWeb.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Đăng nhập</h2>
    <asp:Label ID="lblThongBao" runat="server" EnableViewState="false"></asp:Label>
    <div class="form-row">
        <label for="<%= txtTenDangNhap.ClientID %>">Tên đăng nhập</label>
        <asp:TextBox ID="txtTenDangNhap" runat="server"></asp:TextBox>
    </div>
    <div class="form-row">
        <label for="<%= txtMatKhau.ClientID %>">Mật khẩu</label>
        <asp:TextBox ID="txtMatKhau" runat="server" TextMode="Password"></asp:TextBox>
    </div>
    <asp:Button ID="btnDangNhap" runat="server" Text="Đăng nhập" OnClick="btnDangNhap_Click" />
</asp:Content>
