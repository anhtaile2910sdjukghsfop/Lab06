using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace Lab06
{
    public partial class DangKy : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["MaKH"] != null)
                {
                    Response.Redirect("Default.aspx");
                }
            }
        }

        protected void btnDangKy_Click(object sender, EventArgs e)
        {
            lblMessage.Text = string.Empty;

            var tenDangNhap = txtTenDN.Text.Trim();
            var matKhau = txtMatKhau.Text;
            var hoTen = txtHoTen.Text.Trim();
            var diaChi = txtDiaChi.Text.Trim();
            var dienThoai = txtDienThoai.Text.Trim();
            var email = txtEmail.Text.Trim();

            DateTime ngaySinh;
            object giaTriNgaySinh = DBNull.Value;
            if (!string.IsNullOrWhiteSpace(txtNgaySinh.Text) && DateTime.TryParse(txtNgaySinh.Text, out ngaySinh))
            {
                giaTriNgaySinh = ngaySinh;
            }

            var connectionString = ConfigurationManager.ConnectionStrings["BookStoreDBConnectionString"].ConnectionString;
            using (var conn = new SqlConnection(connectionString))
            {
                conn.Open();

                var checkQuery = "SELECT COUNT(*) FROM KhachHang WHERE TenDN=@TenDN";
                using (var cmdCheck = new SqlCommand(checkQuery, conn))
                {
                    cmdCheck.Parameters.Add("@TenDN", SqlDbType.NVarChar, 15).Value = tenDangNhap;
                    var tonTai = Convert.ToInt32(cmdCheck.ExecuteScalar());
                    
                    if (tonTai > 0)
                    {
                        lblMessage.CssClass = "alert alert-warning d-block";
                        lblMessage.Text = "Tên đăng nhập đã tồn tại. Vui lòng chọn tên khác.";
                        return;
                    }
                }

                var insertQuery = "INSERT INTO KhachHang(HoTenKH, Diachi, Dienthoai, TenDN, Matkhau, Ngaysinh, Email) VALUES(@HoTen, @DiaChi, @DienThoai, @TenDN, @MatKhau, @NgaySinh, @Email); SELECT CAST(SCOPE_IDENTITY() AS int);";
                using (var cmd = new SqlCommand(insertQuery, conn))
                {
                    cmd.Parameters.Add("@HoTen", SqlDbType.NVarChar, 50).Value = hoTen;
                    cmd.Parameters.Add("@DiaChi", SqlDbType.NVarChar, 150).Value = string.IsNullOrWhiteSpace(diaChi) ? (object)DBNull.Value : diaChi;
                    cmd.Parameters.Add("@DienThoai", SqlDbType.NVarChar, 15).Value = string.IsNullOrWhiteSpace(dienThoai) ? (object)DBNull.Value : dienThoai;
                    cmd.Parameters.Add("@TenDN", SqlDbType.NVarChar, 15).Value = tenDangNhap;
                    cmd.Parameters.Add("@MatKhau", SqlDbType.NVarChar, 15).Value = matKhau;
                    cmd.Parameters.Add("@NgaySinh", SqlDbType.DateTime).Value = giaTriNgaySinh;
                    cmd.Parameters.Add("@Email", SqlDbType.NVarChar, 50).Value = string.IsNullOrWhiteSpace(email) ? (object)DBNull.Value : email;

                    var maKhachHang = Convert.ToInt32(cmd.ExecuteScalar());
                    Session["MaKH"] = maKhachHang;
                    Session["HoTenKH"] = hoTen;
                }
            }

            Response.Redirect("Default.aspx");
        }
    }
}