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
    public partial class GioHang : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindCart();
                InitOrderForm();
            }
        }

        private void InitOrderForm()
        {
            lblNgayDat.Text = DateTime.Now.ToString("dd/MM/yyyy");
            if (string.IsNullOrWhiteSpace(txtNgayGiao.Text))
            {
                txtNgayGiao.Text = DateTime.Now.AddDays(1).ToString("yyyy-MM-dd");
            }

            var maKhachHangObj = Session["MaKH"];
            int maKhachHang;
            if (maKhachHangObj != null && int.TryParse(maKhachHangObj.ToString(), out maKhachHang))
            {
                TaiThongTinKhachHang(maKhachHang);
            }
        }

        private void TaiThongTinKhachHang(int maKhachHang)
        {
            var connectionString = ConfigurationManager.ConnectionStrings["BookStoreDBConnectionString"].ConnectionString;
            var query = "SELECT HoTenKH, Diachi, Dienthoai FROM KhachHang WHERE MaKH=@MaKH";

            using (var conn = new SqlConnection(connectionString))
            using (var cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.Add("@MaKH", SqlDbType.Int).Value = maKhachHang;
                conn.Open();

                using (var reader = cmd.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        txtHoTen.Text = Convert.ToString(reader["HoTenKH"]);
                        txtDiaChi.Text = Convert.ToString(reader["Diachi"]);
                        txtDienThoai.Text = Convert.ToString(reader["Dienthoai"]);
                    }
                }
            }
        }

        private void BindCart()
        {
            var gioHang = GioHangHelper.LayGioHang(Session);
            var danhSachSanPham = gioHang.Values.ToList();

            gvCart.DataSource = danhSachSanPham;
            gvCart.DataBind();

            bool coSanPham = danhSachSanPham.Count > 0;
            pnlEmpty.Visible = !coSanPham;
            gvCart.Visible = coSanPham;

            var tongTien = danhSachSanPham.Sum(sp => sp.ThanhTien);
            lblTongTien.Text = string.Format("{0:N0}", tongTien);
        }

        protected void btnCapNhat_Click(object sender, EventArgs e)
        {
            var gioHang = GioHangHelper.LayGioHang(Session);

            for (int i = 0; i < gvCart.Rows.Count; i++)
            {
                var dong = gvCart.Rows[i];
                var maSach = (int)gvCart.DataKeys[i].Value;

                var txtSoLuong = dong.FindControl("txtSoLuong") as TextBox;
                int soLuongMoi;
                
                if (txtSoLuong == null || !int.TryParse(txtSoLuong.Text, out soLuongMoi))
                    continue;

                if (!gioHang.ContainsKey(maSach))
                    continue;

                if (soLuongMoi <= 0)
                {
                    gioHang.Remove(maSach);
                }
                else
                {
                    gioHang[maSach].SoLuong = soLuongMoi;
                }
            }

            BindCart();
        }

        protected void btnTraToanBo_Click(object sender, EventArgs e)
        {
            GioHangHelper.XoaToanBo(Session);
            BindCart();
        }

        protected void gvCart_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteItem")
            {
                int maSach;
                if (int.TryParse(Convert.ToString(e.CommandArgument), out maSach))
                {
                    var gioHang = GioHangHelper.LayGioHang(Session);
                    if (gioHang.ContainsKey(maSach))
                    {
                        gioHang.Remove(maSach);
                    }
                    BindCart();
                }
            }
        }

        protected void btnDongYDatHang_Click(object sender, EventArgs e)
        {
            lblOrderMessage.Text = string.Empty;

            var gioHang = GioHangHelper.LayGioHang(Session);
            var danhSachSanPham = gioHang.Values.ToList();
            
            if (danhSachSanPham.Count == 0)
            {
                HienThiThongBao("Giỏ hàng trống. Vui lòng chọn sách trước khi đặt hàng.", "warning");
                return;
            }

            DateTime ngayGiaoHang;
            if (!DateTime.TryParse(txtNgayGiao.Text, out ngayGiaoHang))
            {
                HienThiThongBao("Ngày giao hàng không hợp lệ.", "warning");
                return;
            }

            var ngayDatHang = DateTime.Now.Date;
            if (ngayGiaoHang.Date < ngayDatHang)
            {
                HienThiThongBao("Ngày giao hàng phải lớn hơn hoặc bằng ngày đặt hàng.", "warning");
                return;
            }

            var tongTienDonHang = danhSachSanPham.Sum(sp => sp.ThanhTien);
            var connectionString = ConfigurationManager.ConnectionStrings["BookStoreDBConnectionString"].ConnectionString;

            using (var conn = new SqlConnection(connectionString))
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    try
                    {
                        var maKhachHang = XacNhanKhachHang(conn, transaction);
                        var soDonHang = TaoDonDatHang(conn, transaction, maKhachHang, tongTienDonHang, ngayGiaoHang);

                        foreach (var sanPham in danhSachSanPham)
                        {
                            ThemChiTietDonHang(conn, transaction, soDonHang, sanPham);
                        }

                        transaction.Commit();

                        GioHangHelper.XoaToanBo(Session);
                        BindCart();
                        InitOrderForm();

                        HienThiThongBao("Đặt hàng thành công. Số đơn hàng: " + soDonHang, "success");
                    }
                    catch (Exception ex)
                    {
                        transaction.Rollback();
                        HienThiThongBao("Đặt hàng thất bại: " + ex.Message, "danger");
                    }
                }
            }
        }

        private void HienThiThongBao(string noiDung, string loai)
        {
            lblOrderMessage.CssClass = string.Format("alert alert-{0} d-block", loai);
            lblOrderMessage.Text = noiDung;
        }

        private int XacNhanKhachHang(SqlConnection conn, SqlTransaction transaction)
        {
            var maKhachHangObj = Session["MaKH"];
            int maKhachHang;
            
            if (maKhachHangObj != null && int.TryParse(maKhachHangObj.ToString(), out maKhachHang))
            {
                var updateQuery = "UPDATE KhachHang SET HoTenKH=@HoTen, Diachi=@DiaChi, Dienthoai=@DienThoai WHERE MaKH=@MaKH";
                using (var cmd = new SqlCommand(updateQuery, conn, transaction))
                {
                    cmd.Parameters.Add("@HoTen", SqlDbType.NVarChar, 50).Value = txtHoTen.Text.Trim();
                    cmd.Parameters.Add("@DiaChi", SqlDbType.NVarChar, 150).Value = txtDiaChi.Text.Trim();
                    cmd.Parameters.Add("@DienThoai", SqlDbType.NVarChar, 15).Value = txtDienThoai.Text.Trim();
                    cmd.Parameters.Add("@MaKH", SqlDbType.Int).Value = maKhachHang;
                    cmd.ExecuteNonQuery();
                }
                return maKhachHang;
            }

            var insertQuery = "INSERT INTO KhachHang(HoTenKH, Diachi, Dienthoai, TenDN, Matkhau, Ngaysinh, Email) VALUES(@HoTen, @DiaChi, @DienThoai, NULL, NULL, NULL, NULL); SELECT CAST(SCOPE_IDENTITY() AS int);";
            using (var cmd = new SqlCommand(insertQuery, conn, transaction))
            {
                cmd.Parameters.Add("@HoTen", SqlDbType.NVarChar, 50).Value = txtHoTen.Text.Trim();
                cmd.Parameters.Add("@DiaChi", SqlDbType.NVarChar, 150).Value = txtDiaChi.Text.Trim();
                cmd.Parameters.Add("@DienThoai", SqlDbType.NVarChar, 15).Value = txtDienThoai.Text.Trim();
                var maKhachHangMoi = Convert.ToInt32(cmd.ExecuteScalar());
                Session["MaKH"] = maKhachHangMoi;
                return maKhachHangMoi;
            }
        }

        private int TaoDonDatHang(SqlConnection conn, SqlTransaction transaction, int maKhachHang, decimal tongTien, DateTime ngayGiaoHang)
        {
            var insertQuery = "INSERT INTO DonDatHang(MaKH, NgayDH, Trigia, Dagiao, Ngaygiao) VALUES(@MaKH, @NgayDH, @TriGia, @DaGiao, @NgayGiao); SELECT CAST(SCOPE_IDENTITY() AS int);";
            using (var cmd = new SqlCommand(insertQuery, conn, transaction))
            {
                cmd.Parameters.Add("@MaKH", SqlDbType.Int).Value = maKhachHang;
                cmd.Parameters.Add("@NgayDH", SqlDbType.DateTime).Value = DateTime.Now;
                cmd.Parameters.Add("@TriGia", SqlDbType.Decimal).Value = tongTien;
                cmd.Parameters.Add("@DaGiao", SqlDbType.Bit).Value = false;
                cmd.Parameters.Add("@NgayGiao", SqlDbType.DateTime).Value = ngayGiaoHang;

                return Convert.ToInt32(cmd.ExecuteScalar());
            }
        }

        private void ThemChiTietDonHang(SqlConnection conn, SqlTransaction transaction, int soDonHang, GioHangItem sanPham)
        {
            var insertQuery = "INSERT INTO CTDatHang(MaSach, SoDH, Soluong, Dongia, Thanhtien) VALUES(@MaSach, @SoDH, @SoLuong, @DonGia, @ThanhTien)";
            using (var cmd = new SqlCommand(insertQuery, conn, transaction))
            {
                cmd.Parameters.Add("@MaSach", SqlDbType.Int).Value = sanPham.MaSach;
                cmd.Parameters.Add("@SoDH", SqlDbType.Int).Value = soDonHang;
                cmd.Parameters.Add("@SoLuong", SqlDbType.Int).Value = sanPham.SoLuong;
                cmd.Parameters.Add("@DonGia", SqlDbType.Decimal).Value = sanPham.DonGia;
                cmd.Parameters.Add("@ThanhTien", SqlDbType.Decimal).Value = sanPham.ThanhTien;
                cmd.ExecuteNonQuery();
            }
        }
    }
}