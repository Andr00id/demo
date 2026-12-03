# This is an auto-generated Django model module.
# You'll have to do the following manually to clean this up:
#   * Rearrange models' order
#   * Make sure each model has one field with primary_key=True
#   * Make sure each ForeignKey and OneToOneField has `on_delete` set to the desired behavior
#   * Remove `managed = False` lines if you wish to allow Django to create, modify, and delete the table
# Feel free to rename the models, but don't rename db_table values or field names.
from django.db import models


class Categories(models.Model):
    category = models.TextField(blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'categories'


class OrderItems(models.Model):
    order = models.ForeignKey('Orders', models.DO_NOTHING, blank=True, null=True)
    product = models.ForeignKey('Products', models.DO_NOTHING, blank=True, null=True)
    variant = models.ForeignKey('Variants', models.DO_NOTHING, blank=True, null=True)
    quantity = models.IntegerField(blank=True, null=True)
    price_for_unit = models.FloatField(blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'order_items'


class Orders(models.Model):
    order_date = models.TextField(blank=True, null=True)
    user = models.ForeignKey('Users', models.DO_NOTHING, blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'orders'


class Production(models.Model):
    production = models.TextField(blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'production'


class Products(models.Model):
    article = models.TextField(blank=True, null=True)
    category = models.ForeignKey(Categories, models.DO_NOTHING, blank=True, null=True)
    subcategory = models.ForeignKey('Subcategory', models.DO_NOTHING, blank=True, null=True)
    image = models.TextField(blank=True, null=True)
    product_name = models.TextField(blank=True, null=True)
    production = models.ForeignKey(Production, models.DO_NOTHING, blank=True, null=True)
    description = models.TextField(blank=True, null=True)
    material = models.TextField(blank=True, null=True)
    price = models.IntegerField(blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'products'


class Roles(models.Model):
    role = models.TextField(blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'roles'


class Stocks(models.Model):
    product = models.ForeignKey(Products, models.DO_NOTHING, blank=True, null=True)
    variant = models.ForeignKey('Variants', models.DO_NOTHING, blank=True, null=True)
    quantity_for_order = models.IntegerField(blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'stocks'


class Subcategory(models.Model):
    subcategory = models.TextField(blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'subcategory'


class Users(models.Model):
    surname = models.TextField(blank=True, null=True)
    first_name = models.TextField(blank=True, null=True)
    second_name = models.TextField(blank=True, null=True)
    login = models.TextField(blank=True, null=True)
    role = models.ForeignKey(Roles, models.DO_NOTHING, blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'users'


class Variants(models.Model):
    variant = models.TextField(blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'variants'
