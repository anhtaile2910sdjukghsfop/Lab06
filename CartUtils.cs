using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.SessionState;

namespace Lab06
{
    [Serializable]
    public class GioHangItem
    {
        public int MaSach { get; set; }
        public string TenSach { get; set; }
        public decimal DonGia { get; set; }
        public string AnhBia { get; set; }
        public int SoLuong { get; set; }

        public decimal ThanhTien
        {
            get { return DonGia * SoLuong; }
        }
    }

    public static class GioHangHelper
    {
        private const string SESSION_CART_KEY = "GIO_HANG";

        public static Dictionary<int, GioHangItem> LayGioHang(HttpSessionState session)
        {
            if (session == null)
                return new Dictionary<int, GioHangItem>();

            var gioHang = session[SESSION_CART_KEY] as Dictionary<int, GioHangItem>;
            
            if (gioHang == null)
            {
                gioHang = new Dictionary<int, GioHangItem>();
                session[SESSION_CART_KEY] = gioHang;
            }

            return gioHang;
        }

        public static int DemSoLuongSanPham(HttpSessionState session)
        {
            var gioHang = LayGioHang(session);
            return gioHang.Values.Sum(item => item.SoLuong);
        }

        public static void XoaToanBo(HttpSessionState session)
        {
            if (session != null)
            {
                session.Remove(SESSION_CART_KEY);
            }
        }
    }
}
