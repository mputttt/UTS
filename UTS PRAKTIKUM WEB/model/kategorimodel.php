<?php
class KategoriModel {
    public function getKategori() {
        // Implementasi untuk mengambil data kategori dari database
        return array(
            array('id' => 1, 'nama_kategori' => 'baju'),
            array('id' => 2, 'nama_kategori' => 'celana'),
            array('id' => 3, 'nama_kategori' => 'sepatu'),
            array('id' => 4, 'nama_kategori' => 'jaket')
        );
    }
}
?>
