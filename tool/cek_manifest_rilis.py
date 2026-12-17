"""Memeriksa manifest Android hasil gabungan sebelum AAB rilis dikirim ke toko.

Pakai: python3 tool/cek_manifest_rilis.py <AndroidManifest.xml hasil gabungan>
Izin baru dari plugin membuat pemeriksaan ini gagal. Bila izinnya memang perlu,
tambahkan ke IZIN dan perbarui jawaban Data safety di docs/rilis.md.
"""
import sys
import xml.etree.ElementTree as ET

ID_APLIKASI = 'id.sch.smkn2semarang.bankprovita'
TARGET_SDK_MINIMUM = 36
IZIN = {
    'android.permission.INTERNET',
    'android.permission.ACCESS_NETWORK_STATE',
    'android.permission.USE_BIOMETRIC',
    'android.permission.USE_FINGERPRINT',
    f'{ID_APLIKASI}.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION',
}
A = '{http://schemas.android.com/apk/res/android}'


def periksa(path):
    akar = ET.parse(path).getroot()
    aplikasi = akar.find('application')
    target = int(akar.find('uses-sdk').get(f'{A}targetSdkVersion'))
    izin = {e.get(f'{A}name') for e in akar if e.tag.startswith('uses-permission')}
    masalah = []
    if akar.get('package') != ID_APLIKASI:
        masalah.append(f"ID aplikasi {akar.get('package')}, seharusnya {ID_APLIKASI}")
    if target < TARGET_SDK_MINIMUM:
        masalah.append(f'targetSdk {target}, minimal {TARGET_SDK_MINIMUM}')
    if izin - IZIN:
        masalah.append(f"izin tak dikenal: {', '.join(sorted(izin - IZIN))}")
    for atribut in ('debuggable', 'usesCleartextTraffic', 'allowBackup'):
        if aplikasi.get(f'{A}{atribut}') == 'true':
            masalah.append(f'android:{atribut} menyala')
    print(f'targetSdk {target}; izin: {", ".join(sorted(izin))}')
    return masalah


if __name__ == '__main__':
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    hasil = periksa(sys.argv[1])
    for m in hasil:
        print(f'GAGAL: {m}', file=sys.stderr)
    sys.exit(1 if hasil else 0)
