<?php $bread_array = $this->App->breadarray($current_category); ?>
<div class="bannercatpro-vt1">
    <div class="container">
        <div>
            <a href="<?php echo $this->App->t('cart_text_1_link'); ?>">
                <img src="<?php echo DOMAIN . $this->App->t('cart_text_1'); ?>">
            </a>
            <?php echo $this->App->adm_link('lang', 'cart_text_1', 'image_link'); ?>
        </div>
    </div>
</div>

<div class="main-index product-list">
    <div class="container">
        <div class="line-breacrumb">
            <div class="container">
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb">
                        <?php foreach ($bread_array as $v) { ?>
                        <?php if (empty($v['title'])) {     ?>
                        <li class="breadcrumb-item"><a href="<?php echo DOMAIN; ?>"><?php echo 'Trang chủ'; ?></a>
                        </li>
                        <?php } else {     ?>
                        <li class="breadcrumb-item"><a href="<?php echo $v['link']; ?>"><?php echo $v['title']; ?></a>
                        </li>
                        <?php }     ?>
                        <?php } ?>
                    </ol>
                </nav>
            </div>
        </div>

        <div class="box-home-pro pcatpro">
            <div class="row m-0">
                <div class="col p-0">
                    <div class="box-ttvff box-taitro">
                        <div class="tt-page-ctt cart-paget-title san-bold text-uppercase tt-pctsp">
                            <?php echo $this->App->t('contact_text_5'); ?><?php echo $this->App->adm_link('lang', 'contact_text_5'); ?>
                        </div>
                        <div class="cart-success" style="min-height: 300px; margin-top: 15px;">
                            <?php echo $this->App->t_a('contact_thanks','editor'); ?>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>