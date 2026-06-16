<?php echo $this->element('side_banner'); ?>

<!-- dich vu  -->
<div class="dich-vu dich-vu-page">
  <div class="wrap">
    <div class="container-fluid">
      <div class="title-box">
        <h2 class="home-subtitle"><?php echo $this->App->t_a('home_text_20') ?></h2>
        <h3 class="home-title"><?php echo $this->App->t_a('home_text_21') ?></h3>
        <p class="des"><?php echo $this->App->t_a('home_text_22') ?></p>
      </div>
      <?php if (isset($data) && is_array($data) && count($data) > 0) { ?>
        <div class="row">
          <?php foreach ($data as $v) {    ?>
            <div class="col-sm-4">
              <?php echo $this->element('service_item', array('item' => $v));    ?>
            </div>
          <?php   }    ?>
        </div>
      <?php   }    ?>
      <div class="clearfix"></div>
      <div class="pagination-box">
        <?php $page_params = $this->Paginator->params();
        if ($page_params['pageCount'] > 1) : ?>
          <ul class="pagination-build pagination_build">
            <?php echo $this->Paginator->first(''); ?>
            <?php echo $this->Paginator->numbers(array('separator' => ' ')); ?>
            <?php echo $this->Paginator->last(''); ?>
          </ul>
        <?php endif; ?>
      </div>
    </div>
  </div>
</div>
<!-- dich vu end -->

<?php echo $this->element('faqs_item');    ?>
<?php echo $this->element('tam_nhin');    ?>
<?php echo $this->element('lien_he');    ?>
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