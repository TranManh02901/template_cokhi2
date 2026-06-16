<div class="left">

 <div class="side-product">
  <?php if (isset($categories) && is_array($categories) && count($categories) > 0) { ?>
   <ul class="p-menu-lv1">
    <?php
    foreach ($categories as $v) {
     if ($v['Category']['ctype'] == 'product') {
      $child_lv1 = $this->App->get_child_category_of($v); ?>
      <?php if (isset($child_lv1) && is_array($child_lv1) && count($child_lv1) > 0) {
       $i = 0;
       foreach ($child_lv1 as $v) {
        $i++;
        $child_lv2 = $this->App->get_child_category_of($v); ?>
        <li><a href="<?php echo $this->App->get_category_link($v) ?>"><?php echo $this->App->t('title', $v['Node']) ?></a>
         <?php if (isset($child_lv2) && is_array($child_lv2) && count($child_lv2) > 0) { ?>
          <button type="button" class="collapsed" data-toggle="collapse" data-target="#p-side<?php echo $i ?>">
           <svg width="14" height="7">
            <use href='#p-menu-nav'></use>
           </svg>
          </button>
          <ul class="p-menu-lv2 collapse" id="p-side<?php echo $i ?>">
           <?php foreach ($child_lv2 as $c) { ?>
            <li><a href="<?php echo $this->App->get_category_link($c) ?>"><?php echo $this->App->t('title', $c['Node']) ?></a></li>
           <?php } ?>
          </ul>
         <?php     }      ?>
        </li>
    <?php  }
      }
     }
    } ?>
   </ul>
  <?php        } ?>
 </div>
</div>