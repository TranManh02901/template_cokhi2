<?php if (isset($categories) && is_array($categories) && count($categories) > 0) { ?>
    <div class="mb-menu-box custom-menu custom_menu">
        <div class="mb-menu-div">
            <div class="mb-menu-form">
                <div class="mb-menu-logo">
                    <a href="<?php echo DOMAIN ?>">
                        <?php echo $this->App->img($this->App->t('logo_header'), array('alt' => 'logo')) ?>
                    </a>
                </div>
                <div class="mb-menu-tab">
                    <ul class="tab1-content">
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
                                        <button class="mb-drop collapsed" data-toggle="collapse" data-target="#menu-mb<?php echo $i; ?>">
                                            <svg width='11' height='6'>
                                                <use href='#mb-dropp'></use>
                                            </svg>
                                        </button>
                                    <?php     }      ?>
                                </a>
                                <?php if (isset($child) && is_array($child) && count($child) > 0) { ?>
                                    <ul class="mbmenu-lv2 collapse" id="menu-mb<?php echo $i; ?>">
                                        <?php foreach ($child as $ch) { ?>
                                            <li><a class="link" href="<?php echo $this->App->get_category_link($ch) ?>"><?php echo $this->App->t('title', $ch['Node']) ?></a></li>
                                        <?php     }      ?>
                                    </ul>
                                <?php     }      ?>
                            </li>
                        <?php } ?>
                    </ul>
                </div>
                <div class="mb-menu-search">
                    <form action="" method="GET">
                        <input type="text" hidden name="type" value="product">
                        <input type="text" autocomplete="off" name="s" placeholder="Tìm kiếm">
                        <button class="mb-minisearch-btn" type="submit" aria-label="mb search">
                            <svg width='15' height='15'>
                                <use href='#mbmenu-search'></use>
                            </svg>
                        </button>
                    </form>
                </div>
            </div>

            <button class="mb-mini-close mb_mini_close" type="button" aria-label="mb menu close">
                <svg width="18" height="18" viewBox="0 0 18 18" fill="none" xmlns="http://www.w3.org/2000/svg">
                    <path d="M1 1L17 17" stroke="white" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"></path>
                    <path d="M1 17L17 1" stroke="white" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"></path>
                </svg>
            </button>
        </div>
    </div>
<?php     }      ?>