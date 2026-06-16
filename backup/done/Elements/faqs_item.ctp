<!-- faqs  -->
<div class="faqs">
 <div class="col-sm-6 custom-2 visible-xs">
  <div class="right">
   <?php echo $this->App->adm_link('lang', 'home_text_48', 'image'); ?>
   <?php echo $this->App->img(BLANK_IMAGE, ['class'  => 'lazy thumb', 'data-src' => $this->App->t('home_text_48'), 'alt' => 'faqs']); ?>
   <div class="faq-text">
    <p class="quotes-text"><?php echo $this->App->t_a('home_text_49') ?></p>
    <div class="quotes-per">
     <?php echo $this->App->adm_link('lang', 'home_text_50', 'image'); ?>
     <?php echo $this->App->img(BLANK_IMAGE, ['class'  => 'lazy quotes-per-img', 'data-src' => $this->App->t('home_text_50'), 'alt' => 'person']); ?>
     <div class="text">
      <h2 class="per"><?php echo $this->App->t_a('home_text_51') ?></h2>
      <p class="des"><?php echo $this->App->t_a('home_text_52') ?></p>
     </div>
    </div>
   </div>
  </div>
 </div>
 <div class="col-sm-6 custom-1">
  <div class="left">
   <div class="left-pos">
    <h2 class="home-subtitle"><?php echo $this->App->t_a('home_text_53') ?></h2>
    <h3 class="home-title"><?php echo $this->App->t_a('home_text_54') ?></h3>
    <?php $faqs = $this->App->get_data('faq', array(), 6); ?>
    <?php if (isset($faqs) && is_array($faqs) && count($faqs) > 0) { ?>
     <div class="panel-group" id="accordion">
      <?php
      $i = 0;
      foreach ($faqs as $v) {
       $i++; ?>
       <div class="panel">
        <div class="faq-head">
         <?php echo $this->App->adm_link('faq', $v['Faq']['id']); ?>
         <h4 class="faq-title">
          <a class="<?php echo $i != 1 ? 'collapsed' : '' ?>" data-toggle="collapse" data-parent="#accordion" href="#collapse<?php echo $i; ?>"><?php echo $this->App->t('title', $v['Faq']) ?></a>
         </h4>
        </div>
        <div id="collapse<?php echo $i; ?>" class="panel-collapse collapse faq-des <?php echo $i != 1 ? '' : 'in' ?>">
         <?php echo $this->App->t('content', $v['Faq']) ?>
        </div>
       </div>
      <?php  }   ?>
     </div>
    <?php  }   ?>
   </div>
  </div>
 </div>
 <div class="col-sm-6 custom-2 hidden-xs">
  <div class="right">
   <?php echo $this->App->adm_link('lang', 'home_text_48', 'image'); ?>
   <?php echo $this->App->img(BLANK_IMAGE, ['class'  => 'lazy thumb', 'data-src' => $this->App->t('home_text_48'), 'alt' => 'faqs']); ?>
   <div class="faq-text">
    <p class="quotes-text"><?php echo $this->App->t_a('home_text_49') ?></p>
    <div class="quotes-per">
     <?php echo $this->App->adm_link('lang', 'home_text_50', 'image'); ?>
     <?php echo $this->App->img(BLANK_IMAGE, ['class'  => 'lazy quotes-per-img', 'data-src' => $this->App->t('home_text_50'), 'alt' => 'person']); ?>
     <div class="text">
      <h2 class="per"><?php echo $this->App->t_a('home_text_51') ?></h2>
      <p class="des"><?php echo $this->App->t_a('home_text_52') ?></p>
     </div>
    </div>
   </div>
  </div>
 </div>
 <div class="clearfix"></div>
</div>
<!-- faqs end -->