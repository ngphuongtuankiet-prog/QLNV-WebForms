using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace QLNVWeb
{
    public partial class NhanVien : System.Web.UI.Page
    {
        private static string ConnStr
        {
            get { return ConfigurationManager.ConnectionStrings["QLNVConnection"].ConnectionString; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadData();
            }
        }

        private void LoadData()
        {
            try
            {
                using (var conn = new SqlConnection(ConnStr))
                using (var da = new SqlDataAdapter("SELECT MaNV, HoTen, PhongBan, Luong FROM NhanVien ORDER BY MaNV", conn))
                {
                    var dt = new DataTable();
                    da.Fill(dt);
                    gvNhanVien.DataSource = dt;
                    gvNhanVien.DataBind();
                }
            }
            catch (Exception ex)
            {
                ShowError("Không kết nối được CSDL QLNV_GitDemo. Hãy chạy file Database/QLNV.sql và kiểm tra ConnectionStrings.config. Chi tiết: " + ex.Message);
            }
        }

        protected void btnThem_Click(object sender, EventArgs e)
        {
            string hoTen = txtHoTen.Text.Trim();
            string phongBan = txtPhongBan.Text.Trim();
            decimal luong;

            if (hoTen.Length == 0 || hoTen.Length > 100 || phongBan.Length == 0 || phongBan.Length > 50 ||
                !decimal.TryParse(txtLuong.Text.Trim(), out luong) || luong < 0 ||
                luong > 999999999999999999m || decimal.Truncate(luong) != luong)
            {
                ShowError("Vui lòng nhập họ tên (tối đa 100 ký tự), phòng ban (tối đa 50 ký tự) và lương là số nguyên không âm (tối đa 18 chữ số).");
                LoadData();
                return;
            }

            try
            {
                using (var conn = new SqlConnection(ConnStr))
                using (var cmd = new SqlCommand("INSERT INTO NhanVien (HoTen, PhongBan, Luong) VALUES (@HoTen, @PhongBan, @Luong)", conn))
                {
                    cmd.Parameters.Add("@HoTen", SqlDbType.NVarChar, 100).Value = hoTen;
                    cmd.Parameters.Add("@PhongBan", SqlDbType.NVarChar, 50).Value = phongBan;
                    var pLuong = cmd.Parameters.Add("@Luong", SqlDbType.Decimal);
                    pLuong.Precision = 18;
                    pLuong.Scale = 0;
                    pLuong.Value = luong;
                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
                txtHoTen.Text = txtPhongBan.Text = txtLuong.Text = string.Empty;
                lblThongBao.CssClass = "ok";
                lblThongBao.Text = "Đã thêm nhân viên.";
            }
            catch (Exception ex)
            {
                ShowError("Không thêm được nhân viên: " + ex.Message);
            }
            LoadData();
        }

        private void ShowError(string message)
        {
            lblThongBao.CssClass = "error";
            lblThongBao.Text = Server.HtmlEncode(message);
        }
    }
}
