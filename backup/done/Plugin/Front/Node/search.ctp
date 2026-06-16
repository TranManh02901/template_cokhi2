<?php $bread_array = $this->App->breadarray($current_category); ?>

<!-- page banner -->
<?php if (isset($banners['banner_product']) && is_array($banners['banner_product']) && count($banners['banner_product']) > 0) { ?>
    <div class="page-banner toiuu">
        <div class="owl-carousel owl-theme page_banner_slide">
            <?php foreach ($banners['banner_product'] as $v) {    ?>
                <div class="item">
                    <a href="<?php echo $v['Banner']['link'] ?>">
                        <?php echo $this->App->img($v['Banner']['image'], ['alt' => 'banner san pham']); ?>
                    </a>
                </div>
            <?php } ?>
        </div>
    </div>
<?php   }    ?>
<!-- page banner end -->

<!-- breadcrumb -->
<?php echo $this->element('breadcrumb'); ?>
<!-- breadcrumb end -->

<div class="p-list-box">
    <div class="wrap">
        <div class="container-fluid">
            <div class="row">
                <div class="col-sm-12">
                    <div class="right">
                        <div class="row">
                            <?php if (isset($data) && is_array($data) && count($data) > 0) { ?>
                                <?php foreach ($data as $v) {   ?>
                                    <div class="col-sm-3">
                                        <div class="news-item">
                                            <div class="thumb wrap-img img-100">
                                                <a href="<?php echo $this->App->get_node_link($v) ?>">
                                                    <?php echo $this->App->img($v['Product']['image'], ['alt' => 'Product']); ?>
                                                </a>
                                            </div>
                                            <div class="text">
                                                <a class="title" href="<?php echo $this->App->get_node_link($v) ?>"><?php echo $this->App->t('title', $v['Node']) ?></a>
                                                <a class="des" href="<?php echo $this->App->get_node_link($v) ?>">
                                                    <?php echo $this->App->t('description', $v['Product']) ?>
                                                </a>
                                            </div>
                                        </div>
                                    </div>
                            <?php }
                            } ?>
                        </div>
                        <div class="clearfix"></div>
                        <?php $page_params = $this->Paginator->params();
                        if ($page_params['pageCount'] > 1) : ?>
                            <ul class="pagination-build">
                                <?php echo $this->Paginator->first(''); ?>
                                <?php echo $this->Paginator->numbers(array('separator' => ' ')); ?>
                                <?php echo $this->Paginator->last(''); ?>
                            </ul>
                        <?php endif; ?>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>