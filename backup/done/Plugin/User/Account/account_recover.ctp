<?php if (isset($banners['banner-login-page']) && is_array($banners['banner-login-page']) && count($banners['banner-login-page']) > 0) { ?>
    <?php foreach ($banners['banner-login-page'] as $v)  ?>
    <div class="L-background" style="background-image: url('<?php echo $v['Banner']['image']; ?>'); height: 100vh; background-repeat: no-repeat; background-size: cover">
    </div>
<?php } ?>

<?php
if ($err == 1) {
    echo '<div class="recover">Liên kết đã hết hạn. Vui lòng yêu cầu lại</div>';
} else {
?>
    <div class="login login recover page-recover dashboard-forgotpass">
        <div class="wrap">
            <div class="container-fluid">
                <div class="row">
                    <div class="col-sm-12">
                        <div class="logos-login">
                            <a href="<?php echo DOMAIN ?>" title="home"><img src="<?php echo $this->App->t('general_text_71') ?>"> </a>
                            <?php echo $this->App->adm_link('lang', 'general_text_71', 'image'); ?>
                        </div>
                    </div>
                    <div class=" col-sm-12">
                        <div class="login-title">
                            <h1>Cập nhật mật khẩu</h1>
                        </div>
                    </div>
                    <div class="clearfix"></div>
                    <form id="form-recover-pass">
                        <input type="hidden" name="is_ajax" value="1">
                        <div class="col-sm-12">
                            <div class="enter-password">
                                <label for="password">Mật khẩu mới</label>
                                <input type="password" id="pass" class="signup_input password pass recover-pass1" name="password" placeholder="Nhập mật khẩu mới *">
                                <?php echo $this->App->img($this->App->t('general_text_70'), array('class' => 'hide hidepass', 'alt' => 'showpass')) ?>
                                <?php echo $this->App->img($this->App->t('general_text_68'), array('class' => 'showpass', 'alt' => 'hidepass')) ?>
                                <?php echo $this->App->adm_link('lang', 'general_text_70', 'image'); ?>
                                <?php echo $this->App->adm_link('lang', 'general_text_68', 'image'); ?>
                            </div>
                        </div>
                        <div class="col-sm-12">
                            <div class="re-password">
                                <label for="re-password">Nhập lại mật khẩu</label>
                                <input type="password" id="repass" class="signup_input re-pass repass recover-pass2" name="repass" placeholder="Nhập lại mật khẩu mới *">
                                <?php echo $this->App->img($this->App->t('general_text_70'), array('class' => 'hide hidepass', 'alt' => 'showpass')) ?>
                                <?php echo $this->App->img($this->App->t('general_text_68'), array('class' => 'showpass', 'alt' => 'hidepass')) ?>
                                <?php echo $this->App->adm_link('lang', 'general_text_70', 'image'); ?>
                                <?php echo $this->App->adm_link('lang', 'general_text_68', 'image'); ?>
                            </div>
                        </div>
                        <div class="col-sm-12">
                            <div class="login-button">
                                <button type="button" onclick="recover_pass('<?php echo $token; ?>')" class="btn-submit dashboard-button">Cập nhật mật khẩu</button>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
<?php } ?>