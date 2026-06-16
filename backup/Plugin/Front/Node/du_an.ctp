<?php echo $this->element('side_banner'); ?>

<!-- du an  -->
<div class="du-an du-an-page">
 <div class="wrap">
  <div class="container-fluid">
   <div class="row">
    <div class="col-sm-12">
     <div class="left">
      <h2 class="home-subtitle"><?php echo $this->App->t_a('home_text_63') ?></h2>
      <h3 class="home-title"><?php echo $this->App->t_a('home_text_64') ?></h3>
      <div class="des">
       <?php echo $this->App->t_a('home_text_65', 'editor') ?>
      </div>
     </div>
    </div>
    <?php if (isset($data) && is_array($data) && count($data) > 0) { ?>
     <?php foreach ($data as $v) {    ?>
      <div class="col-sm-4">
       <?php echo $this->element('duan_item', array('item' => $v));    ?>
      </div>
     <?php   }    ?>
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
</div>
<!-- du an end -->

<?php echo $this->element('lien_he');    ?>
<?php echo $this->element('tam_nhin');    ?>