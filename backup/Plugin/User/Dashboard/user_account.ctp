<div class="dashboard">
    <div class="wrap">
        <div class="container-fluid">
            <div class="row">
                <div class="col-md-10 col-md-offset-1 col-sm-12 col-xs-12 main-dash">
                    <!-- <h2>
                        <?php //echo $this->App->t_a('user-title-q'); 
                        ?>
                    </h2> -->
                    <div class="das-content">
                        <div class="row">
                            <div class="d-flex">
                                <div class="col-md-3 col-sm-12 col-xs-12">
                                    <div class="das-menu">
                                        <?php echo $this->App->adm_link('lang', 'general_text_100', 'image'); ?>
                                        <div class="avatar">
                                            <div class="img">
                                                <img src="<?php echo  $this->App->img_src($this->App->t('general_text_100'), 120, 120) ?>" alt="<?php echo $user['fullname']     ?>">
                                            </div>
                                        </div>
                                        <ul>
                                            <li class="text-center"><?php echo $user['fullname']     ?></li>
                                            <li>
                                                <div class="svg">
                                                    <svg width="20" height="20" viewBox="0 0 21 22" fill="none" xmlns="http://www.w3.org/2000/svg">
                                                        <path d="M10.3529 10.3529C13.2118 10.3529 15.5294 8.03536 15.5294 5.17647C15.5294 2.31758 13.2118 0 10.3529 0C7.49406 0 5.17648 2.31758 5.17648 5.17647C5.17648 8.03536 7.49406 10.3529 10.3529 10.3529Z" fill="#464646" />
                                                        <path d="M20.7059 19.4117V20.7059C20.7059 21.0491 20.5695 21.3782 20.3268 21.6209C20.0842 21.8636 19.755 22 19.4118 22H1.29412C0.950896 22 0.621733 21.8636 0.379039 21.6209C0.136344 21.3782 0 21.0491 0 20.7059V19.4117C0 17.3524 0.818065 15.3774 2.27423 13.9213C3.73039 12.4651 5.70538 11.647 7.76471 11.647H12.9412C15.0005 11.647 16.9755 12.4651 18.4317 13.9213C19.8878 15.3774 20.7059 17.3524 20.7059 19.4117Z" fill="#464646" />
                                                    </svg>
                                                </div>
                                                <a href="<?php echo DOMAIN; ?>user/dashboard">
                                                    Thông tin tài khoản
                                                </a>
                                            </li>
                                            <li>
                                                <div class="svg">
                                                    <svg width="24" height="24" viewBox="0 0 22 22" fill="none" xmlns="http://www.w3.org/2000/svg">
                                                        <g clip-path="url(#clip0_161_8)">
                                                            <path opacity="0.9" d="M11.9121 2.75C7.35167 2.75 3.66667 6.44417 3.66667 11H0.916668L4.48708 14.5704L4.55125 14.7033L8.25 11H5.5C5.5 7.45708 8.37375 4.58333 11.9167 4.58333C15.4596 4.58333 18.3333 7.45708 18.3333 11C18.3333 14.5429 15.4596 17.4167 11.9167 17.4167C10.1429 17.4167 8.54334 16.6925 7.38375 15.5329L6.08667 16.83C7.57625 18.3242 9.63417 19.25 11.9121 19.25C16.4725 19.25 20.1667 15.5558 20.1667 11C20.1667 6.44417 16.4725 2.75 11.9121 2.75ZM11 7.33333V11.9167L14.9233 14.245L15.5833 13.1313L12.375 11.2292V7.33333H11Z" fill="black" />
                                                        </g>
                                                        <defs>
                                                            <clipPath id="clip0_161_8">
                                                                <rect width="22" height="22" fill="white" />
                                                            </clipPath>
                                                        </defs>
                                                    </svg>
                                                </div>

                                                <a href="<?php echo DOMAIN; ?>user/history">
                                                    Lịch sử mua hàng
                                                </a>
                                            </li>
                                            <li>
                                                <div class="svg">
                                                    <svg width="22" height="22" viewBox="0 0 22 22" fill="none" xmlns="http://www.w3.org/2000/svg">
                                                        <path d="M11 9.16665C12.0084 9.16665 12.8334 8.34165 12.8334 7.33331V3.66665C12.8334 2.65831 12.0084 1.83331 11 1.83331C9.99169 1.83331 9.16669 2.65831 9.16669 3.66665V7.33331C9.16669 8.34165 9.99169 9.16665 11 9.16665Z" fill="black" />
                                                        <path d="M17.5083 4.49167C17.2333 4.21667 16.9583 4.125 16.5 4.125C15.7667 4.125 15.125 4.76667 15.125 5.5C15.125 5.86667 15.3083 6.23333 15.4917 6.50833C16.6833 7.7 17.325 9.25833 17.325 11C17.325 14.575 14.4833 17.4167 10.9083 17.4167C7.33334 17.4167 4.49168 14.575 4.49168 11C4.49168 9.25833 5.22501 7.60833 6.41668 6.50833C6.69168 6.23333 6.87501 5.86667 6.87501 5.5C6.87501 4.76667 6.23334 4.125 5.50001 4.125C5.13334 4.125 4.76668 4.30833 4.49168 4.49167C2.84168 6.14167 1.83334 8.43333 1.83334 11C1.83334 16.0417 5.95834 20.1667 11 20.1667C16.0417 20.1667 20.1667 16.0417 20.1667 11C20.1667 8.43333 19.1583 6.14167 17.5083 4.49167Z" fill="black" />
                                                    </svg>
                                                </div>
                                                <a href="<?php echo DOMAIN . 'logout' ?>">
                                                    Đăng xuất
                                                </a>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="col-md-9 col-sm-12 col-xs-12">
                                    <div class="ds-user-infor">
                                        <h3>Thông tin cá nhân</h3>
                                        <hr>
                                        <form class="infor-acc" action="<?php echo DOMAIN; ?>user/account" method="post" autocomplete="off">
                                            <div class="form-group">
                                                <label for="fullname">Họ và tên:</label>
                                                <input type="text" name="data[fullname]" value="<?php echo $user['fullname'] ?>" require>
                                            </div>

                                            <div class="form-group">
                                                <label>Địa chỉ:</label>
                                                <input type="text" name="data[address]" value="<?php echo $user['address']; ?>" required="required" />
                                            </div>

                                            <div class="form-group">
                                                <label>Điện thoại:</label>
                                                <input id="buyer_tel" type="text" name="data[phone]" value="<?php echo $user['phone']; ?>" required="required" />
                                            </div>

                                            <div class="form-group">
                                                <label>Email:</label>
                                                <input type="text" name="data[email]" value="<?php echo $user['email']; ?>" required="required" />
                                            </div>
                                            <div class="contact-submit">
                                                <button type="submit">Lưu thông tin</button>
                                            </div>
                                        </form>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="clearfix"></div>
                </div>
            </div>
        </div>
    </div>
</div>
<script>

</script>