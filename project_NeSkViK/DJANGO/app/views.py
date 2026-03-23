# Autori: Tim NeSkViK
# Ovaj fajl sadrži view funkcije za registraciju, prijavu, pregled opreme, časova i korisničku podršku.

from django.http import HttpResponse, JsonResponse
from django.shortcuts import render, redirect
from django.views.decorators.http import require_POST
from django.db import connection
from app.models import *
from datetime import datetime
from django.contrib.auth.hashers import make_password
from .forms import KorisnikRegistrationForm, PromenaLozinkeForm,LoginForm,OpremaForm
from django.contrib.auth import authenticate, login
from django.urls import reverse
from app.forms import CasForm,OcenaForm
from django.contrib.auth import get_user_model
from django.contrib.auth.tokens import PasswordResetTokenGenerator
from django.core.mail import send_mail
from django.utils.http import urlsafe_base64_decode, urlsafe_base64_encode
from django.shortcuts import render
from django.contrib.auth.decorators import login_required
from django.shortcuts import redirect, get_object_or_404
from django.urls import reverse
from django.db.models import Count, Avg
from django.contrib import messages
from django.contrib.auth.models import User
from django.contrib.auth.hashers import check_password
from django.contrib.auth import logout





# ==================== Pocetna stranica ====================
def korisnik_pocetna(request):
    """
        View za korisničku početnu stranicu.
        Povratna vrednost: renderuje 'korisnik_pocetna.html'.
    """
    return render(request,'korisnik_pocetna.html')

def gost_pocetna(request):
    """
        View za početnu stranicu gosta.
        Povratna vrednost: renderuje 'gost_pocetna.html'.
    """
    return render(request,'gost_pocetna.html')

def korisnicka_pomoc(request):
    """
        View za korisničku pomoć.
        Omogućava korisniku da pošalje poruku administraciji.
        Povratna vrednost: renderuje 'korisnicka_pomoc.html'.
    """
    return render(request,'korisnicka_pomoc.html')

# ==================== Registracija i prijava ====================

def registracija(request):
    """
        Funkcija registracija obrađuje registraciju korisnika.

        Ako je zahtev AJAX POST, validira formu i kreira novog korisnika.
        Takođe upisuje kategoriju korisnika u tabelu Korisnik.
        Kreira dodatne tabele zavisno od kategorije:
            1 -> Skijas
            2 -> Instruktor
            3 -> Prodavacopreme

        Povratna vrednost:
            JsonResponse sa ključevima:
                success (bool) - da li je registracija uspešna
                message (str) - poruka uspeha (ako uspešno)
                errors (dict) - detalji grešaka (ako neuspešno)
    """

    if request.method == "POST" and request.headers.get("x-requested-with") == "XMLHttpRequest":
        form = KorisnikRegistrationForm(request.POST)
        if form.is_valid():

            korisnik = form.save(commit=False)
            korisnik.password = make_password(form.cleaned_data["lozinka"])
            korisnik.kategorija = int(form.cleaned_data["kategorija"])  # čuvanje broja
            korisnik.save()


            kategorija = korisnik.kategorija
            if kategorija == 1:
                Skijas.objects.create(korisnik=korisnik)
            elif kategorija == 2:
                Instruktor.objects.create(korisnik=korisnik)
            elif kategorija == 3:
                Prodavacopreme.objects.create(korisnik=korisnik)

            return JsonResponse({"success": True, "message": "Uspešna registracija!"})
        else:
            errors = {field: error.get_json_data()[0]["message"] for field, error in form.errors.items()}
            return JsonResponse({"success": False, "errors": errors})
    else:
        form = KorisnikRegistrationForm()
    return render(request, "registracija.html", {"form": form})


def korisnik_login(request):
    """
        Funkcija korisnik_login obrađuje prijavu korisnika.

        Ako je zahtev AJAX POST, proverava korisničko ime i lozinku.
        Određuje stranicu na koju se korisnik preusmerava zavisno od kategorije.

        Povratna vrednost:
            JsonResponse sa ključevima:
                success (bool) - da li je prijava uspešna
                message (str) - poruka uspeha ili greške
                redirect_url (str) - URL stranice na koju treba preusmeriti
                errors (dict) - detalji grešaka (ako neuspešno)
    """

    if request.method == "POST" and request.headers.get("x-requested-with") == "XMLHttpRequest":
        form = LoginForm(request.POST)
        if form.is_valid():
            korisnickoime = form.cleaned_data["korisnickoime"]
            lozinka = form.cleaned_data["lozinka"]

            user = authenticate(request, korisnickoime=korisnickoime, password=lozinka)
            if user is not None:
                login(request, user)

                # preusmeravanje na osnovu kategorije
                redirect_url = "/"
                if user.kategorija == 1:  # Skijaš
                    redirect_url = "/korisnik_pocetna/"
                elif user.kategorija == 2:  # Instruktor
                    redirect_url = "/korisnik_pocetna/"
                elif user.kategorija == 3:  # Prodavac
                    redirect_url = "/pocetnaProdavac/"

                return JsonResponse({"success": True, "message": "Uspešno ste prijavljeni!", "redirect_url": redirect_url})
            else:
                return JsonResponse({"success": False, "errors": {"__all__": "Pogrešno korisničko ime ili lozinka."}})
        else:
            errors = {field: error.get_json_data()[0]["message"] for field, error in form.errors.items()}
            return JsonResponse({"success": False, "errors": errors})
    else:
        form = LoginForm()
    return render(request, "korisnik_login.html", {"form": form})




def vreme(request):
    """
        View za prikaz informacija o skijalištima, uključujući trenutne uslove.
        Povratna vrednost: renderuje 'vreme.html' sa listom skijališta.
    """
    skijalista=Skijaliste.objects.all()
    return render(request,'vreme.html',{"skijalista":skijalista})

def vremeGost(request):
    """
        View za prikaz informacija o skijalištima, uključujući trenutne uslove.
        Povratna vrednost: renderuje 'vremeGost.html' sa listom skijališta.
    """
    skijalista=Skijaliste.objects.all()
    return render(request,'vremeGost.html',{"skijalista":skijalista})

def vremeProdavac(request):
    """
        View za prikaz informacija o skijalištima, uključujući trenutne uslove.
        Povratna vrednost: renderuje 'vremeGost.html' sa listom skijališta.
    """
    skijalista=Skijaliste.objects.all()
    return render(request,'vremeProdavac.html',{"skijalista":skijalista})

def gostSkola(request):
    """
    View za prikaz škole skijanja za gosta.
    Povratna vrednost: renderuje 'gostSkola.html' sa statičkim informacijama.
    """
    return render(request, 'gostSkola.html')

def gostOprema(request):

    return render(request, 'gostOprema.html')


def pocetnaProdavac(request):
    """
        View za početnu stranicu prodavca opreme.
        Prikazuje broj novih rezervacija i listu svih rezervacija.
    """
    prodavac = Prodavacopreme.objects.filter(korisnik=request.user).first()

    broj_novih_rezervacija = 0

    if prodavac:
        proizvodi = Oprema.objects.filter(prodavacopreme=prodavac)
        veze = ImaOpremu.objects.filter(oprema__in=proizvodi)
        rezervacije = RezervacijaOpreme.objects.filter(
            idrezervacijaopreme__in=veze.values_list("rezervacijaopreme_id", flat=True)
        ).distinct()

        broj_novih_rezervacija = rezervacije.filter(status="Na čekanju").count()

    return render(request, "pocetnaProdavac.html", {
        "prodavac": prodavac,
        "broj_novih_rezervacija": broj_novih_rezervacija
    })





def korisnik_podaci(request):
    """
        View za prikaz podataka korisnika.
        Ako je korisnik instruktor, prikazuje i prosečnu ocenu časova.
        Povratna vrednost: renderuje 'korisnik_podaci.html' sa informacijama o korisniku.
    """
    korisnik=request.user
    is_skijas = hasattr(korisnik, "skijas")
    is_instruktor = hasattr(korisnik, "instruktor")
    avg_ocena="/"
    if is_instruktor:
        inst = Instruktor.objects.get(korisnik=korisnik)
        agg = Ocena.objects.filter(cas__instruktor=inst).aggregate(
            avg_broj=Avg('broj'),
            cnt=Count('broj')
        )
        if agg['cnt'] and agg['avg_broj'] is not None:
            avg_ocena = round(agg['avg_broj'], 2)
    return render(request,'korisnik_podaci.html',{"korisnik":korisnik, "is_skijas":is_skijas, "is_instruktor":is_instruktor,"avg_ocena":avg_ocena})


def promena_lozinke(request):
    """
       View za promenu lozinke korisnika.
       Ako je POST AJAX zahtev, validira formu i menja lozinku korisnika.
       Povratna vrednost: JsonResponse sa ključevima:
           success (bool) - da li je promena lozinke uspešna
           message (str) - poruka uspeha
           errors (dict) - detalji grešaka (ako neuspešno)
    """
    if request.method == "POST" and request.headers.get('x-requested-with') == 'XMLHttpRequest':
        form = PromenaLozinkeForm(request.POST)
        if form.is_valid():
            username = form.cleaned_data['username']
            new_password = form.cleaned_data['new_password']
            user = Korisnik.objects.get(korisnickoime=username)
            user.set_password(new_password)
            user.save()
            return JsonResponse({"success": True, "message": "Lozinka uspešno promenjena."})
        else:
            errors = {field: error.get_json_data()[0]['message'] for field, error in form.errors.items()}
            return JsonResponse({"success": False, "errors": errors})
    else:
        form = PromenaLozinkeForm()
    return render(request, "promena_lozinke.html", {"form": form})









# ==================== Oprema ====================

@login_required
def pregledRezervacija(request):
    """
        View za pregled rezervacija opreme.
        Omogućava filtriranje i sortiranje rezervacija prema statusu i datumu.
        Povratna vrednost: renderuje 'pregledRezervacija.html' sa filtriranim rezervacijama.
    """
    korisnik = request.user

    prodavac = Prodavacopreme.objects.filter(korisnik=korisnik).first()

    rezervacije = RezervacijaOpreme.objects.all()

    if prodavac:
        proizvodi = Oprema.objects.filter(prodavacopreme=prodavac)
        veze = ImaOpremu.objects.filter(oprema__in=proizvodi)
        rezervacije = RezervacijaOpreme.objects.filter(
            idrezervacijaopreme__in=veze.values_list("rezervacijaopreme_id", flat=True)
        ).distinct()

    sort_param = request.GET.get("sort", "")
    if sort_param in ["datumpocetka", "-datumpocetka", "datumkraja", "-datumkraja"]:
        rezervacije = rezervacije.order_by(sort_param)

    tip = request.GET.get("tip", "na_cekanju")
    danas = datetime.now().date()

    if tip == "na_cekanju":
        filtrirane_rezervacije = rezervacije.filter(status="Na čekanju")
    elif tip == "zavrsene":
        filtrirane_rezervacije = rezervacije.exclude(status="Otkazano").filter(datumkraja__lt=danas)
    elif tip == "buduce":
        filtrirane_rezervacije = rezervacije.exclude(status__in=["Otkazano", "Na čekanju"]).filter(datumkraja__gte=danas)
    elif tip == "odbijene":
        filtrirane_rezervacije = rezervacije.filter(status="Otkazano")
    else:
        filtrirane_rezervacije = rezervacije

    return render(request, "pregledRezervacija.html", {
        "rezervacije": filtrirane_rezervacije,
        "tip": tip,
    })

def izbrisiOpremu(request, idoprema):
    """
        View za brisanje opreme prodavca.
        Povratna vrednost: redirect na pregled opreme.
    """
    oprema = get_object_or_404(Oprema, idoprema=idoprema)
    oprema.delete()
    return redirect('pregledOpreme')


def izmeniOpremu(request, idoprema):
    """
        View za izmenu opreme prodavca.
        Povratna vrednost: renderuje formu za izmenu ili redirect na pregled opreme.
    """
    oprema = get_object_or_404(Oprema, idoprema=idoprema)

    if request.method == "POST":
        oprema.cenapodanu = request.POST.get('cena')
        oprema.kolicina = request.POST.get('kolicina')
        oprema.save()

        return redirect('pregledOpreme')

    return render(request, 'izmeniOpremu.html', {'oprema': oprema})

def dodajOpremu(request):
    """
        View za dodavanje nove opreme prodavca.
        Povratna vrednost: renderuje formu za dodavanje opreme ili redirect na pregled opreme.
    """
    if request.method == 'POST':
        form = OpremaForm(request.POST)
        if form.is_valid():
            oprema = form.save(commit=False)
            prodavac = Prodavacopreme.objects.filter(korisnik=request.user).first()
            if not prodavac:
                messages.error(request, "Niste registrovani kao prodavac.")
                return redirect('pocetnaProdavac')

            oprema.prodavacopreme = prodavac
            oprema.save()
            return redirect('pregledOpreme')
    else:
        form = OpremaForm()
    return render(request, 'dodajOpremu.html', {'form': form})


@login_required
def pregledOpreme(request):
    """
        View za pregled opreme prodavca.
        Povratna vrednost: renderuje 'pregledOpreme.html' sa opremom.
    """
    korisnik = request.user

    prodavac = Prodavacopreme.objects.filter(korisnik=korisnik).first()

    if prodavac:
        opreme = Oprema.objects.filter(prodavacopreme=prodavac)
    else:
        opreme = Oprema.objects.none()  # nema opreme

    return render(request, "pregledOpreme.html", {"opreme": opreme})




@require_POST
def prihvatiRezervaciju(request, idrezervacija):
    """
        View za prihvatanje rezervacije opreme.
        Menja status rezervacije u 'Potvrđeno'.
        Povratna vrednost: redirect na pregled rezervacija.
    """
    rezervacija = get_object_or_404(RezervacijaOpreme, idrezervacijaopreme=idrezervacija)
    rezervacija.status = "Potvrđeno"
    rezervacija.save()
    sort_param = request.POST.get("sort", "")
    if sort_param:
        return redirect(f"{reverse('pregledRezervacija')}?sort={sort_param}")
    return redirect('pregledRezervacija')

@require_POST
def otkaziRezervaciju(request, idrezervacija):
    """
        View za otkazivanje rezervacije opreme.
        Menja status rezervacije u 'Otkazano'.
        Povratna vrednost: redirect na pregled rezervacija.
    """
    rezervacija = get_object_or_404(RezervacijaOpreme, idrezervacijaopreme=idrezervacija)
    rezervacija.status = "Otkazano"
    rezervacija.save()
    sort_param = request.POST.get("sort", "")
    if sort_param:
        return redirect(f"{reverse('pregledRezervacija')}?sort={sort_param}")
    return redirect('pregledRezervacija')




# ==================== Časovi i rezervacije ====================



def casovi(request):
    """
        View za pregled časova dostupnih skijašu.
        Povratna vrednost: renderuje 'casovi.html' sa filtriranim časovima.
        """
    now = datetime.now()
    casovi = []
    for cas in Cas.objects.all():
        try:
            dt = datetime.strptime(f"{cas.datum} {cas.vremepocetka}", "%d-%m-%Y %H:%M")
            free=cas.velicinagrupe-cas.rezervacije.count()
            korisnik = request.user
            skijas = Skijas.objects.get(korisnik=korisnik)
            excluded=RezervacijaCasa.objects.filter(skijas=skijas)
            if dt >= now and free>0 and not excluded.filter(cas=cas).exists():
                casovi.append(cas)
        except ValueError:
            continue
    return render(request,'casovi.html',{"casovi":casovi})


@require_POST
def rezervisi_cas(request):
    """
        Omogućava skijašu da rezerviše čas.

        POST:
            - id: ID časa koji se rezerviše.

        Proverava:
            - Da li se novi termin preklapa sa već postojećim rezervacijama skijaša.

        Akcije:
            - Kreira novu rezervaciju sa statusom 'ZAKAZAN'.
            - Šalje potvrdu mejlom skijašu i instruktoru.

        Returns:
            JsonResponse:
                - {"success": True} ako je rezervacija uspešna.
                - {"success": False} ako postoji preklapanje ili greška.
        """
    cas_id = request.POST.get("id")
    cas = Cas.objects.get(idcas=cas_id)
    cas_dat = datetime.strptime(cas.datum, "%d-%m-%Y").date()
    cas_poc = datetime.strptime(cas.vremepocetka, "%H:%M").time()
    cas_kraj = datetime.strptime(cas.vremekraja, "%H:%M").time()
    korisnik=request.user
    skijas=Skijas.objects.get(korisnik=korisnik)
    rezervacije=RezervacijaCasa.objects.filter(skijas=skijas)
    for rezervacija in rezervacije:
        rez_dat = datetime.strptime(rezervacija.cas.datum, "%d-%m-%Y").date()
        rez_poc = datetime.strptime(rezervacija.cas.vremepocetka, "%H:%M").time()
        rez_kraj = datetime.strptime(rezervacija.cas.vremekraja, "%H:%M").time()
        if cas_poc < rez_kraj and rez_poc < cas_kraj and cas_dat==rez_dat:
            return JsonResponse({"success": False})
    r=RezervacijaCasa()
    r.cas=cas
    r.skijas=skijas
    r.status='ZAKAZAN'
    r.save()
    skijas_email = r.skijas.korisnik.email
    instruktor_email = r.cas.instruktor.korisnik.email
    subject = "Potvrda rezervacije casa"
    message_skijas = (
        f"Uspesno ste rezervisali cas:\n\n"
        f"Skijaliste: {cas.staza.skijaliste.naziv}\n"
        f"Staza: {cas.staza.idstaza}\n"
        f"Datum: {cas.datum}, {cas.vremepocetka}-{cas.vremekraja}\n"
        f"Instruktor: {cas.instruktor.korisnik.ime_prezime}"
    )
    message_instruktor = (
        f"Skijas {r.skijas.korisnik.ime_prezime} je rezervisao Vas cas:\n\n"
        f"Datum: {cas.datum}, {cas.vremepocetka}-{cas.vremekraja}\n"
        f"Skijaliste: {cas.staza.skijaliste.naziv}\n"
        f"Staza: {cas.staza.idstaza}"
    )
    send_mail(subject, message_skijas, None, [skijas_email])
    send_mail(subject, message_instruktor, None, [instruktor_email])
    return JsonResponse({"success": True})


@require_POST
def ukloni_cas(request):
    """
        Omogućava instruktoru da ukloni svoj čas.

        POST:
            - id: ID časa koji se uklanja.

        Proverava:
            - Da li je termin udaljen najmanje 60 minuta od trenutnog vremena.

        Akcije:
            - Briše sve rezervacije povezane sa časom.
            - Briše sam čas iz baze.

        Returns:
            JsonResponse:
                - {"success": True} ako je uklanjanje uspešno.
                - {"success": False, "error": "..."} ako ne može da se ukloni ili čas ne postoji.
        """
    cas_id = request.POST.get("id")
    try:
        cas = Cas.objects.get(idcas=cas_id)
        cas_poc = datetime.combine(datetime.strptime(cas.datum, "%d-%m-%Y").date(), datetime.strptime(cas.vremepocetka, "%H:%M").time())
        now = datetime.now()
        diff = (cas_poc - now).total_seconds() / 60
        if diff < 60:
            return JsonResponse({"success": False, "error": "Cas se ne moze vise otkazati"})
        else:
            with connection.cursor() as cursor:
                cursor.execute(
                    "DELETE FROM Rezervacija_Casa WHERE Cas_idCas = %s", [cas_id]
                )
            cas.delete()
            return JsonResponse({"success": True})
    except Cas.DoesNotExist:
        return JsonResponse({"success": False, "error": "Cas ne postoji"})


def pregled_termina_instruktor(request):
    """
        Omogućava instruktoru pregled i upravljanje terminima.

        POST + AJAX:
            - step=1: Validacija datuma i vremena novog termina.
            - step=2: Kreiranje novog termina nakon validacije svih polja.

        GET:
            - Prikazuje sve termine instruktora sa formom za dodavanje.

        Returns:
            JsonResponse (za AJAX POST):
                - {"success": True} ili {"success": False, "errors": {...}}
            render (za GET):
                - Template "pregled_termina_instruktor.html" sa listom termina i formom.
        """
    if request.method == 'POST' and request.headers.get('x-requested-with') == 'XMLHttpRequest':
        step = request.POST.get("step")
        form = CasForm(request.POST)
        if step == "1":
            step1_fields = ["datum", "vremepocetka", "vremekraja"]
            form.is_valid()
            step1_errors = {
                field: list(form.errors[field])
                for field in step1_fields
                if field in form.errors
            }
            if step1_errors:
                return JsonResponse({"success": False, "errors": step1_errors})

            new_date_str = form.cleaned_data.get('datum')
            new_start_str = form.cleaned_data.get('vremepocetka')
            new_end_str = form.cleaned_data.get('vremekraja')

            if not all([new_date_str, new_start_str, new_end_str]):
                errors = {}
                if not new_date_str: errors['datum'] = ['Ovo polje ne može biti prazno.']
                if not new_start_str: errors['vremepocetka'] = ['Ovo polje ne može biti prazno.']
                if not new_end_str: errors['vremekraja'] = ['Ovo polje ne može biti prazno.']
                return JsonResponse({"success": False, "errors": errors})

            validation_errors = {}
            try:
                parsed_date = datetime.strptime(str(new_date_str), '%d-%m-%Y').date()
            except ValueError:
                validation_errors['datum'] = ['Format datuma treba da bude DD-MM-YYYY.']

            try:
                new_start_time = datetime.strptime(new_start_str, '%H:%M').time()
            except ValueError:
                validation_errors['vremepocetka'] = ['Format vremena treba da bude HH:MM.']

            try:
                new_end_time = datetime.strptime(new_end_str, '%H:%M').time()
            except ValueError:
                validation_errors['vremekraja'] = ['Format vremena treba da bude HH:MM.']

            if validation_errors:
                return JsonResponse({"success": False, "errors": validation_errors})
            korisnik = request.user
            instructor = Instruktor.objects.get(korisnik=korisnik)
            existing_classes = Cas.objects.filter(instruktor=instructor, datum=parsed_date)

            for existing_class in existing_classes:
                existing_start_time = datetime.strptime(existing_class.vremepocetka, '%H:%M').time()
                existing_end_time = datetime.strptime(existing_class.vremekraja, '%H:%M').time()
                if new_start_time < existing_end_time and existing_start_time < new_end_time:
                    error_message = f"Ovaj termin se preklapa sa postojećim terminom istoga dana od {existing_class.vremepocetka} do {existing_class.vremekraja}."
                    return JsonResponse({"success": False, "errors": {"__all__": [error_message]}})
            return JsonResponse({"success": True})

        elif step == "2":
            form = CasForm(request.POST)
            required_fields = ['staza', 'datum', 'vremepocetka', 'vremekraja', 'cenacasa', 'velicinagrupe']
            errors = {}
            for field in required_fields:
                if not request.POST.get(field):
                    label = form.fields[field].label or field.replace('_', ' ').capitalize()
                    errors[field] = [f"Polje '{label}' ne može biti prazno."]
            if errors:
                return JsonResponse({"success": False, "errors": errors})
            if form.is_valid():
                cas = form.save(commit=False)
                if cas.velicinagrupe < 1:
                    return JsonResponse({
                        "success": False,
                        "errors": {"velicinagrupe": ["Veličina grupe mora biti >= 1"]}
                    })
                korisnik = request.user
                ins = Instruktor.objects.get(korisnik=korisnik)
                cas.instruktor = ins
                cas.save()
                return JsonResponse({"success": True, "message": "Termin uspešno dodat!"})
        else:
            all_errors = {field: list(errs) for field, errs in form.errors.items()}
            return JsonResponse({"success": False, "errors": all_errors})

    else:
        korisnik=request.user
        instruktor=Instruktor.objects.get(korisnik=korisnik)
        form = CasForm()
        casovi=Cas.objects.filter(instruktor=instruktor)
        return render(request, "pregled_termina_instruktor.html", {"form": form,"casovi": casovi})

def pregled_termina_skijas(request):
    """
        Omogućava skijašu pregled rezervisanih termina i dodavanje ocena časova.

        POST + AJAX:
            - Dodaje ocenu za određeni čas.

        GET:
            - Prikazuje sve rezervacije skijaša.
            - Ažurira status termina na 'ODRZAN' ako je prošao.
            - Povezuje postojeće ocene sa rezervacijama.

        Returns:
            JsonResponse (za AJAX POST):
                - {"success": True} ili {"success": False}
            render (za GET):
                - Template "pregled_termina_skijas.html" sa listom rezervacija i formom za ocene.
        """
    if request.method == 'POST' and request.headers.get('x-requested-with') == 'XMLHttpRequest':
        form = OcenaForm(request.POST)
        idc = request.POST.get("idc")
        if form.is_valid():
            ocena = form.save(commit=False)
            cas=Cas.objects.get(idcas=idc)
            korisnik = request.user
            skijas = Skijas.objects.get(korisnik=korisnik)
            ocena.cas=cas
            ocena.skijas=skijas
            ocena.save()
            return JsonResponse({"success": True})
        else:
            return JsonResponse({"success": False})
    else:
        korisnik = request.user
        skijas = Skijas.objects.get(korisnik=korisnik)
        rezervacije = RezervacijaCasa.objects.filter(skijas=skijas)
        for r in rezervacije:
            r.ocena = Ocena.objects.filter(skijas=r.skijas, cas=r.cas).first()
            if r.status=="ZAKAZAN":
                end_time = datetime.strptime(r.cas.vremekraja, '%H:%M').time()
                date = datetime.strptime(r.cas.datum, '%d-%m-%Y').date()
                comb=datetime.combine(date,end_time)
                now=datetime.now()
                if comb<now:
                    r.status="ODRZAN"
                    r.save()
        form = OcenaForm()
        return render(request, 'pregled_termina_skijas.html', {"rezervacije": rezervacije,"form": form})

def promena_tipa_korisnika(request):
        """
        Omogućava korisniku promenu tipa korisnika (Skijaš, Instruktor, Prodavac ski opreme).

        POST:
            - email: Trenutni email korisnika (za validaciju).
            - password: Trenutna lozinka korisnika (za validaciju).
            - inputType: Novi tip korisnika.

        Akcije:
            - Proverava ispravnost email-a i lozinke.
            - Briše sve postojeće uloge korisnika.
            - Kreira novu instancu odgovarajućeg tipa korisnika.

        Returns:
            render:
                - Template "promena_tipa_korisnika.html" sa porukom uspeha ili greške.
            redirect:
                - Na stranicu "hvala" ako je promena uspešna.
        """

        poruka = ""  # Message to show in template

        if request.method == "POST":
            email = request.POST.get("email")
            password = request.POST.get("password")
            tip = request.POST.get("inputType")

            korisnik = request.user  # pretpostavljam da postoji OneToOne veza User -> Korisnik

            if email != korisnik.email or not check_password(password, korisnik.password):
                messages.error(request, "Email ili lozinka nisu tačni!")
                return render(request, "promena_tipa_korisnika.html")

            # Todo:
            #   - Ovde treba da se vidi kako za poruku

            Skijas.objects.filter(korisnik=korisnik).delete()
            Instruktor.objects.filter(korisnik=korisnik).delete()
            Prodavacopreme.objects.filter(korisnik=korisnik).delete()

            if tip == "skijas":
                Skijas.objects.create(korisnik=korisnik)
                korisnik.kategorija = 1
                korisnik.save()
            elif tip == "instruktor":
                Instruktor.objects.create(korisnik=korisnik)
                korisnik.kategorija = 2
                korisnik.save()
            elif tip == "prodavac":
                Prodavacopreme.objects.create(korisnik=korisnik)
                korisnik.kategorija = 3
                korisnik.save()

            messages.success(request, "Uspesna promena korisnika.")
            return redirect("hvala")

        return render(request, "promena_tipa_korisnika.html", {"poruka": poruka})





def hvala(request):
    return render(request,"hvala.html")

def prikaziOpremu_skijas(request):
    prodavac_param = request.GET.get("prodavac")

    try:
        izabrani_prodavac = int(prodavac_param) if prodavac_param else None
    except (TypeError, ValueError):
        izabrani_prodavac = None

    prodavci = Korisnik.objects.filter(kategorija=3)

    if izabrani_prodavac:
        opreme = Oprema.objects.filter(prodavacopreme__korisnik__idkorisnik=izabrani_prodavac)
    else:
        opreme = Oprema.objects.all()

    return render(request, "pregledOpremeSkijas.html", {
        "opreme": opreme,
        "prodavci": prodavci,
        "izabrani_prodavac": izabrani_prodavac,
    })


@login_required
def rezervisi(request, idoprema):
    oprema = get_object_or_404(Oprema, idoprema=idoprema)
    danas = datetime.now().date()

    if request.method == "POST":
        kolicina = int(request.POST.get("kolicina"))
        datum_pocetka = request.POST.get("datumpocetka")
        datum_kraja = request.POST.get("datumkraja")


        kolicinaOprema=oprema.kolicina;
        if(kolicina>kolicinaOprema):
            return render(request, "rezervisi.html", {
            "oprema": oprema,
            "error": "Kolicina veca od trenutne na stanju"
            })




        try:
            pocetak = datetime.strptime(datum_pocetka, "%Y-%m-%d").date()
            kraj = datetime.strptime(datum_kraja, "%Y-%m-%d").date()


        except ValueError:
            return render(request, "rezervisi.html", {
                "oprema": oprema,
                "error": "Neispravan format datuma"
            })

        if (danas > pocetak):
            return render(request, "rezervisi.html", {
                "oprema": oprema,
                "error": "Datum pocetka u proslosti"
            })

        broj_dana = (kraj - pocetak).days + 1
        if broj_dana <= 0:
            return render(request, "rezervisi.html", {
                "oprema": oprema,
                "error": "Datum kraja mora biti nakon datuma početka"
            })


        cena_ukupno = kolicina * oprema.cenapodanu * broj_dana

        skijas = get_object_or_404(Skijas, korisnik=request.user)

        rezervacija = RezervacijaOpreme.objects.create(
            datumpocetka=datum_pocetka,
            datumkraja=datum_kraja,
            cenaukupno=cena_ukupno,
            skijas=skijas,
            status="Na čekanju"
        )

        ImaOpremu.objects.create(
            rezervacijaopreme=rezervacija,
            oprema=oprema
        )

        oprema.kolicina -= kolicina
        oprema.save()

        return redirect("pregledOpremeSkijas")


    return render(request, "rezervisi.html", {"oprema": oprema})

def rezervacijeSkijas(request):
    """
        View za pregled rezervacija opreme skijaša.
        Prikazuje SAMO rezervacije za ulogovanog korisnika.
        Omogućava filtriranje i sortiranje rezervacija prema statusu i datumu.
    """
    korisnik = request.user
    skijas = Skijas.objects.filter(korisnik=korisnik).first()

    rezervacije = RezervacijaOpreme.objects.none()

    if skijas:
        rezervacije = RezervacijaOpreme.objects.filter(skijas=skijas)

    sort_param = request.GET.get("sort", "")
    if sort_param in ["datumpocetka", "-datumpocetka", "datumkraja", "-datumkraja"]:
        rezervacije = rezervacije.order_by(sort_param)



    return render(request, "rezervacijeSkijas.html", {
        "rezervacije": rezervacije,

    })


def odustaniRezervacija(request, idrezervacijaopreme):
    rezervacija = get_object_or_404(RezervacijaOpreme, idrezervacijaopreme=idrezervacijaopreme)

    datum_pocetka = datetime.strptime(rezervacija.datumpocetka, "%Y-%m-%d").date()
    datum_kraja = datetime.strptime(rezervacija.datumkraja, "%Y-%m-%d").date()
    trajanje = (datum_kraja - datum_pocetka).days + 1

    if rezervacija.status != "Otkazano":
        povezane_stavke = ImaOpremu.objects.filter(rezervacijaopreme=rezervacija)
        for veza in povezane_stavke:
            oprema = veza.oprema
            oprema.kolicina += int(int(rezervacija.cenaukupno) / (int(oprema.cenapodanu) * trajanje))
            oprema.save()

    rezervacija.status = "Otkazano"
    rezervacija.save()

    sort_param = request.POST.get("sort", "")
    if sort_param:
        return redirect(f"{reverse('rezervacijeSkijas')}?sort={sort_param}")
    return redirect("rezervacijeSkijas")


def promeniRezervaciju(request, idrezervacijaopreme):
    rezervacija = get_object_or_404(
        RezervacijaOpreme,
        idrezervacijaopreme=idrezervacijaopreme,
        skijas__korisnik=request.user
    )

    ima = ImaOpremu.objects.select_related('oprema').get(rezervacijaopreme=rezervacija)
    oprema = ima.oprema


    if request.method == "POST":
        try:
            nova_kolicina = int(request.POST.get("kolicina"))
            datum_pocetka = datetime.strptime(request.POST.get("datumpocetka"), "%Y-%m-%d").date()
            datum_kraja = datetime.strptime(request.POST.get("datumkraja"), "%Y-%m-%d").date()
            danas = datetime.now().date()
        except (TypeError, ValueError):
            return render(request, "promeni.html", {
                "oprema": oprema,
                "rezervacija": rezervacija
            })

        if nova_kolicina < 1:
            error = "Količina mora biti najmanje 1."
            return render(request, "promeni.html", {
                "oprema": oprema,
                "rezervacija": rezervacija,
                "error": error
            })
        elif datum_pocetka < danas:
            error = "Datum početka ne može biti u prošlosti."
            return render(request, "promeni.html", {
                "oprema": oprema,
                "rezervacija": rezervacija,
                "error": error
            })
        elif datum_kraja < datum_pocetka:
            error = "Datum kraja mora biti posle datuma početka."
            return render(request, "promeni.html", {
                "oprema": oprema,
                "rezervacija": rezervacija,
                "error": error
            })
        else:
            broj_dana = (datetime.strptime(rezervacija.datumkraja, "%Y-%m-%d").date() - datetime.strptime(rezervacija.datumpocetka, "%Y-%m-%d").date()).days + 1
            stara_kolicina = int(int(rezervacija.cenaukupno) / (oprema.cenapodanu * broj_dana))

            oprema.kolicina += stara_kolicina

            if nova_kolicina > oprema.kolicina:
                error = f"Na stanju je maksimalno {oprema.kolicina} kom."

            else:
                oprema.kolicina -= nova_kolicina
                oprema.save()

                broj_dana_novo = (datum_kraja - datum_pocetka).days + 1
                rezervacija.cenaukupno = str(broj_dana_novo * oprema.cenapodanu)
                rezervacija.datumpocetka = datum_pocetka.strftime("%Y-%m-%d")
                rezervacija.datumkraja = datum_kraja.strftime("%Y-%m-%d")
                rezervacija.save()

                return redirect("rezervacijeSkijas")

    return render(request, "promeni.html", {
        "oprema": oprema,
        "rezervacija": rezervacija,
        "error": "Neispravan format unosa (količina ili datum)!"
    })




def prijava_korisnika(request):
    """
           Omogućava korisnicima da prijave problem ili nepravilnost vezanu za drugog korisnika.

           POST:
               - tipprijave: Tip prijave/problema.
               - korisnickoime: Korisničko ime osobe koja prijavljuje.
               - opis: Opis problema.

           Proverava:
               - Da li su sva polja popunjena.

           Akcije:
               - Kreira novu prijavu za administratora
               - Prikazuje poruku uspeha korisniku.
               - Preusmerava na stranicu "hvala".

           Returns:
               render:
                   - Template "prijava_korisnika.html" sa porukom greške ako polja nisu popunjena.
               redirect:
                   - Na stranicu "hvala" ako je prijava uspešno poslata.
           """
    if request.method == "POST":
        tipprijave = request.POST.get("tipprijave")
        korisnickoime = request.POST.get("korisnickoime")
        opis = request.POST.get("opis")

        if not tipprijave or not korisnickoime or not opis:
            poruka = "Sva polja su obavezna."
            return render(request, "prijava_korisnika.html", {"poruka": poruka})

        korisnik = request.user
        administrator = Administrator.objects.first()

        Porukaproblema.objects.create(
            tipproblema="prijava_korisnika#" + tipprijave,
            tekst=korisnickoime + "#" + opis,
            korisnik=korisnik,
            administrator=administrator,
            status="Nije reseno"
        )

        messages.success(request, "Prijava korisnika je poslata.")
        return redirect("hvala")

    return render(request, 'prijava_korisnika.html')


def korisnicka_pomoc(request):
    if request.method == "POST":
        tipproblema = request.POST.get("tipproblema")
        tekst = request.POST.get("tekst")

        if not tipproblema or not tekst:
            poruka = "Sva polja su obavezna."
            return render(request, "korisnicka_pomoc.html", {"poruka": poruka})

        korisnik = request.user
        administrator = Administrator.objects.first()

        Porukaproblema.objects.create(
            tipproblema="korisnicka_pomoc#" + tipproblema,
            tekst=tekst,
            korisnik=korisnik,
            administrator=administrator,
            status="Nije reseno"
        )

        messages.success(request, "Uspesna poslata poruka korisnickoj pomoci.")
        return redirect('hvala')

    return render(request, 'korisnicka_pomoc.html')


@require_POST
def logout_view(request):
    logout(request)
    response.delete_cookie('my_custom_cookie')
    # obriši i SESSION_COOKIE ako želiš sigurno:
    response.delete_cookie(settings.SESSION_COOKIE_NAME)
    return redirect('gost_pocetna')