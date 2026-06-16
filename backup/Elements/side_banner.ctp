 <!-- side banner  -->
 <?php if (isset($current_category) && is_array($current_category) && count($current_category) > 0) { ?>
  <div class="side-banner"
   style="background-image: url('<?php echo $current_category['Category']['image'] ?>');">
   <div class="wrap">
    <div class="container-fluid">
     <div class="side-banner-text">
      <h2 class="title">
       <?php echo $this->App->t('title', $current_category['Node']) ?>
      </h2>
      <?php echo $this->App->adm_link('category', $current_category['Node']['id']); ?>
      <div class="breadcrumb-box">
       <?php echo $this->App->breadcrumb($current_category); ?>
      </div>
     </div>
    </div>
   </div>
  </div>
 <?php  }   ?>
 <!-- side banner end -->