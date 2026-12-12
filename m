Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079317;
	b=fgzte6Bo28kiJ48eIVY8HDP25Fdf5WLe/BFN/NbjRCZhJwHjoVwPw3VvySJoGgJDt3IQ
	 rzHybtIw5DpOqdhDrhyERpAVBqnqHMi9oqoAvnH8o1uYvaONV6MIuUgGQSxhouHAL1nWJ
	 A4Smp1Uzwjy8hVbVjmXOtsz+gLE6PK3NgQcgytaSvVlFJ0S7z0skk9YyziGhKWz5NQibr
	 VQ37mHtVqcbUy8PDr7fK3/JG8gmXmo4aozFHDc3d5CqemMrZUJSRJbvlvB0eBJkbaUIx2
	 Ep/CwGVG/63w7KpWPOgqSVhVOncx1hqqSHkngenGxH0VAIRC8AQ33YNbZWXXfilegaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W6ByZw+xCRrhVpnQvtMgTGjsvmo7sZ5a4TvaQDC910U=;
	b=qs2fkhLPshKl21KhLmjTinUTurAgV1BkCoT4Iu1wVRs8NqtRtvmfflZsqPK0JlH/PzeB
	 rKFuMoyd8BKZCHUxXzqVWUXyLYn/WJpGBHjv2XPoFUzy181inuVNV4QlAu+o26v4wiDLq
	 splMg8FfC4SNmmPRRVdfU2Hn7INaWU9lMScwnHGAEAgr0YCVLJgOCAdcGvVO2p5+0uNk6
	 AY6ogu6Ay5g4GECzn59ElC+gNTpOvXU5v/LC97L8L+qIC6/mjLUJJBAgPdEuNNNeqYY4m
	 bdEFiSG2sqHMECs+dE7PgfcjodDmpjTBbxkcdSQNVVFDKHsjasG8nd6zKQODwXHT/xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4IgYMUZ;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAAB4606A325
	for <target-devel@vger.kernel.org>; Sat, 12 Dec 2026 12:41:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAAB4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4IgYMUZ
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0414c1062so10047695ad.2
        for <target-devel@vger.kernel.org>; Sat, 12 Dec 2026 04:41:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079316; x=1797684116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W6ByZw+xCRrhVpnQvtMgTGjsvmo7sZ5a4TvaQDC910U=;
        b=r4IgYMUZ9z3xWHWU+O95fu6hRww6+XFl5dQ9t/XvDXy4rXvpR6f0IgpjTk2JdSSJGL
         JLsad5a/G5fCXkJ2isbYc3CEfg9LS+CAs9K3ksfAdIk48XDm5K1nFqPoV0Vm8hkJZP4c
         5gDzYKL7HkpSto2OmB0IZ17MwpoCXNQV36ZC4boLIX8b1XJQbV85oLeo2WGqSDgcFg6Z
         QFsv+vQNEJWIf2J+ZRZmUKxFnGXADIyQ3BTqFrkZUsqMX1TmvCAEeK+eJSinG3PP1wBZ
         9OgcW/BgKXMscjBD4tXcjl5bdTm6KMvm1tzUDoLCriV3ygFG+HeGwvKJ5HVQbVXDcy9T
         IG1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079316; x=1797684116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W6ByZw+xCRrhVpnQvtMgTGjsvmo7sZ5a4TvaQDC910U=;
        b=UCfObSPgw+eZU26K62K0u08MiHLtiG5y5XRhLL+c73A40Y4q8crf68Ccpu4z9+QBDp
         oVLfpPDKZan+DYjmEn4hdKgbINxhoTX49K3kDh8FZVobM/H/sv7hyQv/JGPK2axPZi/P
         Sm30fEcrUEkR61qg0vzvqSTg5gstweKKs1TUDjxjUQJT1G3e4gggQLiwIlrdK/wJXDJw
         XmzMhp8FkL8BgdlawAVIsSuY7OkLzdm300Fv4GNdcezDh0WkYUbWI8aDBYMhCPCxFXR+
         C+33rfX3/1oQY7xhMXQwUFtnKs9x5RU2VT8Z93bZuNS6o9/oxKtcCEoAtN0+fpo3I51m
         TN+A==
X-Forwarded-Encrypted: i=1; AL+hErFJtxhfPEI65FgfUpStq9mXagcuotBk0gJozLGntZUhUwcaV6Gbsi7QykhC9p158rKdk5GxUe6olixxZIg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/iSTiLD8aLVuxz4yZVb3zRHGoWafBSF1NNEkHoGNS3AsD6Std
	OBvk7bcDjJ0wd2wVDESMZ1PIiKrLe/+bmXFWqLlA2bi20KPoHH0yQdtU
X-Gm-Gg: AZFdTZeqg0QRL1DZRopIW8SS9G61604mjcTKaTfCHCuFbP4OMlYytAp8FqBoyUq6i4J
	l4E77lFL6k44gynIrfPVnmv+O1V+KSqpQb33A44WA9THej1Nx7vUFeqUQ9P8K6M0SiNEepzxmW2
	CND2nvKDqdVaqArHJj0CTtum5OvCeUiSRwuxf9Ez3Mdx/lAiAZM6hBS/1H2jf84QFWrr/OaOsal
	+yXInjEYqek0NKbLiv+6clfQb3iCnY36XPhSOy5BoV2Q0CX2JKkXxODCz1JUr/b9aDngp7Dzx5Y
	ElwB6i2zXN8Un4yOwG+H/d4qd5fdfqgU+SVL0ebgOPRcYE2P4nIvUVFI8NpD1G+xy53LPLpBsxx
	JArD0lahVMpPJLAsVuV0CKWbAN70BgskW+ZS3cNM/BSvwiQoMznU9ZmI3DuzG7s2x1OGV1Z/8Ik
	4vu5HO8+TVjA761axIZfxPrPu8blYbNLikADUC0n4pOhEGm/4hUaN6+Zl+lPaN47Oc9bwS78erL
	pf8b3FAgELQQZyEJK7FO3bCJe9rAIP5LAhMHrKmo/86Ey/KRF4toUtrlS34sE49uECPiACqRf2i
	hte/zg46KWT/XGOfkRwnmA4qk5ih
X-Received: by 2002:a17:902:ef50:b0:2ed:2475:e413 with SMTP id d9443c01a7336-2f49f589469mr11136005ad.74.1797079315224;
        Sat, 12 Dec 2026 04:41:55 -0800 (PST)
Received: from dbg-srv ([111.194.74.218])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b70e18sm2471935ad.44.2026.12.12.04.41.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:41:54 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: "Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] scsi: target: sbc: reject protected WRITE SAME before DIF processing
Date: Sat, 12 Dec 2026 12:41:32 +0000
Message-ID: <20261212124132.16230-1-physicalmtea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212103153.13627-1-physicalmtea@gmail.com>
References: <20261212103153.13627-1-physicalmtea@gmail.com>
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

Restore the original data length before returning the error, since
iSCSI still uses it to allocate iovecs and drain Immediate Data after
a CDB parse failure.

Fixes: afd73f1b60fc ("target: Perform PROTECT sanity checks for WRITE_SAME")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
Changes in v2:
- Restore the original data length on rejection, as suggested by Sashiko,
  so iSCSI error handling uses the length supplied by the fabric.

 drivers/target/target_core_sbc.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/target/target_core_sbc.c b/drivers/target/target_core_sbc.c
index d50be66d32b9..b25f7de20e06 100644
--- a/drivers/target/target_core_sbc.c
+++ b/drivers/target/target_core_sbc.c
@@ -285,6 +285,7 @@ sbc_setup_write_same(struct se_cmd *cmd, unsigned char flags,
 	struct se_device *dev = cmd->se_dev;
 	sector_t end_lba = dev->transport->get_blocks(dev) + 1;
 	unsigned int sectors = sbc_get_write_same_sectors(cmd);
+	u32 data_length = cmd->data_length;
 	sense_reason_t ret;
 
 	if ((flags & 0x04) || (flags & 0x02)) {
@@ -342,6 +343,12 @@ sbc_setup_write_same(struct se_cmd *cmd, unsigned char flags,
 	if (ret)
 		return ret;
 
+	if (cmd->prot_op) {
+		cmd->data_length = data_length;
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
