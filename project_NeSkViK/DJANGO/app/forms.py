from django import forms
from .models import Cas,Korisnik,Ocena,Oprema
from django import forms
from django.contrib.auth import authenticate
from django.core.validators import RegexValidator
from django.contrib.auth.password_validation import validate_password
from django.core.exceptions import ValidationError
import os
from django.conf import settings


phone_validator = RegexValidator(
    regex=r'^\+?\d{8,11}$',
    message='Telefon mora sadržati samo cifre (i opcionalno +) i imati između 8 i 11 cifara.'
)

class KorisnikRegistrationForm(forms.ModelForm):
    """
        Forma za registraciju korisnika (skijaš, instruktor ili prodavac).

        Polja:
            - korisnickoime: jedinstveno korisničko ime
            - ime_prezime: puno ime korisnika
            - email: jedinstvena email adresa
            - telefon: broj telefona, validira se RegexValidator-om
            - lozinka: lozinka korisnika (5-8 karaktera)
            - potvrda_lozinke: potvrda lozinke
            - kategorija: tip korisnika (Skijaš, Instruktor, Prodavac)

        Validacije:
            - Jedinstvenost korisničkog imena i email-a
            - Lozinka i potvrda lozinke moraju se poklapati
            - Telefon mora imati 8-11 cifara i opcionalno +

        Widgeti:
            - Bootstrap klase za bolji UI
    """
    lozinka = forms.CharField(
        label="Lozinka",
        widget=forms.PasswordInput(attrs={"placeholder": "Unesite lozinku", "class": "form-control","required": "true"}),
        min_length=5,
        max_length=8,
        help_text="Lozinka mora imati 5-8 karaktera."
    )
    potvrda_lozinke = forms.CharField(
        label="Ponovite lozinku",
        widget=forms.PasswordInput(attrs={"placeholder": "Ponovite lozinku", "class": "form-control","required": "true"})
    )
    telefon = forms.CharField(
        label="Broj telefona",
        validators=[phone_validator],
        widget=forms.TextInput(attrs={"placeholder": "Unesite broj telefona", "class": "form-control"})
    )
    kategorija = forms.ChoiceField(
        label="Kategorija",
        choices=Korisnik.KATEGORIJE,
        widget=forms.Select(attrs={"class": "form-select", "required": True})
    )
    class Meta:
        model = Korisnik
        fields = ["korisnickoime", "ime_prezime", "email", "telefon", "lozinka"]

    def clean_korisnickoime(self):
        korisnickoime = self.cleaned_data.get("korisnickoime")
        if Korisnik.objects.filter(korisnickoime=korisnickoime).exists():
            raise forms.ValidationError("Korisničko ime već postoji.")
        return korisnickoime

    def clean_email(self):
        email = self.cleaned_data.get("email")
        if Korisnik.objects.filter(email=email).exists():
            raise forms.ValidationError("Email adresa je već korišćena.")
        return email
    def clean(self):
        cleaned_data = super().clean()
        lozinka = cleaned_data.get("lozinka")
        potvrda_lozinke = cleaned_data.get("potvrda_lozinke")

        if lozinka and potvrda_lozinke and lozinka != potvrda_lozinke:
            self.add_error("potvrda_lozinke", "Lozinke se ne poklapaju.")

        return cleaned_data


class LoginForm(forms.Form):
    """
        Forma za prijavu korisnika.

        Polja:
            - korisnickoime: korisničko ime
            - lozinka: lozinka

        Koristi se za:
            - Autentikaciju korisnika
    """
    korisnickoime = forms.CharField(max_length=45, label="Korisničko ime")
    lozinka = forms.CharField(widget=forms.PasswordInput, label="Lozinka")

class PromenaLozinkeForm(forms.Form):
    """
        Forma za promenu lozinke postojećeg korisnika.

        Polja:
            - username: korisničko ime
            - old_password: stara lozinka
            - new_password: nova lozinka
            - confirm_password: potvrda nove lozinke

        Validacije:
            - Proverava da li korisnik postoji
            - Proverava da li je stara lozinka ispravna
            - Nova lozinka i potvrda moraju biti iste
            - Nova lozinka mora imati:
                - najmanje 8 karaktera
                - veliko slovo
                - broj
                - specijalni karakter
    """
    username = forms.CharField(
        label="Korisničko ime",
        max_length=150,
        widget=forms.TextInput(attrs={'class': 'form-control', 'placeholder': 'Korisničko ime'})
    )
    old_password = forms.CharField(
        label="Stara lozinka",
        widget=forms.PasswordInput(attrs={'class': 'form-control', 'placeholder': 'Stara lozinka'})
    )
    new_password = forms.CharField(
        label="Nova lozinka",
        widget=forms.PasswordInput(attrs={'class': 'form-control', 'placeholder': 'Nova lozinka'})
    )
    confirm_password = forms.CharField(
        label="Potvrdi novu lozinku",
        widget=forms.PasswordInput(attrs={'class': 'form-control', 'placeholder': 'Potvrdi novu lozinku'})
    )

    def clean(self):
        cleaned_data = super().clean()
        korisnickoime = cleaned_data.get("username")
        old_password = cleaned_data.get("old_password")
        new_password = cleaned_data.get("new_password")
        confirm_password = cleaned_data.get("confirm_password")

        user = Korisnik.objects.filter(korisnickoime=korisnickoime).first()
        if not user:
            self.add_error("username", "Korisnik ne postoji.")
        elif not user.check_password(old_password):
            self.add_error("old_password", "Stara lozinka nije ispravna.")

        if new_password and confirm_password and new_password != confirm_password:
            self.add_error("confirm_password", "Lozinke se ne poklapaju.")

        import re
        if new_password and (len(new_password) < 5 or len(new_password) >8 ):
            self.add_error("new_password", "Lozinka mora imati izmedju 5 i 8 karaktera")

        return cleaned_data



class CasForm(forms.ModelForm):
    """
        Forma za kreiranje ili izmenu termina časa.

        Polja:
            - staza: odabrana staza
            - datum: datum časa
            - vremepocetka: vreme početka časa
            - vremekraja: vreme kraja časa
            - cenacasa: cena časa
            - velicinagrupe: veličina grupe
            - opis: opis časa

        Widgeti:
            - Tekstualni inputi sa placeholder-ima i klasama za Bootstrap
            - Select za izbor staze
    """
    class Meta:
        model = Cas
        fields = ['staza','datum', 'vremepocetka', 'vremekraja', 'cenacasa', 'velicinagrupe', 'opis', 'staza']
        labels = {
            'vremepocetka': 'Vreme Pocetka',
            'vremekraja': 'Vreme Kraja',
            'cenacasa' : 'Cena casa',
            'velicinagrupe': 'Velicina grupe',
        }
        widgets = {
            'datum': forms.TextInput(attrs={'class': 'form-control', 'placeholder': 'Datum'}),
            'vremepocetka': forms.TextInput(attrs={'class': 'form-control', 'placeholder': 'Vreme početka'}),
            'vremekraja': forms.TextInput(attrs={'class': 'form-control', 'placeholder': 'Vreme kraja'}),
            'cenacasa': forms.NumberInput(attrs={'class': 'form-control', 'placeholder': 'Cena časa'}),
            'velicinagrupe': forms.NumberInput(attrs={'class': 'form-control', 'placeholder': 'Velicina grupe'}),
            'opis': forms.TextInput(attrs={'class': 'form-control', 'placeholder': 'Opis'}),
            'staza': forms.Select(attrs={'class': 'form-control'}),
        }
class OcenaForm(forms.ModelForm):
    class Meta:
        model = Ocena
        fields = ['broj', 'komentar']
        widgets = {'broj': forms.Select(choices=[(i, str(i)) for i in range(1, 6)], attrs={'class': 'ocena-select form-select'}),
            'komentar': forms.TextInput(attrs={'class': 'form-control', 'id': 'komentar'}),
        }
        labels = {
            'broj': 'Ocena (1-5)',
            'komentar': 'Komentar',
        }


class OpremaForm(forms.ModelForm):
    """
        Forma za dodavanje ili izmenu ski opreme.

        Polja:
            - naziv: naziv opreme
            - kolicina: količina dostupne opreme
            - cenapodanu: cena po danu
            - slika: izbor slike iz statičkog foldera (jpg, jpeg, png)

        Widgeti:
            - Tekstualni i numerički inputi sa placeholder-ima i Bootstrap klasama
            - ChoiceField za izbor slike iz foldera static/slike

        Validacije:
            - Sva polja osim slike su obavezna
    """
    static_path = os.path.join(settings.BASE_DIR, 'static', 'slike')
    image_choices = [(f, f) for f in os.listdir(static_path) if f.lower().endswith(('.jpg', '.jpeg', '.png'))]

    slika = forms.ChoiceField(choices=image_choices, required=False, label="Izaberite sliku")

    class Meta:

        model = Oprema
        fields = ['naziv', 'kolicina', 'cenapodanu', 'slika']
        labels = {
            'naziv': 'Naziv opreme',
            'kolicina': 'Količina',
            'cenapodanu': 'Cena po danu',
        }
        widgets = {
            'naziv': forms.TextInput(attrs={'class': 'form-control', 'placeholder': 'Naziv opreme', 'required': True}),
            'kolicina': forms.NumberInput(attrs={'class': 'form-control', 'placeholder': 'Količina', 'required': True}),
            'cenapodanu': forms.NumberInput(attrs={'class': 'form-control', 'placeholder': 'Cena po danu' , 'required': True}),
        }
