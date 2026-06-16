<?php
$root = $this->App->find_root_category($current_category['Category']['id']);
$category = $this->App->get_data('category', ['Category.id' => $root]);
$category = $category[0];
$cat_child = $this->App->get_child_category_of($category);

// pr($cat_child);
//pr($img);
//pr($current_category['Category']['images']);
?>

<div class="right">
  <h2 class="sidebar-title">Bài viết mới nhất</h2>
  <?php $news_new = $this->App->get_data('news', array(), 10); ?>
  <?php if (isset($news_new) && is_array($news_new) && count($news_new) > 0) {
    foreach ($news_new as $v) { ?>
      <div class="side-news-item">
        <div class="thumb">
          <a href="<?php echo $this->App->get_node_link($v) ?>">
            <?php echo $this->App->img($v['News']['image'], ['alt' => 'news']); ?>
          </a>
        </div>
        <div class="text">
          <a class="title" href="<?php echo $this->App->get_node_link($v) ?>"><?php echo $this->App->t('title', $v['Node']) ?></a>
        </div>
      </div>
  <?php }
  } ?>
</div>