<?php
if (isset($_GET['dev']) && $_GET['dev'] == 1) {
    pr($data);
    die;
}
?>

<div id="breadcrumb">
  
        <div class="container-fluid">
            <div class="row">
                <ol itemscope itemtype="http://schema.org/BreadcrumbList">
                    
                    <li itemprop="itemListElement" itemscope itemtype="http://schema.org/ListItem">
                        <a itemprop="item" href="<?php echo DOMAIN; ?>">
                            <span itemprop="name">Trang chủ</span>
                        </a>  
                    </li>
                    <a itemprop="item" href="javascript:;" title="">
                        <span itemprop="name">Cộng tác viên</span>
                    </a>  
  
                </ol>
            </div>
        </div>
   
</div>

<div class="dashboard space-list">
    <div class="wrap">
        <div class="container-fluid">
            <div class="row">
                <div class="col-sm-3">
                    <?php echo $this->element('sidebar-user'); ?>
                </div>

                <div class="col-sm-9">
                    <div class="tab-info">
                        <div class="info-inner">
                            <h2 class="title">
                                Danh sách khách hàng
                            </h2>
                            <div>
                                Link bán hàng của bạn: <strong id="ref_link_text"><?php echo DOMAIN . 'register?r=' . $user['id']; ?></strong>
                            </div>
                            <div style="padding: 20px 0">
                                <button type="button" id="get_link_ref" class="dashboard-button">Sao chép link</button>
                            </div>
                            <div class="table-mobile">
                                <table class="type-3">
                                    <tr>
                                        <th style="width: 1%;text-align:center" class="stt">STT</th>
                                        <th class="text-center">Tên</th>
                                        <th>Ngày đăng ký</th>
                                    </tr>
                                    <?php if (isset($data) && count($data) > 0) { ?>
                                        <?php $i = 0; ?>
                                        <?php foreach ($data as $v) { ?>
                                            <?php $i++; ?>
                                            <tr>
                                                <td class="stt text-center"><?php echo $i; ?></td>
                                                <td class="name"><?php echo $v['Customer']['fullname'] ?></td>
                                                <td><?php echo date('d-m-Y', $v['Customer']['created']); ?></td>
                                            </tr>
                                        <?php } ?>
                                    <?php } else { ?>
                                        <tr>
                                            <td colspan="3">
                                                Bạn chưa mời người nào? Hãy chia sẻ đường dẫn đăng ký của bạn đến nhiều người hơn
                                            </td>
                                        </tr>
                                    <?php } ?>
                                </table>
                            </div>
                            <div class="paginations">
                                <ul>
                                    <?php
                                    $first = $this->Paginator->first('<');
                                    $last = $this->Paginator->last('>');
                                    $pages = $this->Paginator->numbers();
                                    echo str_replace('/page:', '?page=', $first);
                                    echo str_replace('/page:', '?page=', $pages);
                                    echo str_replace('/page:', '?page=', $last);
                                    ?>
                                </ul>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>