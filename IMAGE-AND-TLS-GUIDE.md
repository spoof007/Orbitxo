# Orbit v0.4: images, optional TLS keys, and website names

## Install the update

Follow README.md for Linux setup. Open a terminal in the project folder and run <code>bash start-linux.sh</code>.

## First image test (no live browsing, no keys)

1. Enable **Recover HTTP images** before opening a capture.
2. Choose **Open capture** and select `examples/Orbit-HTTP-image-demo.pcap`.
3. Wait for import to finish, then click **View recovered images**.
4. Select `orbit-test.png`. The sample is a plain cyan rectangle, 96 x 64 pixels.
5. **Save preview as PNG** saves a decoded copy. It is not an exact original-file
   evidence export. Retain the original PCAP if you need evidence.

The sample capture is entirely synthetic, using documentation IP addresses and
images.example.com. Its generator sends no network traffic. Hostnames on the HTTP
request and subsequent server response should show in parentheses.

## Real image recovery

Enable **Recover HTTP images** BEFORE starting live capture or importing a file.
Stop the live capture, or wait for file import to finish, then open the gallery.
This release uses TShark's HTTP object exporter for HTTP/1.x. It supports PNG, JPEG,
GIF (first frame), WebP, BMP if Qt can decode them. Formats are identified by content,
not by filename. SVG/HTML/executables are not previewed or launched.

A complete, supported transfer must be present. Images spanning many packets are
reassembled by TShark. Cached pictures, incomplete captures, packet loss, HTTP/2,
HTTP/3, custom messaging protocols, multipart uploads and end-to-end encrypted app
messages are not guaranteed to produce images. This is NOT an all-protocol file
recovery tool. TLS decryption may work while no supported HTTP image is recovered.

Image recovery temporarily writes ALL recovered HTTP objects (not just images) to
a private system temporary directory. Preview is available after capture stops.
The app checks a 100 MiB / 500-object budget every 500 ms while capturing, but this
is a best-effort stop condition, not a strict disk quota or native-process sandbox.
Individual previews are capped at 10 MiB and 16 megapixels, with a Qt allocation
limit. Temporary objects are removed on a new session or normal exit. Crashes or
file locks may leave orbit-http- directories in the system temporary folder. Save
wanted previews before switching sessions. Keep native Wireshark/Qt libraries updated.

## Optional TLS decryption

The checkbox means **use keys I supply**, not break encryption. You need a matching
TLS session key log from your own browser/application plus sufficient packets from
that same session, preferably from its handshake onward. An account password, Wi-Fi
password, IP address or arbitrary certificate is not a substitute for session keys.
This does not defeat end-to-end encryption layered inside HTTPS.

An example for your own Firefox browser on Windows:

1. Completely close Firefox, including background instances.
2. Open PowerShell and run the commands below. They create a NEW key file under
   your local application-data folder and apply logging only to this shell and
   the browser started from it. Adjust the Firefox path if installed elsewhere.

```powershell
$aceKeyFile = Join-Path $env:LOCALAPPDATA ('Orbit-session-' + (Get-Date -Format yyyyMMdd-HHmmss) + '.log')
New-Item -ItemType File -Path $aceKeyFile
$env:SSLKEYLOGFILE = $aceKeyFile
& 'C:\Program Files\Mozilla Firefox\firefox.exe' 'about:blank'
```

3. In Orbit, click **Choose key log** and select that file. The **Use TLS key log**
   checkbox becomes checked. Enable **Recover HTTP images** if wanted.
4. Start capture on your active Wi-Fi/Ethernet adapter BEFORE opening your test page.
5. Browse a test page in that Firefox instance, stop capture, and inspect the result.
6. If decryption worked, some rows may show decoded application protocols. The
   checkbox alone is never proof that decryption succeeded. Re-import a saved
   capture with its matching key log if initial live decoding missed it.
7. Fully close that Firefox instance when finished. In the PowerShell window run:

```powershell
Remove-Item Env:SSLKEYLOGFILE
```

Keep the key log private. Do not include it in coursework ZIPs or send it with
screenshots/reports. Delete it after your exercise if you do not need it for a
saved authorized capture. Orbit does not copy keys into JSON/CSV reports or its
settings, but decrypted summaries and exported images may themselves be sensitive.
Unchecking **Use TLS key log** stops Orbit supplying that file on the NEXT session.
A capture may already contain embedded TLS secrets, and Wireshark can have other
configured keys; the checkbox is not a promise that every packet stays encrypted.

## Website names beside addresses

Example: `192.0.2.20 (images.example.com)`.
Orbit learns names passively from DNS answers, visible TLS server names (SNI), and
HTTP Host headers in the capture. No automatic web requests, external IP lookup
service, or reverse-DNS requests are sent by Orbit. You can search the learned name.
It does not backfill earlier rows; later packets use the most recently observed
name for that address. The map resets each session and is limited to 2048 entries.
Only the first DNS answer/name field in each packet is used in this initial version.

A shared IP can host many websites. Captured names can be spoofed, and the displayed
name is an observed association, not a verified identity or proof of what somebody
viewed. Encrypted DNS, encrypted client hello, cached DNS, captures started late,
and traffic without hostnames can leave an address unnamed. Names are hostnames,
not full visited-page URLs.

## Validation and limitations

22 automated tests passed in Linux offscreen Qt: existing behavior, passive naming,
name-cache limits, safe argument passing, key-file opt-in/error handling, image
format detection, invalid/large files, symlink exclusion, image save and cleanup.
TShark integration, real TLS decryption and Windows live capture could NOT be tested
here because TShark could not be installed in this environment. The bundled sample
is provided for your first real TShark import check. This release is a prototype,
not a claim that those hardware/native-integration tests have passed.

References:
- https://www.wireshark.org/docs/man-pages/tshark.html
- https://wiki.wireshark.org/TLS/
- https://www.wireshark.org/docs/wsug_html_chunked/ChIOExportSection.html
