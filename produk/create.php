<?php
// produk/create.php
$judul_halaman = 'Tambah Produk Baru - TikTok Shop by Nenikartika';
require_once __DIR__ . '/../config/db.php';

$nama_produk         = '';
$deskripsi           = '';
$persentase_diskon   = '0';
$masa_berlaku_diskon = '';
$batas_beli_min      = '1';
$batas_beli_maks     = '10';
$id_kategori         = '';
$errors              = [];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $nama_produk         = trim($_POST['nama_produk'] ?? '');
    $deskripsi           = trim($_POST['deskripsi'] ?? '');
    $persentase_diskon   = trim($_POST['persentase_diskon'] ?? '0');
    $masa_berlaku_diskon = trim($_POST['masa_berlaku_diskon'] ?? '');
    $batas_beli_min      = trim($_POST['batas_beli_min'] ?? '1');
    $batas_beli_maks     = trim($_POST['batas_beli_maks'] ?? '10');
    $id_kategori         = trim($_POST['id_kategori'] ?? '');

    if ($nama_produk === '')   $errors[] = 'Nama Produk wajib diisi.';
    if ($id_kategori === '')   $errors[] = 'Kategori wajib dipilih.';
    if (!is_numeric($persentase_diskon) || $persentase_diskon < 0 || $persentase_diskon > 100) {
        $errors[] = 'Persentase Diskon harus berupa angka antara 0 dan 100.';
    }
    if (!is_numeric($batas_beli_min) || (int)$batas_beli_min < 1) {
        $errors[] = 'Batas Beli Minimum harus minimal 1 unit.';
    }
    if (!is_numeric($batas_beli_maks) || (int)$batas_beli_maks < (int)$batas_beli_min) {
        $errors[] = 'Batas Beli Maksimum tidak boleh lebih kecil dari Batas Beli Minimum.';
    }

    // Validasi kalender & waktu diskon secara real-time (WIB)
    $masa_val = null;
    if ((float)$persentase_diskon > 0) {
        if ($masa_berlaku_diskon === '') {
            $errors[] = 'Masa Berlaku Diskon wajib diisi jika produk memiliki diskon promo.';
        } else {
            $ts_masa = strtotime(str_replace('T', ' ', $masa_berlaku_diskon));
            if ($ts_masa === false) {
                $errors[] = 'Format tanggal/waktu Masa Berlaku Diskon tidak valid.';
            } elseif ($ts_masa <= time()) {
                $errors[] = 'Masa Berlaku Diskon tidak boleh menggunakan tanggal atau waktu yang sudah lewat (sebelum waktu saat ini).';
            } else {
                $masa_val = date('Y-m-d H:i:s', $ts_masa);
            }
        }
    } elseif ($masa_berlaku_diskon !== '') {
        $ts_masa = strtotime(str_replace('T', ' ', $masa_berlaku_diskon));
        if ($ts_masa !== false && $ts_masa > time()) {
            $masa_val = date('Y-m-d H:i:s', $ts_masa);
        }
    }

    if (empty($errors)) {
        $desc_val = ($deskripsi === '') ? null : $deskripsi;

        $stmt = $conn->prepare(
            "INSERT INTO PRODUK
                (Nama_Produk, Deskripsi, Persentase_Diskon, Masa_Berlaku_Diskon,
                 Batas_Beli_Min, Batas_Beli_Maks, ID_Kategori)
             VALUES (?, ?, ?, ?, ?, ?, ?)"
        );
        $min_int  = (int)$batas_beli_min;
        $maks_int = (int)$batas_beli_maks;
        $kat_int  = (int)$id_kategori;
        $disk_dbl = (float)$persentase_diskon;

        $stmt->bind_param('ssdsiii',
            $nama_produk, $desc_val, $disk_dbl, $masa_val,
            $min_int, $maks_int, $kat_int
        );

        try {
            $exec_ok = $stmt->execute();
        } catch (mysqli_sql_exception $ex) {
            $exec_ok = false;
        }
        if ($exec_ok) {
            header('Location: index.php?sukses=produk_ditambah');
            exit;
        } else {
            $errno = $conn->errno;
            $errmsg = $conn->error;
            if ($errno === 1644) {
                $errors[] = htmlspecialchars($errmsg);
            } elseif ($errno === 3819) {
                if (strpos($errmsg, 'chk_produk_diskon') !== false) {
                    $errors[] = 'Persentase diskon harus berada di antara 0% hingga 100%.';
                } elseif (strpos($errmsg, 'chk_produk_batas_min') !== false) {
                    $errors[] = 'Batas beli minimum harus bernilai 1 atau lebih.';
                } elseif (strpos($errmsg, 'chk_produk_batas') !== false) {
                    $errors[] = 'Batas beli minimum tidak boleh melebihi batas beli maksimum.';
                } else {
                    $errors[] = 'Data yang dimasukkan melanggar batasan CHECK constraint pada database.';
                }
            } else {
                $errors[] = 'Gagal menyimpan data produk: ' . htmlspecialchars($errmsg);
            }
        }
    }
}

$result_kategori = $conn->query("SELECT ID_Kategori, Nama_Kategori FROM KATEGORI ORDER BY Nama_Kategori");
include __DIR__ . '/../layout/header.php';
?>

<div class="row justify-content-center">
<div class="col-lg-8">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h2 class="fw-bold mb-1" style="color: var(--navy-dark);">Tambah Produk Baru</h2>
            <small class="text-muted">Masukkan data produk pakaian baru ke dalam katalog.</small>
        </div>
        <a href="index.php" class="btn btn-outline-secondary btn-sm" title="Kembali">&larr;</a>
    </div>

    <?php if (!empty($errors)): ?>
    <div class="alert alert-danger alert-dismissible fade show border-0 shadow-sm">
        <strong>Terjadi kesalahan input:</strong>
        <ul class="mb-0 mt-1">
        <?php foreach ($errors as $e): ?>
            <li><?= htmlspecialchars($e) ?></li>
        <?php endforeach; ?>
        </ul>
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
    <?php endif; ?>

    <form method="post" class="card p-4 p-md-5 border-0 shadow-sm bg-white mb-5" style="border-top: 4px solid var(--yellow-line) !important;">
        <div class="mb-3">
            <label for="nama_produk" class="form-label fw-semibold">Nama Produk Pakaian <span class="text-danger">*</span></label>
            <input type="text" class="form-control form-control-lg" id="nama_produk" name="nama_produk"
                   value="<?= htmlspecialchars($nama_produk) ?>" required maxlength="100" placeholder="cth: Kaos Oversize Polos">
        </div>

        <div class="mb-3">
            <label for="id_kategori" class="form-label fw-semibold">Kategori Katalog <span class="text-danger">*</span></label>
            <select class="form-select" id="id_kategori" name="id_kategori" required>
                <option value="">-- Pilih Kategori --</option>
                <?php while ($kat = $result_kategori->fetch_assoc()): ?>
                <option value="<?= $kat['ID_Kategori'] ?>"
                    <?= ($id_kategori == $kat['ID_Kategori']) ? 'selected' : '' ?>>
                    <?= htmlspecialchars($kat['Nama_Kategori']) ?>
                </option>
                <?php endwhile; ?>
            </select>
        </div>

        <div class="mb-3">
            <label for="deskripsi" class="form-label fw-semibold">Deskripsi Bahan &amp; Produk</label>
            <textarea class="form-control" id="deskripsi" name="deskripsi" rows="3" placeholder="Informasi bahan, model potongan, petunjuk pemakaian..."><?= htmlspecialchars($deskripsi) ?></textarea>
        </div>

        <div class="row g-3 mb-3">
            <div class="col-md-6">
                <label for="persentase_diskon" class="form-label fw-semibold">Diskon Promo (1 - 100%)</label>
                <div class="input-group">
                    <input type="number" class="form-control" id="persentase_diskon" name="persentase_diskon"
                           value="<?= htmlspecialchars($persentase_diskon) ?>" min="0" max="100" step="1">
                    <span class="input-group-text">%</span>
                </div>
                <small class="text-muted">Masukkan 0 jika tanpa diskon.</small>
            </div>
            <div class="col-md-6">
                <label for="masa_berlaku_diskon" class="form-label fw-semibold">Batas Waktu Diskon (Tanggal &amp; Jam)</label>
                <input type="datetime-local" class="form-control" id="masa_berlaku_diskon" name="masa_berlaku_diskon"
                       min="<?= date('Y-m-d\TH:i') ?>"
                       value="<?= htmlspecialchars($masa_berlaku_diskon) ?>">
                <small id="info_sisa_diskon" class="text-muted d-block mt-1">Pilih waktu di masa mendatang (real-time WIB).</small>
            </div>
        </div>

        <div class="row g-3 mb-4">
            <div class="col-md-6">
                <label for="batas_beli_min" class="form-label fw-semibold">Batas Beli Minimum <span class="text-danger">*</span></label>
                <input type="number" class="form-control" id="batas_beli_min" name="batas_beli_min"
                       value="<?= htmlspecialchars($batas_beli_min) ?>" min="1" required>
            </div>
            <div class="col-md-6">
                <label for="batas_beli_maks" class="form-label fw-semibold">Batas Beli Maksimum <span class="text-danger">*</span></label>
                <input type="number" class="form-control" id="batas_beli_maks" name="batas_beli_maks"
                       value="<?= htmlspecialchars($batas_beli_maks) ?>" min="1" required>
            </div>
        </div>

        <div class="d-flex gap-2">
            <button type="submit" class="btn btn-navy px-4 py-2 shadow-sm">Simpan Produk</button>
            <a href="index.php" class="btn btn-outline-secondary px-3 py-2">Batal</a>
        </div>
    </form>
</div>
</div>

<script>
(function() {
    const inpDiskon = document.getElementById('persentase_diskon');
    const inpMasa   = document.getElementById('masa_berlaku_diskon');
    const infoSisa  = document.getElementById('info_sisa_diskon');

    function getLocalNowISO() {
        const d = new Date();
        const pad = n => String(n).padStart(2, '0');
        return `${d.getFullYear()}-${pad(d.getMonth()+1)}-${pad(d.getDate())}T${pad(d.getHours())}:${pad(d.getMinutes())}`;
    }

    function updateValidasiDiskon() {
        const nowIso = getLocalNowISO();
        inpMasa.min = nowIso;
        const pct = parseFloat(inpDiskon.value) || 0;
        inpMasa.required = pct > 0;

        if (!inpMasa.value) {
            infoSisa.className = 'text-muted d-block mt-1';
            infoSisa.textContent = pct > 0 ? 'Wajib diisi untuk diskon aktif (minimal setelah waktu saat ini).' : 'Opsional jika tanpa diskon.';
            return;
        }
        const target = new Date(inpMasa.value);
        const diffMs = target - new Date();
        if (diffMs <= 0) {
            infoSisa.className = 'text-danger fw-semibold d-block mt-1';
            infoSisa.textContent = 'Tanggal/waktu sudah lewat! Pilih waktu yang lebih baru dari sekarang.';
        } else {
            const totalJam = Math.floor(diffMs / 3600000);
            const sisaMenit = Math.floor((diffMs % 3600000) / 60000);
            const hari = Math.floor(totalJam / 24);
            const jam = totalJam % 24;
            infoSisa.className = 'text-success fw-semibold d-block mt-1';
            infoSisa.textContent = hari > 0
                ? `Durasi promo: ${hari} hari ${jam} jam (${totalJam} jam ${sisaMenit} menit)`
                : `Durasi promo: ${jam} jam ${sisaMenit} menit`;
        }
    }

    inpDiskon.addEventListener('input', updateValidasiDiskon);
    inpMasa.addEventListener('input', updateValidasiDiskon);
    inpMasa.addEventListener('change', updateValidasiDiskon);
    updateValidasiDiskon();
})();
</script>

<?php include __DIR__ . '/../layout/footer.php'; ?>
