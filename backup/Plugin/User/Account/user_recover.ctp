<div class="wrap">
    <div class="row">
        <div
            class="<?php echo isset($_GET['msg']) && ($_GET['msg'] == 2 || $_GET['msg'] == 3) ? 'col-sm-12' : 'col-sm-4 col-sm-offset-4';  ?> ">
            <div class="sign-in">




                <div id="ctab-log" class="ctabcontent active">
                    <div
                        class="<?php echo isset($_GET['msg']) && ($_GET['msg'] == 2 || $_GET['msg'] == 3) ? 'wrap' : 'wrap-form';  ?> ">
                        <div class="row">
                            <div class="col-sm-12">
                                <div id="modal-login">
                                    <?php if(isset($_GET['msg']) && $_GET['msg'] == 2) { ?>
                                    <div class="res-msg res-msg-done">
                                        <?php echo $this->App->t_a('recover_done'); ?>
                                    </div>
                                    <?php } elseif(isset($_GET['msg']) && $_GET['msg'] == 3) { ?>
                                    <div class="res-msg res-msg-done">
                                        <?php echo $this->App->t_a('recover_actived'); ?>
                                    </div>
                                    <?php } else { ?>
                                    <div class="logo2">
                                        <img src="<?php echo DOMAIN; ?>theme/default/img/logo2.svg" alt="" />
                                    </div>
                                    <form action="<?php echo DOMAIN; ?>default/contact/recover" method="post"
                                        autocomplete="off" class="frmlogin">
                                        <div class="input-text input-text-user input-wrap">
                                            <span></span>
                                            <input type="text" name="email" required="required"
                                                placeholder="Email của bạn" />
                                        </div>


                                        <?php if(isset($_GET['msg']) && $_GET['msg'] == 1) { ?>
                                        <div class="res-msg">
                                            <?php echo $this->App->t_a('recover_not_exits'); ?>
                                        </div>
                                        <?php }  ?>

                                        <input type="submit" name="submit" class="login_submit" value="Gửi mật khẩu" />
                                    </form>
                                    <?php } ?>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </div>
</div>