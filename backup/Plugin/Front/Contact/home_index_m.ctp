<?php $bread_array = $this->App->breadarray($current_category); ?>
<div id="main-contact">
    <div class="wrap">
        <div class="container-fluid">
            <div class="row">
                <div id="breadcrumb" class="widget_text">
                    <ol itemscope itemtype="http://schema.org/BreadcrumbList" class="breadcrumb-list">
                        <li itemprop="itemListElement" itemscope itemtype="http://schema.org/ListItem" class="border-right-contact">
                            <a itemprop="item" href="<?php echo DOMAIN; ?>">
                                <span itemprop="name" class="breadcrumb-name"><?php echo 'Trang chủ'; ?></span>
                            </a>
                        </li>
                        <li itemprop="itemListElement" itemscope itemtype="http://schema.org/ListItem">
                            <span>Liên hệ</span>
                        </li>
                    </ol>
                </div>
                <div class="contact-pages widget_text" style="padding:30px 0;">
                    <div class="col-lg-6 col-md-12 col-sm-12 col-xs-12 new-contact-pages">
                        <div class="content-contact-pages">
                            <span><?php echo $this->App->t_a('contact_text_1'); ?></span>
                            <form class="form-contact" action="<?php echo DOMAIN; ?>default/contact" method="post">
                                <div class="flex-form-contact">
                                    <label>
                                        <?php echo $this->App->t_a('contact_text_2'); ?><span class="conditional">(*):</span>
                                    </label>
                                    <br>
                                    <input type="text" name="fullname" id="name" style="width: 75%;" class="input-contact" placeholder="<?php echo $this->App->t('fullname'); ?>" required="required">
                                </div>
                                <div class="flex-form-contact">
                                    <label>
                                        <?php echo $this->App->t_a('contact_text_3'); ?><span class="conditional">(*):</span>
                                    </label>
                                    <br>
                                    <input type="text" name="phone" id="phone" style="width: 75%;" class="input-contact" placeholder="<?php echo $this->App->t('phone'); ?>" required="required">
                                </div>
                                <div class="flex-form-contact">
                                    <label>
                                        <?php echo $this->App->t_a('contact_text_4'); ?><span class="conditional">(*):</span>
                                    </label>
                                    <br>
                                    <input type="text" name="title"  style="width: 75%;" class="input-contact" placeholder="<?php echo $this->App->t('title'); ?>" required="required">
                                </div>
                                <div class="flex-form-contact">
                                    <label>
                                        <?php echo $this->App->t_a('contact_text_5'); ?><span class="conditional">(*):</span>
                                    </label>
                                    <br>
                                    <textarea type="text" name="comment" style="width: 75%;" class="input-contact" placeholder="<?php echo $this->App->t('comment'); ?>" required="required">
                                    </textarea>
                                </div>
                                <div class="note">
                                    <span>
                                        <i><?php echo $this->App->t_a('contact_text_6', 'editor'); ?></i>
                                    </span>
                                </div>
                                <div class="request">
                                    <input type="submit" name="sbm" class="btn btn-info btn-site" placeholder="<?php echo $this->App->t('send'); ?>" />
                                </div>
                            </form>
                        </div>
                    </div>
                    <div class="col-lg-6 col-md-12 col-sm-12 col-xs-12">
                        <div class="ggmap">
                            <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3724.627396470053!2d105.84741381533183!3d21.007567993876442!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3135ab8a80027357%3A0x8442a34816a9aad!2zMzcgTmfDtSAyNyDEkOG6oWkgQ-G7kyBWaeG7h3QsIEPhuqd1IEThu4FuLCBIYWkgQsOgIFRyxrBuZywgSMOgIE7hu5lpLCBWaeG7h3QgTmFt!5e0!3m2!1svi!2s!4v1651032539703!5m2!1svi!2s" style="border:0; padding:0 15px;" width="100%" height="300" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
<div class="clearfix"></div>
<script>
    $(document).ready(() => {
        $('.form-contact').submit(function() {
            var mobile = $('#phone').val();
            var vnf_regex = /((09|03|07|08|05)+([0-9]{8})\b)/g;

            if (mobile !== '') {
                if (vnf_regex.test(mobile) == false) {
                    alert('Số điện thoại của bạn không đúng định dạng!');
                    return false;
                } else {
                    // alert('Số điện thoại của bạn hợp lệ!');
                }
            } else {
                alert('Bạn chưa điền số điện thoại!');
                return false;
            }

            if (!isnull($('#name'))) {
                alert('Vui lòng nhập tên !')
                return false
            }
            if (!isnull($('#address'))) {
                alert('Vui lòng nhập địa chỉ !')
                return false
            }

        })
    })
</script>