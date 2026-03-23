from django.contrib.auth.models import AbstractBaseUser, PermissionsMixin, BaseUserManager,Group,Permission
from django.db import models



class KorisnikManager(BaseUserManager):
    """
        Custom manager za model Korisnik.

        Metode:
            - create_user(korisnickoime, email, lozinka, **extra_fields):
                Kreira i čuva običnog korisnika sa obaveznim email-om i korisničkim imenom.
            - create_superuser(korisnickoime, email, lozinka, **extra_fields):
                Kreira i čuva superuser-a sa is_staff i is_superuser postavljenim na True.
    """
    def create_user(self, korisnickoime, email, lozinka=None, **extra_fields):
        if not email:
            raise ValueError("Users must have an email address")
        email = self.normalize_email(email)
        user = self.model(korisnickoime=korisnickoime, email=email, **extra_fields)
        user.set_password(lozinka)
        user.save(using=self._db)
        return user

    def create_superuser(self, korisnickoime, email, lozinka=None, **extra_fields):
        extra_fields.setdefault("is_staff", True)
        extra_fields.setdefault("is_superuser", True)
        return self.create_user(korisnickoime, email, lozinka, **extra_fields)


class Korisnik(AbstractBaseUser, PermissionsMixin):
    """
        Model koji predstavlja korisnika sistema.

        Polja:
            - idkorisnik: Primarni ključ.
            - ime_prezime, telefon, email, korisnickoime, biografija.
            - password, last_login, is_active, is_staff, is_superuser.
            - kategorija: tip korisnika (Skijaš, Instruktor, Prodavac).

        Koristi:
            - USERNAME_FIELD = "korisnickoime"
            - REQUIRED_FIELDS = ["email"]
            - objects = KorisnikManager()
    """
    idkorisnik = models.AutoField(db_column='idKorisnik', primary_key=True)
    ime_prezime = models.CharField(db_column='Ime_Prezime', max_length=45, blank=True, null=True)
    telefon = models.CharField(db_column='Telefon', max_length=45, blank=True, null=True)
    email = models.EmailField(max_length=45, unique=True)
    korisnickoime = models.CharField(db_column='KorisnickoIme', max_length=45, unique=True)
    biografija = models.CharField(max_length=45, blank=True, null=True)

    password = models.CharField(max_length=128)
    last_login = models.DateTimeField(blank=True, null=True)


    is_active = models.BooleanField(default=True)
    is_staff = models.BooleanField(default=False)
    is_superuser = models.BooleanField(default=False)

    KATEGORIJE = (
        (1, "Skijaš"),
        (2, "Instruktor"),
        (3, "Prodavac"),
        (4,"Administrator"),
    )
    kategorija = models.PositiveSmallIntegerField(choices=KATEGORIJE, null=True)

    USERNAME_FIELD = "korisnickoime"
    REQUIRED_FIELDS = ["email"] #mozda treba jos da se doda??



    groups = models.ManyToManyField(
        Group,
        verbose_name=('groups'),
        blank=True,
        help_text=(
            'The groups this user belongs to. A user will get all permissions '
            'granted to each of their groups.'
        ),
        related_name="korisnik_set",  # Unique related_name to avoid clashes
        related_query_name="user",
    )

    user_permissions = models.ManyToManyField(
        Permission,
        verbose_name=('user permissions'),
        blank=True,
        help_text=('Specific permissions for this user.'),
        related_name="korisnik_set",  # Unique related_name to avoid clashes
        related_query_name="user",
    )

    objects = KorisnikManager()

    class Meta:
        db_table = 'Korisnik'

class Skijas(models.Model):
    """
        Model koji predstavlja skijaša (tip korisnika).

        Veze:
            - korisnik: OneToOne veza sa Korisnik modelom.

        Koristi se za:
            - Rezervaciju časova
            - Rezervaciju opreme
            - Ocene časova
        """
    korisnik = models.OneToOneField(Korisnik,db_column='Korisnik_idKorisnik', on_delete=models.CASCADE, primary_key=True)

    class Meta:
        db_table = 'Skijas'

class Instruktor(models.Model):
    """
        Model koji predstavlja instruktora (tip korisnika).

        Veze:
            - korisnik: OneToOne veza sa Korisnik modelom.

        Koristi se za:
            - Kreiranje i pregled termina časova
            - Obaveštavanje o rezervacijama
    """
    korisnik = models.OneToOneField(Korisnik, db_column='Korisnik_idKorisnik', on_delete=models.CASCADE, primary_key=True)

    class Meta:
        db_table = 'Instruktor'

class Prodavacopreme(models.Model):
    """
        Model koji predstavlja prodavca ski opreme (tip korisnika).

        Veze:
            - korisnik: OneToOne veza sa Korisnik modelom.

        Koristi se za:
            - Upravljanje opremom i pregled rezervacija opreme
    """
    korisnik = models.OneToOneField(Korisnik, db_column='Korisnik_idKorisnik', on_delete=models.CASCADE, primary_key=True)

    class Meta:
        db_table = 'ProdavacOpreme'

class Administrator(models.Model):
    """
        Model koji predstavlja administratora sistema.

        Veze:
            - korisnik: OneToOne veza sa Korisnik modelom.
            - kategorija: tip administratora (opciono)

        Koristi se za:
            - Primanje poruka problema od korisnika
            - Upravljanje sadržajem i korisnicima
    """
    korisnik = models.OneToOneField(Korisnik, db_column='Korisnik_idKorisnik', on_delete=models.CASCADE, primary_key=True)


    class Meta:
        db_table = 'Administrator'

class Skijaliste(models.Model):
    """
        Model koji predstavlja skijalište.

        Polja:
            - idskijaliste, naziv, mesto, brojstaza

        Veze:
            - Staza: jedan-na-više veza (Staza.skijaliste)

        Reprezentacija:
            - __str__ prikazuje naziv skijališta
    """
    idskijaliste = models.AutoField(db_column='idSkijaliste', primary_key=True)
    naziv = models.CharField(db_column='Naziv', max_length=45, blank=True, null=True)
    mesto = models.CharField(db_column='Mesto', max_length=45, blank=True, null=True)
    brojstaza = models.IntegerField(db_column='brojStaza', blank=True, null=True)

    def __str__(self):
        return f"Skijaliste : {self.naziv}"
    class Meta:
        db_table = 'Skijaliste'

class Staza(models.Model):
    """
        Model koji predstavlja stazu unutar skijališta.

        Polja:
            - idstaza, duzina, boja, radi

        Veze:
            - skijaliste: ForeignKey ka Skijaliste

        Reprezentacija:
            - __str__ prikazuje skijaliste i broj staze
    """
    idstaza = models.AutoField(db_column='idStaza', primary_key=True)
    duzina = models.IntegerField(db_column='Duzina', blank=True, null=True)
    boja = models.CharField(max_length=45, blank=True, null=True)
    radi = models.CharField(max_length=45, blank=True, null=True)
    skijaliste = models.ForeignKey(Skijaliste, db_column='Skijaliste_idSkijaliste', on_delete=models.CASCADE)

    def __str__(self):
        return f"{self.skijaliste}, Staza broj {self.idstaza}"

    class Meta:
        db_table = 'Staza'






class Porukaproblema(models.Model):
    """
        Model koji predstavlja poruku problema ili prijavu korisnika.

        Polja:
            - idporukaproblema, tipproblema, status, tekst
            - korisnik: ForeignKey ka Korisnik
            - administrator: ForeignKey ka Administrator

        Koristi se za:
            - Evidenciju prijava i problema korisnika
    """
    idporukaproblema = models.AutoField(db_column='idPorukaProblema', primary_key=True)
    tipproblema = models.CharField(db_column='tipProblema', max_length=45, blank=True, null=True)
    status = models.CharField(max_length=45, blank=True, null=True)
    tekst = models.CharField(max_length=45, blank=True, null=True)
    korisnik = models.ForeignKey(Korisnik, db_column='Korisnik_idKorisnik', on_delete=models.CASCADE)
    administrator = models.ForeignKey(Administrator, db_column='Administrator_Korisnik_idKorisnik', on_delete=models.CASCADE)

    class Meta:
        db_table = 'PorukaProblema'




class Cas(models.Model):
    """
        Model koji predstavlja čas/instruktorski termin.

        Polja:
            - idcas, datum, vremepocetka, vremekraja
            - cenacasa, velicinagrupe, opis
            - staza: ForeignKey ka Staza
            - instruktor: ForeignKey ka Instruktor

        Koristi se za:
            - Kreiranje, rezervaciju i ocenjivanje časova
    """
    idcas = models.AutoField(db_column='idCas', primary_key=True)
    datum = models.CharField(db_column='Datum', max_length=45, blank=True, null=True)
    vremepocetka = models.CharField(db_column='VremePocetka', max_length=45, blank=True, null=True)
    vremekraja = models.CharField(db_column='VremeKraja', max_length=45, blank=True, null=True)
    cenacasa = models.IntegerField(db_column='CenaCasa', blank=True, null=True)
    velicinagrupe = models.IntegerField(db_column='VelicinaGrupe', blank=True, null=True)
    opis = models.CharField(db_column='Opis',max_length=100, blank=True, null=True)
    staza = models.ForeignKey(Staza, db_column='Staza_idStaza', on_delete=models.CASCADE)
    instruktor = models.ForeignKey(Instruktor, db_column='Instruktor_Korisnik_idKorisnik', on_delete=models.CASCADE)

    class Meta:
        db_table = 'Cas'

class RezervacijaCasa(models.Model):
    """
        Model koji predstavlja rezervaciju časa od strane skijaša.

        Polja:
            - skijas: ForeignKey ka Skijas
            - cas: ForeignKey ka Cas (primary_key=True)
            - status: status rezervacije (npr. ZAKAZAN, ODRZAN)

        Ograničenja:
            - unique_together = (skijas, cas)

        Koristi se za:
            - Evidenciju rezervacija časova
            - Provere preklapanja termina
    """
    skijas = models.ForeignKey(Skijas, db_column='Skijas_Korisnik_idKorisnik', on_delete=models.CASCADE)
    cas = models.ForeignKey(Cas, db_column='Cas_idCas', on_delete=models.CASCADE, related_name="rezervacije", primary_key=True)
    status = models.CharField(max_length=45, blank=True, null=True)

    class Meta:
        db_table = 'Rezervacija_Casa'
        unique_together = (('skijas', 'cas'),)


class Ocena(models.Model):
    """
        Model koji predstavlja ocenu skijaša za čas.

        Polja:
            - broj: ocena (numerički)
            - komentar: tekstualni komentar
            - skijas: ForeignKey ka Skijas
            - cas: ForeignKey ka Cas (primary_key=True)

        Ograničenja:
            - unique_together = (skijas, cas)

        Koristi se za:
            - Evidenciju ocena i komentara časova
    """
    broj = models.IntegerField(blank=True, null=True)
    komentar = models.CharField(max_length=45, blank=True, null=True)
    skijas = models.ForeignKey('Skijas', db_column='Rezervacija_Casa_Skijas_Korisnik_idKorisnik', on_delete=models.CASCADE)
    cas = models.ForeignKey('Cas', db_column='Rezervacija_Casa_Cas_idCas', on_delete=models.CASCADE,related_name="ocena", primary_key=True)

    class Meta:
        db_table = 'ocena'
        unique_together = (('skijas', 'cas'),)



class RezervacijaOpreme(models.Model):
    """
        Model koji predstavlja rezervaciju ski opreme od strane skijaša.

        Polja:
            - idrezervacijaopreme, datumpocetka, datumkraja, cenaukupno
            - skijas: ForeignKey ka Skijas
            - status: Na čekanju / Potvrđeno / Otkazano

        Koristi se za:
            - Upravljanje rezervacijom opreme
            - Povezivanje sa opremom preko ImaOpremu
    """
    idrezervacijaopreme = models.AutoField(db_column='idRezervacijaOpreme', primary_key=True)
    datumpocetka = models.CharField(db_column='DatumPocetka', max_length=45, blank=True, null=True)
    datumkraja = models.CharField(db_column='DatumKraja', max_length=45, blank=True, null=True)
    cenaukupno = models.CharField(db_column='CenaUkupno', max_length=45, blank=True, null=True)
    skijas = models.ForeignKey(Skijas, db_column='Skijas_Korisnik_idKorisnik', on_delete=models.CASCADE)

    status = models.CharField(
        db_column='Status',
        max_length=20,
        choices=[
            ('Na čekanju', 'Na čekanju'),
            ('Potvrđeno', 'Potvrđeno'),
            ('Otkazano', 'Otkazano'),
        ],
        default='Na čekanju'
    )
    class Meta:
        db_table = 'RezervacijaOpreme'

class ImaOpremu(models.Model):
    """
        Model koji povezuje rezervaciju opreme sa opremom.

        Polja:
            - rezervacijaopreme: ForeignKey ka RezervacijaOpreme
            - oprema: ForeignKey ka Oprema

        Ograničenja:
            - unique_together = (rezervacijaopreme, oprema)

        Koristi se za:
            - Evidenciju koje opreme pripada određenoj rezervaciji
    """
    rezervacijaopreme = models.ForeignKey(RezervacijaOpreme, db_column='RezervacijaOpreme_idRezervacijaOpreme', on_delete=models.CASCADE, primary_key=True)
    oprema = models.ForeignKey('Oprema', db_column='Oprema_idOprema', on_delete=models.CASCADE)

    class Meta:
        db_table = 'ima_Opremu'
        unique_together = (('rezervacijaopreme', 'oprema'),)



class Oprema(models.Model):
    """
        Model koji predstavlja ski opremu dostupnu za prodaju ili iznajmljivanje.

        Polja:
            - idoprema, naziv, kolicina, cenapodanu, slika
            - prodavacopreme: ForeignKey ka Prodavacopreme

        Koristi se za:
            - Upravljanje stanjem opreme i cenama
            - Povezivanje sa rezervacijama kroz ImaOpremu
    """
    idoprema = models.AutoField(db_column='idOprema', primary_key=True)
    naziv = models.CharField(db_column='Naziv', max_length=45, blank=True, null=True, unique=True, error_messages={
        'unique': "Ova oprema već postoji u bazi."})
    kolicina = models.IntegerField(db_column='Kolicina', blank=True, null=True)
    cenapodanu = models.IntegerField(db_column='CenaPoDanu', blank=True, null=True)
    prodavacopreme = models.ForeignKey(Prodavacopreme, db_column='ProdavacOpreme_Korisnik_idKorisnik', on_delete=models.CASCADE)
    slika = models.CharField(max_length=100, blank=True, null=True)


    class Meta:
        db_table = 'Oprema'
