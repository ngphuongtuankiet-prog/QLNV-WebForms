<%@ Page Title="Trang chủ - QLNV" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="QLNVWeb.Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <h1>Hệ thống quản lý nhân viên QLNV</h1>
    <p>Đây là website ASP.NET Web Forms đơn giản dùng để thực hành Git, GitHub và GitLab.</p>
    <ul>
        <li>Trang chủ: giới thiệu dự án.</li>
        <li>Trang <a href="NhanVien.aspx">Nhân viên</a>: xem danh sách và thêm nhân viên (cần cơ sở dữ liệu QLNV_GitDemo).</li>
    </ul>
</asp:Content>