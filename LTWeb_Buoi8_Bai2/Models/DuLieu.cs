using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace LTWeb_Buoi7.Models
{
    public class DuLieu
    {
        static string strcon = "Data Source=DESKTOP-M7BIA59\\MAY1; Database=QL_TOUR; User ID=sa; Password=123";
        SqlConnection con = new SqlConnection(strcon);

        public List<DanhMuc> LayDanhMuc()
        {
            List<DanhMuc> ds = new List<DanhMuc>();
            SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM DanhMuc", con);
            DataTable dt = new DataTable();
            da.Fill(dt);

            foreach (DataRow dr in dt.Rows)
            {
                ds.Add(new DanhMuc
                {
                    MaDM = dr["MaDM"].ToString(),
                    TenDM = dr["TenDM"].ToString()
                });
            }
            return ds;
        }

 
        public List<Tour> LayTourTheoDanhMuc(string maDM)
        {
            List<Tour> ds = new List<Tour>();
            string sql = "SELECT * FROM Tour WHERE MaDM = @MaDM";
            SqlCommand cmd = new SqlCommand(sql, con);
            cmd.Parameters.AddWithValue("@MaDM", maDM);

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            foreach (DataRow dr in dt.Rows)
            {
                ds.Add(new Tour
                {
                    MaTour = dr["MaTour"].ToString(),
                    TenTour = dr["TenTour"].ToString(),
                    NgayDi = Convert.ToDateTime(dr["NgayDi"]),
                    GiaVe = Convert.ToDecimal(dr["GiaVe"]),
                    NoiKhoiHanh = dr["NoiKhoiHanh"].ToString(),
                    ChuongTrinhTour = dr["ChuongTrinhTour"].ToString(),
                    NoiThamQuan = dr["NoiThamQuan"].ToString(),
                    MaDM = dr["MaDM"].ToString(),
                    Hinh = dr["Hinh"].ToString(),
                    DsHinh = dr["DsHinh"].ToString()
                });
            }
            return ds;
        }

  
        public List<Tour> LayTatCaTour()
        {
            List<Tour> ds = new List<Tour>();
            SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Tour", con);
            DataTable dt = new DataTable();
            da.Fill(dt);

            foreach (DataRow dr in dt.Rows)
            {
                ds.Add(new Tour
                {
                    MaTour = dr["MaTour"].ToString(),
                    TenTour = dr["TenTour"].ToString(),
                    NgayDi = Convert.ToDateTime(dr["NgayDi"]),
                    GiaVe = Convert.ToDecimal(dr["GiaVe"]),
                    NoiKhoiHanh = dr["NoiKhoiHanh"].ToString(),
                    ChuongTrinhTour = dr["ChuongTrinhTour"].ToString(),
                    NoiThamQuan = dr["NoiThamQuan"].ToString(),
                    MaDM = dr["MaDM"].ToString(),
                    Hinh = dr["Hinh"].ToString(),
                    DsHinh = dr["DsHinh"].ToString()
                });
            }
            return ds;
        }

        public List<DichVu> LayDichVuTheoTour(string maTour)
        {
            List<DichVu> ds = new List<DichVu>();
            string sql = @"SELECT dv.MaDV, dv.TenDichVu
                           FROM DichVu dv
                           JOIN ChiTietTour ct ON dv.MaDV = ct.MaDV
                           WHERE ct.MaTour = @MaTour";
            SqlCommand cmd = new SqlCommand(sql, con);
            cmd.Parameters.AddWithValue("@MaTour", maTour);

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            foreach (DataRow dr in dt.Rows)
            {
                ds.Add(new DichVu
                {
                    MaDV = dr["MaDV"].ToString(),
                    TenDichVu = dr["TenDichVu"].ToString()
                });
            }
            return ds;
        }
    }
}