from django.contrib import admin
from .models import (
    Categories, Subcategory, Production, Products,
    Variants, Stocks, Roles, Users, Orders, OrderItems
)


class OrderItemInline(admin.TabularInline):
    model = OrderItems
    extra = 1


@admin.register(Orders)
class OrderAdmin(admin.ModelAdmin):
    list_display = ('id', 'order_date', 'user', 'get_total_sum')
    list_display_links = ('id', 'order_date')
    list_filter = ('order_date', 'user')
    search_fields = ('id', 'user__surname', 'user__first_name', 'user__second_name')
    inlines = [OrderItemInline]

    @admin.display(description='Итоговая сумма (руб.)')
    def get_total_sum(self, obj):
        items = OrderItems.objects.filter(order=obj)
        return round(sum((i.quantity or 0) * (i.price_for_unit or 0) for i in items), 2)


@admin.register(Products)
class ProductAdmin(admin.ModelAdmin):
    list_display = ('id', 'article', 'category', 'production', 'product_name', 'price')
    search_fields = ('product_name', 'article', 'description')
    list_filter = ('category', 'production')


@admin.register(Stocks)
class StockAdmin(admin.ModelAdmin):
    list_display = ('id', 'product', 'variant', 'quantity_for_order')
    search_fields = ('product__product_name',)


admin.site.register(Categories)
admin.site.register(Subcategory)
admin.site.register(Production)
admin.site.register(Variants)
admin.site.register(Roles)
admin.site.register(Users)
admin.site.register(OrderItems)
