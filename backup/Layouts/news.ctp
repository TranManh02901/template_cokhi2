<?php 
    // if(isset($is_mobile) && $is_mobile == 1)
    //     echo $this->element('header_m'); 
    // else
        echo $this->element('header'); 
?>

<?php echo $this->fetch('content'); ?>

<?php 
    // if(isset($is_mobile) && $is_mobile == 1)
    //     echo $this->element('footer_m'); 
    // else
        echo $this->element('footer'); 
?>
