 <!-- side banner  -->
 <div class="side-banner"
     style="background-image: url('<?php echo $current_category['Category']['image'] ?>');">
     <div class="wrap">
         <div class="container-fluid">
             <h2 class="side-title"><?php echo $this->App->t('title', $current_category['Node']) ?></h2>
             <div class="breadcrumb-box">
                 <?php echo $this->App->breadcrumb($current_category); ?>
             </div>
         </div>
     </div>
 </div>
 <!-- side banner end -->