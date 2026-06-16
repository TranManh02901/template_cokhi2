<?php echo $this->element('side_banner'); ?>

<div class="detail-div">
    <div class="wrap">
        <div class="container-fluid">
            <?php echo $this->App->img($data['News']['image'], ['class'  => 'thumb', 'alt' => 'detail']); ?>
            <div class="row">
                <div class="col-sm-12">
                    <div class="blog-detail">
                        <div class="content">
                            <?php echo $this->App->t('content', $data['News']) ?>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>