<?php
class ProdukModel {
    public function getProduk() {
       
        return array(
            array('id' => 1, 'nama_produk' => 'baju', 'harga' => 250000),
            array('id' => 2, 'nama_produk' => 'sepatu', 'harga' => 150000),
            array('id' => 3, 'nama_produk' => 'celana', 'harga' => 100000),
            array('id' => 4, 'nama_produk' => 'jaket', 'harga' => 300000)
        );
    }
}
?>
