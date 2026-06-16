<?php if (isset($banners['sidebar'])) { ?>
    <?php foreach ($banners['sidebar'] as $v) { ?>
        <figure class="banner-right">
            <a href="<?php echo $v['Banner']['link']; ?>" title="">
                <?php echo $this->App->img($v['Banner']['image'], $v['Banner']['title'], 210, 330)     ?>
            </a>
        </figure>
    <?php } ?>
<?php } ?>
<?php $featured_news = $this->App->get_data('news', array('featured' => 1), 3)    ?>
<div class="sb-tkm">
    <div class="san-bold title-sbtkm">
        Tin tức
    </div>
    <ul class="mb-0">

        <?php $i = 0;
        foreach ($featured_news as $v) {
            $i++ ?>
            <?php if ($i > 2) break; ?>
            <li>
                <figure>
                    <a href="<?php echo DOMAIN . $v['Node']['slug']; ?>.html" title="">
                        <?php echo $this->App->img($v['News']['image'], $v['Node']['title'], 400, 230); ?>
                    </a>
                </figure>
                <div class="san-bold name-tk mb-2">
                    <a href="<?php echo DOMAIN . $v['Node']['slug']; ?>.html" title="">
                        <?php echo $this->App->t('title', $v['Node']); ?>
                    </a>
                </div>
                <div class="des-tk">
                    <?php echo $this->App->word_limiter($v['News']['description'], 21); ?>
                </div>
            </li>
        <?php } ?>
    </ul>
</div>

<?php $best_sales_products = $this->App->get_data('product', ['best_sales' => 1], 4);     ?>
<div class="sb-spbc">
    <div class="san-bold title-sbtkm">
        Sản phẩm bán chạy
    </div>
    <ul>
        <?php $i = 0;
        foreach ($best_sales_products as $v) {
            $i++ ?>
            <?php if ($i > 4) break; ?>
            <li>
                <div class="row">
                    <div class="pl-01">
                        <figure>
                            <a href="<?php echo DOMAIN . $v['Node']['slug']; ?>.html" title="">
                                <?php echo $this->App->img($v['Product']['image'], $v['Node']['title'], 208, 208); ?>
                            </a>
                            <?php if ($v['Product']['khuyenmai'] != 0) { ?>
                                <span class="san-bold sale">-<?php echo $v['Product']['khuyenmai']; ?>%</span>
                            <?php } ?>
                        </figure>
                    </div>
                    <div class="col">
                        <h3 class="name-list-gd">
                            <a href="<?php echo DOMAIN . $v['Node']['slug']; ?>.html" title="">
                                <?php echo $this->App->t('title', $v['Node']); ?>
                            </a>
                        </h3>
                        <?php if ($v['Product']['price'] != 0) { ?>
                            <p class="pricehome_pro">
                                <?php echo number_format($v['Product']['price']); ?> đ
                            </p>
                        <?php } ?>

                        <?php if ($v['Product']['price_off'] != 0) { ?>
                            <p class="priceold-home_pro">
                                <del><?php echo number_format($v['Product']['price_off']); ?> đ</del>
                            </p>
                        <?php } else { ?>
                            <p class="priceold-home_pro">
                                &nbsp;
                            </p>
                        <?php } ?>
                    </div>
                </div>
            </li>
        <?php } ?>
    </ul>
</div>



<div class="sb-video">
    <div class="title"><?php echo $this->App->t_a('home_text_6'); ?></div>
    <div>
        <div>
            <?php $yid = $this->App->youtube_id($this->App->t('home_text_7')); ?>
            <iframe width="100%" height="215" src="https://www.youtube.com/embed/<?php echo $yid; ?>" frameborder="0" allow="accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture" allowfullscreen></iframe>
            <?php echo $this->App->adm_link('lang', 'home_text_7'); ?>
        </div>
    </div>
</div>