from django.shortcuts import render, redirect
from django.db.models import Q
from .models import Products, Stocks, OrderItems, Orders, Users, Categories


def get_price(card):
    return card['price']


def catalog_view(request):
    user_name = request.session.get('user_name')
    products = Products.objects.all()
    categories = Categories.objects.all()

    search = request.GET.get('search', '').strip()
    cat_id_str = request.GET.get('category', '0')
    cat_id = int(cat_id_str) if cat_id_str.isdigit() else 0
    sort = request.GET.get('sort', '')

    cards = []
    for p in products:
        if user_name:
            if cat_id != 0 and p.category_id != cat_id:
                continue
            if search:
                name_text = (p.product_name or '').lower()
                desc_text = (p.description or '').lower()
                if search.lower() not in name_text and search.lower() not in desc_text:
                    continue

        stocks = Stocks.objects.filter(product=p)
        total = 0
        for s in stocks:
            total = total + (s.quantity_for_order or 0)

        orders = OrderItems.objects.filter(product=p)
        was_ordered = False
        for o in orders:
            if o.order and o.order.order_date:
                if '2027-05' in o.order.order_date or '.05.2027' in o.order.order_date:
                    was_ordered = True

        cards.append({
            'id': p.id,
            'production': p.production.production if p.production else '',
            'name': p.product_name,
            'category': p.category.category if p.category else '',
            'material': p.material,
            'image_name': p.image if p.image else 'picture.png',
            'stock_text': 'много' if total > 5 else 'мало',
            'bg_color': '#ff8080' if total <= 3 else '#FFFFFF',
            'price': p.price if was_ordered else round((p.price or 0) * 0.75, 2),
        })

    if user_name:
        if sort == 'asc':
            cards.sort(key=get_price)
        elif sort == 'desc':
            cards.sort(key=get_price, reverse=True)

    return render(request, 'shop/catalog.html', {
        'cards': cards,
        'user_name': user_name,
        'categories': categories,
        'search': search,
        'cat_id': cat_id,
        'sort': sort,
    })


def login_view(request):
    error = ''
    if request.method == 'POST':
        login_text = request.POST.get('login', '').strip()
        user = Users.objects.filter(login=login_text).first()
        if user:
            request.session['user_id'] = user.id
            request.session['user_name'] = f"{user.surname} {user.first_name} {user.second_name}"
            request.session['cart'] = []
            return redirect('catalog')
        error = 'Пользователь с таким логином не найден.'

    return render(request, 'shop/login.html', {'error': error})


def logout_view(request):
    request.session.flush()
    return redirect('catalog')


def product_detail_view(request, product_id):
    user_name = request.session.get('user_name')
    user_id = request.session.get('user_id')
    if not user_name:
        return redirect('login')

    product = Products.objects.filter(id=product_id).first()
    stocks = Stocks.objects.filter(product=product)

    orders = OrderItems.objects.filter(product=product)
    was_ordered = False
    for o in orders:
        if o.order and o.order.order_date:
            if '2027-05' in o.order.order_date or '.05.2027' in o.order.order_date:
                was_ordered = True
    actual_price = product.price if was_ordered else round((product.price or 0) * 0.75, 2)

    cart = request.session.get('cart', [])
    error = ''
    info = ''

    if request.method == 'POST':
        action = request.POST.get('action')

        if action == 'add':
            stock = Stocks.objects.filter(id=request.POST.get('stock_id')).first()
            qty_str = request.POST.get('quantity', '')

            if not qty_str.isdigit() or int(qty_str) <= 0:
                error = 'Введите положительное целое число.'
            elif int(qty_str) > (stock.quantity_for_order or 0):
                error = 'Недостаточно товара на складе.'
            else:
                qty = int(qty_str)
                cart.append({
                    'stock_id': stock.id,
                    'product_id': product.id,
                    'product_name': product.product_name,
                    'variant_id': stock.variant.id,
                    'variant_name': stock.variant.variant,
                    'quantity': qty,
                    'price': actual_price,
                    'subtotal': round(actual_price * qty, 2),
                })
                request.session['cart'] = cart
                info = 'Товар добавлен в заказ.'

        elif action == 'cancel':
            request.session['cart'] = []
            return redirect('catalog')

        elif action == 'confirm':
            order = Orders.objects.create(order_date='2027-06-01', user_id=user_id)
            for item in cart:
                OrderItems.objects.create(
                    order=order,
                    product_id=item['product_id'],
                    variant_id=item['variant_id'],
                    quantity=item['quantity'],
                    price_for_unit=item['price'],
                )
                st = Stocks.objects.filter(id=item['stock_id']).first()
                st.quantity_for_order = st.quantity_for_order - item['quantity']
                st.save()

            request.session['cart'] = []
            return redirect('catalog')

    total_sum = 0
    for item in cart:
        total_sum = total_sum + item['subtotal']

    return render(request, 'shop/product_detail.html', {
        'user_name': user_name,
        'product': product,
        'image_name': product.image if product.image else 'picture.png',
        'actual_price': actual_price,
        'stocks': stocks,
        'cart': cart,
        'total_cart_sum': round(total_sum, 2),
        'error': error,
        'info': info,
    })
