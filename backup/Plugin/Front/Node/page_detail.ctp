<?php echo $this->element('side_banner'); ?>

<!-- gioi thieu  -->
<div class="gioi-thieu gioi-thieu-main">
    <div class="wrap">
        <div class="container-fluid">
            <div class="row">
                <div class="col-sm-5">
                    <div class="left">
                        <?php echo $this->App->adm_link('lang', 'home_des_3', 'image'); ?>
                        <?php echo $this->App->img(BLANK_IMAGE, ['class'  => 'lazy top', 'data-src' => $this->App->t('home_des_3'), 'alt' => 'gt left']); ?>
                        <div class="gt-left">
                            <?php echo $this->App->adm_link('lang', 'home_des_4', 'image'); ?>
                            <?php echo $this->App->img(BLANK_IMAGE, ['class'  => 'lazy', 'data-src' => $this->App->t('home_des_4'), 'alt' => 'reward']); ?>
                            <h2 class="number"><?php echo $this->App->t_a('home_des_6') ?></h2>
                            <p><?php echo $this->App->t_a('home_des_7') ?></p>
                        </div>
                        <?php echo $this->App->adm_link('lang', 'home_des_5', 'image'); ?>
                        <?php echo $this->App->img(BLANK_IMAGE, ['class'  => 'lazy bot-right', 'data-src' => $this->App->t('home_des_5'), 'alt' => 'gioi thieu']); ?>
                    </div>
                </div>
                <div class="col-sm-7">
                    <div class="right">
                        <h2 class="sub-title home-subtitle"><?php echo $this->App->t_a('home_des_8') ?></h2>
                        <h3 class="title home-title"><?php echo $this->App->t_a('home_des_9') ?></h3>
                        <div class="row">
                            <div class="col-sm-6">
                                <h3 class="bot-title">
                                    <svg width="15" height="15">
                                        <use href='#menu-nav'></use>
                                    </svg>
                                    <?php echo $this->App->t_a('home_text_2') ?>
                                </h3>
                                <p class="bot-des"><?php echo $this->App->t_a('home_text_3') ?></p>
                                <div class="mb-margin"></div>
                            </div>
                            <div class="col-sm-6">
                                <h3 class="bot-title">
                                    <svg width="15" height="15">
                                        <use href='#menu-nav'></use>
                                    </svg>
                                    <?php echo $this->App->t_a('home_text_4') ?>
                                </h3>
                                <p class="bot-des"><?php echo $this->App->t_a('home_text_5') ?></p>
                            </div>
                            <div class="clearfix"></div>
                        </div>
                        <div class="gt-per">
                            <div class="gt-per-text">
                                <p><?php echo $this->App->t_a('general_text_1') ?></p>
                            </div>
                            <div class="gt-per-per">
                                <?php echo $this->App->adm_link('lang', 'general_text_2', 'image'); ?>
                                <?php echo $this->App->img(BLANK_IMAGE, ['class'  => 'lazy', 'data-src' => $this->App->t('general_text_2'), 'alt' => 'owner']); ?>
                                <div class="text">
                                    <h2 class="name"><?php echo $this->App->t_a('general_text_3') ?></h2>
                                    <p><?php echo $this->App->t_a('general_text_4') ?></p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
<!-- gioi thieu end -->

<?php echo $this->element('status');      ?>
<?php echo $this->element('tam_nhin');      ?>
<?php echo $this->element('faqs_item');      ?>

<!-- doi ngu  -->
<div class="doi-ngu">
    <div class="wrap">
        <div class="container-fluid">
            <div class="title-box">
                <h2 class="home-subtitle"><?php echo $this->App->t_a('home_text_55') ?></h2>
                <h3 class="home-title"><?php echo $this->App->t_a('home_text_56') ?></h3>
                <p class="des"><?php echo $this->App->t_a('home_text_57') ?></p>
            </div>
            <?php $team = $this->App->get_data('team', array(), 4); ?>
            <?php if (isset($team) && is_array($team) && count($team) > 0) { ?>
                <div class="row">
                    <?php foreach ($team as $v) {    ?>
                        <div class="col-sm-3">
                            <?php echo $this->element('team_item', array('item' => $v));    ?>
                        </div>
                    <?php   }    ?>
                </div>
            <?php   }    ?>
        </div>
    </div>
</div>
<!-- doi ngu end -->

<?php echo $this->element('khach_hang');    ?>

<!-- du an  -->
<div class="du-an">
    <div class="wrap">
        <div class="container-fluid">
            <div class="row">
                <div class="col-sm-4">
                    <div class="left du_an_height">
                        <h2 class="home-subtitle"><?php echo $this->App->t_a('home_text_63') ?></h2>
                        <h3 class="home-title"><?php echo $this->App->t_a('home_text_64') ?></h3>
                        <div class="des">
                            <?php echo $this->App->t_a('home_text_65', 'editor') ?>
                        </div>
                        <a class="link btn-chung" href="<?php echo $this->App->t('home_text_66_link') ?>"><?php echo $this->App->t_a('home_text_66', 'text_link') ?></a>
                    </div>
                </div>
                <?php if (isset($categories_footer_3) && is_array($categories_footer_3) && count($categories_footer_3) > 0) { ?>
                    <?php $data_duan = $this->App->get_data('product',  array('category_id' => $categories_footer_3['0']['Category']['id'], 'featured' => 1), 2);    ?>
                    <?php if (isset($data_duan) && is_array($data_duan) && count($data_duan) > 0) { ?>
                        <?php foreach ($data_duan as $v) {    ?>
                            <div class="col-sm-4">
                                <?php echo $this->element('duan_item', array('item' => $v));    ?>
                            </div>
                        <?php   }    ?>
                    <?php   }    ?>
                <?php   }    ?>
            </div>
        </div>
    </div>
</div>
<!-- du an end -->

<?php echo $this->element('doi_tac');    ?>