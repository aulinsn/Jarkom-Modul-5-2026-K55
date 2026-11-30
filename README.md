# Jarkom-Modul-5-2026-K55

## Anggota Kelompok

| Nama | NRP |
| ---- | --- |
| Arjunina Maqbulin Usman | 5027251007 |
| M. Rama Maulana Wafa | 5027251019 |

# Laporan Resmi Praktikum Modul 5 - Jaringan Komputer 2026

Pada modul ini, kami membangun jaringan "Tokyo-3" yang terdiri dari 17 router, 17 switch, dan 25 host. Seluruh jaringan dikeluarkan ke internet hanya lewat satu pintu, yaitu **Gendou** yang terhubung ke **NAT1**. 

**Prefix IP Kelompok:** `10.91.0.0/16`

**Template node:** Semua memakai `debinet`, kecuali Sachiel, Entry-Plug, Dummy-Plug, dan Spy memakai `alpinet`. 

---

## Babak 1

### Soal 1

**Deskripsi Soal:**
Gendo tidak mentoleransi pemborosan, sehingga tiap subnet harus memakai prefix terkecil yang muat. Prefix IP kelompok dibagi dengan VLSM untuk 17 LAN dan 16 link antar-router, berurutan dari kebutuhan terbesar. Hasilnya berupa tabel (network, prefix, gateway, broadcast, IP terpakai, dan sisa), gambar pohon IP dengan subnet jalur Dummy-Plug ke Armisael dilingkari, dan penjelasan hitungan satu subnet.

**Topologi:**                                         
![Topologi Jaringan](assets/1_topologi.png)                                

**Langkah Pengerjaan:**
1. **Kebutuhan alamat** tiap subnet dihitung dari `jumlah host + 1 gateway + 2` (alamat network dan broadcast).
2. **Prefix terkecil** dipilih dari rumus `2^n >= kebutuhan alamat`, dengan `prefix = 32 - n`.
3. **Pengurutan** dari blok terbesar ke terkecil. Untuk blok yang sama besar, LAN didahulukan daripada link, lalu mengikuti urutan tabel soal. Urutan 16 link mengikuti urutan jalur kabel dari Gendou ke bawah karena soal tidak menentukannya.
4. **Alokasi** dimulai dari `10.91.0.0` dan dilakukan berurutan tanpa celah. Alokasi berakhir di `10.91.4.171`, dan `10.91.4.172` sampai `10.91.255.255` masih kosong.

**Tabel Topologi:**

![alt text](assets/topologi_2.png)

![Tabel VLSM](/assets/1_tabel_vlsm.png)


**Pohon IP:**

```mermaid
%%{init: {'theme': 'dark', 'flowchart': {'curve': 'stepBefore', 'nodeSpacing': 15, 'rankSpacing': 35}}}%%
flowchart LR
    classDef root fill:#e0e0e0,stroke:#ffffff,stroke-width:2px,color:#000000,font-weight:bold
    classDef subnet fill:#cccccc,stroke:#888888,stroke-width:1px,color:#000000
    classDef leaf fill:#222222,stroke:#777777,stroke-width:1px,color:#e0e0e0
    classDef highlight fill:#3b1419,stroke:#e53935,stroke-width:2px,color:#ffffff,font-weight:bold

    ROOT(["10.91.0.0/21"]):::root

    %% Cabang Atas (/22 pertama)
    S22_1(["/22"]):::subnet
    ROOT --> S22_1

    N1["N1 · 0.0/23 · Switch-Quarters"]:::leaf
    S23_1(["/23"]):::subnet
    S22_1 --> N1
    S22_1 --> S23_1

    N2["N2 · 2.0/24 · Switch-Comm"]:::leaf
    S24_1(["/24"]):::subnet
    S23_1 --> N2
    S23_1 --> S24_1

    N3["N3 · 3.0/25 · Switch-Hangar"]:::leaf
    S25_1(["/25"]):::subnet
    S24_1 --> N3
    S24_1 --> S25_1

    N4["N4 · 3.128/26 · Switch-Bunker"]:::leaf
    S26_1(["/26"]):::subnet
    S25_1 --> N4
    S25_1 --> S26_1

    N5["N5 · 3.192/27 · Switch-Medic"]:::leaf
    N6["N6 · 3.224/27 · Switch-Relay"]:::leaf
    S26_1 --> N5
    S26_1 --> N6

    %% Cabang Bawah (/22 kedua -> /23 -> /24)
    S22_2(["/22"]):::subnet
    S23_2(["/23"]):::subnet
    S24_2(["/24"]):::subnet
    ROOT --> S22_2 --> S23_2 --> S24_2

    %% Sub-cabang atas dari /24 (/25 pertama)
    S25_2(["/25"]):::subnet
    S24_2 --> S25_2

    S26_2(["/26"]):::subnet
    S26_3(["/26"]):::subnet
    S25_2 --> S26_2
    S25_2 --> S26_3

    N7["N7 · 4.0/27 · Switch-Garden"]:::leaf
    S27_1(["/27"]):::subnet
    S26_2 --> N7
    S26_2 --> S27_1

    N8["N8 · 4.32/28 · Switch-Dock"]:::leaf
    S28_1(["/28"]):::subnet
    S27_1 --> N8
    S27_1 --> S28_1

    N9["N9 · 4.48/29 · Switch-Lab"]:::highlight
    N10["N10 · 4.56/29 · Switch-Terminal"]:::leaf
    S28_1 --> N9
    S28_1 --> N10

    %% Sub-cabang /26 ketiga
    S27_2(["/27"]):::subnet
    S27_3(["/27"]):::subnet
    S26_3 --> S27_2
    S26_3 --> S27_3

    S28_2(["/28"]):::subnet
    S28_3(["/28"]):::subnet
    S27_2 --> S28_2
    S27_2 --> S28_3

    N11["N11 · 4.64/29 · Switch-Cage"]:::leaf
    N12["N12 · 4.72/29 · Switch-Dogma"]:::leaf
    S28_2 --> N11
    S28_2 --> N12

    N13["N13 · 4.80/29 · Switch-Monolith"]:::highlight
    N14["N14 · 4.88/29 · Switch-Radar"]:::leaf
    S28_3 --> N13
    S28_3 --> N14

    %% Sub-cabang /27 ketiga
    S28_4(["/28"]):::subnet
    S28_5(["/28"]):::subnet
    S27_3 --> S28_4
    S27_3 --> S28_5

    S29_1(["/29"]):::subnet
    S29_2(["/29"]):::subnet
    S28_4 --> S29_1
    S28_4 --> S29_2

    N15["N15 · 4.96/30 · Switch-Archive"]:::leaf
    N16["N16 · 4.100/30 · Switch-Intel"]:::leaf
    S29_1 --> N15
    S29_1 --> N16

    N17["N17 · 4.104/30 · Switch-Cmd"]:::leaf
    N18["N18 · 4.108/30 · Gendou–Yui"]:::leaf
    S29_2 --> N17
    S29_2 --> N18

    S29_3(["/29"]):::subnet
    S29_4(["/29"]):::subnet
    S28_5 --> S29_3
    S28_5 --> S29_4

    N19["N19 · 4.112/30 · Gendou–Hikari"]:::leaf
    N20["N20 · 4.116/30 · Gendou–Asuka"]:::highlight
    S29_3 --> N19
    S29_3 --> N20

    N21["N21 · 4.120/30 · Gendou–Kaji"]:::leaf
    N22["N22 · 4.124/30 · Gendou–Misato"]:::leaf
    S29_4 --> N21
    S29_4 --> N22

    %% Sub-cabang bawah dari /24 (/25 kedua -> /26 keempat)
    S25_3(["/25"]):::subnet
    S26_4(["/26"]):::subnet
    S24_2 --> S25_3 --> S26_4

    S27_4(["/27"]):::subnet
    S27_5(["/27"]):::subnet
    S26_4 --> S27_4
    S26_4 --> S27_5

    S28_6(["/28"]):::subnet
    S28_7(["/28"]):::subnet
    S27_4 --> S28_6
    S27_4 --> S28_7

    S29_5(["/29"]):::subnet
    S29_6(["/29"]):::subnet
    S28_6 --> S29_5
    S28_6 --> S29_6

    N23["N23 · 4.128/30 · Gendou–Shigeru"]:::highlight
    N24["N24 · 4.132/30 · Gendou–Fuyutsuki"]:::leaf
    S29_5 --> N23
    S29_5 --> N24

    N25["N25 · 4.136/30 · Yui–Mari"]:::leaf
    N26["N26 · 4.140/30 · Yui–Rei"]:::leaf
    S29_6 --> N25
    S29_6 --> N26

    S29_7(["/29"]):::subnet
    S29_8(["/29"]):::subnet
    S28_7 --> S29_7
    S28_7 --> S29_8

    N27["N27 · 4.144/30 · Yui–Shinji"]:::leaf
    N28["N28 · 4.148/30 · Hikari–Kaworu"]:::leaf
    S29_7 --> N27
    S29_7 --> N28

    N29["N29 · 4.152/30 · Asuka–Kensuke"]:::leaf
    N30["N30 · 4.156/30 · Asuka–Ritsuko"]:::highlight
    S29_8 --> N29
    S29_8 --> N30

    %% Sub-cabang /27 kelima
    S28_8(["/28"]):::subnet
    S27_5 --> S28_8

    S29_9(["/29"]):::subnet
    S29_10(["/29"]):::subnet
    S28_8 --> S29_9
    S28_8 --> S29_10

    N31["N31 · 4.160/30 · Shigeru–Makoto"]:::leaf
    N32["N32 · 4.164/30 · Fuyutsuki–Maya"]:::leaf
    S29_9 --> N31
    S29_9 --> N32

    N33["N33 · 4.168/30 · Fuyutsuki–Toji"]:::leaf
    S29_10 --> N33
```

Blok `10.91.0.0/16` dibelah dua berulang sampai tiap LAN dan link mendapat blok dengan prefix terkecil yang muat. Lima subnet pada jalur **Dummy-Plug ke Armisael** dilingkari merah.

Jalur Dummy-Plug ke Armisael melewati: **Dummy-Plug, Switch-Lab, Ritsuko, Asuka, Gendou, Shigeru, Switch-Monolith, Armisael**. Subnet yang dilewati:

| No | Subnet | Keterangan |
|---|---|---|
| 1 | 10.91.4.48/29 | Switch-Lab (LAN Dummy-Plug) |
| 2 | 10.91.4.156/30 | Link Asuka - Ritsuko |
| 3 | 10.91.4.116/30 | Link Gendou - Asuka |
| 4 | 10.91.4.128/30 | Link Gendou - Shigeru |
| 5 | 10.91.4.80/29 | Switch-Monolith (LAN Armisael) |

**Jalur Dummy-Plug -> Armisael:** `N9`, `N30`, `N20`, `N23`, `N13`

**Hitungan satu subnet (Switch-Lab):**
1. Kebutuhan host: Entry-Plug 3 + Dummy-Plug 2 = **5 host**.
2. Ditambah **1 gateway** (Ritsuko), kebutuhan IP usable menjadi 5 + 1 = **6**.
3. Ditambah alamat network dan broadcast, total alamat yang dibutuhkan 6 + 2 = **8**.
4. Mencari `2^n >= 8`: karena `2^3 = 8`, dibutuhkan **n = 3 bit host**, sehingga prefix = 32 - 3 = **/29** (netmask `255.255.255.248`).
5. Blok `/30` tidak cukup karena hanya berisi 4 alamat (2 usable), sehingga `/29` adalah prefix terkecil yang muat.
6. Blok sebelumnya (Switch-Dock `10.91.4.32/28`) berakhir di `10.91.4.47`, sehingga network Switch-Lab dimulai di `10.91.4.48` (habis dibagi ukuran blok, 8).
7. Hasil:
   * Network: `10.91.4.48`
   * Gateway (usable pertama): `10.91.4.49`
   * Rentang usable: `10.91.4.49` sampai `10.91.4.54`
   * Broadcast: 48 + 8 - 1 = `10.91.4.55`
   * Terpakai: 5 host + 1 gateway = 6, sisa: 6 - 6 = **0**

---

### Soal 2

**Deskripsi Soal:**
Memberi IP ke tiap interface router sesuai soal 1, lalu mengaktifkan IP forwarding di semua router. Hanya Gendou yang terhubung ke NAT1 dan mendapat alamat lewat DHCP. Router lain baru bisa memasang paket setelah soal 4, karena internet baru tersedia saat itu. Hasilnya berupa `ip -br a` tiap router dan ping dua ujung tiap link router ke router.

**Langkah Pengerjaan:**
1. Pada **Gendou**, `eth0` diminta alamat lewat DHCP dari NAT1. Image `debinet` tidak menyediakan `dhclient`, `dhcpcd`, dan `ifup`, sehingga kami memakai `udhcpc` bawaan GNS3:
   ```bash
   /gns3/bin/busybox udhcpc -i eth0 -n -q -s /gns3/bin/udhcpc
   ```
2. Interface lain diberi IP statis dengan perintah `ip addr add` dan `ip link set up`, karena `ifup` belum tersedia dan paket belum bisa dipasang.
3. IP forwarding diaktifkan di setiap router:
   ```bash
   sysctl -w net.ipv4.ip_forward=1
   ```
4. Pada tiap link, ping dilakukan dari kedua ujung.

**Tabel IP interface router:**

| Router | eth0 (ke induk) | eth1 (LAN) | Ke router anak |
|---|---|---|---|
| Gendou | DHCP dari NAT1 (192.168.122.x) | 10.91.4.105/30 (Cmd) | eth2 .109, eth3 .113, eth4 .117, eth5 .121, eth6 .125, eth7 .129, eth8 .133 (semua 10.91.4.x/30) |
| Yui | 10.91.4.110/30 | 10.91.3.1/25 | eth2 10.91.4.137/30, eth3 10.91.4.141/30, eth4 10.91.4.145/30 |
| Hikari | 10.91.4.114/30 | 10.91.2.1/24 | eth2 10.91.4.149/30 |
| Asuka | 10.91.4.118/30 | 10.91.4.97/30 | eth2 10.91.4.153/30, eth3 10.91.4.157/30 |
| Shigeru | 10.91.4.130/30 | 10.91.4.81/29 | eth2 10.91.4.161/30 |
| Fuyutsuki | 10.91.4.134/30 | 10.91.4.57/29 | eth2 10.91.4.165/30, eth3 10.91.4.169/30 |
| Kaji | 10.91.4.122/30 | 10.91.4.101/30 | - |
| Misato | 10.91.4.126/30 | 10.91.4.65/29 | - |
| Mari | 10.91.4.138/30 | 10.91.4.33/28 | - |
| Rei | 10.91.4.142/30 | 10.91.0.1/23 | - |
| Shinji | 10.91.4.146/30 | 10.91.4.1/27 | - |
| Kaworu | 10.91.4.150/30 | 10.91.3.225/27 | - |
| Kensuke | 10.91.4.154/30 | 10.91.3.129/26 | - |
| Ritsuko | 10.91.4.158/30 | 10.91.4.49/29 | - |
| Makoto | 10.91.4.162/30 | 10.91.4.89/29 | - |
| Maya | 10.91.4.166/30 | 10.91.3.193/27 | - |
| Toji | 10.91.4.170/30 | 10.91.4.73/29 | - |

**Konfigurasi (Yui):**
```bash
ip addr add 10.91.4.110/30 dev eth0; ip link set eth0 up
ip addr add 10.91.3.1/25 dev eth1; ip link set eth1 up
ip addr add 10.91.4.137/30 dev eth2; ip link set eth2 up
ip addr add 10.91.4.141/30 dev eth3; ip link set eth3 up
ip addr add 10.91.4.145/30 dev eth4; ip link set eth4 up
sysctl -w net.ipv4.ip_forward=1
ip -br a
```

**Konfigurasi Gendou:**
```bash
/gns3/bin/busybox udhcpc -i eth0 -n -q -s /gns3/bin/udhcpc
echo "nameserver 8.8.8.8" > /etc/resolv.conf
ip addr add 10.91.4.105/30 dev eth1; ip link set eth1 up
ip addr add 10.91.4.109/30 dev eth2; ip link set eth2 up
ip addr add 10.91.4.113/30 dev eth3; ip link set eth3 up
ip addr add 10.91.4.117/30 dev eth4; ip link set eth4 up
ip addr add 10.91.4.121/30 dev eth5; ip link set eth5 up
ip addr add 10.91.4.125/30 dev eth6; ip link set eth6 up
ip addr add 10.91.4.129/30 dev eth7; ip link set eth7 up
ip addr add 10.91.4.133/30 dev eth8; ip link set eth8 up
sysctl -w net.ipv4.ip_forward=1
ip -br a
```

**Validasi:**

Ping dua ujung per link:

| Router | Ping ke |
|---|---|
| Gendou | 10.91.4.110, .114, .118, .122, .126, .130, .134 |
| Yui | 10.91.4.109, .138, .142, .146 |
| Hikari | 10.91.4.113, .150 |
| Asuka | 10.91.4.117, .154, .158 |
| Shigeru | 10.91.4.129, .162 |
| Fuyutsuki | 10.91.4.133, .166, .170 |
| Router ujung | IP router induknya |

**Gendou**

![Gendou](/assets/2_Gendou.png)

**Yui**

![Yui](/assets/2_Yui.png)

**Hikari**

![Hikari](/assets/2_Hikari.png)

**Asuka**

![Asuka](/assets/2_Asuka.png)

**Shigeru**

![Shigeru](/assets/2_Shigeru.png)

**Fuyutsuki**

![Fuyutsuki](/assets/2_Fuyutsuki.png)

**Kaji**

![Kaji](/assets/2_Kaji.png)

**Misato**

![Misato](/assets/2_Misato.png)

**Mari**

![Mari](/assets/2_Mari.png)

**Rei**

![Rei](/assets/2_Rei.png)

**Shinji**

![Shinji](/assets/2_Shinji.png)

**Kaworu**

![Kaworu](/assets/2_Kaworu.png)

**Kensuke**

![Kensuke](/assets/2_Kensuke.png)

**Ritsuko**

![Ritsuko](/assets/2_Ritsuko.png)

**Makoto**

![Makoto](/assets/2_Makoto.png)

**Maya**

![Maya](/assets/2_Maya.png)

**Toji**

![Toji](/assets/2_Toji.png)

---

### Soal 3

**Deskripsi Soal:**
Menghubungkan semua subnet dengan routing statis dan jumlah rute sesedikit mungkin. Router selain Gendo cukup punya satu default route ke atas dan rute untuk subnet di bawahnya, sedangkan Gendo memakai default route ke NAT1. Subnet satu cabang yang bisa digabung tepat menjadi satu CIDR harus diringkas. Node uji diberi IP dan gateway sementara, dan Armisael harus bisa ping ke Lilith, Sachiel, dan Comm-Net.

**Langkah Pengerjaan:**
1. Setiap router mendapat satu default route ke router induknya. Gendou memakai default route ke `192.168.122.1` (NAT1).
2. Setiap router induk mendapat rute ke semua subnet di bawah masing-masing anaknya (LAN dan link ke cucu-cucunya), dengan next hop berupa IP anak di link bersama.
3. Subnet dalam satu cabang yang bisa digabung tepat menjadi satu CIDR diringkas.
4. Node uji diberi IP dan gateway sementara (Armisael, Lilith, Sachiel, Comm-Net).

**Peringkasan CIDR:**

| Cabang | Subnet yang digabung | Hasil | Alasan |
|---|---|---|---|
| Shigeru | 10.91.4.80/29 + 10.91.4.88/29 | **10.91.4.80/28** | Dua blok `/29` berurutan, 80 habis dibagi 16 |
| Yui | 10.91.4.136/30 + 10.91.4.140/30 | **10.91.4.136/29** | Dua blok `/30` berurutan, 136 habis dibagi 8 |
| Asuka | 10.91.4.152/30 + 10.91.4.156/30 | **10.91.4.152/29** | Dua blok `/30` berurutan, 152 habis dibagi 8 |

Subnet lain tidak bisa digabung tepat. Garden (4.0/27) dan Dock (4.32/28) berisi 48 alamat, bukan pangkat dua, dan blok `/26` yang menampungnya akan mencakup Lab milik cabang lain. Archive (4.96/30) dan Intel (4.100/30) bersebelahan tetapi berbeda cabang. Total rute: **31 rute statis** dan **17 default route**.

**Tabel rute per router:**

| Router | Default via | Rute tambahan |
|---|---|---|
| Gendou | 192.168.122.1 (eth0) | Lihat tabel Gendou di bawah |
| Yui | 10.91.4.109 | 10.91.4.32/28 via .138; 10.91.0.0/23 via .142; 10.91.4.0/27 via .146 |
| Hikari | 10.91.4.113 | 10.91.3.224/27 via 10.91.4.150 |
| Asuka | 10.91.4.117 | 10.91.3.128/26 via .154; 10.91.4.48/29 via .158 |
| Shigeru | 10.91.4.129 | 10.91.4.88/29 via 10.91.4.162 |
| Fuyutsuki | 10.91.4.133 | 10.91.3.192/27 via .166; 10.91.4.72/29 via .170 |
| Kaji | 10.91.4.121 | - |
| Misato | 10.91.4.125 | - |
| Mari | 10.91.4.137 | - |
| Rei | 10.91.4.141 | - |
| Shinji | 10.91.4.145 | - |
| Kaworu | 10.91.4.149 | - |
| Kensuke | 10.91.4.153 | - |
| Ritsuko | 10.91.4.157 | - |
| Makoto | 10.91.4.161 | - |
| Maya | 10.91.4.165 | - |
| Toji | 10.91.4.169 | - |

**Rute Gendou (22 rute):**

| Next hop | Tujuan |
|---|---|
| 10.91.4.110 (Yui) | 10.91.0.0/23, 10.91.3.0/25, 10.91.4.0/27, 10.91.4.32/28, 10.91.4.136/29, 10.91.4.144/30 |
| 10.91.4.114 (Hikari) | 10.91.2.0/24, 10.91.3.224/27, 10.91.4.148/30 |
| 10.91.4.118 (Asuka) | 10.91.3.128/26, 10.91.4.48/29, 10.91.4.96/30, 10.91.4.152/29 |
| 10.91.4.122 (Kaji) | 10.91.4.100/30 |
| 10.91.4.126 (Misato) | 10.91.4.64/29 |
| 10.91.4.130 (Shigeru) | 10.91.4.80/28, 10.91.4.160/30 |
| 10.91.4.134 (Fuyutsuki) | 10.91.3.192/27, 10.91.4.56/29, 10.91.4.72/29, 10.91.4.164/30, 10.91.4.168/30 |

**Command di Gendou:**
```bash
ip route replace default via 192.168.122.1
ip route add 10.91.0.0/23 via 10.91.4.110
ip route add 10.91.3.0/25 via 10.91.4.110
ip route add 10.91.4.0/27 via 10.91.4.110
ip route add 10.91.4.32/28 via 10.91.4.110
ip route add 10.91.4.136/29 via 10.91.4.110
ip route add 10.91.4.144/30 via 10.91.4.110
ip route add 10.91.2.0/24 via 10.91.4.114
ip route add 10.91.3.224/27 via 10.91.4.114
ip route add 10.91.4.148/30 via 10.91.4.114
ip route add 10.91.3.128/26 via 10.91.4.118
ip route add 10.91.4.48/29 via 10.91.4.118
ip route add 10.91.4.96/30 via 10.91.4.118
ip route add 10.91.4.152/29 via 10.91.4.118
ip route add 10.91.4.100/30 via 10.91.4.122
ip route add 10.91.4.64/29 via 10.91.4.126
ip route add 10.91.4.80/28 via 10.91.4.130
ip route add 10.91.4.160/30 via 10.91.4.130
ip route add 10.91.3.192/27 via 10.91.4.134
ip route add 10.91.4.56/29 via 10.91.4.134
ip route add 10.91.4.72/29 via 10.91.4.134
ip route add 10.91.4.164/30 via 10.91.4.134
ip route add 10.91.4.168/30 via 10.91.4.134
```

**Command di router lain (contoh Yui dan Shigeru):**
```bash
# Yui
ip route add default via 10.91.4.109
ip route add 10.91.4.32/28 via 10.91.4.138
ip route add 10.91.0.0/23 via 10.91.4.142
ip route add 10.91.4.0/27 via 10.91.4.146

# Shigeru
ip route add default via 10.91.4.129
ip route add 10.91.4.88/29 via 10.91.4.162
```

**IP sementara node uji:**

| Node | IP | Gateway |
|---|---|---|
| Armisael | 10.91.4.83/29 | 10.91.4.81 |
| Lilith | 10.91.4.74/29 | 10.91.4.73 |
| Sachiel | 10.91.3.130/26 | 10.91.3.129 |
| Comm-Net | 10.91.2.2/24 | 10.91.2.1 |

**Validasi:**

**A. Tabel routing tiap router (`ip route`)**

**Gendou**

![ip route Gendou](/assets/3_iproute_gendou.png)

**Yui**

![ip route Yui](/assets/3_iproute_yui.png)

**Hikari**

![ip route Hikari](/assets/3_iproute_hikari.png)

**Asuka**

![ip route Asuka](/assets/3_iproute_asuka.png)

**Shigeru**

![ip route Shigeru](/assets/3_iproute_shigeru.png)

**Fuyutsuki**

![ip route Fuyutsuki](/assets/3_iproute_fuyutsuki.png)

**Kaji**

![ip route Kaji](/assets/3_iproute_kaji.png)

**Misato**

![ip route Misato](/assets/3_iproute_misato.png)

**Mari**

![ip route Mari](/assets/3_iproute_mari.png)

**Rei**

![ip route Rei](/assets/3_iproute_rei.png)

**Shinji**

![ip route Shinji](/assets/3_iproute_shinji.png)

**Kaworu**

![ip route Kaworu](/assets/3_iproute_kaworu.png)

**Kensuke**

![ip route Kensuke](/assets/3_iproute_kensuke.png)

**Ritsuko**

![ip route Ritsuko](/assets/3_iproute_ritsuko.png)

**Makoto**

![ip route Makoto](/assets/3_iproute_makoto.png)

**Maya**

![ip route Maya](/assets/3_iproute_maya.png)

**Toji**

![ip route Toji](/assets/3_iproute_toji.png)

**B. Konfigurasi node uji (IP dan gateway sementara)**

**Armisael**

![ip route Armisael](/assets/3_iproute_Armisael.png)

**Lilith**

![ip route Lilith](/assets/3_iproute_Lilith.png)

**Sachiel**

![ip route Sachiel](/assets/3_iproute_Sachiel.png)

**Comm-Net**

![ip route Comm-Net](/assets/3_iproute_CommNet.png)

**C. Ping dari Armisael ke Lilith, Sachiel, dan Comm-Net**
Ketiga tujuan berhasil dengan `0% packet loss`.

![Ping Armisael](/assets/3_pingArmisael.png)

Jalur yang dilalui tiap tujuan:

| Tujuan | Jalur |
|---|---|
| Lilith | Armisael, Shigeru, Gendou, Fuyutsuki, Toji |
| Sachiel | Armisael, Shigeru, Gendou, Asuka, Kensuke |
| Comm-Net | Armisael, Shigeru, Gendou, Hikari |

**D. Bukti jalur hop per hop (`traceroute`)**

![Traceroute Armisael](/assets/3_tracerouteArmisael.png)

**E. Bukti pemilihan next hop di Gendou (`ip route get`)**

![Next hop Gendou](/assets/3_nexthopGendou.png)

**F. Balasan ping dari Lilith ke Armisael**
Ping arah sebaliknya juga berhasil, sehingga jalur dua arah terbukti.

![Balas ping Lilith ke Armisael](/assets/3_balasPing_Lilith_Armisael.png)

---

### Soal 4

**Deskripsi Soal:**
Memberi seluruh jaringan akses internet lewat Gendo tanpa perlu mengubah konfigurasi saat IP NAT1 berganti. Hanya traffic dari prefix internal yang keluar lewat NAT1 yang boleh diterjemahkan alamatnya, sedangkan traffic antar-LAN harus tetap membawa alamat asli pengirimnya. Node yang nanti memasang paket juga harus bisa me-resolve nama domain. Hasilnya berupa ping `8.8.8.8` dan `deb.debian.org` dari Armisael dan Lilith, serta counter rule NAT.

**Langkah Pengerjaan:**
1. Pada Gendou (yang sudah punya internet), `iptables` dipasang lebih dulu, lalu rule NAT ditambahkan:
   ```bash
   apt update && apt install -y iptables
   iptables -t nat -A POSTROUTING -s 10.91.0.0/16 -o eth0 -j MASQUERADE
   ```
2. DNS diatur di semua router, Armisael, dan Lilith:
   ```bash
   echo "nameserver 8.8.8.8" > /etc/resolv.conf
   ```
3. Counter NAT di-nol-kan sebelum pengujian (`iptables -t nat -Z POSTROUTING`), lalu diperiksa setelahnya.

**Alasan pemilihan rule:**
* **`MASQUERADE`** memakai IP interface keluar yang aktif saat itu. IP dari NAT1 diperoleh lewat DHCP dan dapat berganti, sehingga rule ini tidak perlu diubah ketika IP berganti. `SNAT` dengan IP tetap akan perlu diubah.
* **`-s 10.91.0.0/16`** membatasi terjemahan hanya pada traffic dari prefix internal.
* **`-o eth0`** membatasi terjemahan hanya pada traffic yang keluar lewat NAT1. Traffic antar-LAN keluar lewat interface lain, sehingga tetap membawa alamat asli pengirimnya.
* **DNS `8.8.8.8`** adalah alamat tetap yang tidak berubah ketika IP NAT1 berganti.

**Validasi:**

**A. Ping dari Armisael dan Lilith ke internet (`8.8.8.8` dan `deb.debian.org`) serta antar-LAN**
Keempat ping ke internet berhasil dengan `0% packet loss`. Ping ke `deb.debian.org` juga membuktikan DNS berjalan.

![Tes Armisael dan Lilith](/assets/4_tes_armisael_lilith.png)

**B. Counter rule NAT di Gendou**
Kolom `pkts` dan `bytes` pada rule `MASQUERADE` naik setelah pengujian, sehingga lalu lintas dari Armisael dan Lilith terbukti melewati rule tersebut.

![Counter NAT Gendou](/assets/4_pkts_bytes_gendou.png)

**C. Bukti traffic antar-LAN tidak diterjemahkan**
Saat Armisael melakukan ping ke Lilith, `tcpdump` di Lilith menampilkan sumber `10.91.4.83`, yaitu alamat asli Armisael, bukan alamat Gendou.

![tcpdump di Lilith](/assets/4_tcp_armisael_lilith.png)

---

### Soal 5

**Deskripsi Soal:**
Di Gendo, policy `INPUT` dan `FORWARD` diubah menjadi `DROP`, lalu diizinkan empat hal: (a) balasan koneksi yang sudah ada, (b) traffic dari jaringan internal ke internet, (c) traffic antar-LAN, dan (d) traffic dari jaringan internal ke Gendo sendiri. Loopback dan DHCP dari NAT1 harus tetap jalan, koneksi baru dari sisi NAT1 tidak boleh masuk, soal 2 sampai 4 harus tetap jalan, dan semuanya ditulis di `gendo.sh`.

**Langkah Pengerjaan:**
1. Seluruh konfigurasi soal 2 sampai 5 digabung dalam satu script `gendo.sh`.
2. Urutan bagian firewall mengikuti modul: policy dikembalikan ke `ACCEPT` dulu, rule lama dihapus, rule baru dipasang, lalu **policy `DROP` dipasang paling akhir**. Dengan urutan ini tidak ada saat seluruh lalu lintas terputus.

**Bagian firewall pada `gendo.sh`:**
```bash
iptables -P INPUT ACCEPT
iptables -P FORWARD ACCEPT
iptables -F

iptables -A INPUT -i lo -j ACCEPT
iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
iptables -A INPUT -i eth0 -p udp --sport 67 --dport 68 -j ACCEPT
iptables -A INPUT -s 10.91.0.0/16 ! -i eth0 -j ACCEPT

iptables -A FORWARD -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
iptables -A FORWARD -s 10.91.0.0/16 ! -i eth0 -o eth0 -j ACCEPT
iptables -A FORWARD -s 10.91.0.0/16 -d 10.91.0.0/16 ! -i eth0 -j ACCEPT

iptables -P INPUT DROP
iptables -P FORWARD DROP
```

**Hubungan rule dengan syarat soal:**

| Syarat soal | Rule |
|---|---|
| Policy INPUT dan FORWARD `DROP` | `-P INPUT DROP`, `-P FORWARD DROP` |
| (a) Balasan koneksi yang sudah ada | `ESTABLISHED,RELATED` di INPUT dan FORWARD |
| (b) Internal ke internet | `FORWARD -s 10.91.0.0/16 ! -i eth0 -o eth0` |
| (c) Antar-LAN | `FORWARD -s 10.91.0.0/16 -d 10.91.0.0/16 ! -i eth0` |
| (d) Internal ke Gendo | `INPUT -s 10.91.0.0/16 ! -i eth0` |
| Loopback | `INPUT -i lo` |
| DHCP dari NAT1 | `INPUT -i eth0 -p udp --sport 67 --dport 68` |
| Koneksi baru dari NAT1 tidak boleh masuk | Tidak ada rule `NEW` dari `eth0`, sehingga jatuh ke policy `DROP` |

Bagian `! -i eth0` pada rule sumber internal mencegah paket dari sisi NAT1 yang memalsukan alamat `10.91.x.x` ikut lolos. Soal 4 tetap berfungsi karena rule `MASQUERADE` berada di table `nat`, sedangkan perubahan dilakukan pada table `filter`.

**Validasi:**

**A. `iptables -S` di Gendou**
Tiga baris policy (`INPUT DROP`, `FORWARD DROP`, `OUTPUT ACCEPT`) dan rule yang dipasang.

![iptables -S Gendou](/assets/5_iptables_gendou.png)

**B. Ping dari Armisael ke internet tetap berhasil**

![Ping Armisael](/assets/5_ping_armisael.png)

**C. Counter rule setelah pengujian**
Counter pada rule `ESTABLISHED`, internal ke internet, dan antar-LAN naik, dan `MASQUERADE` tetap berfungsi.

![iptables Gendou setelah pengujian](/assets/5_iptables_gendou_after.png)

---

### Soal 6

**Deskripsi Soal:**
Memberi IP statis dan gateway ke semua node non-router sesuai aturan alamat di glosarium, dan menyimpannya agar bertahan setelah restart. Hasilnya berupa `ip -br` dan ping ke gateway di Unit-01.

**Langkah Pengerjaan:**
1. Ketentuan di soal: gateway adalah IP usable pertama subnet, dan node di switch mendapat IP usable berikutnya sesuai urutan penulisan di tabel soal. Satu container mendapat satu IP.
2. Konfigurasi dipasang dengan `ip` terlebih dahulu, lalu ditulis ke `/etc/network/interfaces` agar permanen.
3. Karena internet sudah tersedia sejak soal 4, `ifupdown` dipasang lewat `apt` pada node debinet, lalu konfigurasi diuji dengan `ifup`.
4. Baris `up echo nameserver 8.8.8.8 > /etc/resolv.conf` ditambahkan supaya DNS (soal 4) ikut bertahan setelah restart.

**Fungsi bantu yang dipakai** (argumen: IP, prefix, gateway, netmask):
```bash
setip(){
ip addr flush dev eth0; ip link set eth0 up
ip addr add $1/$2 dev eth0; ip route replace default via $3
echo "nameserver 8.8.8.8" > /etc/resolv.conf
command -v ifup >/dev/null || { apt update && apt install -y ifupdown; }
cat > /etc/network/interfaces <<EOF
auto lo
iface lo inet loopback

auto eth0
iface eth0 inet static
    address $1
    netmask $4
    gateway $3
    up echo nameserver 8.8.8.8 > /etc/resolv.conf
EOF
ip addr flush dev eth0
mkdir -p /run/network
ifdown eth0 2>/dev/null; ifup eth0
ip -br a; ip route
}
```

Contoh Unit-01: `setip 10.91.4.66 29 10.91.4.65 255.255.255.248`

**Tabel IP host:**

| Switch | Host | IP | Gateway |
|---|---|---|---|
| Switch-Quarters | Quarters | 10.91.0.2/23 | 10.91.0.1 |
| Switch-Comm | Comm-Net | 10.91.2.2/24 | 10.91.2.1 |
| Switch-Hangar | Hangar-Crew | 10.91.3.2/25 | 10.91.3.1 |
| Switch-Bunker | Sachiel | 10.91.3.130/26 | 10.91.3.129 |
| Switch-Medic | Pen-Pen | 10.91.3.194/27 | 10.91.3.193 |
| Switch-Medic | Medic-Bay | 10.91.3.195/27 | 10.91.3.193 |
| Switch-Relay | Relay-Node | 10.91.3.226/27 | 10.91.3.225 |
| Switch-Garden | Garden-Staff | 10.91.4.2/27 | 10.91.4.1 |
| Switch-Dock | Dock-Crew | 10.91.4.34/28 | 10.91.4.33 |
| Switch-Lab | Entry-Plug | 10.91.4.50/29 | 10.91.4.49 |
| Switch-Lab | Dummy-Plug | 10.91.4.51/29 | 10.91.4.49 |
| Switch-Terminal | Magi-Casper | 10.91.4.58/29 | 10.91.4.57 |
| Switch-Terminal | Magi-Balthasar | 10.91.4.59/29 | 10.91.4.57 |
| Switch-Terminal | Magi-Melchior | 10.91.4.60/29 | 10.91.4.57 |
| Switch-Cage | Unit-01 | 10.91.4.66/29 | 10.91.4.65 |
| Switch-Cage | Unit-02 | 10.91.4.67/29 | 10.91.4.65 |
| Switch-Cage | Unit-00 | 10.91.4.68/29 | 10.91.4.65 |
| Switch-Dogma | Lilith | 10.91.4.74/29 | 10.91.4.73 |
| Switch-Dogma | Adam | 10.91.4.75/29 | 10.91.4.73 |
| Switch-Monolith | Zeruel | 10.91.4.82/29 | 10.91.4.81 |
| Switch-Monolith | Armisael | 10.91.4.83/29 | 10.91.4.81 |
| Switch-Radar | Radar-Array | 10.91.4.90/29 | 10.91.4.89 |
| Switch-Archive | Archive-Vault | 10.91.4.98/30 | 10.91.4.97 |
| Switch-Intel | Spy | 10.91.4.102/30 | 10.91.4.101 |
| Switch-Cmd | Tokyo3-Core | 10.91.4.106/30 | 10.91.4.105 |

**Validasi:**

**A. `ip -br a` dan ping ke gateway di Unit-01**
Unit-01 memiliki IP `10.91.4.66/29`, dan ping ke gateway `10.91.4.65` (Misato) berhasil dengan `0% packet loss`.

![Ping Unit-01](/assets/6_ping_unit01.png)

**B. Bukti konfigurasi bertahan setelah restart**
Unit-01 di-stop lalu di-start kembali. Alamat dan ping ke gateway kembali tanpa mengetik ulang.

![Ping Unit-01 setelah restart](/assets/6_restart_ping_unit01.png)

---

### Soal 7

**Deskripsi Soal:**
Casper, Balthasar, dan Melchior di Switch-Terminal diaktifkan untuk melayani dulu, tanpa urusan keamanan. `iptables` dan `netcat-traditional` dipasang lewat `/root/<nama>.sh`, lalu listener `nc` dinyalakan sesuai port di glosarium. Dari Lilith dikirim pesan ke ketiganya dan ke port 5001 Balthasar, dan pesan yang diterima ditampilkan di tiap node.

**Langkah Pengerjaan:**
1. Satu script per node (`/root/Magi-Casper.sh`, `/root/Magi-Balthasar.sh`, `/root/Magi-Melchior.sh`) memasang paket dan menyalakan listener. `<nama>` kami artikan sebagai nama node.
2. Listener dijalankan dalam loop supaya tetap hidup setelah menerima satu koneksi, dan pesan ditulis ke `/root/pesan-<port>.txt`.
3. Balthasar memiliki dua listener (5000 dan 5001), sedangkan Casper dan Melchior satu (5000).

**Contoh script (`/root/Magi-Casper.sh`):**
```bash
#!/bin/bash
echo "nameserver 8.8.8.8" > /etc/resolv.conf
apt update && apt install -y iptables netcat-traditional
update-alternatives --set nc /bin/nc.traditional 2>/dev/null
pkill -f "nc -l -p" 2>/dev/null
for p in 5000; do
    setsid bash -c "while true; do nc -l -p $p >> /root/pesan-$p.txt; done" >/dev/null 2>&1 &
done
sleep 1
ss -ltn
```
Pada Balthasar, baris perulangan menjadi `for p in 5000 5001`.

**Daftar listener:**

| Node | IP | Port |
|---|---|---|
| Magi-Casper | 10.91.4.58 | 5000 |
| Magi-Balthasar | 10.91.4.59 | 5000, 5001 |
| Magi-Melchior | 10.91.4.60 | 5000 |

**Pengiriman pesan dari Lilith:**
```bash
echo "pesan untuk Casper" | nc -w 3 10.91.4.58 5000; echo "exit=$?"
echo "pesan untuk Balthasar port 5000" | nc -w 3 10.91.4.59 5000; echo "exit=$?"
echo "pesan untuk Balthasar port 5001" | nc -w 3 10.91.4.59 5001; echo "exit=$?"
echo "pesan untuk Melchior" | nc -w 3 10.91.4.60 5000; echo "exit=$?"
```

**Validasi:**

**A. Pengiriman pesan dari Lilith**
Keempat perintah menghasilkan `exit=0`.

![Pengiriman dari Lilith](/assets/7_lilith.png)

**B. Pesan yang diterima di tiap node**

**Magi-Casper**

![Magi-Casper](/assets/7_casper.png)

**Magi-Balthasar** (port 5000 dan 5001, masing-masing file berbeda)

![Magi-Balthasar](/assets/7_balthasar.png)

**Magi-Melchior**

![Magi-Melchior](/assets/7_melchior.png)

---

### Soal 8

**Deskripsi Soal:**
Pen-Pen dan Tokyo3-Core harus melayani dulu agar kondisi normalnya diketahui. Koneksi ke port 80 dijawab `Welcome to {hostname}`, dan koneksi ke port 8080 di Tokyo3-Core dijawab `syifa imutz`. `nc` dari Lilith ke ketiga port ditunjukkan, dan port yang tidak dilayani (misalnya 22) harus langsung gagal, bukan menggantung.

**Langkah Pengerjaan:**
1. Script `/root/Pen-Pen.sh` menyalakan listener port 80. Script `/root/Tokyo3-Core.sh` menyalakan listener port 80 dan 8080.
2. Balasan memakai `hostname` node, dan listener berjalan dalam loop.
3. Port 22 tidak diberi listener. Dengan begitu paket `SYN` langsung dijawab penolakan oleh kernel, sehingga koneksi gagal seketika.

**Script Tokyo3-Core:**
```bash
#!/bin/sh
echo "nameserver 8.8.8.8" > /etc/resolv.conf
apt update && apt install -y netcat-traditional
update-alternatives --set nc /bin/nc.traditional 2>/dev/null
HN=$(hostname)
pkill -f "nc -l -p" 2>/dev/null
setsid sh -c "while true; do echo 'Welcome to $HN' | nc -l -p 80 -q 1; done" >/dev/null 2>&1 &
setsid sh -c "while true; do echo 'syifa imutz' | nc -l -p 8080 -q 1; done" >/dev/null 2>&1 &
sleep 1
ss -ltn
```

**Pengujian dari Lilith:**
```bash
echo | nc -w 3 10.91.3.194 80; echo "exit=$?"
echo | nc -w 3 10.91.4.106 80; echo "exit=$?"
echo | nc -w 3 10.91.4.106 8080; echo "exit=$?"
```

| Tujuan | Balasan | Exit |
|---|---|---|
| Pen-Pen port 80 | `Welcome to Pen-Pen` | 0 |
| Tokyo3-Core port 80 | `Welcome to Tokyo3-Core` | 0 |
| Tokyo3-Core port 8080 | `syifa imutz` | 0 |

**Validasi:**

**A. Listener aktif di Pen-Pen**

![Listener Pen-Pen](/assets/8_ltn_penpen.png)

**B. Listener aktif di Tokyo3-Core**

![Listener Tokyo3-Core](/assets/8_ltn_tokyo.png)

**C. `nc` dari Lilith ke ketiga port**

![nc dari Lilith](/assets/8_lilith.png)

**D. Port 22 yang tidak dilayani langsung gagal**
`nc` ke port 22 selesai dalam hitungan milidetik dengan `exit` bukan 0, bukan menggantung sampai timeout `-w 3`. Kalau jalur diblokir dengan `DROP`, perintah akan menggantung sampai timeout. Karena `nc` busybox tidak mencetak pesan error, bukti yang dipakai adalah exit code dan durasi.

![Port 22 dari Lilith](/assets/8_lilith_22.png)

---

## Babak 2: Sabotase dan Hantu MAGI

Pada soal sabotase, script rusak dari asisten dijalankan tanpa dibaca isinya. Seluruh penyebab ditemukan dari gejala dan hasil perintah pemeriksaan (`ip route`, `ip rule`, `iptables`, `sysctl`, `tcpdump`), bukan dari isi script.

### Soal 9

**Deskripsi Soal:**
Ada laporan bahwa jalur belakang di sekitar Shigeru diutak-atik. Lilith tidak mendapat jawaban dari Armisael, padahal Armisael masih bisa ping gateway-nya sendiri. `break_routing.sh` dijalankan di Shigeru. Hasilnya berupa bukti bahwa Lilith bisa ping Armisael kembali setelah perbaikan.

**Langkah Pengerjaan:**
1. **Kondisi sebelum:** `ip route`, `ip rule`, dan `sysctl net.ipv4.ip_forward` dicatat di Shigeru, Gendou, dan Misato, serta ping Lilith ke Armisael.
2. **Menjalankan script** `sh break_routing.sh` di Shigeru.
3. **Gejala:** Lilith tidak bisa ping Armisael, Armisael bisa ping gateway `10.91.4.81` tetapi tidak bisa ping Gendou.
4. **Diagnosis** dengan `sysctl net.ipv4.ip_forward`, `ip route`, `ip rule`, dan `ip route show table 100`.
5. **Perbaikan** dilakukan satu per satu, dan ping Lilith ke Armisael diuji setelah tiap langkah.

**Penyebab yang ditemukan:**

| No | Temuan | Kondisi rusak | Kondisi benar |
|---|---|---|---|
| 1 | IP forwarding | `net.ipv4.ip_forward = 0` | `= 1` |
| 2 | Default route | `default via 10.91.4.162 dev eth2` (ke Makoto) | `default via 10.91.4.129 dev eth0` (ke Gendou) |
| 3 | Rute blackhole | `blackhole 10.91.4.72/29` | tidak ada |
| 4 | Policy routing | `90: from all iif eth1 lookup 100`, dan table 100 berisi `unreachable default` | tidak ada |

**Perbaikan di Shigeru:**
```bash
sysctl -w net.ipv4.ip_forward=1
ip rule del iif eth1 lookup 100 priority 90
ip route del blackhole 10.91.4.72/29
ip route replace default via 10.91.4.129 dev eth0
ip route flush table 100
```

**Penjelasan gejala:**
* **Armisael bisa ping gateway-nya.** `10.91.4.81` adalah alamat milik Shigeru sendiri, sehingga paketnya diproses di table `local` dan tidak pernah diteruskan. Forwarding, default route, blackhole, dan policy rule tidak berpengaruh padanya.
* **Request Lilith tidak sampai ke Armisael.** Paket dari Gendou masuk lewat `eth0` dan harus diteruskan ke `eth1`. Dengan `ip_forward = 0`, Shigeru membuangnya.
* **Balasan Armisael tidak kembali.** Paket dari Armisael masuk lewat `eth1` dan terkena rule `iif eth1 lookup 100`, sehingga diarahkan ke `unreachable default`. Kalau rule itu dihapus, balasan menuju `10.91.4.72/29` masih terkena blackhole. Kalau blackhole juga dihapus, paket jatuh ke default route yang salah (ke Makoto).
* **Armisael tidak bisa ping Gendou.** Jalurnya terkena rule policy yang sama, sehingga Shigeru membalas `Destination Net Unreachable`.

**Validasi:**

**A. Kondisi sebelum script dijalankan**

Shigeru:

![Shigeru sebelum](/assets/9_shigeru_before.png)

Gendou:

![Gendou sebelum](/assets/9_gendou_before.png)

Misato:

![Misato sebelum](/assets/9_misato_before.png)

Ping Lilith ke Armisael:

![Lilith sebelum](/assets/9_lilith_before.png)

**B. Gejala setelah script dijalankan**

Lilith tidak mendapat jawaban dari Armisael:

![Lilith ke Armisael gagal](/assets/9_lilith_armisael.png)

Armisael masih bisa ping gateway, tetapi tidak bisa ping Lilith dan Gendou:

![Armisael ke Lilith dan Gendou](/assets/9_armisael_lilith_gendou.png)

**C. Diagnosis di Shigeru**

![Diagnosis Shigeru](/assets/9_shigeru_diagnose.png)

**D. Perbaikan di Shigeru**

![Perbaikan Shigeru](/assets/9_shigeru_perbaikan.png)

**E. Pengujian setelah perbaikan**

Lilith bisa ping Armisael kembali (bukti utama soal):

![Uji Lilith](/assets/9_uji_lilith.png)

Armisael ke Lilith dan internet:

![Uji Armisael](/assets/9_uji_armisael.png)

Kondisi akhir Shigeru (`ip route`, `ip rule`, `ip_forward`):

![Uji Shigeru](/assets/9_uji_shigeru.png)

---

### Soal 10

**Deskripsi Soal:**
Unit-01, Unit-02, dan Unit-00 di Cage tidak bisa ping `8.8.8.8`, padahal Spy di Intel baik-baik saja, dan ping dari Cage ke Lilith normal. `break_nat.sh` dijalankan di Misato dan di Gendou (file yang sama, dijalankan di masing-masing node). Hasilnya berupa penjelasan kenapa Cage terdampak tetapi Intel tidak, bukti Unit-01 bisa ping `8.8.8.8`, dan router tempat alamat sumber diterjemahkan.

**Langkah Pengerjaan:**
1. **Menjalankan script** `sh break_nat.sh` di Misato lalu di Gendou.
2. **Gejala:** Unit-01 gagal ping `8.8.8.8`, tetapi berhasil ping Lilith, sedangkan Spy tetap berhasil ping `8.8.8.8`.
3. **Diagnosis:** `iptables -t nat -S` dan `iptables -t nat -L POSTROUTING -n -v --line-numbers` di Misato dan Gendou. Table `nat` diperiksa karena `iptables -S` hanya menampilkan table `filter`. Jalur paket diamati dengan `tcpdump -i <interface> -n icmp` di Gendou.
4. **Perbaikan** dilakukan satu per satu, dan ping Unit-01 diuji setelah tiap langkah.

**Penyebab yang ditemukan:**

| No | Node | Temuan | Kondisi benar |
|---|---|---|---|
| 1 | Misato | `SNAT --to-source 172.31.99.1` untuk sumber `10.91.4.64/29` dengan tujuan non-internal yang keluar `eth0` | Tidak ada rule NAT di Misato |
| 2 | Gendou | `RETURN` untuk sumber `10.91.4.64/29` di posisi pertama `POSTROUTING`, sebelum `MASQUERADE` | Hanya `MASQUERADE -s 10.91.0.0/16 -o eth0` |

**Perbaikan:**
```bash
# Misato
iptables -t nat -D POSTROUTING -s 10.91.4.64/29 ! -d 10.91.0.0/16 -o eth0 -j SNAT --to-source 172.31.99.1

# Gendou
iptables -t nat -D POSTROUTING -s 10.91.4.64/29 -o eth0 -j RETURN
```

**Bukti bertahap dengan `tcpdump` di Gendou:**

| Kondisi | Interface | Sumber paket | Hasil |
|---|---|---|---|
| Saat rusak | `eth6` (dari Misato) | `172.31.99.1` | Tidak ada reply, paket dibuang policy `DROP` |
| Setelah Misato diperbaiki | `eth0` (keluar) | `10.91.4.66` | Tidak ada reply, alamat privat keluar karena dilewati rule `RETURN` |
| Setelah Gendou diperbaiki | `eth0` (keluar) | `192.168.122.156` | Ada reply, NAT berfungsi |

**Penjelasan:**
* **Kenapa Cage terdampak, Intel tidak.** Kedua rule rusak hanya menyasar sumber `10.91.4.64/29` (subnet Switch-Cage). Spy di Intel (`10.91.4.100/30`) tidak cocok dengan sumber itu, sehingga tetap diterjemahkan normal oleh `MASQUERADE` di Gendou.
* **Kenapa ping Cage ke Lilith normal.** Rule di Misato memakai `! -d 10.91.0.0/16`, dan rule di Gendou hanya berlaku untuk `-o eth0`. Tujuan Lilith adalah internal dan keluar lewat interface lain, sehingga tidak tersentuh.
* **Kenapa ke internet gagal.** Misato mengganti sumber paket Cage menjadi `172.31.99.1`. Di Gendou, `MASQUERADE` dan rule `FORWARD` hanya berlaku untuk sumber `10.91.0.0/16`, sehingga paket bersumber `172.31.99.1` jatuh ke policy `DROP`. Setelah Misato dibetulkan, paket Cage sampai di Gendou dengan sumber asli, tetapi rule `RETURN` melewati `MASQUERADE`, sehingga paket keluar dengan alamat privat dan balasannya tidak pernah kembali.
* **Router yang menerjemahkan alamat sumber.** Hanya **Gendou**, ke IP `eth0`-nya (`192.168.122.156`) lewat `MASQUERADE`. Misato tidak menerjemahkan apa pun, dan lalu lintas antar-LAN tetap membawa alamat asli pengirimnya.

**Validasi:**

**A. Gejala setelah script dijalankan**
Unit-01 gagal ke `8.8.8.8`, tetapi berhasil ke Lilith:

![Unit-01 saat rusak](/assets/10_unit01_after.png)

Spy tetap berhasil ke `8.8.8.8`:

![Spy saat rusak](/assets/10_spy_after.png)

**B. Diagnosis di Gendou**
`iptables -t nat -S` dan counter `POSTROUTING`:

![Diagnosis Gendou](/assets/10_gendou_diagnose.png)

**C. `tcpdump` saat rusak** (sumber `172.31.99.1` di `eth6` Gendou)

![tcpdump sebelum perbaikan](/assets/10_TCP_SebelumPerbaikan.png)

**D. Perbaikan di Misato**

![Perbaikan Misato](/assets/10_perbaikan_misato.png)

**E. `tcpdump` setelah Misato diperbaiki** (sumber `10.91.4.66` di `eth0` Gendou, belum diterjemahkan)

![tcpdump setelah perbaikan Misato](/assets/10_tcp_SetelahMisatoPerbaikan.png)

**F. Perbaikan di Gendou**

![Perbaikan Gendou](/assets/10_perbaikan_gendou.png)

**G. Unit-01 bisa ping `8.8.8.8` setelah perbaikan**

![Unit-01 setelah perbaikan](/assets/10_unit01_SetelahPerbaikan.png)

### Soal 11 — Casper Harus Jadi Hantu
**Tujuan:** Menyembunyikan keberadaan `Magi-Casper` dari permintaan `ping` perangkat lain (termasuk tetangga satu switch), tetapi tetap mengizinkan `Magi-Casper` melakukan `ping` ke node mana pun serta mempertahankan layanan TCP port `5000`.

#### Konfigurasi (`/root/casper_ghost.sh` pada `Magi-Casper`)
```bash
#!/bin/sh
iptables -F INPUT
iptables -P INPUT ACCEPT

# Izinkan loopback dan paket balasan koneksi keluar
iptables -A INPUT -i lo -j ACCEPT
iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

# Izinkan balasan ping (echo-reply) untuk ping yang dimulai Casper
iptables -A INPUT -p icmp --icmp-type echo-reply -j ACCEPT

# Tolak seluruh permintaan ping masuk (echo-request)
iptables -A INPUT -p icmp --icmp-type echo-request -j DROP

# Pastikan listener TCP 5000 tetap berjalan
if ! ss -ltn | grep -q ":5000 "; then
    nohup sh -c 'while true; do nc -l -p 5000; done' >/dev/null 2>&1 &
fi
```

#### Analisis & Pembuktian
* **Analisis:** Karena `Magi-Balthasar` berada pada switch yang sama (`Switch-Terminal`), pemblokiran wajib dilakukan pada chain `INPUT` di `Magi-Casper`. Pemisahan tipe ICMP (`echo-reply` diizinkan, `echo-request` di-`DROP`) memastikan ping dari luar terblokir, sementara ping dari Casper keluar tetap menerima balasan.
* **Hasil Pengujian:**
  * `ping -c 3 10.91.4.58` dari `Magi-Balthasar` dan `Lilith` $\rightarrow$ **Gagal (`100% packet loss`)**.
  * `nc -zv -w 2 10.91.4.58 5000` dari `Magi-Balthasar` dan `Lilith` $\rightarrow$ **Berhasil (`Exit code: 0`)**.
  * `ping -c 3 10.91.4.59` dan `ping -c 3 10.91.4.74` dari `Magi-Casper` $\rightarrow$ **Berhasil (`0% packet loss`)**.

---

### Soal 12 — Teknisi yang Kelewat Semangat
**Tujuan:** Memperbaiki kerusakan jaringan pada `Magi-Casper` setelah eksekusi `break_fw.sh` tanpa membatalkan kebijakan *hardening* (`policy INPUT` tetap `DROP` dan `ping` masuk ke Casper tetap ditolak).

#### Analisis Penyebab & Gejala (`break_fw.sh`)
1. **`ping 8.8.8.8` dari Casper gagal:** `break_fw.sh` mengubah policy `INPUT` menjadi `DROP` dan menambahkan `-A INPUT -p icmp -j DROP` tanpa menyertakan aturan `ESTABLISHED,RELATED`. Akibatnya, paket balasan `echo-reply` dari `8.8.8.8` dibuang saat masuk kembali ke Casper.
2. **`apt-get update` gagal:** Aturan `-A OUTPUT -p udp --dport 53 -j DROP` memblokir kueri DNS keluar sehingga domain repositori tidak dapat di-resolve, serta ketiadaan `ESTABLISHED,RELATED` pada `INPUT` memblokir paket balasan HTTP/HTTPS dari server repositori.
3. **`Unit-00` gagal mengakses TCP `5000`:** Default policy `INPUT DROP` membuang paket masuk menuju port `5000` karena belum ada aturan pengecualian untuk port tersebut.

#### Konfigurasi Perbaikan (pada `Magi-Casper`)
```bash
# 1. Hapus blokir DNS keluar
iptables -D OUTPUT -p udp --dport 53 -j DROP

# 2. Izinkan paket balasan di urutan ke-2 (di atas aturan DROP icmp)
iptables -I INPUT 2 -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

# 3. Izinkan koneksi masuk ke TCP port 5000
iptables -A INPUT -p tcp --dport 5000 -j ACCEPT

# 4. Pastikan default policy INPUT tetap DROP
iptables -P INPUT DROP
```

#### Hasil Pengujian
* `iptables -S` menampilkan `-P INPUT DROP` dan aturan `ESTABLISHED,RELATED` berada di atas `-p icmp -j DROP`.
* `ping -c 3 8.8.8.8` dan `apt-get update` di `Magi-Casper` $\rightarrow$ **Berhasil**.
* `nc -zv 10.91.4.58 5000` dari `Unit-00` $\rightarrow$ **Berhasil**.
* `ping -c 3 10.91.4.58` dari `Unit-00` $\rightarrow$ **Tetap Ditolak (`100% packet loss`)**.

---

## Babak 3: Mengamankan MAGI dan Zona Sensitif

### Soal 13 — Brankas Balthasar
**Tujuan:** Membatasi akses TCP port `5000` dan `5001` di `Magi-Balthasar` hanya untuk `Magi-Casper` dan seluruh `Pilot`, menolak node lain secara seketika (tanpa menunggu *timeout*), serta menjaga lalu lintas lain tetap normal.

#### Konfigurasi (`/root/balthasar_fw.sh` pada `Magi-Balthasar`)
```bash
#!/bin/sh
iptables -F INPUT
iptables -P INPUT ACCEPT

iptables -A INPUT -i lo -j ACCEPT
iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

# Izinkan Magi-Casper dan seluruh Pilot ke TCP 5000 & 5001
for IP in 10.91.4.58 10.91.4.66 10.91.4.67 10.91.4.68 10.91.3.130; do
    iptables -A INPUT -s "$IP" -p tcp --dport 5000 -j ACCEPT
    iptables -A INPUT -s "$IP" -p tcp --dport 5001 -j ACCEPT
done

# Tolak seketika (TCP RST) semua koneksi lain ke port 5000 & 5001
iptables -A INPUT -p tcp --dport 5000 -j REJECT --reject-with tcp-reset
iptables -A INPUT -p tcp --dport 5001 -j REJECT --reject-with tcp-reset
```

#### Analisis & Pembuktian
* **Analisis:** Target `REJECT --reject-with tcp-reset` mengirimkan sinyal `RST` secara instan kepada klien tidak sah sehingga koneksi tidak menggantung sampai *timeout*.
* **Hasil Pengujian:**
  * `nc -zv -w 2 10.91.4.59 5000` dan `5001` dari `Unit-01` $\rightarrow$ **Berhasil (`Exit code: 0`)**.
  * `time nc -zv -w 5 10.91.4.59 5000` dan `5001` dari `Lilith` dan `Magi-Melchior` $\rightarrow$ **Langsung ditolak (`Exit code: 1`, durasi `~0.00s`)**.
  * `ping -c 3 8.8.8.8` dari `Magi-Balthasar` $\rightarrow$ **Berhasil (`0% packet loss`)**.

---

### Soal 14 — Jam Kunjungan Sang Pinguin
**Tujuan:** Mengatur jadwal akses `ping` (ICMP) dan web (`TCP 80`) menuju `Pen-Pen` berdasarkan kategori node menggunakan variabel jadwal pada script tanpa mengubah jam sistem.

#### Konversi Jadwal (WIB ke UTC)
Modul `-m time` pada `iptables` membaca jam sistem container dalam zona waktu **UTC (`UTC+0`)**, sehingga jadwal **WIB (`UTC+7`)** dikonversi dengan mengurangi 7 jam:
* **Pilot (`08.00–16.00 WIB`, Senin–Jumat):** `01:00` – `09:00 UTC` (`Mon,Tue,Wed,Thu,Fri`).
* **Staf Geofront (`17.00–23.00 WIB`, Setiap hari):** `10:00` – `16:00 UTC`.
* **Terduga Dummy System:** Diblokir permanen (`DROP`).
* **Lainnya:** Bebas tanpa batasan waktu.

#### Konfigurasi (`/root/Pen-Pen.sh` pada `Pen-Pen`)
```bash
#!/bin/sh
PILOT_START="01:00"
PILOT_STOP="09:00"
PILOT_DAYS="Mon,Tue,Wed,Thu,Fri"
STAF_START="10:00"
STAF_STOP="16:00"

iptables -F INPUT
iptables -P INPUT ACCEPT

iptables -A INPUT -i lo -j ACCEPT
iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

# 1. Pilot
for IP in 10.91.4.66 10.91.4.67 10.91.4.68 10.91.3.130; do
    iptables -A INPUT -s "$IP" -p icmp -m time --timestart "$PILOT_START" --timestop "$PILOT_STOP" --weekdays "$PILOT_DAYS" -j ACCEPT
    iptables -A INPUT -s "$IP" -p tcp --dport 80 -m time --timestart "$PILOT_START" --timestop "$PILOT_STOP" --weekdays "$PILOT_DAYS" -j ACCEPT
    iptables -A INPUT -s "$IP" -p icmp -j DROP
    iptables -A INPUT -s "$IP" -p tcp --dport 80 -j DROP
done

# 2. Staf Geofront
for IP in 10.91.4.74 10.91.4.75; do
    iptables -A INPUT -s "$IP" -p icmp -m time --timestart "$STAF_START" --timestop "$STAF_STOP" -j ACCEPT
    iptables -A INPUT -s "$IP" -p tcp --dport 80 -m time --timestart "$STAF_START" --timestop "$STAF_STOP" -j ACCEPT
    iptables -A INPUT -s "$IP" -p icmp -j DROP
    iptables -A INPUT -s "$IP" -p tcp --dport 80 -j DROP
done

# 3. Terduga Dummy System
for IP in 10.91.4.50 10.91.4.51 10.91.4.102; do
    iptables -A INPUT -s "$IP" -p icmp -j DROP
    iptables -A INPUT -s "$IP" -p tcp --dport 80 -j DROP
done
```

#### Hasil Pengujian
* **Kondisi 1 (Variabel disesuaikan agar cocok dengan jam UTC saat pengujian):**
  * Ping dari `Unit-01` (Pilot) $\rightarrow$ **Berhasil (`0% packet loss`)**.
  * Ping dari `Lilith` (Staf Geofront) $\rightarrow$ **Berhasil (`0% packet loss`)**.
  * Ping dari `Spy` (Dummy System) $\rightarrow$ **Gagal (`100% packet loss`)**.
* **Kondisi 2 (Variabel diubah di luar jam UTC saat pengujian):**
  * Ping dari `Unit-01`, `Lilith`, dan `Spy` $\rightarrow$ **Ketiganya Gagal (`100% packet loss`)**.

---

### Soal 15 — Banjir Ping di Pusat Komando
**Tujuan:** Membatasi `Tokyo3-Core` agar hanya menjawab maksimal 5 ping per detik dan membuang kelebihannya, tanpa membatasi ping normal maupun ping yang dikirim oleh `Tokyo3-Core` sendiri.

#### Konfigurasi (pada `Tokyo3-Core`)
```bash
iptables -F INPUT
iptables -P INPUT ACCEPT

iptables -A INPUT -i lo -j ACCEPT

# Batasi echo-request masuk maksimal 5/detik SEBELUM rule ESTABLISHED
iptables -A INPUT -p icmp --icmp-type echo-request -m limit --limit 5/second --limit-burst 5 -j ACCEPT
iptables -A INPUT -p icmp --icmp-type echo-request -j DROP

# Izinkan paket balasan (termasuk echo-reply dari ping yang dikirim Tokyo3-Core sendiri)
iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
```

#### Analisis & Pembuktian
* **Analisis Urutan Rule:** Aturan `-m limit` dan `DROP` untuk `echo-request` diletakkan **di atas** `ESTABLISHED,RELATED`. Dalam satu perintah `ping` beruntun, seluruh paket membawa ICMP ID yang sama; jika `ESTABLISHED` berada di atas, paket kedua dan seterusnya akan langsung diterima oleh `conntrack` dan melewati pembatasan laju.
* **Hasil Pengujian:**
  * `ping -i 0.1 -c 50 10.91.4.106` dari `Lilith` $\rightarrow$ **Sebagian paket hilang**, dan counter `pkts` pada baris `DROP icmp ... icmptype 8` di `iptables -L INPUT -v -n` meningkat.
  * `ping -i 3 -c 5 10.91.4.106` dari `Lilith` $\rightarrow$ **Semua berhasil (`0% packet loss`)**.
  * `ping -i 0.1 -c 15 8.8.8.8` dari `Tokyo3-Core` $\rightarrow$ **Semua berhasil (`0% packet loss`)**.

---

### Soal 16 — Pencuri yang Mencoba Setiap Pintu
**Tujuan:** Mencatat setiap percobaan koneksi TCP dari `Dummy-Plug` (`10.91.4.51`) ke port `22`, `23`, dan `3306` di `Tokyo3-Core` dengan prefix `SCAN-NERV:` lalu menolaknya seketika, tanpa mengganggu port `80`, `8080`, maupun klien lain.

#### Konfigurasi (pada `Tokyo3-Core`)
```bash
for PORT in 22 23 3306; do
    iptables -A INPUT -s 10.91.4.51 -p tcp --dport "$PORT" -j LOG --log-prefix "SCAN-NERV: "
    iptables -A INPUT -s 10.91.4.51 -p tcp --dport "$PORT" -j REJECT --reject-with tcp-reset
done
```
*(Disisipkan di atas aturan `ESTABLISHED,RELATED` dan berdampingan dengan aturan rate-limit Soal 15).*

#### Analisis & Pembuktian
* **Analisis:** Aturan `LOG` bersifat *non-terminating* sehingga diletakkan tepat di atas `REJECT --reject-with tcp-reset` agar setiap paket tercatat counter-nya sebelum ditolak seketika.
* **Hasil Pengujian:**
  * `nc -zv -w 5 10.91.4.106` ke port `22`, `23`, dan `3306` dari `Dummy-Plug` $\rightarrow$ **Langsung ditolak (`Exit code: 1`, durasi `~0.00s`)**.
  * `nc` ke port `80` dan `8080` dari `Dummy-Plug` $\rightarrow$ **Berhasil (`Exit code: 0` dan menerima respons layanan)**.
  * `iptables -L INPUT -v -n` di `Tokyo3-Core` menunjukkan kolom `pkts` pada rule `LOG` dengan prefix `"SCAN-NERV: "` terisi sesuai jumlah percobaan.

---

### Soal 17 — Sihir Hitam di Jalur Paket
**Tujuan:** Membelokkan seluruh koneksi TCP dari `Magi-Casper` (`10.91.4.58`) menuju `Zeruel` (`10.91.4.82`) secara transparan ke `Pen-Pen` (`10.91.3.194`) melalui router `Fuyutsuki`, tanpa mengalihkan `ping` (ICMP).

#### Konfigurasi (pada `Fuyutsuki`)
```bash
iptables -t nat -F PREROUTING
iptables -t nat -A PREROUTING -s 10.91.4.58 -d 10.91.4.82 -p tcp -j DNAT --to-destination 10.91.3.194
```

#### Analisis & Pembuktian
* **Analisis:** Penulisan ulang IP tujuan (`DNAT`) pada chain `PREROUTING` tabel `nat` mengubah tujuan paket sebelum proses *routing* berlangsung, sehingga paket dibelokkan menuju jalur `Maya` $\rightarrow$ `Pen-Pen`. Modul `conntrack` secara otomatis membalikkan alamat sumber paket balasan kembali menjadi `10.91.4.82` sehingga `Magi-Casper` tidak menyadari pengalihan tersebut.
* **Hasil Pengujian:**
  * Pengiriman pesan lewat `nc 10.91.4.82 9000` dari `Magi-Casper` $\rightarrow$ **Pesan muncul di listener port `9000` milik `Pen-Pen`**, sedangkan listener `Zeruel` tetap kosong.
  * Tabel `conntrack` di `Fuyutsuki` menampilkan entri `src=10.91.4.58 dst=10.91.4.82 dport=9000` yang dibalas oleh `src=10.91.3.194`.
  * `ping -c 2 10.91.4.82` dari `Magi-Casper` $\rightarrow$ **Tetap berhasil (`0% packet loss`)** menuju `Zeruel`.

---

### Soal 18 — Gerbang Monolith dan Radar
**Tujuan:** Menerapkan firewall *stateful* berbasis arah datang interface di router `Shigeru` untuk melindungi Zona Sensitif (`Switch-Monolith` dan `Switch-Radar`), dengan satu pengecualian bagi `ping` dari subnet `Switch-Terminal`.

#### Konfigurasi (pada `Shigeru`)
```bash
iptables -F FORWARD
iptables -P FORWARD ACCEPT

# 1. Izinkan paket balasan untuk koneksi yang dimulai dari dalam zona
iptables -A FORWARD -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

# 2. Pengecualian: izinkan ping masuk dari subnet Terminal (10.91.4.56/29) melalui eth0
iptables -A FORWARD -i eth0 -s 10.91.4.56/29 -p icmp --icmp-type echo-request -j ACCEPT

# 3. Blokir semua koneksi baru lainnya yang masuk dari arah Gendou (eth0)
iptables -A FORWARD -i eth0 -j DROP
```

#### Analisis & Pembuktian
* **Analisis:** Pemblokiran menggunakan `-i eth0` (interface yang menghadap `Gendou`) mengamankan seluruh zona di bawah `Shigeru` tanpa perlu mendaftar subnet eksternal satu per satu, sehingga subnet baru yang ditambahkan di luar `Shigeru` otomatis ikut terblokir.
* **Hasil Pengujian:**
  * `ping -c 3 10.91.4.82` (`Magi-Casper` ke `Zeruel`) $\rightarrow$ **Berhasil (`0% packet loss`)**.
  * `ping -c 3 10.91.4.82` (`Lilith` ke `Zeruel`) $\rightarrow$ **Gagal (`100% packet loss`)**.
  * `ping -c 3 10.91.4.74` (`Zeruel` ke `Lilith`) $\rightarrow$ **Berhasil (`0% packet loss`)**.

---

### Soal 19 — Hukuman untuk Sang Pengkhianat
**Tujuan:** Mengisolasi total `Armisael` (`10.91.4.83`) dari seluruh jaringan (gateway, internet `Seele`, subnet lain, maupun tetangga satu switch) tanpa mengonfigurasi firewall di dalam `Armisael` dan tanpa mengganggu `Zeruel` (`10.91.4.82`).

#### Konfigurasi (pada `Shigeru` dan `Zeruel`)
1. **Pada Router `Shigeru` (Memutus jalur Layer 3 ke gateway dan luar subnet):**
   ```bash
   iptables -I INPUT 1 -s 10.91.4.83 -j DROP
   iptables -I OUTPUT 1 -d 10.91.4.83 -j DROP
   iptables -I FORWARD 1 -s 10.91.4.83 -j DROP
   iptables -I FORWARD 1 -d 10.91.4.83 -j DROP
   ```
2. **Pada Tetangga `Zeruel` (Memutus jalur Layer 2 dalam `Switch-Monolith`):**
   ```bash
   iptables -I INPUT 1 -s 10.91.4.83 -j DROP
   iptables -I OUTPUT 1 -d 10.91.4.83 -j DROP
   ```

#### Analisis & Pembuktian
* **Analisis:** Karena `Armisael` tidak boleh disentuh secara langsung, pemblokiran harus dipasang di dua titik batas: di router `Shigeru` untuk memblokir trafik antar-subnet/internet, dan di `Zeruel` karena lalu lintas antar-host dalam satu switch (`Switch-Monolith`) terjadi langsung di Layer 2 tanpa melewati router.
* **Hasil Pengujian:**
  * Dari `Armisael` (`ping` dan `nc` TCP `53`/`9000` ke `Seele`, `Zeruel`, dan `Lilith`) $\rightarrow$ **Semuanya Gagal (`100% packet loss` & `Exit code: 1`)**.
  * Dari `Zeruel` (`ping` dan `nc` TCP `53`/`9000` ke `Seele` dan `Lilith`) $\rightarrow$ **Semuanya Berhasil (`0% packet loss` & `Exit code: 0`)**.
