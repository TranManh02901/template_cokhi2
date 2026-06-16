<?php echo $this->element('side_banner'); ?>

<!-- faqs  -->
<div class="faqs faqs-page">
 <div class="wrap">
  <div class="container-fluid">
   <div class="row">
    <div class="col-sm-12 visible-xs">
     <div class="right">
      <h2 class="home-subtitle"><?php echo $this->App->t_a('general_text_5') ?></h2>
      <h3 class="home-title"><?php echo $this->App->t_a('general_text_6') ?></h3>
      <p class="des"><?php echo $this->App->t_a('general_text_7') ?></p>
      <form class="form_faq">
       <input type="text" name="fullname" placeholder="Họ và tên">
       <input type="text" name="email" placeholder="Email">
       <textarea name="" placeholder="Nhập nội dung"></textarea>
       <button class="btn-chung faq_submit" type="button">Gửi câu hỏi</button>
      </form>
     </div>
    </div>
    <div class="col-sm-8">
     <div class="">
      <div class="left-pos">
       <?php $faqs = $this->App->get_data('faq', array()); ?>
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
    <div class="col-sm-4 hidden-xs">
     <div class="right">
      <h2 class="home-subtitle"><?php echo $this->App->t_a('general_text_5') ?></h2>
      <h3 class="home-title"><?php echo $this->App->t_a('general_text_6') ?></h3>
      <p class="des"><?php echo $this->App->t_a('general_text_7') ?></p>
      <form class="form_faq">
       <input type="text" name="fullname" placeholder="Họ và tên">
       <input type="text" name="email" placeholder="Email">
       <textarea name="" placeholder="Nhập nội dung"></textarea>
       <button class="btn-chung faq_submit" type="button">Gửi câu hỏi</button>
      </form>
     </div>
    </div>
    <div class="clearfix"></div>
   </div>
  </div>
 </div>
</div>
<!-- faqs end -->