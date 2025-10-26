using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using LTWeb_Buoi7.Models;
namespace LTWeb_Buoi7.Controllers
{
    public class HomeController : Controller
    {
        DuLieu db = new DuLieu();

        public ActionResult Index()
        {
            ViewBag.DanhMuc = db.LayDanhMuc();
            var dsTour = db.LayTatCaTour();
            return View(dsTour);
        }

        public ActionResult TourTheoDanhMuc(string maDM)
        {
            ViewBag.DanhMuc = db.LayDanhMuc();

       
            var dsTour = db.LayTourTheoDanhMuc(maDM);

            
            return View("Index", dsTour);
        }

        
        public ActionResult ChiTietTour(string maTour)
        {
            ViewBag.DanhMuc = db.LayDanhMuc();

            var tour = db.LayTatCaTour().FirstOrDefault(t => t.MaTour == maTour);
            if (tour == null)
                return HttpNotFound();

            ViewBag.DichVu = db.LayDichVuTheoTour(maTour);
            return View(tour);
        }
    }
}