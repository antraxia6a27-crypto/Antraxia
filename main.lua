-- 1. VERIFIKASI TIKET AKSES DARI LOADER
if MY_SECRET_TICKET ~= "AKSES_VIP_2026" then
    gg.alert("❌ Akses Ditolak! Jalankan melalui Loader resmi.")
    os.exit()
end

-- 2. MENU UTAMA SCRIPT
function menuUtama()
    local pilihan = gg.choice({
        "💰 Contoh Search & Edit Value",
        "⚡ Speed Hack 2x",
        "🔄 Normal Speed (1x)",
        "❌ Keluar Script"
    }, nil, "ANTRAKSIA SCRIPT v1.0")

    if pilihan == 1 then
        contohSearchEdit()
    elseif pilihan == 2 then
        gg.setSpeed(2.0)
        gg.toast("⚡ Speed Hack 2x Aktif!")
    elseif pilihan == 3 then
        gg.setSpeed(1.0)
        gg.toast("🔄 Kecepatan kembali normal.")
    elseif pilihan == 4 then
        os.exit()
    end
end

-- 3. CONTOH FUNGSI PENCARIAN & UBAH NILAI
function contohSearchEdit()
    local input = gg.prompt({"Masukkan jumlah koin/nilai saat ini:"}, nil, {"number"})
    if not input then return end

    gg.setRanges(gg.REGION_ANONYMOUS)
    gg.searchNumber(input[1], gg.TYPE_DWORD)
    
    local hasil = gg.getResults(100)
    if #hasil == 0 then
        gg.toast("❌ Nilai tidak ditemukan!")
    else
        gg.editAll("99999999", gg.TYPE_DWORD)
        gg.clearResults()
        gg.toast("✅ Berhasil diubah menjadi 99999999!")
    end
end

-- 4. LOOP AGAR MENU MUNCUL SAAT IKON GG DIKLIK
gg.setVisible(false)
menuUtama()

while true do
    if gg.isVisible() then
        gg.setVisible(false)
        menuUtama()
    end
    gg.sleep(100)
end
