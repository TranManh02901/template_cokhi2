var lazyLoadInstance = new LazyLoad({
});

// title btn
$('.owl-carousel button').prop('title', 'nav button');

// set height
if (window.innerWidth > 767) {
    var step_item = $('.du_an_getheight').height();
    //  $('.step_item').each(function () {
    //   if (step_item < $(this).height()) {
    //    step_item = $(this).height();
    //   };
    //  });
    $('.du_an_height').height(step_item - 30);
}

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

$('.kh_page_slide').owlCarousel({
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
        767: {
            items: 3,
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

var page_left = `
<svg width="7" height="13" viewBox="0 0 7 13" fill="none" xmlns="http://www.w3.org/2000/svg">
<path d="M6 1L1 6.5L6 12" stroke="white" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
</svg>
`
var page_right = `
<svg width="7" height="13" viewBox="0 0 7 13" fill="none" xmlns="http://www.w3.org/2000/svg">
<path d="M1 12L6 6.5L1 1" stroke="white" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
</svg>
`

$(document).ready(function () {
    $(".pagination_build .first a").append(page_left);
    $(".pagination_build .last a").append(page_right);
});

////////////////////////////////////////////////////////////////////// form ///////////////////////////////////////////////////////////////////////////////////////////

// ------------validate phone
function validatePhone(phone) {
    var re = /((09|03|07|08|05)+([0-9]{8})\b)/g;
    if (phone == '') {
        Swal.fire({
            icon: 'warning',
            text: 'Vui lòng nhập số điện thoại!',
            confirmButtonColor: '#F2A71B',
        });

        return false;
    }

    if (re.test(phone) == false || phone.length != 10) {
        Swal.fire({
            icon: 'warning',
            text: 'Số điện thoại của bạn không đúng định dạng!',
            confirmButtonColor: '#F2A71B',
        });

        return false;
    }

    return true;
}

// ------------validate email
function validateEmail(email) {
    var re =
        /^(([^<>()[\]\.,;:\s@\"]+(\.[^<>()[\]\.,;:\s@\"]+)*)|(\".+\"))@(([^<>()[\]\.,;:\s@\"]+\.)+[^<>()[\]\.,;:\s@\"]{2,})$/i;

    if (email == "") {
        Swal.fire({
            icon: "warning",
            text: "Vui lòng nhập email!",
            confirmButtonColor: '#F2A71B',
        });
        return false;
    }

    if (re.test(email) == false) {
        Swal.fire({
            icon: "warning",
            text: "Email của bạn không đúng định dạng!",
            confirmButtonColor: '#F2A71B',
        });
        return false;
    }

    return true;
}

var is_sending = false;

// form dang ky 
$(".form_dk").submit(function (e) {
    e.preventDefault();
    var email = $('#email_user_id').val();
    if (validateEmail(email) == false) return false;

    $.ajax({
        headers: {
            'X-CSRF-Token': csrfToken
        },
        url: `${DOMAIN}contact/subcribe`,
        type: "post",
        data: { email: email },
        dataType: "json",
        success: function (res) {
            console.log(res);
            if (res.res == 'done') {
                Swal.fire(
                    {
                        title: res.data,
                        text: res.msg,
                        icon: 'success',
                        showCancelButton: false,
                        confirmButtonColor: '#F2A71B',
                        cancelButtonColor: "#F2A71B"
                    });
                $('.form_dk').trigger('reset');
            }
            else {
                Swal.fire(
                    {
                        title: res.data,
                        text: res.msg,
                        icon: 'error',
                        showCancelButton: false,
                        confirmButtonColor: '#F2A71B',
                        cancelButtonColor: "#F2A71B"
                    });
            }
        },
    });
    return false;
});

// Form liên hệ trang đặt câu hỏi
$('.form_faq .faq_submit').click(function () {
    if (is_sending == true) {
        return false;
    }
    var title = 'Form Đặt Câu Hỏi'
    var fullname = $('.form_faq input[name=fullname]').val();
    var email = $('.form_faq input[name=email]').val();
    var content = $('.form_faq textarea').val();

    if (fullname == '') {
        Swal.fire({
            icon: 'warning',
            text: 'Hãy nhập họ và tên!',
            confirmButtonColor: '#F2A71B',
        });
        return false;
    }
    if (validateEmail(email) == false) return false;

    var data = {
        title: title,
        fullname: fullname,
        email: email,
        content: content,
        is_ajax: 1,
    }

    is_sending = true;

    $.ajax({
        headers: {
            'X-CSRF-Token': csrfToken
        },
        url: `${DOMAIN}contact`,
        type: "post",
        data: data,
        dataType: "html",
        success: function (res) {
            Swal.fire({
                confirmButtonColor: "#F2A71B",
                icon: 'success',
                text: 'Cảm ơn bạn đã đặt câu hỏi!',
            });
            $('.form_faq').trigger('reset');
            is_sending = false;
        },
        error: function (err) {
            is_sending = false;
            console.log(err);
        }
    });
});

// Form liên hệ trang liên hệ
$('.form_contact .contact_submit').click(function () {
    if (is_sending == true) {
        return false;
    }
    var title = 'Form Liên hệ'
    var fullname = $('.form_contact input[name=fullname]').val();
    var email = $('.form_contact input[name=email]').val();
    var phone = $('.form_contact input[name=phone]').val();
    var content = $('.form_contact textarea').val();

    if (fullname == '') {
        Swal.fire({
            icon: 'warning',
            text: 'Hãy nhập họ và tên!',
            confirmButtonColor: '#F2A71B',
        });
        return false;
    }
    if (validateEmail(email) == false) return false;
    if (validatePhone(phone) == false) return false;

    var data = {
        title: title,
        fullname: fullname,
        email: email,
        phone: phone,
        content: content,
        is_ajax: 1,
    }

    is_sending = true;

    $.ajax({
        headers: {
            'X-CSRF-Token': csrfToken
        },
        url: `${DOMAIN}contact`,
        type: "post",
        data: data,
        dataType: "html",
        success: function (res) {
            Swal.fire({
                confirmButtonColor: "#F2A71B",
                icon: 'success',
                text: 'Cảm ơn bạn đã gửi liên hệ cho chúng tôi!',
            });
            $('.form_contact').trigger('reset');
            is_sending = false;
        },
        error: function (err) {
            is_sending = false;
            console.log(err);
        }
    });
});