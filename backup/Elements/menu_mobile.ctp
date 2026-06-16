<?php if (isset($categories) && is_array($categories) && count($categories) > 0) { ?>
    <div class="menu-mb-box collapse" id="menu-mb-drop" aria-expanded="true" role="menu">
        <ul class="mb-parent">
            <li><a class="link" href="<?php echo DOMAIN ?>"><?php echo $this->App->t_a('header_text_1') ?></a></li>
            <?php
            $i = 0;
            foreach ($categories as $v) {
                $i++;
                $child = $this->App->get_child_category_of($v);    ?>
                <li>
                    <a class="link" href="<?php
                                            if (isset($child) && is_array($child) && $child != '') {
                                                echo 'javascript:;';
                                            } else {
                                                echo $this->App->get_category_link($v);
                                            } ?>" data-toggle="collapse" data-target="#menu-mb<?php echo $i; ?>">
                        <?php echo $this->App->t('title', $v['Node']) ?>
                        <?php if (isset($child) && is_array($child) && count($child) > 0) { ?>
                            <svg width="15" height="15">
                                <use href='#menu-nav'></use>
                            </svg>
                        <?php     }      ?>
                    </a>
                    <?php if (isset($child) && is_array($child) && count($child) > 0) { ?>
                        <ul class="mb-child collapse" id="menu-mb<?php echo $i; ?>">
                            <?php foreach ($child as $ch) { ?>
                                <li><a class="link" href="<?php echo $this->App->get_category_link($ch) ?>"><?php echo $this->App->t('title', $ch['Node']) ?></a></li>
                            <?php     }      ?>
                        </ul>
                    <?php     }      ?>
                </li>
            <?php } ?>
        </ul>
    </div>
<?php     }      ?>