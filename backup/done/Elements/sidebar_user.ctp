<?php
$c_url = '';
if (isset($current_url)) {
    $c_url = $current_url;
}
?>

<?php


    $explode_fullname = !empty($user['fullname']) ? explode(' ', $user['fullname']) : ['User'];
    $last_name = $explode_fullname[count($explode_fullname) - 1];
    $avt = substr($last_name, 0, 1);
    
?>

<div class="sibar-dashboard">
    <div class="user">
        <div class="avatar">
            <div class="avt-name"><?php echo $avt; ?></div>
        </div>
        <div class="info">
            <p class="name"><?php echo $user['fullname']; ?></p>
            <p class="point">Thành viên</p>
        </div>
        <div class="clear"></div>
    </div>
    <ul>
        <li <?php if ($c_url == 'user/user_dashboard') echo 'class="active"'; ?>>
            <img src="/img/user2.svg" alt="#">
            <a href="<?php echo DOMAIN ?>user/dashboard" title="Thông tin tài khoản">Thông tin tài khoản</a>
        </li>
        <li <?php if ($c_url == 'user/user_dashboard') echo 'class="active"'; ?>>
            <img src="/img/history.svg" alt="#">
            <a href="<?php echo DOMAIN ?>user/products" title="Thông tin tài khoản">Lịch sử mua hàng</a>
        </li>
        <?php /*
        <li <?php if ($c_url == 'user/user_history') echo 'class="active"'; ?>>
        <img src="/img/history.svg" alt="#">
        <a href="<?php echo DOMAIN ?>user/history" title="Lịch sử mua hàng">Lịch sử thanh toán</a>
        </li>
        <li <?php if ($c_url == 'user/user_refs') echo 'class="active"'; ?>>
            <img src="/img/thong-ke.svg" alt="#">
            <a href="<?php echo DOMAIN ?>user/refs" title="Thông tin tài khoản">Cộng tác viên</a>
        </li>
        <li <?php if ($c_url == 'user/user_commission') echo 'class="active"'; ?>>
            <img src="/img/thong-ke.svg" alt="#">
            <a href="<?php echo DOMAIN ?>user/commission" title="Thông tin tài khoản">Hoa hồng bán hàng</a>
        </li>
        */ ?>
        <li <?php if ($_SERVER['REQUEST_URI'] == '/user/pass') echo 'class="active"'; ?>>
            <img src="/img/change-password.svg" alt="#">
            <a href="<?php echo DOMAIN ?>user/change_pass">Đổi mật khẩu</a>
        </li>
        <li>
            <img src="<?php echo DOMAIN ?>img/logout.svg" alt="#">
            <a href="/logout">Đăng xuất</a>
        </li>
    </ul>
</div>