<?php
// pr($data);
// die;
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
                        <span itemprop="name">Thống kê hoa hồng được nhận</span>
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
                                Thống kê hoa hồng Cộng tác viên
                            </h2>
                            <div class="table-mobile">
                                <table class="type-1">
                                    <tr>
                                        <th style="width: 5%;" class="text-center">STT</th>
                                        <th style="width: 30%;" class="text-center">Người mua</th>
                                        <th>Giá trị</th>
                                        <th>% hoa hồng</th>
                                        <th>Thực lĩnh</th>
                                        <th>Ngày vào sổ</th>
                                    </tr>
                                    <?php if (isset($data) && count($data)) { ?>
                                        <?php $i = 0; ?>
                                        <?php foreach ($data as $v) { ?>
                                            <?php $i++; ?>
                                            <tr>
                                                <td class="text-center"><?php echo $i; ?></td>
                                                <td><?php echo $v['Commission']['child_name']; ?></td>
                                                <td><?php echo number_format($v['Commission']['price']); ?></td>
                                                <td><?php echo $v['Commission']['percent']; ?></td>
                                                <td><?php echo number_format($v['Commission']['commission_price']); ?></td>
                                                <td><?php echo date('d-m-Y', $v['Commission']['created']); ?></td>
                                            </tr>
                                        <?php } ?>
                                    <?php } else { ?>
                                        <tr>
                                            <td colspan="6" style="text-align: center;">No data</td>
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