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
                    <div class="col-md-2 col-xs-6">
                        <div class="logo-box">
                            <a href="<?php echo DOMAIN; ?>">
                                <?php echo $this->App->img($this->App->t('logo_header'), ['class'  => 'logo-img', 'alt' => 'logo']); ?>
                            </a>
                            <?php echo $this->App->adm_link('lang', 'logo_header', 'image'); ?>
                        </div>
                    </div>
                    <div class="col-md-8 mb-off9">
                        <?php echo $this->element('menu'); ?>
                    </div>
                    <div class="col-md-2">
                        <div class="link-box mb-off9">
                            <a class="link btn-chung" href="<?php echo $this->App->t('header_text_2_link') ?>"><?php echo $this->App->t_a('header_text_2', 'text_link') ?></a>
                        </div>
                        <div class="mb-menu-btn mb-on9">
                            <a class="link" href="javascript:;" data-toggle="collapse" data-target="#menu-mb-drop">
                                <svg width="17" height="15">
                                    <use href='#menu-btn'></use>
                                </svg>
                            </a>
                        </div>
                    </div>
                    <?php echo $this->element('menu_mobile'); ?>
                </div>
            </div>
        </div>
    </div>
    <!-- header end -->