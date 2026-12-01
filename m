Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105197;
	b=zjr26w9ZzG//zE+gbMGhICPakXxnbkt9wa47jIj1Jb6X8E1vpPEdr26do3CzugC0cuoN
	 aXlKTGaVVB1IaFm+GkP57cUdBdWipwOedcXpKi6WefqPibntQUDA+0UnfpLVO1vGZ+Yzq
	 IzNc/aDwEdB4Z+CKAdf4D0Kyqeo0ik1BjoLbwRZYzUkZBG/eEFvihZ1g6bNOs19nkzDTh
	 c82hsQHLZc7uVvI1sQGAqcEgrgOGMivOgp1g0gaaaUkoG9KKaZNwYIefilIKwn8DKVZ0N
	 rGgEECPMROAAIpGPH9MiCViNxWpr/7C58KKlnd3nwpgLA2+gUnUjE1NK9JrHRzuuzgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=y0YMo3n5Fy7s/drbW9GbvNEF+91Mj8D1r6jLVBzDYeQ=;
	b=NEjJOYDR7n1zgB41v2/FlnTFODCx2Ai8tjDhhNmOYfaqIVv3+g1Cu3j5u0yMHlMF5aON
	 Kd8I3lxJYZ+JZSjWU0VgQVgzw1fXfka74WYYyBLZS5vvliTWIoeINBhkTVV/GZzXhPeOz
	 szBmsxuChpagN9fvdpVFmM6HN7VMJQgc8Tkjyx2P2mW2DbwUKatuEsxExT1L/FHwflkwE
	 Yx2mYgdi0EiYuJb2x+dHZngqEsLzBsoYAnRyxhHGxET4/kAiJmONL7fdZlXw/Z0X1Bp3R
	 atJFFduBD4HpSnEgInlDtDTYWl3xJu/LWqFWeWbQsphl4T0zxzO/hZYShjohZg1jUwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UwOyKFya;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A0B606A327
	for <target-devel@vger.kernel.org>; Tue,  1 Dec 2026 06:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1A0B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UwOyKFya
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so2315359a91.1
        for <target-devel@vger.kernel.org>; Mon, 30 Nov 2026 22:06:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796105196; x=1796709996; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y0YMo3n5Fy7s/drbW9GbvNEF+91Mj8D1r6jLVBzDYeQ=;
        b=UwOyKFyacpAd3qncBb3CQifKhZDNWuHW3x34nHVEpKEOZ6J0Ah4zmQUwjxSjBipfIf
         ysqHnONc/Xzqi9FDQJ8/Ln1pqYtFSxymWRxAxj2q5Hb5L9mmKm9/SMURckPtZoRk/NMR
         Gtoq3YYCqSnTW1qktzSqo7p7KGvwAsYQOw9djXbGhiJn2Rf+TlCFysFcw+PWe9h2RJy/
         Vmt9CmEtW0LIhcZBeZkWhqCLVF+jxqb993qWrtIdbDtcWnImt1EC1yMVE4Xlr7BWZoCp
         D+YeC4CDn2/V8rcz38jkC5jAjyNYd8MsgRJIMBPxOTgKeZJVvwggXD2n3Hzlcvc5/v8l
         dURg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796105196; x=1796709996;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y0YMo3n5Fy7s/drbW9GbvNEF+91Mj8D1r6jLVBzDYeQ=;
        b=j7MgaM2LHOhCbfYImcM/IjgQHFP3Oi7oyjirrUgWdca+R49etlwtLACCVddWmXSzbO
         QUQjouDwJhi+n2lBkqPUhQ18zn2Br84CU2V6VWWIrEqsA+F/Kl/dGIxw+XeJ2xcuKaXx
         XsZu43DgTNTPsiilW9cuSn0fcjQepsx76e1RQHN1MSlDnVGn6jcq6qVmVgxWSmybuDQF
         nkpy1trkdYd/CE4PWT/8ejMtDVf+1z7R4jaSSb/tJ+XGEVwKoWENNEKD1mi8EKJRa9Uj
         zv+tsKHHE4bwi6NeWBOlUxpNeFF4vfP/1eZuw5OWZDT+GGxOEHjL+gHfGUhz4SN8q0Oi
         Uuvw==
X-Gm-Message-State: APuU4Z/9KvUwRw30q+gAYFiRVfHk4lOjdQ2jCQ4+2mjaB6oFmnhu3C1h
	+/8ew1WpQrFQeB0S43PTZR+B02xqgOnpnMjqLNusKC85FVhtd5zjShKq0lH+spMW
X-Gm-Gg: AZFdTZfyysojW6z0o4P1jc3oexkmBwGPC8SCe8PRLboWrojNQ6km5uZN696BtgxZG4H
	XlAIEUbRwGm+z5iJcAveJVZdLau2gpC43VMMa9yp55ZeZmEe6jT/+tIAty1YhiUM4l9P6+RHkjy
	CPDOdRlMNhZtrCVsUc94el+67k3PJ5xLUHj0QRxPGpBKYFn20QdX/HgHZ0q6jctG6xXI1YlncZY
	gcjQEdWKwyMtE5FvqgHlL4dPeUg/VNJfNh1nfz/vGt6uBiI+fj8ZEDDISpEEuZeANhhpfPREefp
	4Vtb1Nbru1OVnaax6dxWM4HUy3oPasq7+KMTr//m9/8txGEwbGrSHtQgO80vQfznhEgsd116nwT
	IFAV7miAOHltsaWIkWd82l189b3oDySHmuVe28Kb+yngUlpbtT6nfgHVtXkvI43jAExNLJqMK02
	4WjivvPp6QLhoDhnSKn9MNQOODPvmy2UdaYhhHvInBDS/JEXmGlEJJxrkuHtRxVZBARozZd3JJi
	XGoXuwBlkqjDZxptpQ42tyKrUCYza2BlZQIoAUHewUan6/34OoPuOdZDM3nZvtefQY2xbKgmxeR
	G2oXmG4KILCaYtHqoeoTCdkNWQnbydxkIo8L5cxcrO02s4knTIm/WQ48pvAdGdr6AyRW0/CL21G
	mkh74iD4=
X-Received: by 2002:a17:90b:258e:b0:3b4:fd89:5f99 with SMTP id 98e67ed59e1d1-3b4fd896a22mr20992299a91.17.1796105195766;
        Mon, 30 Nov 2026 22:06:35 -0800 (PST)
Received: from DESKTOP-TPPBPA1 (36-226-254-86.dynamic-ip.hinet.net. [36.226.254.86])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5210be133sm24460178a91.11.2026.11.30.22.06.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:06:35 -0800 (PST)
From: Lin Tzu Yang <rongh7426@gmail.com>
To: "Martin K . Petersen" <mkp@kernel.org>
Cc: target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] scsi: target: fix one-byte overflow in dbroot show
Date: Tue,  1 Dec 2026 14:06:32 +0800
Message-ID: <20261201060632.880022-1-rongh7426@gmail.com>
X-Mailer: git-send-email 2.51.1.windows.1
X-Mailing-List: target-devel@vger.kernel.org
List-Id: <target-devel.vger.kernel.org>
List-Post: <mailto:target-devel@vger.kernel.org>
List-Help: <mailto:target-devel+help@vger.kernel.org>
List-Subscribe: <mailto:target-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:target-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:target-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

dbroot_store() accepts up to DB_ROOT_LEN - 1 = 4095 bytes, as long
as the string names an existing directory. A path made of 4095
slashes resolves to "/", so it is accepted and stored as is.

dbroot_show() then prints it with sprintf(page, "%s\n", db_root),
which writes 4095 characters, the newline and the terminating NUL
into the PAGE_SIZE configfs buffer: 4097 bytes. KASAN reports it on
the first read:

  BUG: KASAN: slab-out-of-bounds in vsnprintf+0xdd8/0xdfc
  Write of size 1 at addr ffff000012a37000 by task cat/109
  ...
   sprintf+0xb0/0xec
   target_core_item_dbroot_show+0x28/0x40
   configfs_read_iter+0x284/0x46c

Use sysfs_emit(), which is bounded by PAGE_SIZE. It is already used
elsewhere in this file.

Fixes: a96e9783e058 ("target: make target db location configurable")
Cc: stable@vger.kernel.org
Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
---
The bug was found with a small configfs fuzzing script and the fix
was written with AI assistance (Claude); I reviewed and tested it.
The patch is against scsi for-next; it was tested in QEMU (arm64,
KASAN) on configfs-next (2e0fad9d2eae), where this function is
identical. Before: KASAN report on reading back a 4095-byte dbroot.
After: no report, the read returns the 4095 characters.

 drivers/target/target_core_configfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/target/target_core_configfs.c b/drivers/target/target_core_configfs.c
index 2b19a95600..199e5e79b7 100644
--- a/drivers/target/target_core_configfs.c
+++ b/drivers/target/target_core_configfs.c
@@ -101,7 +101,7 @@ static char db_root_stage[DB_ROOT_LEN];
 static ssize_t target_core_item_dbroot_show(struct config_item *item,
 					    char *page)
 {
-	return sprintf(page, "%s\n", db_root);
+	return sysfs_emit(page, "%s\n", db_root);
 }
 
 static ssize_t target_core_item_dbroot_store(struct config_item *item,
-- 
2.47.3

