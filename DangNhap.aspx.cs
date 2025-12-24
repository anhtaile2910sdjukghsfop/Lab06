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
    public partial class DangNhap : System.Web.UI.Page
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

        protected void btnDangNhap_Click(object sender, EventArgs e)
        {
            lblMessage.Text = string.Empty;

            var tenDangNhap = txtTenDN.Text.Trim();
            var matKhau = txtMatKhau.Text;

            var connectionString = ConfigurationManager.ConnectionStrings["BookStoreDBConnectionString"].ConnectionString;
            var query = "SELECT MaKH, HoTenKH FROM KhachHang WHERE TenDN=@TenDN AND Matkhau=@Matkhau";
            
            using (var conn = new SqlConnection(connectionString))
            using (var cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.Add("@TenDN", SqlDbType.NVarChar, 15).Value = tenDangNhap;
                cmd.Parameters.Add("@Matkhau", SqlDbType.NVarChar, 15).Value = matKhau;

                conn.Open();
                using (var reader = cmd.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        Session["MaKH"] = Convert.ToInt32(reader["MaKH"]);
                        Session["HoTenKH"] = Convert.ToString(reader["HoTenKH"]);

                        var returnUrl = Request.QueryString["ReturnUrl"];
                        if (!string.IsNullOrWhiteSpace(returnUrl))
                        {
                            Response.Redirect(returnUrl);
                            return;
                        }

                        Response.Redirect("Default.aspx");
                        return;
                    }
                }
            }

            lblMessage.CssClass = "alert alert-danger d-block";
            lblMessage.Text = "Tên đăng nhập hoặc mật khẩu không đúng.";
        }
    }
}