// Basic map click handler placeholder
function loadProductsByRegion(region) {
    $.get('/api/products', {region}, function (data) {
        const container = $('#products');
        container.empty();
        data.forEach(item => {
            container.append(`<div>${item.name} - ￥${item.price}</div>`);
        });
    });
}


