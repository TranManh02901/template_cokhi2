<?php echo $this->element('side_banner'); ?>
<?php echo $this->element('tam_nhin');    ?>
<?php echo $this->element('lien_he');    ?>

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