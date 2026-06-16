<!-- doi tac  -->
<?php $data_hang = $this->App->get_data('hang', array());   ?>
<?php if (isset($data_hang) && is_array($data_hang) && count($data_hang) > 0) { ?>
 <div class="doi-tac">
  <div class="wrap">
   <div class="container-fluid">
    <div class="owl-carousel owl-theme doitac_slide">
     <?php foreach ($data_hang as $v) {   ?>
      <div class="item">
       <?php echo $this->App->adm_link('hang', $v['Hang']['id']); ?>
       <?php echo $this->App->img(BLANK_IMAGE, ['class'  => 'lazy_img', 'data-img' => $v['Hang']['image'], 'alt' => 'doi tac']); ?>
      </div>
     <?php  }   ?>
    </div>
   </div>
  </div>
 </div>
<?php  }   ?>
<!-- doi tac end -->