<div class="sevice-item du_an_getheight">
 <?php echo $this->App->adm_link('product', $item['Node']['id']); ?>
 <div class="wrap-img img-100">
  <?php echo $this->App->img(BLANK_IMAGE, ['class'  => 'lazy', 'data-src' => $item['Product']['image'], 'alt' => 'service']); ?>
 </div>
 <div class="bg-overlay"></div>
 <div class="text-box">
  <span class="cat-type"><?php echo $this->App->t('code', $item['Product']) ?></span>
  <a class="title" href="<?php echo $this->App->get_node_link($item) ?>"><?php echo $this->App->t('title', $item['Node']) ?></a>
  <div class="des"><?php echo $this->App->t('description', $item['Product']) ?></div>
  <a class="link" href="<?php echo $this->App->get_node_link($item) ?>">Đọc thêm</a>
 </div>
</div>