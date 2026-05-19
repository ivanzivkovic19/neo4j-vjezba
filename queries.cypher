// =====================================================
// KORAK 2 — KREIRANJE ČVOROVA FILM
// =====================================================

CREATE (f1:Film {
naslov: 'Inception',
godina: 2010,
ocjena: 8.8,
zanr: 'sci-fi'
});

CREATE (f2:Film {
naslov: 'The Dark Knight',
godina: 2008,
ocjena: 9.0,
zanr: 'akcija'
});

CREATE (f3:Film {
naslov: 'Interstellar',
godina: 2014,
ocjena: 8.6,
zanr: 'sci-fi'
});

CREATE (f4:Film {
naslov: 'Parasite',
godina: 2019,
ocjena: 8.6,
zanr: 'triler'
});

CREATE (f5:Film {
naslov: 'The Godfather',
godina: 1972,
ocjena: 9.2,
zanr: 'drama'
});

CREATE (f6:Film {
naslov: 'Memento',
godina: 2000,
ocjena: 8.4,
zanr: 'triler'
});

// =====================================================
// KORAK 2 — KREIRANJE ČVOROVA OSOBA
// =====================================================

CREATE (o1:Osoba {
ime: 'Christopher Nolan',
dob: 54
});

CREATE (o2:Osoba {
ime: 'Bong Joon-ho',
dob: 55
});

CREATE (o3:Osoba {
ime: 'Francis Ford Coppola',
dob: 85
});

CREATE (o4:Osoba {
ime: 'Leonardo DiCaprio',
dob: 50
});

CREATE (o5:Osoba {
ime: 'Christian Bale',
dob: 50
});

// =====================================================
// KORAK 2 — KREIRANJE ČVOROVA GRAD
// =====================================================

CREATE (g1:Grad {
naziv: 'Los Angeles'
});

CREATE (g2:Grad {
naziv: 'London'
});

CREATE (g3:Grad {
naziv: 'Seoul'
});

// =====================================================
// KORAK 2 — PROVJERA BROJA ČVOROVA
// =====================================================

MATCH (n)
RETURN labels(n) AS label,
count(*) AS broj;

// =====================================================
// KORAK 2 — UKUPAN BROJ ČVOROVA
// =====================================================

MATCH (n)
RETURN count(n);
// =====================================================
// KORAK 2 — DODATNI ČVOROVI OSOBA
// =====================================================

CREATE (o6:Osoba {
ime: 'Tom Hardy',
dob: 47
});

CREATE (o7:Osoba {
ime: 'John Wick',
dob: 48
});
// =====================================================
// KORAK 2 — DODATNI ČVOR GRAD
// =====================================================

CREATE (g4:Grad {
naziv: 'Orasje'
});
// =====================================================
// KORAK 3 — VEZE REZIRAO
// =====================================================

MATCH (o:Osoba {ime: 'Christopher Nolan'}),
(f:Film {naslov: 'Inception'})
CREATE (o)-[:REZIRAO]->(f);

MATCH (o:Osoba {ime: 'Christopher Nolan'}),
(f:Film {naslov: 'The Dark Knight'})
CREATE (o)-[:REZIRAO]->(f);

MATCH (o:Osoba {ime: 'Christopher Nolan'}),
(f:Film {naslov: 'Interstellar'})
CREATE (o)-[:REZIRAO]->(f);

MATCH (o:Osoba {ime: 'Christopher Nolan'}),
(f:Film {naslov: 'Memento'})
CREATE (o)-[:REZIRAO]->(f);

MATCH (o:Osoba {ime: 'Bong Joon-ho'}),
(f:Film {naslov: 'Parasite'})
CREATE (o)-[:REZIRAO]->(f);

MATCH (o:Osoba {ime: 'Francis Ford Coppola'}),
(f:Film {naslov: 'The Godfather'})
CREATE (o)-[:REZIRAO]->(f);
// =====================================================
// KORAK 3 — VEZE GLUMIO_U
// =====================================================

MATCH (o:Osoba {ime: 'Leonardo DiCaprio'}),
(f:Film {naslov: 'Inception'})
CREATE (o)-[:GLUMIO_U]->(f);

MATCH (o:Osoba {ime: 'Christian Bale'}),
(f:Film {naslov: 'The Dark Knight'})
CREATE (o)-[:GLUMIO_U]->(f);

MATCH (o:Osoba {ime: 'Christian Bale'}),
(f:Film {naslov: 'The Dark Knight'})
MERGE (o)-[:GLUMIO_U]->(f);   // MERGE - ne kreira duplikat ako vec postoji
// =====================================================
// KORAK 3 — VEZE ZIVI_U
// =====================================================

MATCH (o:Osoba {ime: 'Christopher Nolan'}),
(g:Grad {naziv: 'London'})
CREATE (o)-[:ZIVI_U]->(g);

MATCH (o:Osoba {ime: 'Leonardo DiCaprio'}),
(g:Grad {naziv: 'Los Angeles'})
CREATE (o)-[:ZIVI_U]->(g);

MATCH (o:Osoba {ime: 'Bong Joon-ho'}),
(g:Grad {naziv: 'Seoul'})
CREATE (o)-[:ZIVI_U]->(g);
// =====================================================
// KORAK 3 — VEZE PRIJATELJ
// =====================================================

MATCH (a:Osoba {ime: 'Christopher Nolan'}),
(b:Osoba {ime: 'Christian Bale'})
CREATE (a)-[:PRIJATELJ {od: 2000}]->(b);

MATCH (a:Osoba {ime: 'Leonardo DiCaprio'}),
(b:Osoba {ime: 'Christopher Nolan'})
CREATE (a)-[:PRIJATELJ {od: 2010}]->(b);
// =====================================================
// KORAK 3 — VIZUALIZACIJA GRAFA
// =====================================================

MATCH (n)-[r]->(m)
RETURN n, r, m;
// =====================================================
// KORAK 3 — DODATNE VEZE GLUMIO_U
// =====================================================

MATCH (o:Osoba {ime: 'Tom Hardy'}),
(f:Film {naslov: 'Inception'})
CREATE (o)-[:GLUMIO_U]->(f);
// =====================================================
// KORAK 3 — DODATNI FILM
// =====================================================

CREATE (f:Film {
naslov: 'John Wick',
godina: 2014,
ocjena: 7.4,
zanr: 'akcija'
});
// =====================================================
// KORAK 3 — DODATNA VEZA GLUMIO_U
// =====================================================

MATCH (o:Osoba {ime: 'John Wick'}),
(f:Film {naslov: 'John Wick'})
CREATE (o)-[:GLUMIO_U]->(f);
// =====================================================
// KORAK 3 — PROVJERA BROJA VEZA
// =====================================================

MATCH ()-[r]->()
RETURN type(r) AS tip,
count(*) AS broj
ORDER BY broj DESC;
// =====================================================
// KORAK 4 — SVI FILMOVI U BAZI
// =====================================================

MATCH (f:Film)
RETURN f.naslov,
f.godina,
f.ocjena
ORDER BY f.ocjena DESC;
// =====================================================
// KORAK 4 — FILMOVI S OCJENOM VEĆOM OD 8.7
// =====================================================

MATCH (f:Film)
WHERE f.ocjena > 8.7
RETURN f.naslov,
f.ocjena
ORDER BY f.ocjena DESC;
// =====================================================
// KORAK 4 — FILMOVI CHRISTOPHERA NOLANA
// =====================================================

MATCH (o:Osoba)-[:REZIRAO]->(f:Film)
WHERE o.ime = 'Christopher Nolan'
RETURN f.naslov,
f.godina,
f.ocjena
ORDER BY f.godina;
// =====================================================
// KORAK 4 — GLUMCI U SCI-FI FILMOVIMA
// =====================================================

MATCH (o:Osoba)-[:GLUMIO_U]->(f:Film)
WHERE f.zanr = 'sci-fi'
RETURN o.ime AS glumac,
f.naslov AS film;
// =====================================================
// KORAK 4 — FILMOVI I NJIHOVI REDATELJI
// =====================================================

MATCH (o:Osoba)-[:REZIRAO]->(f:Film)
RETURN o.ime AS redatelj,
collect(f.naslov) AS filmovi
ORDER BY redatelj;
// =====================================================
// KORAK 4 — OPTIONAL MATCH
// =====================================================

MATCH (o:Osoba)
OPTIONAL MATCH (o)-[:REZIRAO]->(f:Film)
RETURN o.ime,
count(f) AS broj_reziranih_filmova
ORDER BY broj_reziranih_filmova DESC;
// =====================================================
// ZADATAK 4 — FILMOVI ŽANRA TRILER
// =====================================================

MATCH (f:Film)
WHERE f.zanr = 'triler'
RETURN f.naslov,
f.godina,
f.ocjena
ORDER BY f.godina ASC;
// =====================================================
// ZADATAK 4 — REDATELJ I GRAD
// =====================================================

MATCH (o:Osoba)-[:ZIVI_U]->(g:Grad)
RETURN o.ime AS redatelj,
g.naziv AS grad;
// =====================================================
// ZADATAK 4 — FILMOVI IZMEĐU 2008. I 2015.
// =====================================================

MATCH (f:Film)
WHERE f.godina >= 2008 AND f.godina <= 2015
RETURN f.naslov,
f.godina,
f.ocjena
ORDER BY f.godina ASC;
// =====================================================
// ZADATAK 4 — REDATELJI S VIŠE OD JEDNOG FILMA
// =====================================================

MATCH (o:Osoba)-[:REZIRAO]->(f:Film)
WITH o.ime AS redatelj,
count(f) AS brojFilmova
WHERE brojFilmova > 1
RETURN redatelj,
brojFilmova
ORDER BY brojFilmova DESC;
// =====================================================
// KORAK 5 — ČVOROVI U UDALJENOSTI 1 DO 2 VEZE
// =====================================================

MATCH (f:Film {naslov: 'Inception'})-[*1..2]-(n)
RETURN DISTINCT labels(n) AS tip,
n.naslov AS naslov,
n.ime AS ime;
// =====================================================
// KORAK 5 — NAJKRAĆI PUT IZMEĐU DVIJE OSOBE
// =====================================================

MATCH p = shortestPath(
(a:Osoba {ime: 'Christopher Nolan'})
-[*1..5]-
(b:Osoba {ime: 'Bong Joon-ho'})
)
RETURN p,
length(p) AS duljina_puta;
// =====================================================
// KORAK 5 — PROVJERA POVEZANOSTI IZMEĐU OSOBA
// =====================================================

MATCH (a:Osoba {ime: 'Leonardo DiCaprio'})
MATCH (b:Osoba {ime: 'Christopher Nolan'})

RETURN EXISTS {
MATCH (a)-[:PRIJATELJ|GLUMIO_U|ZIVI_U*1..3]-(b)
} AS povezani;
// =====================================================
// KORAK 5 — SVI PUTOVI IZMEĐU DVIJE OSOBE
// =====================================================

MATCH p = (a:Osoba {ime: 'Leonardo DiCaprio'})
-[*1..4]-
(b:Osoba {ime: 'Bong Joon-ho'})

RETURN p,
length(p) AS duljina
ORDER BY duljina
LIMIT 5;
// =====================================================
// ZADATAK 5 — NAJKRAĆI PUT IZMEĐU LEONARDA DICAPRIJA
// I BONG JOON-HOA
// =====================================================

MATCH p = shortestPath(
(a:Osoba {ime: 'Leonardo DiCaprio'})
-[*1..5]-
(b:Osoba {ime: 'Bong Joon-ho'})
)

RETURN p,
length(p) AS duljina_puta;
// =====================================================
// ZADATAK 5 — ČVOROVI UDALJENI DO 2 VEZE OD LONDONA
// =====================================================

MATCH (g:Grad {naziv: 'London'})-[*1..2]-(n)

RETURN DISTINCT labels(n) AS tip,
n.ime,
n.naslov,
n.naziv;
// =====================================================
// ZADATAK 5 — PROVJERA POVEZANOSTI IZMEĐU
// FRANCIS FORD COPPOLE I LEONARDA DICAPRIJA
// =====================================================

MATCH (a:Osoba {ime: 'Francis Ford Coppola'})
MATCH (b:Osoba {ime: 'Leonardo DiCaprio'})

RETURN EXISTS {
MATCH (a)-[*1..4]-(b)
} AS povezani;
// =====================================================
// KORAK 6 — BROJ FILMOVA PO ŽANRU
// =====================================================

MATCH (f:Film)
RETURN f.zanr AS zanr,
count(f) AS broj_filmova
ORDER BY broj_filmova DESC;
// =====================================================
// KORAK 6 — PROSJEČNA OCJENA PO ŽANRU
// =====================================================

MATCH (f:Film)

WITH f.zanr AS zanr,
count(f) AS broj,
avg(f.ocjena) AS prosjecna_ocjena

WHERE broj > 1

RETURN zanr,
broj,
round(prosjecna_ocjena * 10) / 10 AS ocjena
ORDER BY prosjecna_ocjena DESC;
// =====================================================
// KORAK 6 — REDATELJI I NJIHOVI FILMOVI
// =====================================================

MATCH (o:Osoba)-[:REZIRAO]->(f:Film)

WITH o.ime AS redatelj,
count(f) AS filmova,
collect(f.naslov) AS naslovi

RETURN redatelj,
filmova,
naslovi
ORDER BY filmova DESC;
// =====================================================
// ZADATAK 6 — UKUPAN BROJ FILMOVA I
// PROSJEČNA OCJENA
// =====================================================

MATCH (f:Film)

RETURN count(f) AS ukupan_broj_filmova,
avg(f.ocjena) AS prosjecna_ocjena;
// =====================================================
// ZADATAK 6 — BROJ FILMOVA PO ŽANRU I
// MAKSIMALNA OCJENA
// =====================================================

MATCH (f:Film)

WITH f.zanr AS zanr,
count(f) AS broj_filmova,
max(f.ocjena) AS maksimalna_ocjena

RETURN zanr,
broj_filmova,
maksimalna_ocjena
ORDER BY broj_filmova DESC;
// =====================================================
// ZADATAK 6 — GRAD S NAJVIŠE OSOBA
// =====================================================

MATCH (o:Osoba)-[:ZIVI_U]->(g:Grad)

WITH g,
count(o) AS broj_osoba,
collect(o.ime) AS osobe

ORDER BY broj_osoba DESC
LIMIT 1

RETURN g.naziv AS grad,
broj_osoba,
osobe;
// =====================================================
// ZADATAK 6 — LISTA GLUMACA PO FILMOVIMA
// =====================================================

MATCH (o:Osoba)-[:GLUMIO_U]->(f:Film)

WITH f.naslov AS film,
collect(o.ime) AS glumci

RETURN film,
glumci
ORDER BY film;
// =====================================================
// KORAK 7 — INDEXI
// =====================================================

CREATE INDEX film_ocjena
FOR (f:Film)
ON (f.ocjena);

CREATE INDEX film_naslov
FOR (f:Film)
ON (f.naslov);

CREATE INDEX osoba_ime
FOR (o:Osoba)
ON (o.ime);
// =====================================================
// KORAK 7 — CONSTRAINT
// =====================================================

CREATE CONSTRAINT film_naslov_unique IF NOT EXISTS
FOR (f:Film)
REQUIRE f.naslov IS UNIQUE;
// =====================================================
// KORAK 7 — NOT NULL CONSTRAINT
// =====================================================

// Napomena:
// Ovaj constraint radi samo u Neo4j Enterprise Edition.
// U Community Edition baca grešku.

CREATE CONSTRAINT film_naslov_nn
FOR (f:Film)
REQUIRE f.naslov IS NOT NULL;
// =====================================================
// KORAK 7 — PROVJERA INDEXA I CONSTRAINTA
// =====================================================

SHOW INDEXES;

SHOW CONSTRAINTS;
CREATE (:Izvodac {
    ime: 'Dubioza Kolektiv',
    drzava: 'BiH',
    godina_osnivanja: 2003
})

CREATE (:Izvodac {
    ime: 'Bijelo Dugme',
    drzava: 'BiH',
    godina_osnivanja: 1974
})

CREATE (:Izvodac {
    ime: 'Prljavo Kazaliste',
    drzava: 'Hrvatska',
    godina_osnivanja: 1977
})

CREATE (:Izvodac {
    ime: 'Parni Valjak',
    drzava: 'Hrvatska',
    godina_osnivanja: 1975
})

CREATE (:Izvodac {
    ime: 'Crvena Jabuka',
    drzava: 'BiH',
    godina_osnivanja: 1985
})

CREATE (:Izvodac {
    ime: 'Zabranjeno Pusenje',
    drzava: 'BiH',
    godina_osnivanja: 1980
})// =====================================================
// ZAVRŠNI ZADATAK — GLAZBENA SCENA
// KREIRANJE ČVOROVA IZVODAC
// =====================================================

CREATE (:Izvodac {
ime: 'Dubioza Kolektiv',
drzava: 'BiH',
godina_osnivanja: 2003
});

CREATE (:Izvodac {
ime: 'Bijelo Dugme',
drzava: 'BiH',
godina_osnivanja: 1974
});

CREATE (:Izvodac {
ime: 'Prljavo Kazaliste',
drzava: 'Hrvatska',
godina_osnivanja: 1977
});

CREATE (:Izvodac {
ime: 'Parni Valjak',
drzava: 'Hrvatska',
godina_osnivanja: 1975
});

CREATE (:Izvodac {
ime: 'Crvena Jabuka',
drzava: 'BiH',
godina_osnivanja: 1985
});

CREATE (:Izvodac {
ime: 'Zabranjeno Pusenje',
drzava: 'BiH',
godina_osnivanja: 1980
});
// =====================================================
// ZAVRŠNI ZADATAK — KREIRANJE ČVOROVA ZANR
// =====================================================

CREATE (:Zanr {naziv:'Rock'});

CREATE (:Zanr {naziv:'Pop'});

CREATE (:Zanr {naziv:'Punk'});

CREATE (:Zanr {naziv:'Alternative'});
// =====================================================
// ZAVRŠNI ZADATAK — VEZE OBJAVIO
// =====================================================

MATCH (i:Izvodac {ime:'Dubioza Kolektiv'}), (a:Album {naziv:'Wild Wild East'})
CREATE (i)-[:OBJAVIO]->(a);

MATCH (i:Izvodac {ime:'Bijelo Dugme'}), (a:Album {naziv:'Bitanga i princeza'})
CREATE (i)-[:OBJAVIO]->(a);

MATCH (i:Izvodac {ime:'Bijelo Dugme'}), (a:Album {naziv:'Pljuni i zapjevaj moja Jugoslavijo'})
CREATE (i)-[:OBJAVIO]->(a);

MATCH (i:Izvodac {ime:'Prljavo Kazaliste'}), (a:Album {naziv:'Heroj ulice'})
CREATE (i)-[:OBJAVIO]->(a);

MATCH (i:Izvodac {ime:'Prljavo Kazaliste'}), (a:Album {naziv:'Mojoj majci'})
CREATE (i)-[:OBJAVIO]->(a);

MATCH (i:Izvodac {ime:'Parni Valjak'}), (a:Album {naziv:'Radovi na cesti'})
CREATE (i)-[:OBJAVIO]->(a);

MATCH (i:Izvodac {ime:'Parni Valjak'}), (a:Album {naziv:'Delta'})
CREATE (i)-[:OBJAVIO]->(a);

MATCH (i:Izvodac {ime:'Crvena Jabuka'}), (a:Album {naziv:'Crveno'})
CREATE (i)-[:OBJAVIO]->(a);

MATCH (i:Izvodac {ime:'Crvena Jabuka'}), (a:Album {naziv:'Ja nisam odavle'})
CREATE (i)-[:OBJAVIO]->(a);

MATCH (i:Izvodac {ime:'Zabranjeno Pusenje'}), (a:Album {naziv:'Pozdrav iz zemlje Safari'})
CREATE (i)-[:OBJAVIO]->(a);

// =====================================================
// ZAVRŠNI ZADATAK — VEZE PRIPADA_ZANRU
// =====================================================

MATCH (a:Album {naziv:'Wild Wild East'}), (z:Zanr {naziv:'Alternative'})
CREATE (a)-[:PRIPADA_ZANRU]->(z);

MATCH (a:Album {naziv:'Bitanga i princeza'}), (z:Zanr {naziv:'Rock'})
CREATE (a)-[:PRIPADA_ZANRU]->(z);

MATCH (a:Album {naziv:'Pljuni i zapjevaj moja Jugoslavijo'}), (z:Zanr {naziv:'Rock'})
CREATE (a)-[:PRIPADA_ZANRU]->(z);

MATCH (a:Album {naziv:'Heroj ulice'}), (z:Zanr {naziv:'Punk'})
CREATE (a)-[:PRIPADA_ZANRU]->(z);

MATCH (a:Album {naziv:'Mojoj majci'}), (z:Zanr {naziv:'Rock'})
CREATE (a)-[:PRIPADA_ZANRU]->(z);

MATCH (a:Album {naziv:'Crveno'}), (z:Zanr {naziv:'Pop'})
CREATE (a)-[:PRIPADA_ZANRU]->(z);

MATCH (a:Album {naziv:'Ja nisam odavle'}), (z:Zanr {naziv:'Pop'})
CREATE (a)-[:PRIPADA_ZANRU]->(z);

MATCH (a:Album {naziv:'Delta'}), (z:Zanr {naziv:'Rock'})
CREATE (a)-[:PRIPADA_ZANRU]->(z);

MATCH (a:Album {naziv:'Radovi na cesti'}), (z:Zanr {naziv:'Rock'})
CREATE (a)-[:PRIPADA_ZANRU]->(z);

MATCH (a:Album {naziv:'Pozdrav iz zemlje Safari'}), (z:Zanr {naziv:'Punk'})
CREATE (a)-[:PRIPADA_ZANRU]->(z);

// =====================================================
// ZAVRŠNI ZADATAK — VEZE SLICAN
// =====================================================

MATCH (a:Izvodac {ime:'Bijelo Dugme'}), (b:Izvodac {ime:'Parni Valjak'})
CREATE (a)-[:SLICAN]->(b);

MATCH (a:Izvodac {ime:'Crvena Jabuka'}), (b:Izvodac {ime:'Parni Valjak'})
CREATE (a)-[:SLICAN]->(b);

MATCH (a:Izvodac {ime:'Dubioza Kolektiv'}), (b:Izvodac {ime:'Zabranjeno Pusenje'})
CREATE (a)-[:SLICAN]->(b);

MATCH (a:Izvodac {ime:'Prljavo Kazaliste'}), (b:Izvodac {ime:'Bijelo Dugme'})
CREATE (a)-[:SLICAN]->(b);

// =====================================================
// ZAVRŠNI ZADATAK — VEZE SURADIVAO_S
// =====================================================

MATCH (a:Izvodac {ime:'Dubioza Kolektiv'}), (b:Izvodac {ime:'Zabranjeno Pusenje'})
CREATE (a)-[:SURADIVAO_S]->(b);

MATCH (a:Izvodac {ime:'Bijelo Dugme'}), (b:Izvodac {ime:'Crvena Jabuka'})
CREATE (a)-[:SURADIVAO_S]->(b);
// =====================================================
// ZAVRŠNI ZADATAK — VIZUALIZACIJA GLAZBENOG GRAFA
// =====================================================

MATCH (n)-[r]->(m)
RETURN n, r, m;

// =====================================================
// ZAVRŠNI ZADATAK — ALBUMI ODREĐENOG IZVOĐAČA
// =====================================================

MATCH (i:Izvodac)-[:OBJAVIO]->(a:Album)
WHERE i.ime = 'Bijelo Dugme'

RETURN a.naziv,
a.godina,
a.ocjena
ORDER BY a.godina ASC;

// =====================================================
// ZAVRŠNI ZADATAK — ALBUMI S OCJENOM VEĆOM OD 8.0
// =====================================================

MATCH (a:Album)
WHERE a.ocjena > 8.0

RETURN a.naziv,
a.godina,
a.ocjena
ORDER BY a.ocjena DESC;

// =====================================================
// ZAVRŠNI ZADATAK — OPTIONAL MATCH
// =====================================================

MATCH (i:Izvodac)

OPTIONAL MATCH (i)-[:OBJAVIO]->(a:Album)

RETURN i.ime AS izvodac,
count(a) AS broj_albuma
ORDER BY broj_albuma DESC;
// =====================================================
// ZAVRŠNI ZADATAK — NAJKRAĆI PUT IZMEĐU
// DVA IZVOĐAČA
// =====================================================

MATCH p = shortestPath(
(a:Izvodac {ime:'Dubioza Kolektiv'})
-[:SLICAN|SURADIVAO_S*1..5]-
(b:Izvodac {ime:'Parni Valjak'})
)

RETURN p,
length(p) AS duljina_puta;
// =====================================================
// ZAVRŠNI ZADATAK — BROJ ALBUMA I
// PROSJEČNA OCJENA PO ŽANRU
// =====================================================

MATCH (a:Album)-[:PRIPADA_ZANRU]->(z:Zanr)

WITH z.naziv AS zanr,
count(a) AS broj_albuma,
avg(a.ocjena) AS prosjecna_ocjena

WHERE prosjecna_ocjena > 7.5

RETURN zanr,
broj_albuma,
round(prosjecna_ocjena * 10) / 10 AS prosjecna_ocjena
ORDER BY prosjecna_ocjena DESC;
// =====================================================
// ZAVRŠNI ZADATAK — UNIQUENESS CONSTRAINT
// =====================================================

CREATE CONSTRAINT izvodac_ime_unique IF NOT EXISTS
FOR (i:Izvodac)
REQUIRE i.ime IS UNIQUE;
// =====================================================
// ZAVRŠNI ZADATAK — INDEX NA OCJENU ALBUMA
// =====================================================

CREATE INDEX album_ocjena IF NOT EXISTS
FOR (a:Album)
ON (a.ocjena);
