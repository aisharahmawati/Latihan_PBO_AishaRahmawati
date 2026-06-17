<?php
// TiketVelvet.php
require_once 'Tiket.php';

class TiketVelvet extends Tiket {
    private $bantalSelimutPack;
    private $layananButler;

    public function __construct($data) {
        parent::__construct($data);
        $this->bantalSelimutPack = $data['bantal_selimut_pack'];
        $this->layananButler     = $data['layanan_butler'];
    }

    /**
     * OVERRIDING: Menghitung total harga untuk kelas Velvet
     * Logika: (jumlah_kursi * hargaDasarTiket) * 1.50 (Surcharge premium 50%)
     */
    public function hitungTotalHarga() {
        return ($this->jumlah_kursi * $this->hargaDasarTiket) * 1.50;
    }

    public function tampilkanInfoFasilitas() {
        return "Fasilitas Velvet: Paket Kenyamanan (" . ($this->bantalSelimutPack ?? "Tidak Tersedia") . ") | Layanan: " . ($this->layananButler ?? "Tidak Aktif");
    }

    // ==================== FUNGSI QUERY DATABASE ====================
    /**
     * Mengambil semua data tiket berjenis 'velvet' dari database
     * dan mengubahnya menjadi kumpulan objek TiketVelvet
     */
    public static function ambilSemuaData($dbConnection) {
        $query = "SELECT * FROM tabel_tiket WHERE jenis_studio = 'velvet'";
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