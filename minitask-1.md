# Minitask 1 DB

Create ERD Sistem Perpustakaan

## dbdiagram.io

```
Table BUKU {
  id_buku string [pk]
  nama_buku string
  penerbit string
  tahun_terbit decimal
  stok decimal
  id_kategori string [not null]
}

Table KATEGORI {
  id_kategori string [pk]
  nama_kategori string
}

Table PETUGAS {
  id_petugas string [pk]
  nama_petugas string
}

Table PEMINJAMAN {
  id_peminjaman string [pk]
  id_anggota string [not null]
  id_buku string [not null]
  id_petugas string [not null]
}

Table ANGGOTA {
  id_anggota string [pk]
  nama_anggota string
}

Ref: "KATEGORI"."id_kategori" <? "BUKU"."id_kategori"

Ref: "PETUGAS"."id_petugas" <? "PEMINJAMAN"."id_petugas"

Ref: "ANGGOTA"."id_anggota" <? "PEMINJAMAN"."id_anggota"

Ref: "BUKU"."id_buku" <? "PEMINJAMAN"."id_buku"

```

## mermaid

```mermaid

erDiagram

BUKU {
  string id_buku PK
  string nama_buku
  string penerbit
  decimal tahun_terbit
  decimal stok
  string id_kategori FK
  string id_rak_buku FK
}

RAK_BUKU {
  string id_rak_buku PK
  string kode_rak_buku
  string id_kategori FK
}

KATEGORI {
  string id_kategori PK
  string nama_kategori FK
}


PETUGAS {
  string id_petugas PK
  string nama_petugas
}

PEMINJAMAN {
  string id_peminjaman PK
  string id_anggota FK
  string id_buku Fk
  string id_petugas FK
}

ANGGOTA {
  string id_anggota PK
  string nama_anggota
}

BUKU }o--|| KATEGORI : one_to_many

BUKU ||--o{ PEMINJAMAN : one_to_many

ANGGOTA ||--o{ PEMINJAMAN : one_to_many

PETUGAS ||--o{ PEMINJAMAN : one_to_many

BUKU }o--|| RAK_BUKU : one_to_many

RAK_BUKU }o--|| KATEGORI : one_to_many

```
