<?php
$hotline = $this->App->t_a('hotline');
$hotline_number = preg_replace('/[^0-9]/', '', $hotline);
$c_hotline = $this->App->t_a('company_hotline');
$c_hotline_number = preg_replace('/[^0-9]/', '', $c_hotline);
?>

<!-- side banner  -->
<?php if (isset($current_category) && is_array($current_category) && count($current_category) > 0) { ?>
  <div class="side-banner"
    style="background-image: url('<?php echo $this->App->t('contact_text_1') ?>');">
    <div class="wrap">
      <div class="container-fluid">
        <div class="side-banner-text">
          <h2 class="title"><?php echo $this->App->t_a('contact_text_2') ?></h2>
          <div class="breadcrumb-box">
            <?php echo $this->App->breadcrumb($current_category); ?>
          </div>
        </div>
      </div>
    </div>
  </div>
  <?php echo $this->App->adm_link('lang', 'contact_text_1', 'image'); ?>
<?php  }   ?>
<!-- side banner end -->

<div class="contact-box">
  <div class="wrap">
    <div class="container-fluid">
      <div class="row">
        <div class="col-sm-6">
          <div class="left">
            <div class="contact-info">
              <div class="row">
                <div class="col-sm-6">
                  <div class="item-inside">
                    <?php echo $this->App->adm_link('lang', 'contact_text_3', 'image'); ?>
                    <?php echo $this->App->img(BLANK_IMAGE, ['class'  => 'lazy', 'data-src' => $this->App->t('contact_text_3'), 'alt' => 'contact information']); ?>
                    <div class="text">
                      <h2 class="text-title"><?php echo $this->App->t_a('contact_text_4') ?></h2>
                      <a class="link" href="tel:<?php echo $hotline_number ?>"><?php echo $this->App->t_a('hotline') ?></a>
                    </div>
                  </div>
                </div>
                <div class="col-sm-6">
                  <div class="item-inside">
                    <?php echo $this->App->adm_link('lang', 'contact_text_5', 'image'); ?>
                    <?php echo $this->App->img(BLANK_IMAGE, ['class'  => 'lazy', 'data-src' => $this->App->t('contact_text_5'), 'alt' => 'contact information']); ?>
                    <div class="text">
                      <h2 class="text-title"><?php echo $this->App->t_a('contact_text_6') ?></h2>
                      <a class="link" href="mailto:<?php echo $this->App->t('company_email') ?>"><?php echo $this->App->t_a('company_email') ?></a>
                    </div>
                  </div>
                </div>
                <div class="col-sm-6">
                  <div class="item-inside">
                    <?php echo $this->App->adm_link('lang', 'contact_text_7', 'image'); ?>
                    <?php echo $this->App->img(BLANK_IMAGE, ['class'  => 'lazy', 'data-src' => $this->App->t('contact_text_7'), 'alt' => 'contact information']); ?>
                    <div class="text">
                      <h2 class="text-title"><?php echo $this->App->t_a('contact_text_8') ?></h2>
                      <a class="link" href="<?php echo $this->App->t('contact_text_9_link') ?>"><?php echo $this->App->t_a('contact_text_9', 'text_link') ?></a>
                    </div>
                  </div>
                </div>
                <div class="col-sm-6">
                  <div class="item-inside">
                    <?php echo $this->App->adm_link('lang', 'contact_text_10', 'image'); ?>
                    <?php echo $this->App->img(BLANK_IMAGE, ['class'  => 'lazy', 'data-src' => $this->App->t('contact_text_10'), 'alt' => 'contact information']); ?>
                    <div class="text">
                      <h2 class="text-title"><?php echo $this->App->t_a('contact_text_11') ?></h2>
                      <a class="link" href="<?php echo $this->App->t('contact_text_12_link') ?>"><?php echo $this->App->t_a('contact_text_12', 'text_link') ?></a>
                    </div>
                  </div>
                </div>
              </div>
              <div class="clearfix"></div>
            </div>
            <div class="contact-map">
              <div class="wrap-img img-100">
                <?php echo $settings['google_map'];    ?>
              </div>
            </div>
          </div>
        </div>
        <div class="col-sm-6">
          <div class="right">
            <h2 class="home-subtitle"><?php echo $this->App->t_a('contact_text_13') ?></h2>
            <h3 class="home-title"><?php echo $this->App->t_a('contact_text_14') ?></h3>
            <form class="form_contact">
              <input type="text" name="fullname" placeholder="Họ và tên">
              <input type="text" name="email" placeholder="Email">
              <input type="text" name="phone" placeholder="Số điện thoại">
              <textarea name="" placeholder="Nhập nội dung tin nhắn"></textarea>
              <button class="btn-chung contact_submit" type="button">Gửi tin nhắn</button>
            </form>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>