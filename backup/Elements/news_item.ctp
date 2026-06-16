<div class="sevice-item">
 <?php echo $this->App->adm_link('news', $item['Node']['id']); ?>
 <div class="wrap-img img-100">
  <?php echo $this->App->img(BLANK_IMAGE, ['class'  => 'lazy', 'data-src' => $item['News']['image'], 'alt' => 'news']); ?>
 </div>
 <div class="bg-overlay"></div>
 <div class="text-box">
  <?php $cat_of = $this->App->get_category_of_node($item); ?>
  <span class="cat-type"><?php echo $this->App->t('title', $cat_of['Node']) ?></span>
  <a class="title" href="<?php echo $this->App->get_node_link($item) ?>"><?php echo $this->App->t('title', $item['Node']) ?></a>
  <div class="des"><?php echo $this->App->t('description', $item['News']) ?></div>
  <a class="link" href="<?php echo $this->App->get_node_link($item) ?>">Đọc thêm</a>
 </div>
</div>