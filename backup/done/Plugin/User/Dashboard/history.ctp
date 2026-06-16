<div class="header-dashboard">
    <div class="wrap">
        <div class="container-fluid">
            <div class="row">
                <div class="logo">
                    <a class="logo-dashboard" href="<?php echo DOMAIN; ?>" title="<?php echo $settings['title']; ?>">
                        <?php echo $this->App->img(BLANK_IMAGE, ['alt' => $settings['title'], 'data-src' => $this->App->t('header_text_3')]) ?>
                    </a>
                    <?php echo $this->App->adm_link('lang', 'header_text_3', 'image'); ?>
                </div>
            </div>
        </div>
    </div>
</div>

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
                        <span itemprop="name">Lịch sử mua hàng</span>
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
                                Lịch sử mua hàng
                            </h2>
                            <div class="table-mobile">
                                <table class="type-3">
                                    <tr>
                                        <th class="" style="width: 1%;text-align:center">STT</th>
                                        <th class="text-center" style="width: 25%;">Tên sản phẩm</th>
                                        <th>Đơn giá</th>
                                        <th>Số lượng mua</th>
                                        <th>Tổng đơn hàng</th>
                                        <th>Hình thức thanh toán</th>
                                        <th>Ngày mua</th>
                                        <th>Trạng thái</th>
                                    </tr>
                                    <?php if (isset($data) && count($data) > 0) { ?>
                                        <?php $i = 0; ?>
                                        <?php foreach ($data as $v) { ?>
                                            <?php $i++; ?>
                                            <tr>
                                                <td class="stt"><?php echo $i; ?></td>
                                                <td class="name"><?php echo $v['Order']['title'] ?></td>
                                                <td><?php echo number_format($v['Order']['price']); ?></td>
                                                <td><?php echo $v['Order']['quanity'] ?></td>
                                                <td><?php $sum = (int)$v['Order']['quanity'] * (int) $v['Order']['price'] ; echo number_format((int) $sum ) ?></td>
                                                <td><?php echo $v['Order']['thanhtoan'] ?></td>
                                                <td><?php echo date('d-m-Y', $v['Order']['created']); ?></td>
                                                <td><?php echo $order_status[$v['Order']['bill_status']] ?></td>
                                            </tr>
                                        <?php } ?>
                                    <?php } else { ?>
                                        <tr>
                                            <td colspan="8">
                                                Lịch sử mua hàng trống!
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