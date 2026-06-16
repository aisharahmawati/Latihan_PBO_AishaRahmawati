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

    public function hitungTotalHarga() {
        return $this->hargaDasarTiket * $this->jumlah_kursi;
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
            // Instansiasi langsung menjadi objek TiketRegular
            $daftarTiket[] = new self($row);
        }
        return $daftarTiket;
    }
}
?>