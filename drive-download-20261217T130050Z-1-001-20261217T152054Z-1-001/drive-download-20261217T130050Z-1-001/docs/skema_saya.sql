PRAGMA foreign_keys = ON;
DROP TABLE IF EXISTS transaksi_tiket;
DROP TABLE IF EXISTS event;
DROP TABLE IF EXISTS pengunjung;

CREATE TABLE event (
    id_event INTEGER PRIMARY KEY AUTOINCREMENT,
    nama_event TEXT NOT NULL UNIQUE,
    kabupaten TEXT NOT NULL CHECK (kabupaten IN ('Badung', 'Buleleng', 'Denpasar', 'Gianyar', 'Tabanan', 'Karangasem', 'Klungkung', 'Bangli', 'Jembrana')),
    durasi_menit INTEGER NOT NULL CHECK (durasi_menit > 0),
    durasi_jam REAL NOT NULL CHECK (durasi_jam > 0)
);
CREATE TABLE pengunjung (
    id_pengunjung INTEGER PRIMARY KEY AUTOINCREMENT,
    asal_pengunjung TEXT NOT NULL UNIQUE CHECK (asal_pengunjung IN ('Domestik', 'Mancanegara'))
);
CREATE TABLE transaksi_tiket (
    id_tiket TEXT PRIMARY KEY,
    id_event INTEGER NOT NULL,
    id_pengunjung INTEGER NOT NULL,
    tanggal_event TEXT NOT NULL CHECK (length(tanggal_event) = 10),
    jenis_tiket TEXT NOT NULL CHECK (jenis_tiket IN ('VIP', 'Reguler', 'Pelajar')),
    jumlah_tiket INTEGER NOT NULL CHECK (jumlah_tiket > 0),
    harga_satuan INTEGER NOT NULL CHECK (harga_satuan >= 10000),
    total_pendapatan INTEGER NOT NULL CHECK (total_pendapatan > 0),
    akhir_pekan INTEGER NOT NULL CHECK (akhir_pekan IN (0, 1)),
    komentar_bersih TEXT,
    FOREIGN KEY (id_event) REFERENCES event(id_event) ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_pengunjung) REFERENCES pengunjung(id_pengunjung) ON UPDATE CASCADE ON DELETE RESTRICT
);
CREATE INDEX idx_transaksi_event ON transaksi_tiket(id_event);
CREATE INDEX idx_transaksi_pengunjung ON transaksi_tiket(id_pengunjung);
CREATE INDEX idx_transaksi_tanggal ON transaksi_tiket(tanggal_event);