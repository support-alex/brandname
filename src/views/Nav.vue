<template>
  <!-- Header
  =============================================-->
  <div id="header" class="full-header clearfix">
    <div id="header-wrap">
      <div class="container clearfix">
        <div id="primary-menu-trigger">
          <i class="icon-reorder"></i>
        </div>

        <!-- Logo
        =============================================-->
        <div id="logo" style="padding: 1opx;">
          <a href="home.html" class="standard-logo">
            <img src="images/IconWintershop/lo3_1.png" alt="Wintershop Thailand" />
          </a>
          <a href="home.html" class="retina-logo">
            <img src="images/IconWintershop/lo3_1.png" alt="Wintershop Thailand" />
          </a>
        </div>
        <!-- #logo end -->

        <!-- Primary Navigation
        =============================================-->
        <nav id="primary-menu" class="style-2 with-arrows">
          <ul style="font-family:supermarket !important; font-size:16px;">
            <!-- <li class="current" style="font-family:'supermarket'; font-size:16px;">
              <a href="home.html">
                <div>หน้าหลัก</div>
              </a>
            </li> -->
            <!-- Mega Menu
            =============================================-->
            <li>
              <a href="shop-rental-list.html">
                <div>สินค้าเช่า</div>
              </a>
              <div class="mega-menu-content style-2 clearfix">
                <ul class="mega-menu-column col-lg-6">
                  <li class="mega-menu-title">
                    <a href="shop-rental-list.html?category=ผู้หญิง">
                      <div>ผู้หญิง</div>
                    </a>
                  </li>
                  <li class="mega-menu-title">
                    <a href="shop-rental-list.html?category=ผู้ชาย">
                      <div>ผู้ชาย</div>
                    </a>
                  </li>
                  <li class="mega-menu-title">
                    <a href="shop-rental-list.html?category=กระเป๋า">
                      <div>กระเป๋าเดินทาง</div>
                    </a>
                  </li>
                  <li class="mega-menu-title">
                    <a href="shop-rental-list.html?category=รองเท้า">
                      <div>รองเท้า</div>
                    </a>
                  </li>
                  <li class="mega-menu-title">
                    <a href="shop-rental-list.html?category=อื่นๆ">
                      <div>อื่น ๆ</div>
                    </a>
                  </li>
                  <!-- <li class="mega-menu-title"><a href="#"><div>เด็ก (Coming Soon)</div></a></li> -->
                </ul>
              </div>
            </li>
            <!-- .mega-menu end -->
            <li>
              <a href="shop-rental-list.html">
                <div>สินค้าขาย</div>
              </a>
            </li>
            <!-- .mega-menu end -->
            <li>
              <a href="howtorent.html">
                <div>วิธีเช่า</div>
              </a>
            </li>
            <li>
              <a href="faqs.html">
                <div>ถามตอบ</div>
              </a>
            </li>
            <li>
              <a href="blog.html">
                <div>Blog</div>
              </a>
            </li>
            <!-- <li><a href="#"><div>Blog</div></a></li> -->
            <li>
              <a href="contact.html">
                <div>ติดต่อเรา</div>
              </a>
            </li>
          </ul>
        </nav>
        <!-- #primary-menu end -->
      </div>
    </div>
  </div>
  <!-- #header end -->
</template>
<script>
export default {
  props: ["msg"],
  data() {
    return {
      welcome: "This is your profile"
    };
  },
  methods: {},
  components: {}
};
</script>
 
<style >
</style>