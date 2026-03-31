$(function () {
  const dom = document.getElementById('map');
  if (!dom) {
    console.error('找不到 #map');
    return;
  }

  const chart = echarts.init(dom);
  const $productsBox = $('#products');
  const $productsTitle = $('#products-title');
  const $productsSub = $('#products-sub');
  const $productsList = $('#products-list');

  let currentListRequest = null;
  let currentSearchRequest = null;
  let requestToken = 0;

  function setLoading(isLoading, text) {
    if (!$productsBox.length) return;
    $productsBox.toggleClass('is-loading', !!isLoading);
    if (text) {
      $productsSub.text(text);
    }
  }

  function setTitle(title) {
    if ($productsTitle.length) $productsTitle.text(title || '');
  }

  function renderList(list, contextText) {
    if (!$productsList.length) return;
    if (!list || !list.length) {
      $productsList.html('<div class="help">暂无商品</div>');
      if (contextText) $productsSub.text(contextText);
      return;
    }

    let html = '';
    list.forEach(function (p) {
      html +=
        '<div class="product-row">' +
          '<div class="product-main">' +
            '<div class="product-name"><strong>' + p.name + '</strong></div>' +
            '<div class="product-meta">' +
              '<span class="product-price">￥' + p.price + '</span>' +
              (p.region ? (' <span class="help">[' + p.region + ']</span>') : '') +
            '</div>' +
          '</div>' +
          '<div class="product-actions">' +
            '<span class="qty-wrap">' +
              '<button type="button" class="btn-qty-dec" data-id="' + p.id + '">-</button>' +
              '<input type="text" class="qty-input" value="1" />' +
              '<button type="button" class="btn-qty-inc" data-id="' + p.id + '">+</button>' +
            '</span>' +
            '<button type="button" class="btn-add-cart" data-id="' + p.id + '">加入购物车</button>' +
          '</div>' +
        '</div>';
    });
    if (contextText) $productsSub.text(contextText);
    $productsList.html(html);
  }

  console.log('开始加载本地地图：/map/china.json');

  $.get('/map/china.json')
    .done(function (geoJson) {
      console.log('china.json 加载成功');
      echarts.registerMap('china', geoJson);

      chart.setOption({
        tooltip: { trigger: 'item' },
        series: [{
          type: 'map',
          map: 'china',
          roam: true,
          label: { show: true }
        }]
      });

      chart.on('click', function (params) {
        const province = params.name;
        console.log('点击省份：', province);

        const myToken = ++requestToken;
        setTitle('你点击了：' + province);
        setLoading(true, '正在加载该地区商品...');

        if (currentListRequest && currentListRequest.readyState !== 4) {
          currentListRequest.abort();
        }
        currentListRequest = $.get('/api/products', { region: province })
          .done(function (list) {
            if (myToken !== requestToken) return;
            if (!list || !list.length) {
              renderList([], '该地区暂时没有上架商品');
              setLoading(false);
              return;
            }

            $productsBox.addClass('is-swapping');
            window.requestAnimationFrame(function () {
              renderList(list, '共 ' + list.length + ' 件商品');
              setLoading(false);
              window.requestAnimationFrame(function () {
                $productsBox.removeClass('is-swapping');
              });
            });
          })
          .fail(function (xhr) {
            if (myToken !== requestToken) return;
            console.error('/api/products 请求失败：', xhr.status, xhr.responseText);
            renderList([], '加载商品失败：' + xhr.status);
            setLoading(false);
          });
      });

      // 事件委托：数量加减
      $('#products').on('click', '.btn-qty-inc', function () {
        const $row = $(this).closest('.product-row');
        const $input = $row.find('.qty-input');
        let v = parseInt($input.val(), 10) || 1;
        if (v < 99) v++;
        $input.val(v);
      });

      $('#products').on('click', '.btn-qty-dec', function () {
        const $row = $(this).closest('.product-row');
        const $input = $row.find('.qty-input');
        let v = parseInt($input.val(), 10) || 1;
        if (v > 1) v--;
        $input.val(v);
      });

      // 事件委托：首页商品列表中的“加入购物车”按钮
      $('#products').on('click', '.btn-add-cart', function () {
        const pid = $(this).data('id');
        const $row = $(this).closest('.product-row');
        const qty = parseInt($row.find('.qty-input').val(), 10) || 1;

        $.post('/cart/add', { productId: pid, quantity: qty })
          .done(function (resp) {
            if (resp && resp.success) {
              alert('添加成功');
            } else if (resp && resp.message) {
              // 未登录等情况
              alert(resp.message);
              if (resp.message.indexOf('未登录') !== -1) {
                window.location.href = '/login';
              }
            } else {
              alert('添加失败');
            }
          })
          .fail(function () {
            alert('请求失败，请稍后重试');
          });
      });

      window.addEventListener('resize', () => chart.resize());
    })
    .fail(function (xhr) {
      console.error('加载失败：', xhr.status, xhr.responseText);
      setTitle('全国地图加载失败');
      renderList([], '错误码：' + xhr.status);
    });

  // 顶部搜索框：按商品名搜索
  $('#btn-search').on('click', function () {
    const kw = $('#search-keyword').val().trim();
    if (!kw) {
      setTitle('搜索商品');
      renderList([], '请输入要搜索的商品名称');
      return;
    }
    const myToken = ++requestToken;
    setTitle('搜索：' + kw);
    setLoading(true, '正在搜索...');

    if (currentSearchRequest && currentSearchRequest.readyState !== 4) {
      currentSearchRequest.abort();
    }
    currentSearchRequest = $.get('/api/products/search', { keyword: kw })
      .done(function (list) {
        if (myToken !== requestToken) return;
        if (!list || !list.length) {
          renderList([], '没有找到相关商品');
          setLoading(false);
          return;
        }

        $productsBox.addClass('is-swapping');
        window.requestAnimationFrame(function () {
          renderList(list, '共找到 ' + list.length + ' 件商品');
          setLoading(false);
          window.requestAnimationFrame(function () {
            $productsBox.removeClass('is-swapping');
          });
        });
      })
      .fail(function (xhr) {
        if (myToken !== requestToken) return;
        console.error('/api/products/search 请求失败：', xhr.status, xhr.responseText);
        renderList([], '搜索失败：' + xhr.status);
        setLoading(false);
      });
  });
});
