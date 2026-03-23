from django.contrib import admin
from django.contrib.auth.admin import UserAdmin
from .models import (
    Korisnik, Skijas, Instruktor, Prodavacopreme, Administrator,
    Skijaliste, Staza, Porukaproblema, Cas,
    RezervacijaCasa, Ocena, RezervacijaOpreme,
    ImaOpremu, Oprema
)


# -------------------- KORISNIK --------------------
@admin.register(Korisnik)
class KorisnikAdmin(UserAdmin):
    model = Korisnik
    list_display = ('korisnickoime', 'email', 'is_staff', 'is_superuser', 'is_active')
    list_filter = ('is_staff', 'is_superuser', 'is_active', 'kategorija')
    ordering = ('korisnickoime',)
    search_fields = ('korisnickoime', 'email')

    fieldsets = (
        (None, {'fields': ('korisnickoime', 'email', 'password', 'ime_prezime', 'telefon', 'biografija', 'kategorija')}),
        ('Permissions', {'fields': ('is_staff', 'is_superuser', 'is_active', 'groups', 'user_permissions')}),
        ('Important dates', {'fields': ('last_login',)}),
    )

    add_fieldsets = (
        (None, {
            'classes': ('wide',),
            'fields': ('korisnickoime', 'email', 'password1', 'password2', 'is_staff', 'is_superuser', 'is_active')}
        ),
    )

    # Omogući brisanje
    def has_delete_permission(self, request, obj=None):
        # Ako je korisnik superuser ili administrator
        return request.user.is_superuser or (hasattr(request.user, 'administrator'))



    # -------------------- SKIJAŠ / INSTRUKTOR / PRODAVAC / ADMIN --------------------
    @admin.register(Skijas)
    class SkijasAdmin(admin.ModelAdmin):
        list_display = ("korisnik",)

    @admin.register(Instruktor)
    class InstruktorAdmin(admin.ModelAdmin):
        list_display = ("korisnik",)

    @admin.register(Prodavacopreme)
    class ProdavacopremeAdmin(admin.ModelAdmin):
        list_display = ("korisnik",)

    @admin.register(Administrator)
    class AdministratorAdmin(admin.ModelAdmin):
        list_display = ("korisnik",)

    # -------------------- SKIJALIŠTE I STAZA --------------------
    @admin.register(Skijaliste)
    class SkijalisteAdmin(admin.ModelAdmin):
        list_display = ("idskijaliste", "naziv", "mesto", "brojstaza")
        search_fields = ("naziv", "mesto")

    @admin.register(Staza)
    class StazaAdmin(admin.ModelAdmin):
        list_display = ("idstaza", "skijaliste", "boja", "duzina", "radi")
        list_filter = ("boja", "radi")
        search_fields = ("skijaliste__naziv",)

    # -------------------- ČAS --------------------
    @admin.register(Cas)
    class CasAdmin(admin.ModelAdmin):
        list_display = ("idcas", "datum", "vremepocetka", "vremekraja", "cenacasa", "velicinagrupe", "instruktor",
                        "staza")
        list_filter = ("datum", "instruktor")
        search_fields = ("instruktor__korisnik__korisnickoime", "staza__skijaliste__naziv")

        def has_delete_permission(self, request, obj=None):
            return request.user.is_superuser or (hasattr(request.user, 'administrator'))

    # -------------------- PORUKA PROBLEMA --------------------
    @admin.register(Porukaproblema)
    class PorukaProblemaAdmin(admin.ModelAdmin):
        list_display = ("idporukaproblema", "tipproblema", "status", "korisnik", "administrator")
        list_filter = ("status",)
        search_fields = ("tipproblema", "tekst", "korisnik__korisnickoime")

        def has_change_permission(self, request, obj=None):
            # Administrator može menjati status poruka
            return request.user.is_superuser or (hasattr(request.user, 'administrator'))

        def has_delete_permission(self, request, obj=None):
            # Administrator može brisati poruke ako želiš
            return request.user.is_superuser or (hasattr(request.user, 'administrator'))

    # -------------------- REZERVACIJE --------------------
    @admin.register(RezervacijaCasa)
    class RezervacijaCasaAdmin(admin.ModelAdmin):
        list_display = ("cas", "skijas", "status")
        list_filter = ("status",)
        search_fields = ("skijas__korisnik__korisnickoime", "cas__idcas")

    @admin.register(RezervacijaOpreme)
    class RezervacijaOpremeAdmin(admin.ModelAdmin):
        list_display = ("idrezervacijaopreme", "skijas", "datumpocetka", "datumkraja", "status")
        list_filter = ("status",)
        search_fields = ("skijas__korisnik__korisnickoime",)

    # -------------------- OCENA --------------------
    @admin.register(Ocena)
    class OcenaAdmin(admin.ModelAdmin):
        list_display = ("cas", "skijas", "broj", "komentar")
        list_filter = ("broj",)
        search_fields = ("skijas__korisnik__korisnickoime", "komentar")

    # -------------------- OPREMA --------------------
    @admin.register(Oprema)
    class OpremaAdmin(admin.ModelAdmin):
        list_display = ("idoprema", "naziv", "kolicina", "cenapodanu", "prodavacopreme")
        search_fields = ("naziv",)
        list_filter = ("prodavacopreme",)

    @admin.register(ImaOpremu)
    class ImaOpremuAdmin(admin.ModelAdmin):
        list_display = ("rezervacijaopreme", "oprema")

