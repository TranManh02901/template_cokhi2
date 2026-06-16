// var lazyLoadInstance = new LazyLoad({
// });

// title btn
$('.owl-carousel button').prop('title', 'nav button');

// set height
// if (window.innerWidth > 767) {
//  var step_item = 0;
//  $('.step_item').each(function () {
//   if (step_item < $(this).height()) {
//    step_item = $(this).height();
//   };
//  });
//  $('.step_item').height(step_item);
// }

// Fancybox.bind('[data-fancybox]', {
// });

// owlCarousel 
var nav_prev = `<svg width="16" height="34" viewBox="0 0 16 34" fill="none" xmlns="http://www.w3.org/2000/svg">
<path d="M14 2L2 17L14 32" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"/>
</svg>
`;
var nav_next = `<svg width="16" height="34" viewBox="0 0 16 34" fill="none" xmlns="http://www.w3.org/2000/svg">
<path d="M2 32L14 17L2 2" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"/>
</svg>
`;

$('.home_banner_slide').owlCarousel({
 loop: true,
 margin: 1,
 nav: false,
 dots: false,
 touchDrag: false,
 mouseDrag: false,
 autoplay: true,
 autoplayTimeout: 5000,
 animateOut: 'fadeOut',
 onTranslated: function (event) { $('.img_zoom').addClass('zoom'); },
 onTranslate: function (event) { $('.img_zoom').removeClass('zoom'); },
 // navText: [nav_prev, nav_next],
 responsive: {
  0: {
   items: 1,
  },
 }
})

$('.doitac_slide').owlCarousel({
 loop: true,
 margin: 50,
 nav: false,
 dots: false,
 autoplay: true,
 autoplayTimeout: 3000,
 // navText: [nav_prev, nav_next],
 responsive: {
  0: {
   items: 2,
  },
  767: {
   items: 4,
  },
  1200: {
   items: 6,
  },
 }
})

$('.khachhang_slide').owlCarousel({
 loop: true,
 margin: 50,
 nav: false,
 dots: false,
 autoplay: true,
 autoplayTimeout: 3000,
 // navText: [nav_prev, nav_next],
 responsive: {
  0: {
   items: 1,
  },
 }
})

// lazy 
document.addEventListener("touchstart", function () {
 $(".lazy_img").attr("src", function () {
  return $(this).attr("data-img");
 });
 $(".lazy_bg").attr("style", function () {
  return $(this).attr("data-bg");
 });
});
document.addEventListener("mouseover", function () {
 $(".lazy_bg").attr("style", function () {
  return $(this).attr("data-bg");
 });
 $(".lazy_img").attr("src", function () {
  return $(this).attr("data-img");
 });
});

$(document).ready(function () {
 $('.img_zoom').addClass('zoom');
});

// status 
function numberWithCommas(x) {
 return x.toString().replace(/\B(?=(\d{3})+(?!\d))/g, ".");
}
var a = 0;

var vb = $(".status");

$(document).ready(function () {
 $(window).scroll(function () {
  if (vb.length != 0) {
   var oTop = $(".status").offset().top - window.innerHeight;
  }
  if (a == 0 && $(window).scrollTop() > oTop) {
   $(".status-item").each(function () {
    var $this = $(this),
     countTo = $this.attr("data-count");
    $({
     countNum: $this.text(),
    }).animate(
     {
      countNum: countTo,
     },

     {
      duration: 3000,
      easing: "swing",
      step: function () {
       $this.text(numberWithCommas(Math.floor(this.countNum)));
      },
      complete: function () {
       $this.text(numberWithCommas(this.countNum));
       //alert('finished');
      },
     }
    );
   });
   a = 1;
  }
 });
});