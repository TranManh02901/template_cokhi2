<?php
//mã nhân viên
$ma_nhan_vien = 15;

//thông tin database demo
$callback_theme_database = array(
    "dbuser" => "webpx_cokhi4",
    "dbname" => "webpx_cokhi4",
    "dbpass" => "jA7clIEr4*",
    "theme_name" => "cokhi4",
);


$callback_debug = 1;

$callback_options = array(
    'default' => array(
        'pagination_product_limit' => 9,
        'pagination_news_limit' => 9,
    ),
    'search' => array(
        'search_product_pagination_limit' => 9,
        'search_news_pagination_limit' => 9,
    ),
);


$callback_search_type = 'product';


$callback_theme_modules = array(
    // 'color'             => true,
    // 'size'              => true,
    // 'material'          => true,
    'rate'             => true,
    // 'filter_status'     => false,
    // 'filter'            => true,
    'faq'               => true,
    // 'filter_price'         => true,
    'hang'              => true,
    'product'           => true,
    // 'comment'           => true,
    // 'collection'        => true,
    // 'user'             => true,
    'contact'           => true,
    'subcriber'         => true,
    'cart'              => true,
    'team'               => true,
    'video'             => false,
    'cache'             => false,
);


$callback_category_fields = array(
    'navbar'    => true,
    'sidebar'   => false,
    'dropdown'     => true,
    'footer_1'  => true,
    'footer_2'  => true,
    'footer_3'  => true,
    'footer_4'  => true,
    'home_menu' => true,
    'show_in_list' => array('footer_1', 'footer_2', 'footer_3', 'footer_4', 'navbar', 'home_menu')
);

$callback_product_fields = array(
    'newest'        => true,
    'featured'      => true,
    'status'    => false,
    'best_sales'    => false,
    'price_off'     => false,
    'sell_off'      => false,
    'buys'          => false,
    'purchases'     => false,
    'gender'          => false,
    'baohanh'          => false,
    'khuyenmai'     => false,
    'multi_fields'     => true,
    'multi_images'     => true,
    'show_in_list' => array('featured', 'newest', 'best_sales')
);

$callback_news_fields = array(
    'featured'      => true,
    'show_in_list' => array('featured'),
    'news_content' => true,

);

$callback_banner_fields = array(
    'slideshow'     => true,
    'sidebar'          => false,
    'banner_home' => false,
);

$callback_banner_types = array(
    'banner_our_range'    => 'Tầm nhìn trang chủ',
    'banner_qc'    => 'Quảng cáo trang chủ',
    // 'gallery'    => 'gallery',
);

$callback_page_templates = array(
    'vision' => 'Tầm nhìn',
    'teams' => 'Đội ngũ',
    'faqs' => 'Faqs',
    'khac_hang' => 'Khách hàng',
);

$callback_product_templates = array(
    'dich_vu' => 'Dịch vụ',
    'dich_vu_list' => 'Dịch vụ list',
);


$callback_comment_fields = array(
    'stars'      => true,
    'images'    => false,
);

$callback_faq_fields = array(
    'image' => false,
);

$callback_contact_fields = array(
    'address' => false,
    'email' => true,
);

$callback_lang = array(
    'modules' => array(
        'hang' => 'Đối tác',
        'hang-list' => 'Danh sách Đối tác',
        'hang-add' => 'Thêm mới Đối tác',
        'category-images-des' => 'Danh sách hình ảnh, kéo thả để sắp xếp vị trí hiển thị!',

        'team' => 'Đội ngũ',
        'team-list' => 'Danh sách đội ngũ',
        'team-add' => 'Thêm mới đội ngũ',

        'size' => 'Dịch vụ tư vấn',
        'size-list' => 'Danh sách dịch vụ tư vấn',
        'size-add' => 'Thêm mới dịch vụ tư vấn',
    ),
    'products' => array(
        'code' => 'Nội dung phụ',
    ),

    'categories' => array(
        'navbar' => 'Dịch vụ trang chủ',
        'home_menu' => 'Sản phẩm trang chủ',
    )
);

$callback_colors = array(
    'default' => [
        '--black' => array(
            'title' => 'Màu 1',
            'value' => '#000',
        ),
        '--white' => array(
            'title' => 'Màu 2',
            'value' => '#fff',
        ),
        '--theme' => array(
            'title' => 'Màu 3',
            'value' => '#ff8d52',
        ),

        '--border' => array(
            'title' => 'Màu viền 1',
            'value' => '#D9D9D9',
        ),

        '--text' => array(
            'title' => 'Màu chữ 1',
            'value' => '#787878',
        ),
        '--text2' => array(
            'title' => 'Màu chữ 2',
            'value' => '#3c4d56',
        ),
        '--text3' => array(
            'title' => 'Màu chữ 3',
            'value' => '#b3b8ba',
        ),
        '--text4' => array(
            'title' => 'Màu chữ 4',
            'value' => '#dadddf',
        ),

        '--bg1' => array(
            'title' => 'Màu nền 1',
            'value' => '#29363c',
        ),
        '--bg2' => array(
            'title' => 'Màu nền 2',
            'value' => '#545e63',
        ),
        '--bg3' => array(
            'title' => 'Màu nền 3',
            'value' => '#CA7047',
        ),
        '--bg4' => array(
            'title' => 'Màu nền 4',
            'value' => '#313e44',
        ),
        '--bg5' => array(
            'title' => 'Màu nền 5',
            'value' => '#f0f0f0',
        ),
        '--bg6' => array(
            'title' => 'Màu nền 6',
            'value' => '#e8e6e6',
        ),
        '--bg7' => array(
            'title' => 'Màu nền 7',
            'value' => '#FCFCFC',
        ),
        '--bg8' => array(
            'title' => 'Màu nền 8',
            'value' => '#f2f3f2',
        ),

    ]
);
