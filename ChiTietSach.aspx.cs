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
    public partial class ChiTietSach : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void fvSach_DataBound(object sender, EventArgs e)
        {
            var maSachParam = Request.QueryString["MaSach"];
            var hidMaSach = FindControl("hidMaSach") as HiddenField;
            if (hidMaSach != null && !string.IsNullOrEmpty(maSachParam))
            {
                hidMaSach.Value = maSachParam;
            }
        }

        protected void btnThemVaoGio_Click(object sender, EventArgs e)
        {
            int maSach;
            if (!int.TryParse(Request.QueryString["MaSach"], out maSach))
                return;

            var sanPham = LayThongTinSanPham(maSach);
            if (sanPham == null)
                return;

            var gioHang = GioHangHelper.LayGioHang(Session);
            
            if (gioHang.ContainsKey(maSach))
            {
                gioHang[maSach].SoLuong++;
            }
            else
            {
                sanPham.SoLuong = 1;
                gioHang[maSach] = sanPham;
            }

            var btn = sender as Control;
            if (btn != null && btn.NamingContainer != null)
            {
                var lblThongBao = btn.NamingContainer.FindControl("lblThongBao") as Label;
                if (lblThongBao != null)
                {
                    lblThongBao.Text = "Đã thêm vào giỏ hàng";
                }
            }
        }

        private GioHangItem LayThongTinSanPham(int maSach)
        {
            var connectionString = ConfigurationManager.ConnectionStrings["BookStoreDBConnectionString"].ConnectionString;
            var query = "SELECT MaSach, TenSach, Dongia, AnhBia FROM Sach WHERE MaSach = @MaSach";

            using (var conn = new SqlConnection(connectionString))
            using (var cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.Add("@MaSach", SqlDbType.Int).Value = maSach;
                conn.Open();

                using (var reader = cmd.ExecuteReader())
                {
                    if (!reader.Read())
                        return null;

                    return new GioHangItem
                    {
                        MaSach = (int)reader["MaSach"],
                        TenSach = Convert.ToString(reader["TenSach"]),
                        DonGia = Convert.ToDecimal(reader["Dongia"]),
                        AnhBia = Convert.ToString(reader["AnhBia"]),
                        SoLuong = 0
                    };
                }
            }
        }
    }
}