<?php echo $this->element('side_banner'); ?>

<!-- doi ngu  -->
<div class="doi-ngu">
 <div class="wrap">
  <div class="container-fluid">
   <div class="title-box">
    <h2 class="home-subtitle"><?php echo $this->App->t_a('home_text_55') ?></h2>
    <h3 class="home-title"><?php echo $this->App->t_a('home_text_56') ?></h3>
    <p class="des"><?php echo $this->App->t_a('home_text_57') ?></p>
   </div>
   <?php $team = $this->App->get_data('team', array()); ?>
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

<?php echo $this->element('faqs_item');    ?>
<?php echo $this->element('doi_tac');    ?>