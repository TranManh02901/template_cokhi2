<?php
$hotline = $this->App->t_a('hotline');
$phone = $this->App->t_a('company_phone');
$hotline_number = preg_replace('/[^0-9]/', '', $hotline);
$phone_number = preg_replace('/[^0-9]/', '', $phone);
?>

<!-- footer  -->
<?php echo $this->App->adm_link('lang', 'footer_text_1', 'image'); ?>
<div class="footer lazy_bg"
    data-bg="background-image: url('<?php echo $this->App->t('footer_text_1') ?>');">
    <div class="footer-overlay"></div>
    <div class="wrap">
        <div class="container-fluid">
            <div class="footer-box">
                <div class="row">
                    <div class="col-sm-3">
                        <div class="footer-1">
                            <a href="<?php echo DOMAIN; ?>">
                                <?php echo $this->App->img(BLANK_IMAGE, ['class'  => 'lazy footer-logo', 'data-src' => $this->App->t('logo_footer'), 'alt' => 'footer logo']); ?>
                            </a>
                            <?php echo $this->App->adm_link('lang', 'logo_footer', 'image'); ?>
                            <ul class="footer-contact">
                                <li><a class="link" href="tel:<?php echo $hotline_number ?>">
                                        <svg width="20" height="20">
                                            <use href='#footer-phone'></use>
                                        </svg>
                                        <?php echo $this->App->t_a('hotline') ?>
                                    </a></li>
                                <li><a class="link" href="mailto:<?php echo $this->App->t('company_email') ?>">
                                        <svg width="28" height="20">
                                            <use href='#footer-mail'></use>
                                        </svg>
                                        <?php echo $this->App->t_a('company_email') ?>
                                    </a></li>
                                <li><a class="link" href="javascript:;">
                                        <svg width="15" height="20">
                                            <use href='#footer-map'></use>
                                        </svg>
                                        <?php echo $this->App->t_a('company_address') ?>
                                    </a></li>
                            </ul>
                            <ul class="footer-social">
                                <li><a class="link" href="<?php echo $settings['facebook'] ?>">
                                        <svg id="footer-fb" viewBox="0 0 512 512" xmlns="http://www.w3.org/2000/svg">
                                            <path
                                                d="M504 256C504 119 393 8 256 8S8 119 8 256c0 123.78 90.69 226.38 209.25 245V327.69h-63V256h63v-54.64c0-62.15 37-96.48 93.67-96.48 27.14 0 55.52 4.84 55.52 4.84v61h-31.28c-30.8 0-40.41 19.12-40.41 38.73V256h68.78l-11 71.69h-57.78V501C413.31 482.38 504 379.78 504 256z">
                                            </path>
                                        </svg>
                                    </a></li>
                                <li><a class="link" href="<?php echo $settings['twitter'] ?>">
                                        <svg id="footer-tw" viewBox="0 0 512 512" xmlns="http://www.w3.org/2000/svg">
                                            <path
                                                d="M459.37 151.716c.325 4.548.325 9.097.325 13.645 0 138.72-105.583 298.558-298.558 298.558-59.452 0-114.68-17.219-161.137-47.106 8.447.974 16.568 1.299 25.34 1.299 49.055 0 94.213-16.568 130.274-44.832-46.132-.975-84.792-31.188-98.112-72.772 6.498.974 12.995 1.624 19.818 1.624 9.421 0 18.843-1.3 27.614-3.573-48.081-9.747-84.143-51.98-84.143-102.985v-1.299c13.969 7.797 30.214 12.67 47.431 13.319-28.264-18.843-46.781-51.005-46.781-87.391 0-19.492 5.197-37.36 14.294-52.954 51.655 63.675 129.3 105.258 216.365 109.807-1.624-7.797-2.599-15.918-2.599-24.04 0-57.828 46.782-104.934 104.934-104.934 30.213 0 57.502 12.67 76.67 33.137 23.715-4.548 46.456-13.32 66.599-25.34-7.798 24.366-24.366 44.833-46.132 57.827 21.117-2.273 41.584-8.122 60.426-16.243-14.292 20.791-32.161 39.308-52.628 54.253z">
                                            </path>
                                        </svg>
                                    </a></li>
                                <li><a class="link" href="<?php echo $settings['instagram'] ?>">
                                        <svg id="footer-ins" viewBox="0 0 448 512" xmlns="http://www.w3.org/2000/svg">
                                            <path
                                                d="M224.1 141c-63.6 0-114.9 51.3-114.9 114.9s51.3 114.9 114.9 114.9S339 319.5 339 255.9 287.7 141 224.1 141zm0 189.6c-41.1 0-74.7-33.5-74.7-74.7s33.5-74.7 74.7-74.7 74.7 33.5 74.7 74.7-33.6 74.7-74.7 74.7zm146.4-194.3c0 14.9-12 26.8-26.8 26.8-14.9 0-26.8-12-26.8-26.8s12-26.8 26.8-26.8 26.8 12 26.8 26.8zm76.1 27.2c-1.7-35.9-9.9-67.7-36.2-93.9-26.2-26.2-58-34.4-93.9-36.2-37-2.1-147.9-2.1-184.9 0-35.8 1.7-67.6 9.9-93.9 36.1s-34.4 58-36.2 93.9c-2.1 37-2.1 147.9 0 184.9 1.7 35.9 9.9 67.7 36.2 93.9s58 34.4 93.9 36.2c37 2.1 147.9 2.1 184.9 0 35.9-1.7 67.7-9.9 93.9-36.2 26.2-26.2 34.4-58 36.2-93.9 2.1-37 2.1-147.8 0-184.8zM398.8 388c-7.8 19.6-22.9 34.7-42.6 42.6-29.5 11.7-99.5 9-132.1 9s-102.7 2.6-132.1-9c-19.6-7.8-34.7-22.9-42.6-42.6-11.7-29.5-9-99.5-9-132.1s-2.6-102.7 9-132.1c7.8-19.6 22.9-34.7 42.6-42.6 29.5-11.7 99.5-9 132.1-9s102.7-2.6 132.1 9c19.6 7.8 34.7 22.9 42.6 42.6 11.7 29.5 9 99.5 9 132.1s2.7 102.7-9 132.1z">
                                            </path>
                                        </svg>
                                    </a></li>
                                <li><a class="link" href="<?php echo $settings['youtube'] ?>">
                                        <svg id="footer-yt" viewBox="0 0 576 512" xmlns="http://www.w3.org/2000/svg">
                                            <path
                                                d="M549.655 124.083c-6.281-23.65-24.787-42.276-48.284-48.597C458.781 64 288 64 288 64S117.22 64 74.629 75.486c-23.497 6.322-42.003 24.947-48.284 48.597-11.412 42.867-11.412 132.305-11.412 132.305s0 89.438 11.412 132.305c6.281 23.65 24.787 41.5 48.284 47.821C117.22 448 288 448 288 448s170.78 0 213.371-11.486c23.497-6.321 42.003-24.171 48.284-47.821 11.412-42.867 11.412-132.305 11.412-132.305s0-89.438-11.412-132.305zm-317.51 213.508V175.185l142.739 81.205-142.739 81.201z">
                                            </path>
                                        </svg>
                                    </a></li>
                            </ul>
                        </div>
                    </div>
                    <div class="col-sm-2">
                        <div class="footer-2">
                            <h3 class="footer-title"><?php echo $this->App->t_a('footer_text_2') ?></h3>
                            <?php if (isset($categories_footer_1) && is_array($categories_footer_1) && count($categories_footer_1) > 0) { ?>
                                <ul>
                                    <li><a class="link" href="<?php echo DOMAIN ?>">
                                            <svg width="15" height="15">
                                                <use href='#menu-nav'></use>
                                            </svg>
                                            <?php echo $this->App->t('header_text_1');      ?>
                                        </a>
                                        <?php echo $this->App->adm_link('lang', 'header_text_1', 'text'); ?>
                                    </li>
                                    <?php foreach ($categories_footer_1 as $v) {      ?>
                                        <li><a class="link" href="<?php echo $this->App->get_category_link($v) ?>">
                                                <svg width="15" height="15">
                                                    <use href='#menu-nav'></use>
                                                </svg>
                                                <?php echo $this->App->t('title', $v['Node']) ?>
                                            </a>
                                            <?php echo $this->App->adm_link('category', $v['Node']['id']); ?>
                                        </li>
                                    <?php     }      ?>
                                </ul>
                            <?php     }      ?>
                        </div>
                    </div>
                    <div class="col-sm-3">
                        <div class="footer-2 footer-3">
                            <h3 class="footer-title"><?php echo $this->App->t_a('footer_text_3') ?></h3>
                            <?php if (isset($categories_footer_2) && is_array($categories_footer_2) && count($categories_footer_2) > 0) {
                                $i = 0;
                                $data_cat = $this->App->get_data('product', array('category_id' => $categories_footer_2['0']['Category']['id'], 'newest' => 1)); ?>
                                <?php if (isset($data_cat) && is_array($data_cat) && count($data_cat) > 0) { ?>
                                    <ul>
                                        <?php foreach ($data_cat as $v) {
                                            $i++;
                                            //if ($i > 6) break;   
                                        ?>
                                            <li><a class="link" href="<?php echo $this->App->get_node_link($v) ?>">
                                                    <svg width="15" height="15">
                                                        <use href='#menu-nav'></use>
                                                    </svg>
                                                    <?php echo $this->App->t('title', $v['Node']) ?>
                                                </a>
                                                <?php echo $this->App->adm_link('product', $v['Node']['id']); ?>
                                            </li>
                                        <?php     }      ?>
                                    </ul>
                                <?php     }      ?>
                            <?php     }      ?>
                        </div>
                    </div>
                    <div class="col-sm-4">
                        <div class="footer-4">
                            <h3 class="footer-title"><?php echo $this->App->t_a('footer_des_1') ?></h3>
                            <p><?php echo $this->App->t_a('footer_des_2') ?></p>
                            <form class="form_dk dk-ntin-form" method="post">
                                <input type="text" id="email_user_id" name="email" placeholder="Email">
                                <button class="btn-sign-up" type="submit"><?php echo $this->App->t_a('footer_des_3') ?></button>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <?php echo $this->App->adm_link('lang', 'footer_tab_1', 'image'); ?>
        <div class="copyright lazy_bg"
            data-bg="background-image: url('<?php echo $this->App->t('footer_tab_1') ?>');">
            <div class="copyright-overlay mb-on7"></div>
            <p><?php echo $this->App->t_a('copyright') ?></p>
        </div>
    </div>
</div>
<!-- footer end -->

<!-- svg  -->
<div class="svg-div">
    <?php echo $this->element('svg', array()) ?>
</div>

<script>
    <?php
    $scripts = array(
        'js/jquery-3.6.1.min.js',
        'js/bootstrap.bundle.min.js',
        'js/owl.carousel.min.js',
        'js/fancybox.umd.js',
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
                "https://fonts.googleapis.com/css2?family=Oswald:wght@200..700&family=Raleway:ital,wght@0,100..900;1,100..900&display=swap";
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