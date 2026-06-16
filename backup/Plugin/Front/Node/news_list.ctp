<?php echo $this->element('side_banner'); ?>

<!-- bai viet  -->
<div class="bai-viet">
  <div class="wrap">
    <div class="container-fluid">
      <div class="title-box">
        <h2 class="home-subtitle"><?php echo $this->App->t_a('home_text_67') ?></h2>
        <h3 class="home-title"><?php echo $this->App->t_a('home_text_68') ?></h3>
        <p class="des"><?php echo $this->App->t_a('home_text_69') ?></p>
      </div>
      <?php if (isset($data) && is_array($data) && count($data) > 0) { ?>
        <div class="row">
          <?php foreach ($data as $v) {    ?>
            <div class="col-sm-4">
              <?php echo $this->element('news_item', array('item' => $v));    ?>
            </div>
          <?php   }    ?>
        </div>
      <?php   }    ?>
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
<!-- bai viet end -->