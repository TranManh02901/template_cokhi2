<?php $bread_array = $this->App->breadarray($current_category);
$cart_number = (is_array($data)) ? count($data) : 0;
?>

<!-- tieu de  -->
<div class="tieu-de">
    <div class="wrap2">
        <div class="container-fluid">
            <div class="row">
                <div class="col-md-6 col-xs-12">
                    <div class="tieu-de-name">
                        <?php if (isset($current_category) && is_array($current_category) && count($current_category) > 0) { ?>
                            <h2><?php echo $current_category['Node']['title'] ?></h2>
                        <?php } ?>
                    </div>
                </div>
                <div class="col-md-6 col-xs-12">
                    <div class="tieu-de-breadcrumb">
                        <?php is_array($bread_array) && count($bread_array) > 0 ?>
                        <nav aria-label="breadcrumb">
                            <ol class="breadcrumb" itemscope itemtype="http://schema.org/BreadcrumbList">
                                <?php if (is_array($bread_array) && count($bread_array) > 0) {  ?>
                                    <?php $i = 0;
                                    $n = count($bread_array);
                                    foreach ($bread_array as $v) { ?>
                                        <?php if ($v['title'] != '') {
                                            $i++; ?>
                                            <li class="breadcrumb-item <?php echo ($i == 1) ? 'home' : '' ?>" itemprop="itemListElement" itemscope itemtype="http://schema.org/ListItem" <?php if ($n == $i) echo 'class="last"'; ?>>
                                                <a itemprop="item" href="<?php echo str_replace(".html", "", $v['link']); ?>">
                                                    <span itemprop="name">
                                                        <?php echo ($i == 1) ? '
                                                        <svg width="16" height="14" viewBox="0 0 16 14" fill="none" xmlns="http://www.w3.org/2000/svg">
                                                        <path d="M7.78787 3.63197L2.66688 8.37781V13.4999C2.66688 13.6326 2.7137 13.7598 2.79704 13.8535C2.88039 13.9473 2.99342 14 3.11129 14L6.22383 13.9909C6.3413 13.9903 6.45377 13.9373 6.53664 13.8436C6.6195 13.7499 6.66602 13.6231 6.66601 13.4909V10.4996C6.66601 10.367 6.71284 10.2398 6.79618 10.146C6.87952 10.0522 6.99256 9.99955 7.11042 9.99955H8.88807C9.00593 9.99955 9.11897 10.0522 9.20231 10.146C9.28565 10.2398 9.33248 10.367 9.33248 10.4996V13.4887C9.33229 13.5545 9.34365 13.6197 9.3659 13.6805C9.38816 13.7414 9.42086 13.7967 9.46215 13.8433C9.50343 13.8899 9.55249 13.9269 9.6065 13.9521C9.6605 13.9773 9.71841 13.9903 9.77689 13.9903L12.8883 14C13.0062 14 13.1192 13.9473 13.2026 13.8535C13.2859 13.7598 13.3327 13.6326 13.3327 13.4999V8.37437L8.21284 3.63197C8.15265 3.57738 8.07767 3.54761 8.00036 3.54761C7.92304 3.54761 7.84806 3.57738 7.78787 3.63197ZM15.877 6.85764L13.5549 4.70396V0.375042C13.5549 0.275575 13.5198 0.180181 13.4573 0.109847C13.3948 0.0395133 13.31 0 13.2216 0H11.6662C11.5778 0 11.493 0.0395133 11.4305 0.109847C11.368 0.180181 11.3329 0.275575 11.3329 0.375042V2.64436L8.84612 0.342226C8.60748 0.121257 8.30802 0.00044172 7.99897 0.00044172C7.68991 0.00044172 7.39045 0.121257 7.15181 0.342226L0.120963 6.85764C0.0872117 6.88903 0.0592882 6.92759 0.0387875 6.97113C0.0182869 7.01467 0.00561089 7.06232 0.00148382 7.11137C-0.00264326 7.16042 0.00185948 7.20991 0.0147348 7.257C0.02761 7.30409 0.0486055 7.34787 0.0765215 7.38582L0.7848 8.35468C0.81264 8.39277 0.846884 8.42431 0.88557 8.44749C0.924256 8.47067 0.966626 8.48504 1.01025 8.48977C1.05388 8.4945 1.09791 8.48951 1.13982 8.47507C1.18173 8.46063 1.22069 8.43703 1.25449 8.40563L7.78787 2.35057C7.84806 2.29598 7.92304 2.26621 8.00036 2.26621C8.07767 2.26621 8.15265 2.29598 8.21284 2.35057L14.7465 8.40563C14.7802 8.43704 14.8191 8.46066 14.861 8.47515C14.9028 8.48964 14.9468 8.4947 14.9904 8.49006C15.034 8.48542 15.0764 8.47115 15.1151 8.44808C15.1537 8.42502 15.188 8.3936 15.2159 8.35562L15.9242 7.38676C15.9521 7.34858 15.973 7.30458 15.9857 7.25728C15.9984 7.20999 16.0027 7.16033 15.9983 7.11116C15.9939 7.06199 15.981 7.01428 15.9601 6.97077C15.9393 6.92726 15.911 6.88882 15.877 6.85764Z" fill="#0B2239"/>
                                                        </svg>
                                                        ' : '' ?>
                                                        <?php echo $v['title']; ?></span>
                                                </a>
                                                <meta itemprop="position" content="<?php echo $i; ?>>">
                                            </li>
                                        <?php } ?>
                                    <?php } ?>
                                <?php } ?>
                            </ol>
                        </nav>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
<!-- tieu de end -->

<!-- cart  -->
<div class="main-index">
    <div class="wrap">
        <div class="container-fluid">
            <div class="row">
                <div class="col-sm-12">
                    <div class="tt-page-ctt cart-paget-title tt-pctsp">
                        <?php echo $this->App->t('cart_text_1'); ?><?php echo $this->App->adm_link('lang', 'cart_text_1'); ?>
                    </div>
                    <div class="box-ttvff box-taitro">
                        <?php if ($cart_number <= 0) { ?>

                            <?php echo $this->App->t_a('cart_empty'); ?>

                        <?php } else { ?>
                            <div class="row">
                                <div class="col-sm-12">
                                    <div class="table-responsive">

                                        <table class="uk-margin-remove uk-table uk-table-hover table table-bordered" cellspacing="1">
                                            <thead>
                                                <tr>
                                                    <th width="8%"> </th>
                                                    <th width="8%">Hình ảnh</th>
                                                    <th width="39%">Tên</th>
                                                    <th width="15%">Giá tiền</th>
                                                    <th width="15%">Số lượng</th>
                                                    <th width="15%">Tổng</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <?php $tong = 0;
                                                foreach ($data as $k => $v) { ?>
                                                    <tr class="tr_id" rel="<?php echo $v['id']; ?>" data-price="<?php echo $v['price']; ?>">

                                                        <td>
                                                            <div class="cart-delete">
                                                                <a href="<?php echo DOMAIN; ?>cart/delete/<?php echo $v['id']; ?>"><span class="fa fa-trash"></span>x</a>
                                                            </div>
                                                        </td>

                                                        <td>
                                                            <div class="img cart-img">
                                                                <img src="<?php echo $v['image']; ?>" style="max-width: 36px; height: 32px" />
                                                            </div>
                                                        </td>

                                                        <td>
                                                            <div class="product-list-name">
                                                                <h2><?php echo $v['title']; ?></h2>
                                                            </div>
                                                        </td>

                                                        <td class="uk-text-center uk-price  quantity-content price_tr_id_<?php echo $v['id']; ?>">
                                                            <p><?php echo number_format($v['price']) . ' VNĐ'; ?></p>
                                                        </td>

                                                        <td class="uk-text-center quantity-box">
                                                            <div class="sl-dtproduct quantity-box-item quantity">
                                                                <input type="number" name="quantity" class="quantity input-qty tr_id_<?php echo $v['id'] ?> qty quantity-number" id="sl-add-cart" data-product-id="<?php echo $v['id']; ?>" value="<?php echo $v['quantity']; ?>" step="1" min="1" max="999">
                                                            </div>
                                                        </td>

                                                        <td class="uk-text-center uk-price itemCart-price quantity-content">
                                                            <p class="total-price total_price_tr_id_<?php echo $v['id']; ?>">
                                                                <?php
                                                                $num = $v['price'] * $v['quantity'];
                                                                $tong = $tong + $num;
                                                                echo number_format($num);
                                                                ?>
                                                            </p>
                                                            <span>VNĐ</span>
                                                        </td>
                                                    </tr>
                                                <?php } ?>
                                                <tr>
                                                    <td colspan="5" class="text-uppercase Totalorder">
                                                        <p class="total-order">Total order</p>
                                                    </td>
                                                    <td><span class="price-tong-cong" id="total-cart-price"><span><?php echo number_format($tong); ?></span></span>
                                                        <span>VNĐ</span>
                                                        <input type="hidden" name="cart_sum" class="cart-sum" value="<?php echo $tong ?>">
                                                    </td>
                                                </tr>
                                                <?php
                                                if ($this->Session->check('coupon_price')) {
                                                    $coupon_price = $this->Session->read('coupon_price');
                                                    $tong = $tong - $coupon_price;
                                                ?>
                                                    <tr>
                                                        <td colspan="3"></td>
                                                        <td class="">Giảm giá</td>
                                                        <td><span class="uk-price giamgia"><span><?php echo number_format($coupon_price); ?></span> ₫</span></td>
                                                    </tr>
                                                    <tr>
                                                        <td colspan="3"></td>
                                                        <td class="text-uppercase">Thành tiền</td>
                                                        <td><span class="uk-price thanhtien"><span><?php echo number_format($tong); ?></span> ₫</span></td>
                                                    </tr>
                                                <?php } ?>
                                            </tbody>
                                        </table>
                                    </div>
                                </div>



                                <div class="clearfix"></div>


                                <div class="col-sm-12">
                                    <div class="form-cus">
                                        <div class="wrap">
                                            <div class="row">
                                                <div class="col-sm-12">
                                                    <div class="title">
                                                        <?php echo $this->App->t('cart_text_4'); ?><?php echo $this->App->adm_link('lang', 'cart_text_4'); ?>
                                                    </div>
                                                </div>

                                                <div class="frm-tttk">
                                                    <div class="tttk-infor" uk-grid>
                                                        <form action="<?php echo DOMAIN; ?>cart/payment" method="post" class="frm-tttk form-cart">
                                                            <?php echo $this->Form->create(null, ['class' => 'frm-tttk form-cart']); ?>
                                                            <div class="col-md-7">
                                                                <div class="cart-form-box">
                                                                    <div class="row">
                                                                        <div class="col-sm-12">
                                                                            <div class="tttk-infor-item username">
                                                                                <span><?php echo $this->App->t_a('cart_text_6') ?></span>
                                                                                <input type="text" name="fullname" id="buyer_name" value="<?php if (is_array($user) && count($user)) echo $user['fullname'] ?>" class="uk-input username" value="" placeholder="Nhập họ và tên *" />
                                                                            </div>
                                                                        </div>
                                                                        <div class="col-sm-12">
                                                                            <div class="tttk-infor-item username">
                                                                                <span><?php echo $this->App->t_a('cart_text_7') ?></span>
                                                                                <input type="email" name="email" id="buyer_email" value="<?php if (is_array($user) && count($user)) echo $user['email'] ?>" class="uk-input username" value="" placeholder="Nhập email *" />
                                                                            </div>
                                                                        </div>
                                                                        <div class="col-sm-12">
                                                                            <div class="tttk-infor-item username">
                                                                                <span><?php echo $this->App->t_a('cart_text_8') ?></span>
                                                                                <input type="tel" name="phone" id="buyer_tel" value="<?php if (is_array($user) && count($user)) echo $user['phone'] ?>" class="uk-input username" value="" placeholder="Nhập số điện thoại *" />
                                                                            </div>
                                                                        </div>
                                                                        <div class="col-sm-12">
                                                                            <div class="tttk-infor-item username">
                                                                                <span><?php echo $this->App->t_a('cart_text_9') ?></span>
                                                                                <input type="text" name="address" id="buyer_address" value="<?php if (is_array($user) && count($user)) echo $user['address'] ?>" class="uk-input username" value="" placeholder="Nhập địa chỉ *" />
                                                                            </div>
                                                                        </div>
                                                                        <div class="col-sm-12">
                                                                            <div class="tttk-infor-item tttk-infor-textarea username">
                                                                                <span><?php echo $this->App->t_a('cart_text_10') ?></span>
                                                                                <textarea class="uk-input username" id="buyer_content" name="content" placeholder="Bình luận về sản phẩm..."></textarea>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div class="col-md-5">
                                                                <div class="uk-margin-medium-top text-right form-cart-sbm" style="margin-top: 10px;">
                                                                    <?php echo $this->App->adm_link('lang', 'cart_text_2', 'text_link'); ?>
                                                                    <?php echo $this->App->adm_link('lang', 'cart_text_3'); ?>
                                                                    <div class="row">
                                                                        <div class="col-md-6">
                                                                            <a href="<?php echo $this->App->t('cart_text_2_link') ?>">
                                                                                <button type="button" class="pull-left continue-buy"><?php echo $this->App->t('cart_text_2') ?></button>
                                                                            </a>
                                                                        </div>
                                                                        <div class="col-md-6">
                                                                            <button type="submit" name="" class="buy-forsure btn-buy-order btn-xndh btn-muahang pull-right"><?php echo $this->App->t('cart_text_3'); ?> </button>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </form>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        <?php } ?>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
<!-- cart end -->