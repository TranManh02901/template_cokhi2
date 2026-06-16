<?php if (isset($categories) && is_array($categories) && count($categories) > 0) { ?>
    <div class="menu-box">
        <ul class="menu-lv1">
            <li><a class="link" href="<?php echo DOMAIN; ?>"><?php echo $this->App->t('header_text_1') ?></a>
                <?php echo $this->App->adm_link('lang', 'header_text_1', 'text'); ?>
            </li>
            <?php foreach ($categories as $v) {
                $child = $this->App->get_child_category_of($v);    ?>
                <li>
                    <a class="link" href="<?php echo $this->App->get_category_link($v) ?>">
                        <?php echo $this->App->t('title', $v['Node']) ?>
                        <?php if (isset($child) && is_array($child) && count($child) > 0) { ?>
                            <svg width="15" height="15">
                                <use href='#menu-nav'></use>
                            </svg>
                        <?php     }      ?>
                    </a>
                    <?php echo $this->App->adm_link('category', $v['Node']['id']); ?>
                    <?php if (isset($child) && is_array($child) && count($child) > 0) { ?>
                        <ul class="menu-lv2">
                            <?php foreach ($child as $c) {      ?>
                                <li><a class="link" href="<?php echo $this->App->get_category_link($c) ?>"><?php echo $this->App->t('title', $c['Node']) ?></a></li>
                                <?php echo $this->App->adm_link('category', $c['Node']['id']); ?>
                            <?php     }      ?>
                        </ul>
                    <?php     }      ?>
                </li>
            <?php     }      ?>
        </ul>
    </div>
<?php     }      ?>