<template>
  <div>
    <div class="clear"></div>
    <!-- Content

    


    =============================================-->
    <section id="content" style="max-width: 1280px; margin-left: auto; margin-right: auto;">
      <div class="content-wrap">
        <div class="container container3 clearfix" style="max-width: 1200px;">
          <div class="single-product">
            <div class="product" style="max-width:1150px;">
              <div class="row">
                <div class="col-lg-6 col-md-6 col-12">
                  <div class="row">
                    <div
                      id="imageselect"
                      class="col-lg-2 col-md-2 col-2 custom-scrollbar"
                      style="padding:0;overflow-y:auto; overflow-x:hidden; max-height: 360px; padding-left:10px; padding-right:10px; "
                    >
                      <div
                        class="oc-item"
                        style="width:60px; margin-bottom:7px; margin-top: 10px; cursor: pointer;"
                        v-for="(im, imgind) in imagelist"
                        :key="imgind"
                      >
                        <img
                          @click="changeImage(im)"
                          class
                          :src="imagePath(im.image)"
                          alt="Gallery Thumb"
                        />
                      </div>
                    </div>
                    <!--col-2-->
                    <div id="mainimage_wrapper" class="col-lg-10 col-md-10 col-10">
                      <img
                        :src="imagePath(theImage)"
                        id="mainimage"
                        style="width: 100%;"
                        alt="Wintershop Dress"
                      />
                    </div>
                    <!--col-10-->
                  </div>

                  <!-- Product Single - Gallery
                  =============================================-->
                </div>
                <div
                  id="basket_container"
                  style="width: 100px; position:fixed; left: 90%; top: 35%; z-index: 99; cursor:pointer;"
                >
                  <i style="font-size: 60px; color: #cecece; " class="icon-shopping-basket"></i>
                  <div
                    v-if="$store.state.listnumber > 0"
                    style="position: absolute; top: 65%; left: 70%; ;width: 25px; height:25px; border-radius: 15px; background-color: red; color: white; font-size: 12px; padding-top: 3px;"
                  >{{$store.state.listnumber}}</div>
                </div>

                <div
                  class="col-lg-6 col-md-6 col-12 product-desc"
                  style="padding-left:60px; text-align: left;"
                >
                  <div class="row">
                    <div class="col-9">
                      <h3 style="margin-bottom:0;">{{main.name}}</h3>
                    </div>
                  </div>
                  <div class="row">
                    <div class="col-12">
                      <span style="font-size:16px;">ราคา {{ formatPrice(main.rentalPrice) }} บาท</span>
                      <br />
                      <span
                        style="font-size:12px; color:#F0464F; font-weight:bold;"
                      >( ค่าประกันสินค้า {{ formatPrice(main.bail) }} บาท )</span>
                    </div>
                  </div>
                  <div class="line"></div>

                  <span
                    style="font-size: 13px; font-family:'EkkamaiNew' ;"
                    v-html="main.webDescription"
                  ></span>

                  <br />
                  <div class="row">
                    <div class="col-9">
                      <h3 class="theTitle" style="margin-top: 10px; margin-bottom: -2px;">สี</h3>
                    </div>
                    <div class="col-12">
                      <div role="group" aria-label="Basic example">
                        <div
                          :class="{choose: colorSelected === ic}"
                          class="button button-medium button-border button-rounded color-btn"
                          style="flow:left !important; display:inline-block !important; font-family:'Mitr' , 'supermarket' !important; font-size: 14px !important; font-weight: 300"
                          @click="selectColor(ic)"
                          v-for="(ic,colorind) in itemColors"
                          :key="colorind"
                        >{{getColorName(ic)}}</div>
                      </div>
                    </div>
                  </div>
                  <!-- ROW -->
                  <div class="row">
                    <div class="col-12">
                      <h3 class="theTitle" style="margin-bottom: -2px;">ขนาด</h3>
                    </div>
                    <div class="col-12">
                      <div role="group" aria-label="Basic example">
                        <div
                          @click="selectSize(is)"
                          :class="{choose: sizeSelected === is}"
                          class="button button-medium button-border button-rounded nc_size"
                          style="flow:left; display:inline-block; font-family:supermarket; font-size: 14px !important;"
                          v-for="(is,sizeind) in itemSizes"
                          :key="sizeind"
                        >{{is}}</div>
                      </div>
                    </div>
                  </div>
                  <!-- ROW -->
                  <div class="row">
                    <div class="col-12">
                      <h3 class="theTitle" style="margin-top: 10px; margin-bottom: -2px;">สาขา</h3>
                    </div>
                    <div class="col-12">
                      <div role="group" aria-label="Basic example">
                        <div
                          @click="selectBranch(brn)"
                          :class="{choose: branchSelected === brn}"
                          class="button button-medium button-border button-rounded nc_size"
                          style="font-family:supermarket; font-size: 14px !important;"
                          v-for="(brn,brnind) in branchlist"
                          :key="brnind"
                        >{{brn.branchName}}</div>
                      </div>
                    </div>
                  </div>
                  <!-- ROW -->
                  <br />
                  <h3
                    style="margin-top: 5px; margin-bottom: -2px;"
                    class="theTitle"
                  >วันรับและคืนสินค้า</h3>
                  <div class="row">
                    <div class="col-lg-9 col-md-9 col-11">
                      <HotelDatePicker
                        :i18n="$store.state.thai"
                        format="YYYY-MM-DD"
                        startDate="2001-01-01"
                        :startingDateValue="startingDateValue"
                        :endingDateValue="endingDateValue"
                        @check-in-changed="newCheckIn($event)"
                        @check-out-changed="newCheckOut($event)"
                        showYear
                      />
                    </div>
                    <br />

                    <form
                      class="cart nobottommargin clearfix"
                      method="post"
                      enctype="multipart/form-data"
                    >
                      <div class="quantity clearfix"></div>
                    </form>
                  </div>
                  <div class="row" style="margin-top:20px;">
                    <div class="col-lg-3 col-md-3 col-4" style="padding-top:5px;">
                      <select
                        class="form-control"
                        id="exampleFormControlSelect1"
                        v-model="optitemSelected"
                        style="font-size:13px;"
                      >
                        <option value="0">ระบุจำนวน</option>
                        <option v-for="(opt,opt_ind) in optitem" :key="opt_ind">{{opt}}</option>
                      </select>
                    </div>
                    <div class="col-lg-3 col-md-3 col-4" style="padding-left:5px;">
                      <div
                        class="button button-rounded button-green"
                        @click="checkq()"
                      >เช็คคิวสินค้า</div>
                    </div>
                  </div>
                  <!-- VALIDATE INPUT ERROR -->
                  <div class="row" v-show="colorShow">
                    <div
                      class="alert alert-danger col-lg-10 col-md-10 col-10"
                      style="font-size:13px;"
                    >
                      <i class="icon-remove-sign"></i>
                      <strong>โปรดระบุสี</strong>
                    </div>
                  </div>
                  <div class="row" v-show="sizeShow">
                    <div
                      class="alert alert-danger col-lg-10 col-md-10 col-10"
                      style="font-size:13px;"
                    >
                      <i class="icon-remove-sign"></i>
                      <strong>โปรดระบุขนาด</strong>
                    </div>
                  </div>
                  <div class="row" v-show="branchShow">
                    <div
                      class="alert alert-danger col-lg-10 col-md-10 col-10"
                      style="font-size:13px;"
                    >
                      <i class="icon-remove-sign"></i>
                      <strong>โปรดระบุสาขาที่ต้องการรับ</strong>
                    </div>
                  </div>
                  <div class="row" v-show="rentalDateShow">
                    <div
                      class="alert alert-danger col-lg-10 col-md-10 col-10"
                      style="font-size:13px;"
                    >
                      <i class="icon-remove-sign"></i>
                      <strong>โปรดระบุวันรับและคืนสินค้า</strong>
                    </div>
                  </div>
                  <div class="row" v-show="optitemShow">
                    <div
                      class="alert alert-danger col-lg-10 col-md-10 col-10"
                      style="font-size:13px;"
                    >
                      <i class="icon-remove-sign"></i>
                      <strong>โปรดระบุจำนวนสินค้าที่ต้องการ</strong>
                    </div>
                  </div>
                  <div class="row" style="margin-top:20px;">
                    <div
                      class="alert alert-success col-lg-12 col-md-12 col-12"
                      style="font-size: 13px;"
                      v-show="checkq_result === 1"
                    >
                      <i class="icon-smile-beam1"></i>
                      <strong>สินค้ายังมีว่างอยู่ค่ะ !</strong> กดปุ่มด้านล่างเพื่อเพิ่มสินค้าลงตะกร้า
                    </div>
                    <div
                      class="alert alert-danger col-lg-12 col-md-12 col-12"
                      style="font-size: 13px;"
                      v-show="checkq_result === 2"
                    >
                      <i class="icon-sad-tear1"></i>

                      <strong>ขออภัยค่ะ !</strong>
                      {{checkq_message}}
                    </div>
                    <div
                      v-if="checkq_validated === 1"
                      class="button button-medium button-border button-rounded"
                      @click="addToCart()"
                    >
                      <i class="icon-shopping-cart"></i>เพิ่มสินค้าลงตะกร้า
                    </div>
                    <div v-else>
                      <div>
                        <i class="icon-shopping-cart"></i>เพิ่มสินค้าลงตะกร้า
                      </div>
                      <div
                        class="alert alert-info col-lg-12 col-md-12 col-12"
                        style="font-size: 13px;"
                      >
                        <i class="icon-hand-up"></i>
                        <strong>เช็คคิวสินค้า !</strong> ระบุสี ขนาด สาขาที่ต้องการรับ วันรับและคืนสินค้า
                      </div>
                    </div>
                  </div>

                  <br />
                  <!-- <h2 style="margin-top: 5px; margin-bottom: -2px;color: green;">สถานะ : ว่าง</h2> -->

                  <div class="clear"></div>
                  <!-- <div class="line"></div> -->
                </div>
              </div>
            </div>

            <div class="clear"></div>
            <div class="line"></div>

            <div
              class="col_full product_review col-lg-12 col-md-12 col-lg-11"
              style="margin-left: auto; margin-right:auto; text-align: left;"
            >
              <h1 id="review-product" style="padding-left:120px;">ภาพเพิ่มเติม</h1>
              <div v-if="reviews.length > 0" class="product_review">
                <div class="row" v-for="(rev,revind) in reviews" :key="revind">
                  <img
                    :src="getReviewPath(rev.fileName)"
                    class="item_reviewed"
                    style="width: 600px; margin-left: auto; margin-right:auto;"
                  />
                </div>
              </div>
              <div v-else class="product_review">
                <div class="row">
                  <img
                    :src="getFullPath('default_review.jpg')"
                    class="item_reviewed"
                    style="width: 700px; margin-left: auto; margin-right:auto;"
                  />
                </div>
              </div>
            </div>
          </div>
        </div>
        <!-- container container3 clearfix -->
      </div>
      <!-- ontent-wrap -->
    </section>
    <!-- #content end -->
  </div>
</template>
<script>
import myMixins from "@/mixins/myMixins.js";
import store from "@/store.js";
import axios from "axios";

import HotelDatePicker from "vue-hotel-datepicker";

export default {
  mixins: [myMixins],
  data() {
    return {
      ava: "",
      optitem: 10,
      optitemSelected: 0,
      checkq_validated: 0,
      checkq_result: 0,
      checkq_message: "",
      theCheckIn: new Date(),
      theCheckOut: new Date(),
      startingDateValue: new Date(),
      endingDateValue: new Date(),
      colorSelected: "",
      colorShow: false,
      sizeSelected: "",
      sizeShow: false,
      rentalDateShow: false,
      optitemShow: false,
      branchSelected: "",
      branchShow: false,
      items: [],
      baseUrl: "",
      groupid: "",
      colorlist: [],
      branchlist: [],
      itemSizes: [],
      itemColors: [],
      theImage: "",
      main: {},
      reviews: [],
      imagelist: []
    };
  },
  created() {
    this.groupid = this.$route.params.groupid;
    this.getColors();
    this.endingDateValue = this.addDay(new Date(), 1);
    this.theCheckOut = this.addDay(new Date(), 1);
  },

  async mounted() {
    await this.getPosts();
    await this.getReviews();
    await this.getBranch();
    await this.getAllImage();
    this.scrollToTop();

    this.theImage = await this.imagelist[0].image;
    // var getslide = document.getElementById("theslider");
    this.selectColor("B");
  },
  watch: {
    optitemSelected(value) {
      this.checkq_validated = 0;
    },

    colorSelected() {
      this.resetAll();
    },
    sizeSelected() {
      this.resetAll();
    },
    branchSelected() {
      this.resetAll();
    }
  },
  methods: {
    async addToCart() {
      var url =
        store.state.apiUrl + "/api/Nbs4u0m9pehXse/productitem/" + this.ava;
      var prd = await this.getOne(url);

      var detail = {
        orderHeaderId: "",
        flag2: "w",
        mainImage: prd.mainImage, // *** เพิ่มเติม
        name: prd.name, // *** เพิ่มเติม
        branchId: this.branchSelected.branchId,
        productItemId: this.ava,
        code: prd.code,
        reservedQuantity: this.optitemSelected,
        rentalPrice: prd.rentalPrice,
        bail: prd.bail,
        state: true,
        startDate: this.formatDate(this.theCheckIn),
        endDate: this.formatDate(this.theCheckOut),
        createBy: "webuser",
        updateBy: "webuser"
      };

      store.state.cart.push(detail);
      localStorage.setItem("rentalitem", JSON.stringify(store.state.cart));
      var it = JSON.parse(localStorage.getItem("rentalitem"));

      store.state.listnumber = it.length;
    },
    resetAll() {
      this.checkq_validated = 0;
      this.checkq_result = 0;
      this.checkq_message = "";
    },
    async checkq() {
      this.checkq_validated = 0;
      this.colorShow = false;
      this.sizeShow = false;
      this.branchShow = false;
      this.optitemShow = false;
      this.rentalDateShow = false;

      if (
        this.colorSelected === "" ||
        this.colorSelected === null ||
        this.colorSelected === undefined
      ) {
        this.colorShow = true;
      }

      if (
        this.sizeSelected === "" ||
        this.sizeSelected === null ||
        this.sizeSelected === undefined
      ) {
        this.sizeShow = true;
      }

      if (
        this.branchSelected === "" ||
        this.branchSelected === null ||
        this.branchSelected === undefined
      ) {
        this.branchShow = true;
      }

      if (
        this.theCheckIn === "" ||
        this.theCheckIn === null ||
        this.theCheckIn === undefined ||
        this.theCheckOut === "" ||
        this.theCheckOut === null ||
        this.theCheckOut === undefined
      ) {
        this.rentalDateShow = true;
      }

      if (
        this.optitemSelected === "" ||
        this.optitemSelected === null ||
        this.optitemSelected === undefined ||
        this.optitemSelected === 0
      ) {
        this.optitemShow = true;
      }

      if (
        !this.colorSelected ||
        !this.sizeSelected ||
        !this.branchSelected ||
        !this.optitemSelected ||
        this.rentalDateShow
      ) {
        return;
      }

      var fil = this.items.filter(
        x =>
          x.size === this.sizeSelected.toString() &&
          x.color === this.colorSelected.toString()
      );

      // There is an ITEM in combination SIZE and COLOR
      // มีสินค้าหลัง filter ด้วย สีและขนาด
      if (fil.length >= 1) {
        var ci = [
          {
            productItemId: fil[0].productItemId,
            pickupDate: this.formatDate(this.theCheckIn),
            returnDate: this.formatDate(this.theCheckOut),
            branchId: this.branchSelected.branchId,
            qty: this.optitemSelected
          }
        ];

        var res = null;
        try {
          res = await axios.post(
            // "https://wintershop-online.com/api/orderdetail/checkq",
            store.state.apiUrl + "/api/orderdetail/checkq",

            ci
          );
        } catch (err) {
          res = null;
        }

        if (res !== null) {
          if (res.data.length > 0) {
            if (res.data[0].result === 1) {
              this.checkq_validated = 1;
              this.checkq_result = 1;
              this.ava = res.data[0].productItemId;
              //  สินค้ามีให้เช่าได้
            } else {
              this.checkq_validated = 0;
              this.checkq_result = 2;
              this.ava = "";
              //  สินค้ามีไม่พอ
            }
            this.checkq_message = res.data[0].desc;
          } else {
            this.ava = "";
          }
        }
      } else {
        this.checkq_result = 2;
        this.checkq_message = "สินค้าหมดขั่วคราว";
        this.ava = "";
      }

      //
    },
    newCheckIn: function(newDate) {
      this.theCheckIn = newDate;
    },
    newCheckOut: function(newDate) {
      this.theCheckOut = newDate;
    },
    scrollToTop() {
      window.scrollTo(0, 0);
    },
    async getAllImage() {
      for (var i = 0; i < this.items.length; i++) {
        var co = this.imagelist.filter(x => x.color === this.items[i].color);
        if (
          co.length === 0 &&
          (this.items[i].mainImage !== null ||
            this.items[i].mainImage !== undefined ||
            this.items[i].mainImage !== "")
        ) {
          var obj = {
            image: this.items[i].mainImage,
            color: this.items[i].color
          };

          this.imagelist.push(obj);
        }
      }
    },

    getColorName(code) {
      var res = this.colorlist.find(c => c.code === code);
      if (res === undefined || res === null) {
        return "ไม่ระบุ";
      } else {
        return res.description;
      }
    },

    formatPrice(value) {
      value = this.convertToNum(value);
      var amount = isNaN(value) ? 0 : value;

      return amount.toString().replace(/(\d)(?=(\d{3})+(?!\d))/g, "$1,");
    },
    convertToNum(value) {
      if (typeof value === "string") {
        value = Number(value.replace(",", ""));
      }
      if (isNaN(value)) {
        value = 0;
      }
      return value;
    },
    changeImage(list) {
      this.theImage = list.image;
      this.selectColor(list.color);
    },
    selectSize(size) {
      this.sizeSelected = size;
    },
    selectColor(color) {
      var have = this.imagelist.find(x => x.color === color);

      this.colorSelected = color;

      this.theImage = have.image;
    },
    selectBranch(brn) {
      this.branchSelected = brn;
    },
    onlyUnique(value, index, self) {
      return self.indexOf(value) === index;
    },

    getColors() {
      axios.get("https://wintershop-online.com/api/color").then(response => {
        this.colorlist = response.data;
      });
    },
    getBranch() {
      axios.get("https://wintershop-online.com/api/branch").then(response => {
        this.branchlist = response.data;
      });
    },
    async getReviews() {
      var response = await axios.get(
        "https://wintershop-online.com/api/reviewimage/" + this.groupid
      );

      this.reviews = await response.data;
    },
    async getPosts() {
      //   let url = buildUrl();
      var response = await axios.post(
       store.state.apiUrl +  "/web-api/web/groupone"
           , {t1: this.groupid}, store.state.apiHeader
      );

      this.items = await response.data;
      this.itemSizes = await response.data.map(x => x.size);

      // Make it unique array
      this.itemSizes = await this.itemSizes.filter(this.onlyUnique);

      this.itemColors = await response.data.map(x => x.color);

      // Make it unique array
      this.itemColors = await this.itemColors.filter(this.onlyUnique);

      var mainres = await axios.get(
        "https://wintershop-online.com/api/productitem/" + this.groupid
      );
      this.main = await mainres.data;
    },
    imagePath(mainImage) {
      if (mainImage === undefined || mainImage === null || mainImage === "") {
        return "https://wintershop-online.com/webimage/defaultimage.png";
      } else {
        return "https://wintershop-online.com/webimage/item/" + mainImage;
      }
    },
    getReviewPath(mainImage) {
      if (mainImage === undefined || mainImage === null || mainImage === "") {
        return "https://wintershop-online.com/webimage/defaultimage.png";
      } else {
        return "https://wintershop-online.com/webimage/review/" + mainImage;
      }
    }
  },
  components: {
    HotelDatePicker
  }
};
</script>
 
<style >
.con-vs-popup .vs-popup .datepicker__month-day {
  visibility: visible;
  text-align: center;
  margin: 0;
  border: 0;
  height: 25px;
  padding-top: 5px !important;
  vertical-align: middle;
}

.notChoose {
  color: #444;
  background-color: white;
}

.choose {
  color: white !important;
  background-color: #444 !important;
}

.custom-scrollbar::-webkit-scrollbar {
  width: 3px;
}
.custom-scrollbar::-webkit-scrollbar-track {
  background: #fff;
  border-radius: 10px;
}
.custom-scrollbar::-webkit-scrollbar-thumb {
  background: #d8d8d8a8;
  border-radius: 10px;
  box-shadow: 0 0 6px rgba(0, 0, 0, 0.5);
}

.button.button-border {
  border: 1px solid #c7c7c7;
  background-color: transparent;
  color: #333;
  line-height: 36px;
  font-weight: 700;
  font-size: 12px;
  text-shadow: none;
}
.product-desc {
  font-family: "Mitr", sans-serif !important;
}
.nc_size {
  border: 1px solid #c7c7c7;
  background-color: white;
}
.c_size {
  border: 1px solid #c7c7c7;
  background-color: #333;
}

.button-medium {
  font-family: "Mitr", "supermarket" !important;
  font-size: 14px !important;
  font-weight: 300 !important;
}

/************* VUE HOTEL DATEPICKUP **************/
@media screen and (min-width: 768px) {
  .datepicker__months {
    /* FONT-WEIGHT: 100; */
    width: 500px !important;
  }
}
.con-vs-popup .vs-popup .datepicker__month-day {
  visibility: visible;
  text-align: center;
  margin: 0;
  border: 0;
  height: 25px;
  padding-top: 5px !important;
  vertical-align: middle;
}

.con-vs-popup .vs-popup .datepicker {
  left: -285px;
  padding: 0 10px;
  z-index: 999 !important;
}

.datepicker__input {
  font-size: 12px !important;
  line-height: 4 !important;
  padding: 4px 25px 2px !important;
}

.con-vs-popup .vs-popup {
  width: 750px;
}

.datepicker.datepicker--closed {
  display: none;
}
/* .con-vs-popup .vs-popup .datepicker__inner {
  padding: 0;
  float: left;
  padding-bottom: 5px;
} */

.con-vs-popup .vs-popup .datepicker__month-day {
  visibility: visible;
  text-align: center;
  margin: 0;
  border: 0;
  height: 25px;
  padding-top: 5px !important;
  vertical-align: middle;
}

.con-vs-popup .vs-popup .datepicker__week-row {
  border-bottom: 5px solid #fff;
  height: 20px;
}
.con-vs-popup .vs-popup .datepicker {
  left: -285px !important;
  padding: 0 10px;
  z-index: 999 !important;
}

.zoomimage {
  width: 400px;
}
.datepicker__tooltip {
  display: none !important;
}

.demo-alignment {
  vertical-align: middle;
}

.datepicker__tooltip {
  display: none;
}
@media only screen and (max-width: 900px) {
  .product-desc {
    margin-top: 20px !important;
  }
  #imageselect {
    padding-left: 20px !important;
    padding-right: 0 !important;
  }
}
@media only screen and (max-width: 578px) {
  #review-product {
    padding-left: 20px !important;
  }
  .alert-info {
    font-size: 12px !important;
  }
  .product {
    max-width: 578px !important;
    height: fit-content !important;
  }
  .product-desc {
    max-width: 520px !important;
    margin-top: 20px !important;
    padding-left: 40px !important;
  }
  #imageselect {
    padding-left: 20px !important;
    padding-right: 0 !important;
  }
  #mainimage_wrapper {
    text-align: left !important;
    padding-left: 20px !important;
  }
  #mainimage {
    max-width: 95% !important;
  }
  .oc-item {
    margin-right: 60px !important;
  }

  .container {
    padding-left: 0 !important;
    padding-right: 0 !important;
  }
  .product_review {
    padding-left: 20 !important;
    padding-right: 20 !important;
  }
  .item_reviewed {
    max-width: 300px !important;
  }
  .image_fade {
    width: 100% !important;
  }
  .dis_btn {
    position: relative;
    cursor: pointer;
    outline: none;
    white-space: nowrap;
    margin: 5px;
    padding: 0 22px;
    font-size: 14px;
    height: 40px;
    line-height: 40px;
    background-color: #909392;
    color: #fff;
    font-weight: 700;
    text-transform: uppercase;
    letter-spacing: 1px;
    text-shadow: 1px 1px 1px rgba(0, 0, 0, 0.2);
    font-family: Mitr !important;
    font-size: 14px !important;
    font-weight: 300 !important;
    line-height: 42px;
    transition: all 0.2s ease-in-out;
    border-radius: 3px;
    padding: 0 26px;
    border: 2px solid #444 !important;
    color: #333;
    line-height: 36px;
    font-weight: 700;
    text-shadow: none;
  }
}
</style>