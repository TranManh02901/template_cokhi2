<?php
$hotline = $this->App->t_a('hotline');
$hotline_number = preg_replace('/[^0-9]/', '', $hotline);
?>


<!-- home banner  -->
<div class="home-banner">
  <div class="col-md-5 custom-col1">
    <div class="left">
      <div class="box-pos">
        <h1 class="sub-title"><?php echo $this->App->t_a('home_tab_1') ?></h1>
        <h2 class="title"><?php echo $this->App->t_a('home_tab_2') ?></h2>
        <p class="des"><?php echo $this->App->t_a('home_tab_3') ?></p>
        <a class="link btn-chung" href="<?php echo $this->App->t('home_text_1_link') ?>"><?php echo $this->App->t_a('home_text_1', 'text_link') ?></a>
      </div>
    </div>
  </div>
  <div class="col-md-7 custom-col2">
    <div class="right">
      <?php if (isset($banners['slideshow']) && is_array($banners['slideshow']) && count($banners['slideshow']) > 0) {
        $i = 0; ?>
        <div class="owl-carousel owl-theme home_banner_slide">
          <?php foreach ($banners['slideshow'] as $v) {
            $i++; ?>
            <?php if ($i == 1) {    ?>
              <div class="item">
                <?php echo $this->App->img($v['Banner']['image'], ['class'  => 'img_zoom', 'alt' => 'home banner']); ?>
              </div>
            <?php   } else {  ?>
              <div class="item">
                <?php echo $this->App->img(BLANK_IMAGE, ['class'  => 'lazy_img img_zoom', 'data-src' => $v['Banner']['image'], 'alt' => 'home banner']); ?>
              </div>
            <?php   }    ?>
          <?php   }    ?>
        </div>
      <?php   }    ?>
      <div class="h-banner-info">
        <div class="col-sm-4">
          <div class="h-banner-box">
            <?php echo $this->App->adm_link('lang', 'home_tab_4', 'image'); ?>
            <?php echo $this->App->img($this->App->t('home_tab_4'), ['alt' => 'banner icon']); ?>
            <h2 class="title"><?php echo $this->App->t_a('home_tab_5') ?></h2>
            <!-- Sức mạnh và độ bền -->
            <p class="des"><?php echo $this->App->t_a('home_tab_6') ?></p>
          </div>
        </div>
        <div class="col-sm-4">
          <div class="h-banner-box">
            <?php echo $this->App->adm_link('lang', 'home_tab_7', 'image'); ?>
            <?php echo $this->App->img($this->App->t('home_tab_7'), ['alt' => 'banner icon']); ?>
            <h2 class="title"><?php echo $this->App->t_a('home_tab_8') ?></h2>
            <p class="des"><?php echo $this->App->t_a('home_tab_9') ?></p>
          </div>
        </div>
        <div class="col-sm-4">
          <div class="h-banner-box">
            <?php echo $this->App->adm_link('lang', 'home_tab_10', 'image'); ?>
            <?php echo $this->App->img($this->App->t('home_tab_10'), ['alt' => 'banner icon']); ?>
            <h2 class="title"><?php echo $this->App->t_a('home_des_1') ?></h2>
            <p class="des"><?php echo $this->App->t_a('home_des_2') ?></p>
          </div>
        </div>
      </div>
    </div>
  </div>
  <div class="clearfix"></div>
</div>
<!-- home banner end -->

<!-- gioi thieu  -->
<div class="gioi-thieu">
  <div class="wrap">
    <div class="container-fluid">
      <div class="row">
        <div class="col-sm-5">
          <div class="left">
            <?php echo $this->App->adm_link('lang', 'home_des_3', 'image'); ?>
            <?php echo $this->App->img(BLANK_IMAGE, ['class'  => 'lazy top', 'data-src' => $this->App->t('home_des_3'), 'alt' => 'gt left']); ?>
            <div class="gt-left">
              <?php echo $this->App->adm_link('lang', 'home_des_4', 'image'); ?>
              <?php echo $this->App->img(BLANK_IMAGE, ['class'  => 'lazy', 'data-src' => $this->App->t('home_des_4'), 'alt' => 'reward']); ?>
              <h2 class="number"><?php echo $this->App->t_a('home_des_6') ?></h2>
              <p><?php echo $this->App->t_a('home_des_7') ?></p>
            </div>
            <?php echo $this->App->adm_link('lang', 'home_des_5', 'image'); ?>
            <?php echo $this->App->img(BLANK_IMAGE, ['class'  => 'lazy bot-right', 'data-src' => $this->App->t('home_des_5'), 'alt' => 'gioi thieu']); ?>
          </div>
        </div>
        <div class="col-sm-7">
          <div class="right">
            <h2 class="sub-title home-subtitle"><?php echo $this->App->t_a('home_des_8') ?></h2>
            <h3 class="title home-title"><?php echo $this->App->t_a('home_des_9') ?></h3>
            <p class="des"><?php echo $this->App->t_a('home_des_10') ?></p>
            <div class="row">
              <div class="col-sm-6">
                <h3 class="bot-title">
                  <svg width="15" height="15">
                    <use href='#menu-nav'></use>
                  </svg>
                  <?php echo $this->App->t_a('home_text_2') ?>
                </h3>
                <p class="bot-des"><?php echo $this->App->t_a('home_text_3') ?></p>
                <div class="mb-margin"></div>
              </div>
              <div class="col-sm-6">
                <h3 class="bot-title">
                  <svg width="15" height="15">
                    <use href='#menu-nav'></use>
                  </svg>
                  <?php echo $this->App->t_a('home_text_4') ?>
                </h3>
                <p class="bot-des"><?php echo $this->App->t_a('home_text_5') ?></p>
              </div>
              <div class="clearfix"></div>
            </div>
            <a class="link btn-chung" href="<?php echo $this->App->t('home_text_6_link') ?>"><?php echo $this->App->t_a('home_text_6', 'text_link') ?></a>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>
<!-- gioi thieu end -->

<?php echo $this->element('doi_tac');    ?>

<?php echo $this->element('status');    ?>

<!-- dich vu  -->
<div class="dich-vu">
  <div class="wrap">
    <div class="container-fluid">
      <div class="title-box">
        <h2 class="home-subtitle"><?php echo $this->App->t_a('home_text_20') ?></h2>
        <h3 class="home-title"><?php echo $this->App->t_a('home_text_21') ?></h3>
        <p class="des"><?php echo $this->App->t_a('home_text_22') ?></p>
      </div>
      <?php if (isset($categories_footer_2) && is_array($categories_footer_2) && count($categories_footer_2) > 0) {
        $data_cat = $this->App->get_data('product', array('category_id' => $categories_footer_2['0']['Category']['id'], 'featured' => 1)); ?>
        <?php if (isset($data_cat) && is_array($data_cat) && count($data_cat) > 0) { ?>
          <div class="row">
            <?php foreach ($data_cat as $v) {    ?>
              <div class="col-sm-4">
                <?php echo $this->element('service_item', array('item' => $v));    ?>
              </div>
            <?php   }    ?>
          </div>
        <?php   }    ?>
      <?php   }    ?>
    </div>
  </div>
</div>
<!-- dich vu end -->

<?php echo $this->element('lien_he');    ?>

<?php echo $this->element('tam_nhin');    ?>

<?php echo $this->element('faqs_item');    ?>

<!-- doi ngu  -->
<div class="doi-ngu">
  <div class="wrap">
    <div class="container-fluid">
      <div class="title-box">
        <h2 class="home-subtitle"><?php echo $this->App->t_a('home_text_55') ?></h2>
        <h3 class="home-title"><?php echo $this->App->t_a('home_text_56') ?></h3>
        <p class="des"><?php echo $this->App->t_a('home_text_57') ?></p>
      </div>
      <?php $team = $this->App->get_data('team', array(), 4); ?>
      <?php if (isset($team) && is_array($team) && count($team) > 0) { ?>
        <div class="row">
          <?php foreach ($team as $v) {    ?>
            <div class="col-sm-3">
              <?php echo $this->element('team_item', array('item' => $v));    ?>
            </div>
          <?php   }    ?>
        </div>
      <?php   }    ?>
    </div>
  </div>
</div>
<!-- doi ngu end -->

<?php echo $this->element('khach_hang');    ?>

<!-- du an  -->
<div class="du-an">
  <div class="wrap">
    <div class="container-fluid">
      <div class="row">
        <div class="col-sm-4">
          <div class="left du_an_height">
            <h2 class="home-subtitle"><?php echo $this->App->t_a('home_text_63') ?></h2>
            <h3 class="home-title"><?php echo $this->App->t_a('home_text_64') ?></h3>
            <div class="des">
              <?php echo $this->App->t_a('home_text_65', 'editor') ?>
            </div>
            <a class="link btn-chung" href="<?php echo $this->App->t('home_text_66_link') ?>"><?php echo $this->App->t_a('home_text_66', 'text_link') ?></a>
          </div>
        </div>
        <?php if (isset($categories_footer_3) && is_array($categories_footer_3) && count($categories_footer_3) > 0) { ?>
          <?php $data_duan = $this->App->get_data('product',  array('category_id' => $categories_footer_3['0']['Category']['id'], 'featured' => 1), 2);    ?>
          <?php if (isset($data_duan) && is_array($data_duan) && count($data_duan) > 0) { ?>
            <?php foreach ($data_duan as $v) {    ?>
              <div class="col-sm-4">
                <?php echo $this->element('duan_item', array('item' => $v));    ?>
              </div>
            <?php   }    ?>
          <?php   }    ?>
        <?php   }    ?>
      </div>
    </div>
  </div>
</div>
<!-- du an end -->

<!-- banner pc  -->
<?php if (isset($banners['banner_qc']) && is_array($banners['banner_qc']) && count($banners['banner_qc']) > 0) { ?>
  <div class="banner-qc">
    <div class="wrap">
      <div class="container-fluid">
        <div class="row">
          <?php
          $i = 0;
          foreach ($banners['banner_qc'] as $v) {
            $i++; ?>
            <div class="<?php if ($i == 1) {
                          echo 'col-sm-7';
                        } else if ($i == 2) {
                          echo 'col-sm-5';
                        } else {
                          echo 'col-sm-12';
                        } ?>">
              <?php echo $this->App->adm_link('Banner', $v['Banner']['id']); ?>
              <div class="qc-item lazy_bg"
                data-bg="background-image: url('<?php echo $v['Banner']['image'] ?>');">
                <h2 class="home-title"><?php echo $this->App->t('title', $v['Banner']) ?></h2>
                <p class="des"><?php echo $this->App->t('description', $v['Banner']) ?></p>
              </div>
            </div>
          <?php   }    ?>
        </div>
      </div>
    </div>
  </div>
<?php   }    ?>
<!-- banner pc end -->

<!-- bai viet  -->
<div class="bai-viet">
  <div class="wrap">
    <div class="container-fluid">
      <div class="title-box">
        <h2 class="home-subtitle"><?php echo $this->App->t_a('home_text_67') ?></h2>
        <h3 class="home-title"><?php echo $this->App->t_a('home_text_68') ?></h3>
        <p class="des"><?php echo $this->App->t_a('home_text_69') ?></p>
      </div>
      <?php $data_news =  $this->App->get_data('news', array('featured' => 1), 3);   ?>
      <?php if (isset($data_news) && is_array($data_news) && count($data_news) > 0) { ?>
        <div class="row">
          <?php foreach ($data_news as $v) {    ?>
            <div class="col-sm-4">
              <?php echo $this->element('news_item', array('item' => $v));    ?>
            </div>
          <?php   }    ?>
        </div>
      <?php   }    ?>
    </div>
  </div>
</div>
<!-- bai viet end -->