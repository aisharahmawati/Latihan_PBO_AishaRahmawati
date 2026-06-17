<?php
// TiketRegular.php
require_once 'Tiket.php';

class TiketRegular extends Tiket {
    private $tipeAudio;
    private $lokasiBaris;

    public function __construct($data) {
        parent::__construct($data);
        $this->tipeAudio   = $data['tipe_audio'];
        $this->lokasiBaris = $data['lokasi_baris'];
    }

    /**
     * OVERRIDING: Menghitung total harga untuk kelas Regular
     * Logika: Tarif standar murni (jumlah_kursi * hargaDasarTiket)
     */
    public function hitungTotalHarga() {
        return $this->jumlah_kursi * $this->hargaDasarTiket;
    }

    public function tampilkanInfoFasilitas() {
        return "Tipe Audio: " . ($this->tipeAudio ?? "Standar") . " | Posisi Kursi: " . $this->lokasiBaris;
    }

    // ==================== FUNGSI QUERY DATABASE ====================
    /**
     * Mengambil semua data tiket berjenis 'regular' dari database
     * dan mengubahnya menjadi kumpulan objek TiketRegular (Array of Objects)
     */
    public static function ambilSemuaData($dbConnection) {
        $query = "SELECT * FROM tabel_tiket WHERE jenis_studio = 'regular'";
        $stmt = $dbConnection->prepare($query);
        $stmt->execute();

        $daftarTiket = [];
        while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
            $daftarTiket[] = new self($row);
        }
        return $daftarTiket;
    }
}
?>