using System;

namespace QLNVWeb
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnDangNhap_Click(object sender, EventArgs e)
        {
            // Trang demo cho bài thực hành Git: chưa kiểm tra tài khoản thật.
            lblThongBao.CssClass = "ok";
            lblThongBao.Text = Server.HtmlEncode("Xin chào " + txtTenDangNhap.Text.Trim() + " (demo, chưa kiểm tra mật khẩu).");
        }
    }
}
