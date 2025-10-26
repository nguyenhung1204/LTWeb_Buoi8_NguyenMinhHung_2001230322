using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace LTWeb_Buoi7.Models
{
    public class Tour
    {
        public string MaTour { get; set; }
        public string TenTour { get; set; }
        public DateTime NgayDi { get; set; }
        public decimal GiaVe { get; set; }
        public string NoiKhoiHanh { get; set; }
        public string ChuongTrinhTour { get; set; }
        public string NoiThamQuan { get; set; }
        public string MaDM { get; set; }
        public string Hinh { get; set; }
        public string DsHinh { get; set; }
    }
}