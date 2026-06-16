<!-- search modal -->
<div class="custom-modal" id="search-modal">
    <div class="shadow">
        <button class="shadow-close" aria-label="search">
            <?php echo $this->App->adm_link('lang', 'home_text_48', 'image') ?>
            <?php echo $this->App->img($this->App->t('home_text_48'), array('alt' => 'svg')) ?>
        </button>
    </div>
    <div class="search-div">
        <form class="search-form" action="<?php echo DOMAIN . 'search' ?>" method="get">
            <div class="sf-item in-line">
                <input type="text" hidden name="type" value="product">
                <input autocomplete="off" type="text" class="form-control sform-input" placeholder="Tìm kiếm sản phẩm" name="s">
            </div>

            <?php echo $this->App->adm_link('lang', 'home_text_49', 'image') ?>
            <button title="submit-title" type="submit" class="sf-button in-line">
                <?php echo $this->App->img($this->App->t('home_text_49'), array('alt' => 'svg')) ?>
            </button>
            <div class="clear"></div>
        </form>
    </div>
</div>
<!-- search modal end-->