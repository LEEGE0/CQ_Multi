# Ticket icon update

User requested that each ticket in the three-ticket stack use the supplied lime-green ticket design. All three now have the reference cut-outs, pale border and dark-green block emblem. Updated ticket-stack-icon.png and drawable/ic_ticket.png. Package and versionName1.0.0 remain the same; versionCode is10001 for an installable update. No executable source or runtime assets were changed.

Artwork made with the built-in image editing tool using the prior stacked icon as edit target and the attached4952.jpg as the design reference. Prompt: replace every ticket face with the reference lime-green body, pale-yellow outer/inner frame, central dark-green square/block emblem and small marks; preserve three stacked tickets and dark teal square background; remove old stars/gold/serrated edges; no text or added objects.

Verification: APK build/signature, decoded launcher-icon pixels, byte-identical classes.dex and runtime assets, source archive hashes. Previous business suite passed3979checks; icon-only change does not require rerunning business behavior tests. Physical-device validation remains unavailable.
