from django.shortcuts import render
from .models import Products, Stocks, OrderItems


def catalog_view(request):
    products = Products.objects.all()
    cards = []

    for p in products:
        stocks = Stocks.objects.filter(product=p)
        total = 0
        for s in stocks:
            total = total + (s.quantity_for_order or 0)

        orders = OrderItems.objects.filter(product=p)
        was_ordered = False
        for o in orders:
            if o.order and o.order.order_date:
                d = o.order.order_date
                if '2027-05' in d or '.05.2027' in d:
                    was_ordered = True

        cards.append({
            'production': p.production.production if p.production else '',
            'name': p.product_name,
            'category': p.category.category if p.category else '',
            'material': p.material,
            'image_name': p.image if p.image else 'picture.png',
            'stock_text': 'много' if total > 5 else 'мало',
            'bg_color': '#ff8080' if total <= 3 else '#FFFFFF',
            'price': p.price if was_ordered else round(p.price * 0.75, 2),
        })

    return render(request, 'shop/catalog.html', {'cards': cards})
