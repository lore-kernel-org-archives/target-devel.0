Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662084;
	b=L4tz4jbxzxOTdjabM66XlrN4528Ys3dFniSgowT+IMQ5RD6nxB1+X5bfnRWR5LcIKv9V
	 OvoWDdNLhHibPUmnDUJ4Vh0aSV4yUVPwDf5l5F39hxFzc1JJ8VVtnB59+x5Ey4bI54seM
	 Cjw04F0Mb086WnGrE+9L1wGCBv2aeoWAhMZrtT8zkIAaj5RG1Ue02PY6/4rMfqidvWIDb
	 XMlhicQXNjyfveObPeRn729mPZj5wwo9TGpAmy8NytWrOwq+DsqAascOCz4rGBeHTfNhu
	 WVR1HxIMRgUvOEI9E8YIJB7PD7UtMll8oqamVW34F9Q8TQneerQ81+Z6XkWan+Lt4NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:In-Reply-To:References:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DyI2I/mIHUqi+cHREXZMrXtHZvBA78WvySPd4Jkm6rk=;
	b=fMwzli15jFqwswMA+NURctxva13MVcFANmkx3he6tr1djJL0qtxMcfXHcBR0DtrolAO8
	 pzeVIkn4IoKdYPoscvN8xX0Y+weTOuc9plYLl+7NxuxdKSLoz+XTNqQuPjUdzHMRXvNog
	 XcaOGJ7BqcS5PBOq9Q62b1FIfkRjSuQdvRQLBK+FjA5xfAEGpXXOUl9AbaVVU0+4a11GS
	 7M1bKp/sEWSg1usfUt2obhXnnI4SQPH0mL8D2P7DimhGJVTWxzK60Zqrx6GbO9KN+BHbB
	 etfGoNHefo5YypUiAR32FNCZBmIMly2cElmKUdf2La+EfgYig6b/h3OMkiFzPCd+Pcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jWxur1IR;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83314606A31F
	for <target-devel@vger.kernel.org>; Mon,  7 Dec 2026 16:48:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83314606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jWxur1IR
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f0458cc9easo35950665ad.3
        for <target-devel@vger.kernel.org>; Mon, 07 Dec 2026 08:48:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662084; x=1797266884; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:cc:to:from:sender:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DyI2I/mIHUqi+cHREXZMrXtHZvBA78WvySPd4Jkm6rk=;
        b=jWxur1IRydf2+Oeg4jYQnRV6Ihq1dDrqO4J6Pf9aVzfCZrz3QQzd76fqN1S8RCVb1f
         j0lQwnmZeolmrwqfubdquYI5ncjUz4NS/8OO9/MW6dPwpTPBjMvx6z/6iQq3a0zm30CB
         TvKMxOggyToj0Kf38/JXjBPxyorQGog6HHe6YNnE8jDNlUVOoRn+XJfoJGFtHUZ6Ds6J
         kuWm1nRNizHYnATueoJozfjkMDBUjDKsXUqw6Et+ErgphRXmRsHyCSrZtaHOKj6ae+Jm
         QXf4xwUJr2fmosYY9EUKTrLidTY7RXi96M41BIaoBHtJiN0FzFUA3WMVd1FzrNDIpGJT
         Gw+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662084; x=1797266884;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DyI2I/mIHUqi+cHREXZMrXtHZvBA78WvySPd4Jkm6rk=;
        b=a3ip82yl2Wy0DGwG/aCfLetd+0jCWUJ9I2zHm0Kowk2jNV8OMnOHcLCHJpNKsfY2Mp
         Co3J02Yv49MJ73k5govXR0ED0LPJr4knX/ToEauFwZy2vfaleIgj4nmJ2pJ9Hx4d3CvM
         X5fkrYATWCx8Ei/IXAP2PXEIJhpdivCdOFkFtJy2l1Se3KFFlP4Vm6KJ1D9jfQCmeOCp
         +3ZalQLKFd3rNh2tbL9CasKzpkDuOFmu9zu8SXLot3C2rHX3m7nCiOxBNsRn4jLp6dqz
         xHTnCCcmjeTI35xvKXR1683hB6dbReCr5L/PxpSiJexNFV3RFHUGy2Q1HwjzsPyGDRHB
         DY/Q==
X-Forwarded-Encrypted: i=1; AL+hErF5BTdneffa0mkQ4YWpwpHFCn1Q1KyXQEY8yDfsTuCy9GqY66foSvta97qiG0eDNOyHBWO7bVAqR+0jYxg=@vger.kernel.org
X-Gm-Message-State: AB4q+uERo4sNAztJhk7nhEp1QKMHlWZBMXwskOr1q1sXiZfVoVBBiUNJ
	YdGDqEvil7O3I3vjyMScwD3tChFwwcKwFcvVZulUWadlHladq95My90J
X-Gm-Gg: AZFdTZeup9lr5hIT5kSx+09p43CZtlaiQdioieaiYmoIvpsV11rNjXQyQWiatXNNxGp
	LiIFaqlszR+MrZkaQQwG020bBfo1FmseVbIFdBw6vQAl72gim3nEPvwWYjKAjpYy5Qkwlztyt9t
	79zQOHrFKHiMhyWiDWK2Hcbvg3nmvp+X4AsN+NWMlQiljCtfPydM48qTJVeDL14nGnJ3SlVrXX2
	UoPci05klhaL+uSB8PLwP+jliAYQTY4b4zLyNPguF1GgtChQplmF/hpQD4mkdYnI0lxVPaqP0Rx
	/kX4u13OpH5go4glHckWm3KcJ2mAwMx0Lph7Av0t0pi4yDb0LjJsA/xT3cEgzTtK4B3klw0fGyM
	D1X8dVoZmTbwJnhbaxH60oqh3EZZ3u1yiBc+skxSh16Q8WtdHehIcyAsPW7/+dcVibbBlfPoiY2
	xzXZXdAMHHsZrz9ZVCqgIbIYxP0RPk8v47qhoGaood2YLYm975R5ZhLd2v/fVeKETelOWSGb3hu
	wnGFH5IhU6KOCNMscn8KZnZ3aV81iG7f7N3hwn2RyWUHZGDDLraT5UNs66ST9KJ7m5N/oETx55I
	U/DrjtHJDefR49hhjbgnhAUG+5D+CVHNokDITpHYe0ugFKl1jz0MekH1LCwmvnWfOpAQNJG7ug=
	=
X-Received: by 2002:a17:90b:3990:b0:3b3:b858:cc92 with SMTP id 98e67ed59e1d1-3b5e0687e3cmr9593076a91.63.1796662083626;
        Mon, 07 Dec 2026 08:48:03 -0800 (PST)
Received: from nb-x1-03 ([181.120.144.175])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc7fd9sm42298a91.12.2026.12.07.08.48.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:48:03 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Ram Vegesna <ram.vegesna@broadcom.com>, "Martin K. Petersen" <mkp@kernel.org>
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
In-Reply-To: <0de2a8a5-7f1d-4b9c-b3d8-5fc1c8c05f4c@gmail.com>
References: <b82e2805-2368-43c6-9686-927fcf8731d6@gmail.com> <0de2a8a5-7f1d-4b9c-b3d8-5fc1c8c05f4c@gmail.com>
Subject: [PATCH v2 1/2] scsi: elx: efct: widen the response residual to s64
Date: Mon, 07 Dec 2026 13:47:44 -0300
Message-ID: <451827d0-2e96-4e04-a760-bb3c93f6700e@gmail.com>
X-Mailing-List: target-devel@vger.kernel.org
List-Id: <target-devel.vger.kernel.org>
List-Post: <mailto:target-devel@vger.kernel.org>
List-Help: <mailto:target-devel+help@vger.kernel.org>
List-Subscribe: <mailto:target-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:target-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:target-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The FCP_RSP residual in struct efct_scsi_cmd_resp and in
efct_scsi_send_resp() is an int, with the sign giving the direction
(positive = underrun, negative = overrun). The values put into it are
32-bit unsigned: FCP_DL (io->exp_xfer_len, taken from the FCP_CMND
without a bound) and LIO's residual_count. A count of 0x80000000 or more
wraps negative, so an underrun goes out as FCP_RESID_OVER and negating
INT_MIN overflows.

The second case is also reached through efct_lio_send_resp() and
efct_lio_queue_status(), where -cmd->residual_count negates the u32
before the conversion.

Make the residual s64, with explicit casts where it is computed, so the
whole 32-bit range keeps its sign. fr_resid on the wire is 32 bits, so
any magnitude up to U32_MAX still fits.

Reported-by: Sashiko AI review <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250423@kernel.org/
Fixes: 3e6414003bf9 ("scsi: elx: efct: SCSI I/O handling routines")
Fixes: 692e5d73a811 ("scsi: elx: efct: LIO backend interface routines")
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/scsi/elx/efct/efct_lio.c  | 4 ++--
 drivers/scsi/elx/efct/efct_scsi.c | 4 ++--
 drivers/scsi/elx/efct/efct_scsi.h | 2 +-
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/scsi/elx/efct/efct_lio.c b/drivers/scsi/elx/efct/efct_lio.c
index 67d686dd6..e502f9b13 100644
--- a/drivers/scsi/elx/efct/efct_lio.c
+++ b/drivers/scsi/elx/efct/efct_lio.c
@@ -551,7 +551,7 @@ efct_lio_send_resp(struct efct_io *io, enum efct_scsi_io_status scsi_status,
 
 	/* Check for residual underrun or overrun */
 	if (cmd->se_cmd_flags & SCF_OVERFLOW_BIT)
-		rsp.residual = -cmd->residual_count;
+		rsp.residual = -(s64)cmd->residual_count;
 	else if (cmd->se_cmd_flags & SCF_UNDERFLOW_BIT)
 		rsp.residual = cmd->residual_count;
 
@@ -672,7 +672,7 @@ efct_lio_queue_status(struct se_cmd *cmd)
 	 * underrun to recognize in HW
 	 */
 	if (cmd->se_cmd_flags & SCF_OVERFLOW_BIT)
-		rsp.residual = -cmd->residual_count;
+		rsp.residual = -(s64)cmd->residual_count;
 	else if (cmd->se_cmd_flags & SCF_UNDERFLOW_BIT)
 		rsp.residual = cmd->residual_count;
 
diff --git a/drivers/scsi/elx/efct/efct_scsi.c b/drivers/scsi/elx/efct/efct_scsi.c
index afb154992..17f3fc048 100644
--- a/drivers/scsi/elx/efct/efct_scsi.c
+++ b/drivers/scsi/elx/efct/efct_scsi.c
@@ -733,7 +733,7 @@ efct_scsi_send_resp(struct efct_io *io, u32 flags,
 		    efct_scsi_io_cb_t cb, void *arg)
 {
 	struct efct *efct;
-	int residual;
+	s64 residual;
 	/* Always try auto resp */
 	bool auto_resp = true;
 	u8 scsi_status = 0;
@@ -750,7 +750,7 @@ efct_scsi_send_resp(struct efct_io *io, u32 flags,
 		sense_data_length = rsp->sense_data_length;
 		residual = rsp->residual;
 	} else {
-		residual = io->exp_xfer_len - io->transferred;
+		residual = (s64)io->exp_xfer_len - (s64)io->transferred;
 	}
 
 	io->wire_len = 0;
diff --git a/drivers/scsi/elx/efct/efct_scsi.h b/drivers/scsi/elx/efct/efct_scsi.h
index b04faffa3..929ee3e0f 100644
--- a/drivers/scsi/elx/efct/efct_scsi.h
+++ b/drivers/scsi/elx/efct/efct_scsi.h
@@ -48,7 +48,7 @@ struct efct_scsi_cmd_resp {
 	u32 response_data_length;
 	u8 *sense_data;
 	u32 sense_data_length;
-	int residual;
+	s64 residual;
 	u32 response_wire_length;
 };
 
-- 
2.55.0

