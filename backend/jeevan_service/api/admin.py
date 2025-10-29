from django.contrib import admin
from django.contrib.auth.models import Group, User
from django.utils.translation import gettext_lazy

from api.models.users import Users;

admin.site.site_title = gettext_lazy('Jeevan Connect admin')
admin.site.site_header = gettext_lazy('Jeevan Connect administration')
admin.site.index_title = gettext_lazy('Jeevan Connect Admin')

admin.site.register(Users)
admin.site.unregister(User)
admin.site.unregister(Group)