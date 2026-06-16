<!DOCTYPE html>
<html lang="vi">

<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes" />
    <title>
        <?php echo $title_for_layout; ?>
    </title>
    <?php
    $css = array(
        'css/bootstrap.min.css',
        'css/owl.carousel.min.css',
        'css/sweetalert2.css',
        'css/fancybox.css',
        'css/animate.min.css',
        'css/swiper-bundle.min.css',
        'style.css?v=' . time(),
    );
    $theme_directory = isset($theme_name) ? strtolower($theme_name) : 'default';
    $ver = STYLE_VERSION;
    ?>

    <?php foreach ($css as $v) : ?>
        <link rel="stylesheet" href="<?php echo DOMAIN; ?>theme/<?php echo $theme_directory; ?>/<?php echo $v; ?>?v=<?php echo STYLE_VERSION; ?>">
    <?php endforeach; ?>
    <link rel="icon" type="image/png" href="<?php echo DOMAIN . $this->App->t('logo'); ?>" />
    <?php
    $webi = $this->App->webi_head();
    ?>
</head>

<body class="<?php echo $webi['body']; ?>">
    <?php
    $session = $this->request->getSession();
    $user = $session->read('user');
    $hotline = $this->App->t_a('hotline');
    $hotline_number = preg_replace('/[^0-9]/', '', $hotline);
    $c_hotline = $this->App->t_a('company_hotline');
    $c_hotline_number = preg_replace('/[^0-9]/', '', $c_hotline);
    ?>

    <!-- header  -->
    <div class="header">
        <div class="wrap">
            <div class="container-fluid">
                <div class="row">
                    <div class="col-sm-3">
                        <a href="<?php echo DOMAIN; ?>">
                            <div class="header-logo">
                                <?php echo $this->App->img($this->App->t('logo_header'), array('alt' => 'header logo')) ?>
                            </div>
                        </a>
                        <?php echo $this->App->adm_link('lang', 'logo_header', 'image'); ?>
                    </div>
                    <div class="col-sm-9">
                        <div class="header-if">
                            <a class="hi-phone fz-14 fw-500" href="tel:<?php echo $hotline_number ?>">
                                <svg width='15' height='15'>
                                    <use href='#header-phone'></use>
                                </svg>
                                <?php echo $this->App->t_a('hotline') ?>
                            </a>
                            <a class="hi-address fz-14 fw-500" href="<?php echo $this->App->t('header_text_2_link') ?>">
                                <svg width='15' height='15'>
                                    <use href='#header-time'></use>
                                </svg>
                                <?php echo $this->App->t_a('header_text_2', 'text_link'); ?>
                            </a>
                            <a class="hi-btn btn-chung mb-off7" href="<?php echo $this->App->t('header_text_3_link') ?>">
                                <?php echo $this->App->t_a('header_text_3', 'text_link'); ?>
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- header end -->

    <!-- header menu  -->
    <div class="header-menu header_menu">
        <div class="wrap">
            <div class="container-fluid">
                <?php echo $this->element('menu'); ?>
                <button class="btn-mbmenu mb_menu_btn mb-on7" type="button">
                    <svg width="21" height="18">
                        <use href='#menu-mb'></use>
                    </svg>
                </button>
            </div>
        </div>
    </div>

    <?php echo $this->element('menu_mobile') ?>
    <!-- header menu end -->