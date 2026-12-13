Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129254;
	b=US6JBlyIA2bNgD7I3g8RDOK/LKAao9IdRxDpDhaigKuhqQGQOBsFatHCtODjpjZN62dJ
	 hmpiCikZ5Jz3S63SjZV22m7Ya2FpSTX6XweUmXmR7hhB3Rz8kLH46zH9FyOFpZcrGL8qd
	 g0bvP6Deyb/qf2+P6LeL8WpcPsrS906n/GyofEAFQxzhagyIQiaQXkKM4fP+KyWV5oG7Z
	 UmFplwEBHxgSIWWCLu4p5u4jpXq0GIzt3DiN3j/EMcYdnwFxfp601/H9+CWG4CM/Mjhs5
	 IJVzFzirfeVp07VLibWSQtwdZrJl9aHYHIEYJFSTr31R/m9p8aUyYiC8Ds3n7BPfaQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6EoS4wK6QJQuNgBWcJ/SxbbTCiDopjOjOsu6QxD3VQs=;
	b=NnbZ+jle3XvwUN+P8WAy3APHOFI+6P0DunBJgdAWxfsX40sSjvBeGvCHjXZoUx3Rasd4
	 7DXZo5H6mmTK9edPYmozOr4tEh519jNVYde7gDZBxzeNyhgNjWvlDGfTdHJghopAPiKcI
	 zEd1kn44pMHO8Wr8tM9xIIlJkOLaBijD3bEWvWtyQSQcSHXmaMrk/mSHDtAcOwybo1JOo
	 PxoRmHWpXgStyey3+m3atz9M8LsUlJgnoQVO88uqVST/iygFfqj3AeZQKbaoVUOT9PSXn
	 rVbBVB/t1MTjuCWALREENaGOGoIHgLnqq1+Tdyap5yhiObEQEI8Lbsr70ghyeXvMdyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CxU5Oxkf;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6182D606A31D
	for <target-devel@vger.kernel.org>; Sun, 13 Dec 2026 02:34:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6182D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CxU5Oxkf
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-91e7af9a67fso14509206d6.2
        for <target-devel@vger.kernel.org>; Sat, 12 Dec 2026 18:34:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797129252; x=1797734052; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6EoS4wK6QJQuNgBWcJ/SxbbTCiDopjOjOsu6QxD3VQs=;
        b=CxU5OxkfPu/+1l31IArnCXkO2ivfM2Qj7NpZhpMubLML5gxcVnXxkUq9E1uIxA/H/o
         oNAQpeUBDu89kyYkqNpd3AegvKFHEN8grTynB6GZI0MsXltfQGdjffVzxgTUQB2Vo3Ne
         XTtnixWLm2O5puXRJPRFNpxmbwdwa+Y4LoELV/OtMfc8Db468+VDX/9Nd6nznt0AfHgs
         cMvD/Zd5tvNdPoFj8GuaHDgXAd0ZJgkVZwx44gVU5TA+qQL8lPE2EO9mwj0DABp6iZP+
         ZxpIrj0E3Kg6FRAjH8irMNSmU6+UQ6yS3gEG9nRtnRhLp1k4HUBeXmEKcr28IrOO+rNu
         2Rzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797129252; x=1797734052;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6EoS4wK6QJQuNgBWcJ/SxbbTCiDopjOjOsu6QxD3VQs=;
        b=jvfEzuFWu4IaUFZBEADE9BhevnGrW/dkipKvWRtBW2SucbjCBkMyD20/de3E9xmPYa
         Wn/LdaY3VjivZwUF7loRxXYZDJM4gpZACc6L8V7bBuXPyYW0zAPN+Q9BBWNw5boUWhhA
         dvYLNG4n4H6ItesdXdc9psWB53FNandX28FpF6IUF2/ezarikKMSiIu6aWqMMuhbqBSk
         7XiijunxOHQOFnt6lrWTMp4rkP26FIeyiiydAPCh8fLTKaK17syYrc5oDxUFn+stlRYy
         pmvc5A3FeWp/iy2vlmGFnPzahyDfY7THGbt/Zh/WM/oXCjWOJN1vDC2JoNa3PT9YX0Gh
         MmJg==
X-Forwarded-Encrypted: i=1; AL+hErFlrOhLgKEBdbfq2rcWdHtIx3X8lwbDebOhidROahfCp8vV51koAoSWQ0ft3/Dtx8TJxOvgCwDETunTHo8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGK5QYd3uC5vB57Jp/WC8SDSbEKpk19x7e0cLpFa3bB0MQGG3QZ
	NFn1gyn4zjlaoOwCGta7+oU62k0csvHe4c0A1fKEoo6Whqw8uwAuCSZdN859j1prkyUNhdhCcoo
	s4S3kunY=
X-Gm-Gg: AZFdTZd2dcL8eiPr2KfldSP0J9RL6a+fZ9DLSRQCprPhZemkcJ2xDKIugVT2YYqlBVI
	vnZsdsKFEMWfCvcq5DX5f1HQIAuq4wMA4a4oqPEEHre7j1xXM3zGcLnCvrg7OJv3PSHhIswVL6P
	mUGzHbcfdsk7JxarPOi/J9tknzVIc6vp5kdVfKUsa9EFc6eoJgXhiVQdbs0rCyxsDzyjumKgEp9
	n5HXZDv7cXnKD2kc9aM4i3Mqti/MU2a5VsrIQcVqpzz5tKhwUB33UBu9NwXqLN03r1W1veWwW+Y
	Ddt1zowSxg0yJ3VPFGtU8Dkt018m35rypPk/LAoA2qFQq9wHAJbYZtZrtxsgdLQ4zF9Cv2CUt0T
	ciybR06wmlaXOyeKkK50LV7/pj4vjW15ykCXn1Yq/9z+fMMBz+khIAYlaODwLN8LrFbSN67or7B
	ZBVlfIa+THAJ/M+Q9z62m/V+DzF/+VOIkO0ijx83lveR3I8MvQvwYOftz+E4eTyCNqPPazjYPtr
	mlBQvycUHSKkYPp8ISJ+XOlO3SfzdHh0MQPV3MosotYFHHRcsXtEYUAYmUrJ3osXX294EFKAu9d
	MQpoLIY+K9yRbA3cYMHD6IbxKSIOXNiDS8ao1dQ61vn+dTSp3PgD0EkKc6K5stDlCXwD7z+Fsud
	ZXaQ=
X-Received: by 2002:a05:6214:19c3:b0:921:d246:a90b with SMTP id 6a1803df08f44-923fc061971mr45877916d6.21.1797129252012;
        Sat, 12 Dec 2026 18:34:12 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:296d:bead:b9ad:301b])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924075d65b0sm4214296d6.0.2026.12.12.18.34.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 18:34:11 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K . Petersen" <mkp@kernel.org>
Cc: Gulam Mohamed <gulam.mohamed@oracle.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH scsi-fixes] scsi: target: core: Bound identifying information to Data-In length
Date: Sat, 12 Dec 2026 21:34:10 -0500
Message-ID: <20261213023410.86818-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

spc_fill_pd_text_id_info() uses the CDB allocation length to determine
how much data to copy, but the iSCSI expected transfer length can be
shorter. This can cause memcpy() to write past cmd->data_length in the
Data-In buffer. Limit the copy to cmd->data_length.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: 7011e8aafe8c ("scsi: target: core: Add emulation for REPORT IDENTIFYING INFORMATION")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on 60a37fefc2cf in arm64 QEMU with KASAN: a test-only probe saw
byte 8 change from 00 to 41 before the fix, not after.
A reproducer is available on request.

 drivers/target/target_core_spc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/target/target_core_spc.c b/drivers/target/target_core_spc.c
index b70e81af867e..4f0a909aa34d 100644
--- a/drivers/target/target_core_spc.c
+++ b/drivers/target/target_core_spc.c
@@ -2361,7 +2361,7 @@ spc_fill_pd_text_id_info(struct se_cmd *cmd, u8 *cdb)
 		return TCM_OUT_OF_RESOURCES;
 	}
 
-	memcpy(rbuf, buf, buf_len);
+	memcpy(rbuf, buf, min_t(u32, buf_len, cmd->data_length));
 	transport_kunmap_data_sg(cmd);
 	kfree(buf);
 
-- 
2.53.0

