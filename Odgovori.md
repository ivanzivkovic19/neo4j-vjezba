# Zadatak 1 — Provjera okruženja

Neo4j eksponira dva glavna porta: 7474 i 7687.

Port 7474 koristi se za HTTP pristup Neo4j Browseru preko preglednika. Putem njega moguće je otvarati Neo4j sučelje, pisati Cypher upite i pregledavati rezultate u obliku tablice ili grafa.

Port 7687 koristi Bolt protokol koji služi za komunikaciju između aplikacije i Neo4j baze podataka. Taj port se najčešće koristi kada se Neo4j povezuje s programskim jezicima poput Pythona, Jave ili JavaScripta.

# Zadatak 2 — CREATE i MERGE

CREATE uvijek kreira novi čvor ili vezu bez provjere postoji li već isti podatak u bazi. Zbog toga može doći do duplikata ako se isti upit pokrene više puta.

MERGE prvo provjerava postoji li već odgovarajući čvor ili veza. Ako postoji koristi postojeći, a ako ne postoji kreira novi element.

# Zadatak 4 — MATCH i OPTIONAL MATCH

MATCH vraća samo rezultate gdje postoji potpuno podudaranje s traženim uzorkom. Ako neka veza ne postoji, rezultat se neće prikazati.

OPTIONAL MATCH vraća i rezultate kod kojih dio veze ne postoji, ali će tada vrijednost biti null. Na primjer, pomoću OPTIONAL MATCH moguće je prikazati sve osobe, uključujući i one koje nisu režirale nijedan film.
# Zadatak 5 — shortestPath

Ako shortestPath ne pronađe put između dva čvora, upit ne vraća rezultat jer između čvorova ne postoji povezanost u grafu. To znači da varijabla puta nema vrijednost i red se ne prikazuje u rezultatu.
# Završni zadatak

Neo4j bih koristio umjesto PostgreSQL-a kada su veze između podataka vrlo važne i kada podaci prirodno izgledaju kao mreža povezanih elemenata. U glazbenoj bazi to su veze između izvođača, albuma i žanrova.

Jedan primjer je sustav preporuka gdje preko veza SLICAN i SURADIVAO_S možemo pronaći slične izvođače i njihove albume. Takve upite je u relacijskim bazama teže napisati jer zahtijevaju veliki broj JOIN operacija.

Neo4j je također vrlo praktičan za pronalazak najkraćeg puta između dva izvođača i analizu njihove povezanosti. U PostgreSQL-u bi za to bili potrebni složeni rekurzivni upiti koji postaju sporiji kako baza raste.

Graf baza je zbog toga jednostavnija i učinkovitija za analizu povezanosti i preporuka u glazbenim sustavima.
