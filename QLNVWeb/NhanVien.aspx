<%@ Page Title="Nhân viên" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="NhanVien.aspx.cs" Inherits="QLNVWeb.NhanVien" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Danh sách nhân viên</h2>
    <asp:Label ID="lblThongBao" runat="server" EnableViewState="false"></asp:Label>

    <asp:GridView ID="gvNhanVien" runat="server" AutoGenerateColumns="False" CssClass="grid">
        <Columns>
            <asp:BoundField DataField="MaNV" HeaderText="Mã NV" />
            <asp:BoundField DataField="HoTen" HeaderText="Họ tên" />
            <asp:BoundField DataField="PhongBan" HeaderText="Phòng ban" />
            <asp:BoundField DataField="Luong" HeaderText="Lương" DataFormatString="{0:N0}" />
        </Columns>
    </asp:GridView>

    <h3>Thêm nhân viên</h3>
    <div class="form-row">
        <label for="<%= txtHoTen.ClientID %>">Họ tên</label>
        <asp:TextBox ID="txtHoTen" runat="server" MaxLength="100"></asp:TextBox>
    </div>
    <div class="form-row">
        <label for="<%= txtPhongBan.ClientID %>">Phòng ban</label>
        <asp:TextBox ID="txtPhongBan" runat="server" MaxLength="50"></asp:TextBox>
    </div>
    <div class="form-row">
        <label for="<%= txtLuong.ClientID %>">Lương</label>
        <asp:TextBox ID="txtLuong" runat="server"></asp:TextBox>
    </div>
    <asp:Button ID="btnThem" runat="server" Text="Thêm" OnClick="btnThem_Click" />
</asp:Content>
