<?php
$hotline = $this->App->t_a('hotline');
$phone = $this->App->t_a('company_phone');
$hotline_number = preg_replace('/[^0-9]/', '', $hotline);
$phone_number = preg_replace('/[^0-9]/', '', $phone);
?>

<!-- footer  -->
<div class="footer">
    <div class="wrap">
        <div class="container-fluid">
            <div class="title-box">
                <p class="home-subtitle"><?php echo $this->App->t_a('footer_tab_1') ?></p>
                <h2 class="home-title"><?php echo $this->App->t_a('footer_tab_2') ?></h2>
                <span class="line-main">
                    <svg width='16' height='16'>
                        <use href='#main-line-icon'></use>
                    </svg>
                </span>
                <p class="home-des"><?php echo $this->App->t_a('footer_tab_3') ?></p>
                <form class="form_dk dk-ntin-form" method="post">
                    <input type="text" id="email_user_id" name="email" placeholder="Email...">
                    <button class="btn-sign-up" type="submit"><?php echo $this->App->t_a('footer_tab_4') ?></button>
                </form>
            </div>
            <div class="footer-menu">
                <div class="row">
                    <div class="col-sm-3">
                        <div class="fmenu-box fmenu_height">
                            <h3 class="title"><?php echo $this->App->t_a('footer_tab_5') ?></h3>
                            <ul>
                                <?php if (isset($categories_footer_1) && is_array($categories_footer_1) && $categories_footer_1 != '') {
                                    foreach ($categories_footer_1 as $v) { ?>
                                        <li><a class="link" href="<?php echo $this->App->get_category_link($v); ?>"><?php echo $this->App->t('title', $v['Node']) ?></a>
                                            <?php echo $this->App->adm_link('category', $v['Node']['id']) ?>
                                        </li>
                                    <?php } ?>
                                <?php } ?>
                            </ul>
                        </div>
                    </div>
                    <div class="col-sm-3">
                        <div class="fmenu-box fmenu_height">
                            <h3 class="title"><?php echo $this->App->t_a('footer_tab_6') ?></h3>
                            <ul>
                                <?php if (isset($categories_footer_2) && is_array($categories_footer_2) && $categories_footer_2 != '') {
                                    foreach ($categories_footer_2 as $v) { ?>
                                        <li><a class="link" href="<?php echo $this->App->get_category_link($v); ?>"><?php echo $this->App->t('title', $v['Node']) ?></a>
                                            <?php echo $this->App->adm_link('category', $v['Node']['id']) ?>
                                        </li>
                                    <?php } ?>
                                <?php } ?>
                            </ul>
                        </div>
                    </div>
                    <div class="col-sm-3">
                        <div class="fmenu-box fmenu_height">
                            <h3 class="title"><?php echo $this->App->t_a('footer_tab_7') ?></h3>
                            <ul>
                                <?php if (isset($categories_footer_3) && is_array($categories_footer_3) && $categories_footer_3 != '') {
                                    foreach ($categories_footer_3 as $v) { ?>
                                        <li><a class="link" href="<?php echo $this->App->get_category_link($v); ?>"><?php echo $this->App->t('title', $v['Node']) ?></a>
                                            <?php echo $this->App->adm_link('category', $v['Node']['id']) ?>
                                        </li>
                                    <?php } ?>
                                <?php } ?>
                            </ul>
                        </div>
                    </div>
                    <div class="col-sm-3">
                        <div class="fmenu-box fmenu_height">
                            <h3 class="title"><?php echo $this->App->t_a('footer_tab_8') ?></h3>
                            <ul>
                                <?php if (isset($categories_footer_4) && is_array($categories_footer_4) && $categories_footer_4 != '') {
                                    foreach ($categories_footer_4 as $v) { ?>
                                        <li><a class="link" href="<?php echo $this->App->get_category_link($v); ?>"><?php echo $this->App->t('title', $v['Node']) ?></a>
                                            <?php echo $this->App->adm_link('category', $v['Node']['id']) ?>
                                        </li>
                                    <?php } ?>
                                <?php } ?>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
<!-- footer end -->
<!-- copyright  -->
<div class="copyright">
    <?php echo $this->App->t_a('copyright', 'editor') ?>
</div>
<!-- copyright end -->

<!-- btn to top  -->
<div class="to-top to_top">
    <svg width="28" height="13" viewBox="0 0 28 13" fill="none" xmlns="http://www.w3.org/2000/svg">
        <path d="M26.5 11.5L14 1.5L1.5 11.5" stroke="white" stroke-width="2" stroke-linecap="round"
            stroke-linejoin="round" />
    </svg>
</div>
<!-- btn to top end -->

<!-- svg  -->
<div class="svg-div">
    <?php echo $this->element('svg', array()) ?>
</div>

<script>
    let dateTime2 = '<?php echo $this->App->t('home_text_9') ?>';
</script>

<script>
    <?php
    $scripts = array(
        'js/jquery-3.6.1.min.js',
        'js/bootstrap.bundle.min.js',
        'js/owl.carousel.min.js',
        'js/fancybox.umd.js',
        'js/swiper-bundle.min.js',
        'https://cdn.jsdelivr.net/npm/vanilla-lazyload@11.0.6/dist/lazyload.min.js',
        'js/sweetalert2.js',
        'app.js?v=' . time(),
    );
    //echo (isset($is_mobile)) ? $this->App->build_scripts($scripts, true) : $this->App->build_scripts($scripts, false);
    echo $this->App->build_scripts($scripts, false);
    ?>
</script>

<script>
    document.addEventListener("DOMContentLoaded", function() {
        setTimeout(function() {
            var link = document.createElement("link");
            link.href =
                "https://fonts.googleapis.com/css2?family=Montserrat:ital,wght@0,100..900;1,100..900&family=Oswald:wght@200..700&display=swap";
            link.rel = "stylesheet";
            document.head.appendChild(link);

            link.onload = function() {
                document.documentElement.classList.add("font-loaded");
            };
        }, 200);
    });
</script>

<?php echo $this->App->webi_foot() ?>

</body>

</html>