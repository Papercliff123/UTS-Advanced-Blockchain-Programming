**Marketplace Smart Contract**


**a) Deskripsi singkat kontrak**

Marketplace.sol adalah kontrak tunggal Solidity yang memungkinkan:

  * Akun mendaftar sebagai penjual (registerSeller()).
  
  * Penjual terdaftar menambahkan produk (addProduct(name, price)), price disimpan dalam wei.
  
  * Pembeli membeli produk (buyProduct(id)) dengan mengirimkan jumlah ETH sama persis dengan price.
  
  * Setelah pembelian sukses, kontrak menandai produk sold = true, lalu langsung meneruskan ETH ke seller (menggunakan .call).
  
  * Kontrak memancarkan event ProductAdded dan ProductBought untuk bukti transaksi.



**b) Cara menjalankan & pengujian di Remix**

1. Buka https://remix.ethereum.org

2. Buat file Marketplace.sol lalu paste kode di atas.

3. Compiler: pilih Solidity 0.8.17 (atau compatible ^0.8.x). Tekan Compile.

4. Deploy: Tab "Deploy & Run Transactions"

    * Environment: JavaScript VM (mempunyai beberapa akun demo).
    
    * Account: gunakan Account[0] sebagai seller (contoh) dan Account[1] sebagai buyer.
    
    * Tekan Deploy.

5. Pemanggilan addProduct

    * Pastikan Account[0] (seller) terpilih.
    
    * Panggil registerSeller() terlebih dahulu (optional but follows our contract).
    
    * Panggil addProduct(name, price) dengan price dalam wei. Contoh price 0.01 ETH = 10000000000000000 wei.

6. Transaksi buy sukses

    * Ganti Account menjadi Account[1] (buyer).
    
    * Pilih buyProduct fungsi; masukkan product id (misal 1).
    
    * Di field Value (Remix) masukkan 0.01 ETH (pilih dropdown ETH) or value in wei: 10000000000000000.
    
    * Tekan transact.

7. Pembacaan state products(id)

   * Gunakan getter products(1) (mapping public auto-generated getter) or getProduct(1).
  

c) Asumsi yang digunakan

  * Harga disimpan dalam wei; front-end (jika ada) harus convert ETH→wei.
  
  * Penjual harus registerSeller() sebelum menambah produk (to meet requirement "Hanya penjual valid dapat mendaftarkan produk").
  
  * Tidak ada mekanisme escrow, dispute, atau refund, funds forwarded immediately to seller after purchase (per assignment).
  
  * Tidak ada rating, withdraw function separate, atau off-chain storage included in contract (ke-sederhanaan sesuai soal).
  
  * No access control for reading product data (public getters are available).
