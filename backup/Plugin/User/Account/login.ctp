<?php if (isset($banners['banner-login-page']) && is_array($banners['banner-login-page']) && count($banners['banner-login-page']) > 0) { ?>
  <?php foreach ($banners['banner-login-page'] as $v) { ?>
    <div class="L-background" style="background-image: url('<?php echo $v['Banner']['image']; ?>'); height: 100vh; background-position: center center; background-repeat: no-repeat; background-size: cover">
    </div>
  <?php } ?>
<?php } ?>

<div class="login">
  <div class="wrap">
    <div class="container-fluid">
      <div class="row">
        <div class="col-sm-12">
          <div class="logos-login">
            <a href="<?php echo DOMAIN ?>" title="home">
              <img src="<?php echo $this->App->t('general_text_71') ?>" alt="logo">
            </a>
            <?php echo $this->App->adm_link('lang', 'general_text_71', 'image'); ?>
          </div>
        </div>
        <div class="col-sm-12">
          <div class="login-title">
            <h1>
              <?php echo $this->App->t_a('general_text_65') ?>
            </h1>
          </div>
          <div class="login-caption">
            <p>
              <?php echo $this->App->t_a('general_text_66') ?>
            </p>
          </div>
        </div>
        <div class="clearfix"></div>
        <form id="form-login" action="<?php echo DOMAIN; ?>login" method="post" autocomplete="off" class="frmlogin">
          <input type="hidden" name="is_ajax" value="1">
          <div class="col-sm-12 ">
            <div class="username">
              <input type="text" class="signup_input username" name="username" required="required" placeholder="Nhập tài khoản">
              <label for="username">Tài khoản</label>
            </div>
          </div>
          <div class="col-sm-12">
            <div class="password">
              <input type="password" id="password_in" class="signup_input pass" name="password" required="required" placeholder="Nhập mật khẩu">
              <label for="username">Mật khẩu</label>
              <?php echo $this->App->img($this->App->t('general_text_70'), array('class' => 'hide hidepass', 'alt' => 'showpass')) ?>
              <?php echo $this->App->img($this->App->t('general_text_68'), array('class' => 'showpass', 'alt' => 'hidepass')) ?>
              <?php echo $this->App->adm_link('lang', 'general_text_70', 'image'); ?>
              <?php echo $this->App->adm_link('lang', 'general_text_68', 'image'); ?>
            </div>
          </div>
          <div class="col-sm-12">
            <div class="login-button">
              <input type="button" class="login_submit submit" name="submit" value="ĐĂNG NHẬP">
            </div>
          </div>
          <?php if (isset($_GET['r'])) {
          ?>
            <input type="hidden" name="r" value="<?php echo $_GET['r']; ?>">
          <?php } ?>
        </form>
        <div class="col-sm-5 col-xs-5">
          <div class="sign-up">
            <a href="<?php echo DOMAIN . 'register' ?>" title="sign-up">ĐĂNG KÝ</a>
          </div>
        </div>
        <div class="col-sm-7 col-xs-7">
          <div class="forgot-password">
            <a href="javascript:;" title="forgot-password" data-toggle="modal" data-target="#forgotPass">QUÊN MẬT KHẨU</a>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>

<div class="modal fade modal-forgotPass" id="forgotPass" role="dialog">
  <div class="modal-dialog">
    <button type="button" class="cls-btn-login" data-dismiss="modal">X</button>
    <div class="modal-content">
      <div class="logos-login2">
        <a href="<?php echo DOMAIN ?>" title="home">
          <img src="<?php echo $this->App->t('general_text_71') ?>" alt="logo">
        </a>
        <?php echo $this->App->adm_link('lang', 'general_text_71', 'image'); ?>
      </div>
      <div class="modal-body">
        <h2>Đặt lại mật khẩu</h2>
        <p>Vui lòng nhập địa chỉ email đã đăng ký của bạn. Sau đó, một thông báo qua email có mã đặt lại mật khẩu sẽ được gửi cho bạn.</p>
        <form action="" autocomplete="off" class="frmlogin" id="recover">
          <input type="hidden" name="is_ajax" value="1">
          <div class="col-sm-12 ">
            <div class="forgotpassword">
              <input class="forgotpassword" type="text" name="email" required="required" placeholder="Enter email">
            </div>
          </div>
          <div class="submit-button-div">
            <button class="login_submit quenmk-btn " onclick="reset_pass()" type="button">
              Đặt lại mật khẩu
            </button>
          </div>
          <?php if (isset($_GET['r'])) {
          ?>
            <input type="hidden" name="r" value="<?php echo $_GET['r']; ?>">
          <?php } ?>
        </form>
      </div>
    </div>
  </div>
</div>