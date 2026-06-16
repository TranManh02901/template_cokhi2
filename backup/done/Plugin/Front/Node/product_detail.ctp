<?php echo $this->element('side_banner'); ?>

<div class="detail-div">
  <div class="wrap">
    <div class="container-fluid">
      <?php echo $this->App->img($data['Product']['image'], ['class'  => 'thumb', 'alt' => 'detail']); ?>
      <div class="row">
        <div class="col-sm-9">
          <div class="blog-detail">
            <div class="content">
              <?php echo $this->App->t('content', $data['Product']) ?>
            </div>
          </div>
        </div>
        <div class="col-sm-3">
          <div class="sidebar-product">
            <h2 class="title"><?php echo $this->App->t_a('product_text_1') ?></h2>
            <div class="des"><?php echo $this->App->t('description', $data['Product']) ?></div>
            <?php
            $e = (string)$data['Product']['extra'];
            $extra = json_decode($e);
            ?>
            <?php if (isset($extra) && is_array($extra) && count($extra) > 0) { ?>
              <ul>
                <?php $i = 0;
                foreach ($extra as $v) {
                  $i++;    ?>
                  <li class="extra<?php echo $i; ?>">
                    <div class="text">
                      <p class="text-des"><?php echo $v->ten; ?></p>
                      <h2 class="text-title"><?php echo $v->giatri; ?></h2>
                    </div>
                  </li>
                <?php   }    ?>
              </ul>
            <?php   }    ?>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>