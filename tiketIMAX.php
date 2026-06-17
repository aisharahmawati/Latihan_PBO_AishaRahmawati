<?php
// TiketIMAX.php
require_once 'Tiket.php';

class TiketIMAX extends Tiket {
    private $kacamata3d;
    private $efekGerakFitur;

    public function __construct($data) {
        parent::__construct($data);
        $this->kacamata3d     = $data['kacamata_3d_id'];
        $this->efekGerakFitur = $data['efek_gerak_fitur'];
    }

    /**
     * OVERRIDING: Menghitung total harga untuk kelas IMAX
     * Logika: (jumlah_kursi * hargaDasarTiket) + Rp 35.000 (biaya flat teknologi)
     */
    public function hitungTotalHarga() {
        $biayaTeknologiIMAX = 35000;
        return ($this->jumlah_kursi * $this->hargaDasarTiket) + $biayaTeknologiIMAX;
    }

    public function tampilkanInfoFasilitas() {
        $info3d = !empty($this->kacamata3d) ? "Termasuk Kacamata 3D (ID: " . $this->kacamata3d . ")" : "Format 2D";
        return "Fasilitas IMAX: " . $info3d . " | Efek Kursi: " . ($this->efekGerakFitur ?? "Standard Shaker");
    }

    // ==================== FUNGSI QUERY DATABASE ====================
    /**
     * Mengambil semua data tiket berjenis 'IMAX' dari database
     * dan mengubahnya menjadi kumpulan objek TiketIMAX
     */
    public static function ambilSemuaData($dbConnection) {
        $query = "SELECT * FROM tabel_tiket WHERE jenis_studio = 'IMAX'";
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