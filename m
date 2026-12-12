Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071525;
	b=XBCvq5zFjlJvU4c6LfOudaqTjEiVJ7SxLNwOY0DIQAqj46jtntofAbT7hkur2wx8ioQf
	 5x56rK/+vAlP0w0IHUtwgHbOSNLbFFxSj85Yi7PubFwC2aQQUwxpVC3T1xE22U/UjGp5r
	 xW3k+7zFsP8A9WTxZUhp0vYVKYGpquIpT+KVWZzLRGVOMYzVXfZ4NTXVrT9FHP9sC92qw
	 5qR83NnZuU1ExhTQXuYf5/hLs4p4NEbiYrc/KXEa/hbQ20MUJDEf5b8JAYPfCMR3auEV1
	 eLL64/TSZ3rYL8HMBq4tZI6p+WRqdagF6EiT6PmQSYw78G5jJDAdfTRsoqjBwRG4r+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O3IX6Cg94V4hVIKYVe7e+wmZexEMkJFBnCSDb86Qapo=;
	b=ySP1MrS39qs3JHvbxszDVKDiZ0ZVuXEZJrLxSFDVy3klRZMa5o6+tO5u0I2KnhHgrRw1
	 Yjqe2BlYWUQw/FptNVeTiDUZ3hLsjwfkQCyThESz20mvtkVQsRlYJq6wICUd+Qu3pAZkl
	 6ztWKS+8cqrqsavC/+5+J/1zdP8cjjNbiryx+pUSpGm9ek1SqI0RuWDGgmHpVFSqAlm8E
	 mUJHF8y9xP45W//rricywZ7yv53BsIVWXe6ZbIttxJOlzrtMu/DjNDwaTLEvm/JapWF+E
	 CWGJ4kNiwXatSE2ylFtM2RCu2o/ROwWxwI47Nqrf6gJYb0heNuEygGaNEtzXKp53idQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KLL5aT1q;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A46606A325
	for <target-devel@vger.kernel.org>; Sat, 12 Dec 2026 10:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73A46606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KLL5aT1q
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f4b1592265so239355ad.3
        for <target-devel@vger.kernel.org>; Sat, 12 Dec 2026 02:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797071525; x=1797676325; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O3IX6Cg94V4hVIKYVe7e+wmZexEMkJFBnCSDb86Qapo=;
        b=KLL5aT1qkg4hftE1Kn7LT4M6x3//f8+EHrxA918O++FzVcO6i0tMR2sxLLMB/XQ+1v
         XcQLTUy8s2V7gig07sMSwMgRMg0QvDwdWWzYPxR9Rovx6EOyUH92B+037zUU3UAerg+D
         E3KOpQq7R2GLmvGGuzlQatqo6PiDysZxBf8zCZLDf5+XnsCxo24kEcC5HTQqC77AHZ7g
         gjVkQLsgLc8KxKhHtbofLcJBOD0snoa0CfkkrtXrhBAFeBWIE7byiUu0FAX53PFK8SEt
         Y9TWlYIru+R/pulqKKhYHBdeb5arGyrzNDERye7gY1Sk8HlR1fPELv3KfI8Gk2IzgiJC
         UK0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071525; x=1797676325;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O3IX6Cg94V4hVIKYVe7e+wmZexEMkJFBnCSDb86Qapo=;
        b=elhLLlR9vwQElV/XrZkgBDlnIKQSbWkejU8B0mmNMJhmGsiHGYYHY+fbFrBri36bZT
         MGB+c0GL+432Id39DPNDqJqL5BC7AFEDyZkzeDd1tRpxJid9u0a+b0fxJpi5H5TWORUa
         eZmAZ75JdEiPZg+W8YmO3keAfY6XxvriV1yLSYtepuOENYb72PkKImWRfSyBGBzTkPiN
         hw+1BdMSybRNM28ZpsWGFoQuYiXtwf+cWfrZN7WUty5W0eVBTJa570klDVDTpVrA0uDV
         vgp3gdWkAaddsbIILlUh4JQ9Bvo1Yh25SnJzRxduto1wkK68qMc3TbHT1fiJHNPl6/zV
         edLA==
X-Forwarded-Encrypted: i=1; AL+hErEUD9IPfx+VA/wGYna0X9znvg790iLaP5q+4KF2F9g4/gXi5Xw3xXN++2hhk6JDZ218DUL0+ACSYuRYeyo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoM2BrA2UmLKUYsF8jYf80QoCyLPKdG8OCVj16XcyzFuddW3iG
	DKnV2spwTvkxdLETQxlrdnTYDfnR4d742BdGv+2ciIdbkaFMeUJLN7z/
X-Gm-Gg: AZFdTZeIsvWK//COyYv8HSJEOlZTs5XC5StwUk0IWOMjYtTFHLB6/RlqJh+nxQXsdqV
	oIAEIx1tA0JPjND+03oMjaY9u3tv11NZzTHrwaxTBkJx5izd4Wdx/63rf/SIGDTnfKsCkK6gsBr
	utX1FDYd3MzR7WpV0E2YIGFEWCv/PZWW7SWLxk8Oxf04LsLWK3oqIb5V2kOdUh+4naavzVbc3tY
	dhBJkGJ0T3Iu+2nRey6I3J1wRofczt1mcYS5qNYAh0vxxKx3kSpFyaZ3HHsE9exzX+nBmHx4smA
	x9fyignnrwEF4n96zFj32FY0dTxIrgdSjEMpkM02OgxhPK8BPflAZFzB7SNRSxlOqlSpiTBVTdH
	pO1/3gtk1QVFxxmRHWr6kYNhYc2+RsMlabGKAFqNYeKKleGEVlDzewe8FoWSY7L+4pgMST0436r
	zoLRZOYkvJz6mGQYHD1R8M44gkH0o+nALO6SmTXRD4ry4KXM/dnuT5FaqVd3EmAysOYlXlr3ZDT
	AJi8MXI4TnGmEoa5VkiHWgKJkOgCK/UUd0ZpXn6WLwIJY9hMi2vviaToDs6PVPnH311ZmIu+mL/
	Ptc8HFrriEjFZKZ8j5m4onWzqJWwtg==
X-Received: by 2002:a17:902:fc44:b0:2f0:4dea:d2b9 with SMTP id d9443c01a7336-2f49f544f67mr9707675ad.28.1797071524292;
        Sat, 12 Dec 2026 02:32:04 -0800 (PST)
Received: from dbg-srv ([185.220.239.100])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307863fsm433095ad.18.2026.12.12.02.32.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:32:04 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: "Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] scsi: target: sbc: reject protected WRITE SAME before DIF processing
Date: Sat, 12 Dec 2026 10:31:53 +0000
Message-ID: <20261212103153.13627-1-physicalmtea@gmail.com>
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

WRITE SAME carries one logical block, but sbc_setup_write_same() passes
the destination block count to sbc_check_prot(). With WRPROTECT set,
this can inflate cmd->data_length beyond the supplied data SGL. A
protected WRITE SAME spanning multiple blocks produces this report
before the backend is reached:

  BUG: KASAN: use-after-free in crc_t10dif_update+0x91/0xf0
  Read of size 1

  Call Trace:
   crc_t10dif_update+0x91/0xf0
   sbc_dif_verify+0x549/0x790 [target_core_mod]
   target_execute_cmd+0x16f/0x580 [target_core_mod]
   vhost_scsi_write_pending+0xe/0x20 [vhost_scsi]
   transport_generic_new_cmd+0x2d5/0x690 [target_core_mod]
   __target_submit+0x93/0x190 [target_core_mod]
   target_queued_submit_work+0x56/0x160 [target_core_mod]

The fileio and iblock backends already reject non-normal protection
operations for WRITE SAME. Reject them in sbc_setup_write_same(), before
protection SGL allocation or DIF processing, using the same sense reason.
Checking prot_op also covers protection insertion with WRPROTECT=0.

Fixes: afd73f1b60fc ("target: Perform PROTECT sanity checks for WRITE_SAME")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
 drivers/target/target_core_sbc.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/target/target_core_sbc.c b/drivers/target/target_core_sbc.c
index d50be66d32b9..e8b4c17a7994 100644
--- a/drivers/target/target_core_sbc.c
+++ b/drivers/target/target_core_sbc.c
@@ -342,6 +342,11 @@ sbc_setup_write_same(struct se_cmd *cmd, unsigned char flags,
 	if (ret)
 		return ret;
 
+	if (cmd->prot_op) {
+		pr_err_ratelimited("WRITE_SAME: Protection information not supported\n");
+		return TCM_LOGICAL_UNIT_COMMUNICATION_FAILURE;
+	}
+
 	cmd->execute_cmd = ops->execute_write_same;
 	return 0;
 }

base-commit: 0caf783ff13f7742f816097f9beab830026a5983
-- 
2.53.0

