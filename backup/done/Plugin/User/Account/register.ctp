<?php if (isset($banners['banner-login-page']) && count($banners['banner-login-page']) > 0) { ?>
    <?php foreach ($banners['banner-login-page'] as $v) { ?>
        <div class="L-background" style="background-image: url('<?php echo $v['Banner']['image']; ?>'); height: 100vh; background-repeat: no-repeat; background-size: cover">
        </div>
    <?php } ?>
<?php } ?>

<div class="login login-register">
    <div class="wrap">
        <div class="container-fluid">
            <div class="row">
                <div class="col-sm-12">
                    <div class="logos-login">
                        <a href="<?php echo DOMAIN ?>" title="home"><img src="<?php echo $this->App->t('general_text_71') ?>" alt="logo"></a>
                        <?php echo $this->App->adm_link('lang', 'general_text_71', 'image'); ?>
                    </div>
                </div>

                <div class="col-sm-12">
                    <div class="login-title">
                        <h1>Đăng ký</h1>
                    </div>
                    <div class="login-caption">
                        <p>Email này phải giống với email đã đăng ký với tư cách thành viên của bạn</p>
                    </div>
                </div>

                <div class="clearfix"></div>
                <form id="form-register" action="<?php echo DOMAIN; ?>register" method="post" autocomplete="off" class="frmlogin">
                    <input type="hidden" name="is_ajax" value="1">

                    <div class="col-sm-12">
                        <div class="username">
                            <input type="text" class="signup_input username signin-username" name="username" placeholder="Nhập tài khoản *">
                            <label for="username">Tài khoản</label>
                        </div>
                    </div>

                    <div class="col-sm-12">
                        <div class="fullname">
                            <input type="text" class="signup_input username signin-fullname" name="fullname" placeholder="Họ tên *">
                            <label for="fullname">Họ và tên</label>
                        </div>
                    </div>

                    <div class="col-sm-12">
                        <div class="phone">
                            <input type="tel" class="signup_input username signin-phone" name="phone" placeholder="Số điện thoại *">
                            <label for="phone">Số điện thoại</label>
                        </div>
                    </div>

                    <div class="col-sm-12">
                        <div class="email-register">
                            <input type="email" class="signup_input email signin-email" name="email" placeholder="Nhập email *">
                            <label for="email-register">Email</label>
                        </div>
                    </div>

                    <div class="col-sm-12">
                        <div class="enter-password">
                            <input type="password" id="password" class="signup_input password" name="password" placeholder="Nhập mật khẩu *">
                            <label for="email-register">Mật khẩu</label>
                            <?php echo $this->App->img($this->App->t('general_text_70'), array('class' => 'hide hidepass', 'alt' => 'showpass')) ?>
                            <?php echo $this->App->img($this->App->t('general_text_68'), array('class' => 'showpass', 'alt' => 'hidepass')) ?>
                            <?php echo $this->App->adm_link('lang', 'general_text_70', 'image'); ?>
                            <?php echo $this->App->adm_link('lang', 'general_text_68', 'image'); ?>
                        </div>
                    </div>

                    <div class="col-sm-12">
                        <div class="re-password">
                            <input type="password" id="re_password" class="signup_input re-pass" name="repass" required="required" placeholder="Nhập lại mật khẩu *">
                            <label for="re-password">Nhập lại mật khẩu</label>
                            <?php echo $this->App->img($this->App->t('general_text_70'), array('class' => 'hide hidepass', 'alt' => 'showpass')) ?>
                            <?php echo $this->App->img($this->App->t('general_text_68'), array('class' => 'showpass', 'alt' => 'hidepass')) ?>
                            <?php echo $this->App->adm_link('lang', 'general_text_70', 'image'); ?>
                            <?php echo $this->App->adm_link('lang', 'general_text_68', 'image'); ?>
                        </div>
                    </div>

                    <?php if (isset($_GET['r'])) {
                        pr($_GET['r'])
                    ?>
                        <input type="hidden" name="r" value="<?php echo $_GET['r']; ?>">
                    <?php } ?>


                    <div class="col-sm-12">
                        <div class="login-button">
                            <input type="button" class="login_submit submit" name="submit" value="ĐĂNG KÝ">
                        </div>
                    </div>

                </form>
                <div class="col-sm-12 col-xs-12">
                    <div class="back-login">
                        <p>Quay lại <a href="<?php echo DOMAIN . "login" ?>" title="login">ĐĂNG NHẬP</a></p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>