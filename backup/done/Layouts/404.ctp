<?php
echo $this->element('header');
?>

<div class="box404" style="background-image: url('<?php echo $this->App->t('general_text_17') ?>');">
  <div class="wrap">
    <div class="container-fluid">
      <div class="box">
        <h2 class="home-subtitle"><?php echo $this->App->t_a('general_text_11') ?></h2>
        <h3 class="text-404"><?php echo $this->App->t_a('general_text_12') ?></h3>
        <h4 class="home-title"><?php echo $this->App->t_a('general_text_13') ?></h4>
        <p class="des"><?php echo $this->App->t_a('general_text_14') ?></p>
        <a href="<?php echo $this->App->t('general_text_16') ?>" class="link btn-chung"><?php echo $this->App->t_a('general_text_15') ?></a>
        <?php echo $this->App->adm_link('lang', 'general_text_16', 'text'); ?>
      </div>
    </div>
  </div>
</div>
<?php echo $this->App->adm_link('lang', 'general_text_17', 'image'); ?>
<?php
echo $this->element('footer');
?>