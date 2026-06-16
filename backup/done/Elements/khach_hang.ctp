<!-- khach hang  -->
<?php echo $this->App->adm_link('lang', 'home_text_58', 'image'); ?>
<div class="khach-hang lazy_bg"
  data-bg="background-image: url('<?php echo $this->App->t('home_text_58') ?>');">
  <div class="wrap">
    <div class="container-fluid">
      <div class="row">
        <div class="col-sm-12 visible-xs">
          <div class="right">
            <h2 class="home-subtitle"><?php echo $this->App->t_a('home_text_59') ?></h2>
            <h3 class="home-title"><?php echo $this->App->t_a('home_text_60') ?></h3>
            <p class="des"><?php echo $this->App->t_a('home_text_61') ?></p>
            <a class="link btn-chung" href="<?php echo $this->App->t('home_text_62_link') ?>"><?php echo $this->App->t_a('home_text_62', 'text_link') ?></a>
          </div>
        </div>
        <div class="col-sm-6">
          <div class="left">
            <?php $rates = $this->App->get_data('rate', array(), 5); ?>
            <?php if (isset($rates) && is_array($rates) && count($rates) > 0) { ?>
              <div class="owl-carousel owl-theme khachhang_slide">
                <?php foreach ($rates as $v) {   ?>
                  <div class="item">
                    <?php echo $this->App->adm_link('rate', $v['Rate']['id']); ?>
                    <svg width="60" height="46" viewBox="0 0 60 46" fill="none" xmlns="http://www.w3.org/2000/svg">
                      <path
                        d="M54.673 3.96534C58.1391 7.6448 60 11.7716 60 18.4612C60 30.2328 51.7319 40.7835 39.7084 46L36.7033 41.3654C47.926 35.2979 50.12 27.4244 50.9949 22.4602C49.1879 23.3952 46.8222 23.7214 44.5036 23.5062C38.433 22.9445 33.6478 17.9634 33.6478 11.7716C33.6478 8.64957 34.8887 5.65542 37.0975 3.44782C39.3062 1.24022 42.302 0 45.4257 0C49.0365 0 52.4891 1.64802 54.673 3.96534ZM21.0219 3.96534C24.4879 7.6448 26.3488 11.7716 26.3488 18.4612C26.3488 30.2328 18.0808 40.7835 6.05721 46L3.05216 41.3654C14.2748 35.2979 16.4689 27.4244 17.3438 22.4602C15.5367 23.3952 13.1711 23.7214 10.8525 23.5062C4.78183 22.9445 0 17.9634 0 11.7716C0 8.64957 1.24088 5.65542 3.44967 3.44782C5.65845 1.24022 8.65421 0 11.7779 0C15.3887 0 18.8413 1.64802 21.0252 3.96534H21.0219Z"
                        fill="white" />
                    </svg>
                    <div class="cmt-text"><?php echo $this->App->t('content', $v['Rate']) ?></div>
                    <div class="cmt-per">
                      <?php echo $this->App->img(BLANK_IMAGE, ['class'  => 'lazy_img cmt-per-img', 'data-img' => $v['Rate']['image'], 'alt' => 'khach hang']); ?>
                      <div class="text">
                        <h2 class="name"><?php echo $this->App->t('fullname', $v['Rate']) ?></h2>
                        <p class="des"><?php echo $this->App->t('description', $v['Rate']) ?></p>
                      </div>
                    </div>
                  </div>
                <?php  }   ?>
              </div>
            <?php  }   ?>
          </div>
        </div>
        <div class="col-sm-6 hidden-xs">
          <div class="right">
            <h2 class="home-subtitle"><?php echo $this->App->t_a('home_text_59') ?></h2>
            <h3 class="home-title"><?php echo $this->App->t_a('home_text_60') ?></h3>
            <p class="des"><?php echo $this->App->t_a('home_text_61') ?></p>
            <a class="link btn-chung" href="<?php echo $this->App->t('home_text_62_link') ?>"><?php echo $this->App->t_a('home_text_62', 'text_link') ?></a>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>
<!-- khach hang end -->