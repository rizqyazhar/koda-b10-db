# Minitask 2 DB

Create ERD Ewallet

## dbdiagram.io

```
Table USER {
  id_user string [pk]
  nama_user string
  no_telpon string
  saldo decimal
}

Table LAYANAN {
  id_layanan string [pk]
  nama_layanan string
}

Table TRANSAKSI {
  id_transaksi string [pk]
  tgl_transaksi datetime
  id_layanan string
  id_user string
}

Ref: "USER"."id_user" < "TRANSAKSI"."id_user"

Ref: "LAYANAN"."id_layanan" <> "TRANSAKSI"."id_layanan"

```

## mermaid

```mermaid

erDiagram

USER {
  string id_user PK
  string nama_user
  string no_telpon
  saldo decimal
}

LAYANAN {
  string id_layanan PK
  string nama_layanan
}

TRANSAKSI {
  string id_transaksi PK
  datetime tgl_transaksi
  string id_layanan
  string id_user
}

USER ||--|{ TRANSAKSI : one_to_many
TRANSAKSI }|--|{ LAYANAN : many_to_many

```
