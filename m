Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662089;
	b=NKQAc1zwL6fe4a4tB7tyE2YM8f1cMrAtdbMp7UKBE7Ol/CqhjgcMT8ud3XFWy2aF8PlT
	 UifiHBcUffLl5S1FoIv7OBYI0+onapbIQafQrVzuDgJGkXMAHgLySe8vaXAw/dqnjLVMT
	 ShTKMSPE2U4w8buod7/hbIA0eoM9qbSZBJyBYN4lJ4NKP0aFiM/reaHXeyp+51jdPhZ6y
	 vfyMlTymYIaA3iJpWb4cpXDiRQwSSxBulN6vENDUnZYYBeU+H1UzAaS3HWjOIw3EYNV8H
	 wk2wK6cGsZKT/Ihhcudn46G6IsAEDXEU3iTVuS4NI7nrV8aujK21b3oww+Kfc76M6ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:In-Reply-To:References:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=sckGlS8pAFvguaBA3rFG783ypdmW9SM/wBneOxkH5VU=;
	b=hOfDituT8I3ClU7NEDDntvLAcl2hPUOocgd4IMyFTrRltDZUSWbh49JRdBf+r64VUndP
	 z8Kk/Fcij87HxnQjw7SEMNg3Yp9KCyIyiLmj7NMbG0aVCY3wmZSxktXKu5wEGoWuQAzO1
	 sPwxHwihUzpeizOuTTeviV6Q72sV8Mtvz3P3K0FfPv6cKsdNw/oJeoknH6vcdx6lbfpRJ
	 U/HSww38XKc/4j1JzhVj9LrPnHg0SW8qq1yzLWUxluOOEHftSxtHHLsjeFLkEZgXKcl3h
	 7Akt04kWp/RcCjfJ8ZbpHzl30bUvu7ZN3Qc2m0dm9pXbjY6UQpy3WurODcTJMt8xuIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LlAD6Jmg;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44CC9606A31D
	for <target-devel@vger.kernel.org>; Mon,  7 Dec 2026 16:48:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44CC9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LlAD6Jmg
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so2026654a91.0
        for <target-devel@vger.kernel.org>; Mon, 07 Dec 2026 08:48:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662088; x=1797266888; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:cc:to:from:sender:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sckGlS8pAFvguaBA3rFG783ypdmW9SM/wBneOxkH5VU=;
        b=LlAD6Jmgi/ggi5u7oIkU7Ql4++Q1OgaA5k5mbr4h4AcRWTwZAthT8K83u/ybvit/CM
         /LKwClbu4+yRTNdtP0+yU99Equ0DtGTc2zaqsWsswKmPGpE05t8nazICoXezSYtdX2Fv
         U2lqtIR6dAeVlPuYfCJkzMSX1iTM20Jby/GreE+0lqzznDeM1XBXI+RtO5Kzk+IkfLGo
         J4LfcqwHcvYpPtzeAicgCb2EkN70VLOcrUGnBocpxXz5dKtsIXZdFjZGC5/7FjJUrUk7
         /3O5Vu8RoQnIjYoNj5y5NFQFhlz5OzT/fmjcNpNRx0uGmZhoXfFyM6N6DyrIOSE8bhrh
         rr0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662088; x=1797266888;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sckGlS8pAFvguaBA3rFG783ypdmW9SM/wBneOxkH5VU=;
        b=xNfhMw4aP6ek7FXKEcViy5lqXDMsOMYstxsmXNyWf9zxCJHSj84MZ4U1usLbOzIqk3
         2o0nS78/EnXXXTXOW5fHHRMlz90MXcPlZ0OEROwanzJevoIL65RbMVwcpFuQ4rWrCvry
         7l++MqGD56qfUkjCbjB81tRN/Y/KED0nBRR0vIUtWGXQLygJBpFTBZDFAav5QqI+H6p7
         1AwT7XfE7elGRqz/AaeJCoIan9ErVpA42adpbqprKwhixCFhLxFxKCnIoMakKTFB/IBX
         8SfMh/YbRfZ7STxRxIQgoEcr10DuVu+sCr8dLBUMAuMXVr29l4rfChADFqTOuFu+C1cI
         z9Rg==
X-Forwarded-Encrypted: i=1; AL+hErEFfB2y1JNXZ0FAdPMu+W8MfWQCeVwIe3OqUynL5QKXk3k3swAkMEfZ2m6BW3Kf/GiRjhY9KEWIUyMEnIc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmSzY13YjF8v0KiwO6HvqibqED/Hu+AV+bekc1RyPL+y3hEpRP
	zjA61kQxmfNVB+/1Hc4InPwbcPYyQUAcCqXlqWFJP0/McowybgMuE3AoiT4irBjOm44=
X-Gm-Gg: AZFdTZcZS8ICivWXcNOAWNa+xecPFfYm3e6Cy4pmUKhoyWqv+Yxxhd5fhL5YNKmPqri
	08MiKkIxmcoFlcr5YQcYC4SwnlbrO+MOKRuYujF9ywARERuBV8SBD7ZERylpwPVJqa9wOFe9TB4
	4yZE4gV9b9a59FjyylPMFoYyPeTY3/o7frRyAF/GVgb6qTtzDnNdjAZ/N9JIfXBtwDEIlqPY/NN
	2eluvwF9M5N6UfP5B0SmuRmjogk07jyjKy0oElCVPmO9lqEPQg+ZJoKLP2JX1Al/35w6PBjvibE
	q78ERdsXrRGXnRkKrJqYOcK6mOPAnCw8414/9LCchRpQ0VL+YitASMiRZPMsRtL741feKE1yJmA
	++mgIot24Mz82idIuQTx9JYf4bVNFTe7E41zXMvYWPe+yZHbigkDnmcJ0ZFO6wS9zq3NeR5gosv
	E8H48xxdtuWy3VonghlQ82+bsY6B/LB9KAN7Ycf6xLHGbjZyVePVGEWGoPrz8PWZs7tfWH15SUG
	9a+hIwP0gwn5hedTPg2Fxh4e0pD275RtaxYFc/8lnTSMji1ZyMWALqGMa2+uzfVFaj6wKyfU4aq
	Z6bQnkFYEkEJ8NYbsCGxpjWlf6k+5NtxFLl8T1VczBD/9ePDMqqDTL+Pz2YGf9zWggMQOSFRhQ=
	=
X-Received: by 2002:a17:90b:4c4b:b0:3b4:a90:7f3a with SMTP id 98e67ed59e1d1-3b5e0699768mr11192998a91.55.1796662088432;
        Mon, 07 Dec 2026 08:48:08 -0800 (PST)
Received: from nb-x1-03 ([181.120.144.175])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fab9fsm53176445ad.15.2026.12.07.08.48.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:48:08 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Ram Vegesna <ram.vegesna@broadcom.com>, "Martin K. Petersen" <mkp@kernel.org>
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
In-Reply-To: <0de2a8a5-7f1d-4b9c-b3d8-5fc1c8c05f4c@gmail.com>
References: <b82e2805-2368-43c6-9686-927fcf8731d6@gmail.com> <0de2a8a5-7f1d-4b9c-b3d8-5fc1c8c05f4c@gmail.com>
Subject: [PATCH v2 2/2] scsi: elx: efct: report residual for status-only Data-In responses
Date: Mon, 07 Dec 2026 13:47:44 -0300
Message-ID: <aa289100-8029-4dba-8a99-a3c70dc15997@gmail.com>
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

When a Data-In command fails before any data is sent, for example a READ
that hits a filemark or any command that returns a Unit Attention, LIO
calls ->queue_status() and the FCP_RSP carries only the status and
sense. efct_lio_queue_status() copies LIO's residual, which describes
the command's data buffer (CDB length versus FCP_DL, short backend
reads), not a data phase the fabric skipped. In the failures reproduced
here it is 0, so FCP_RESID_UNDER is not set.

The initiator HBA saw no data for a command that expected FCP_DL bytes.
qla2xxx treats an underrun without FCP_RESID_UNDER, or with a residual
that differs from what the firmware counted, as lost frames:

  qla2xxx [0000:01:00.1]-301f:12: Dropped frame(s) detected (0x100000 of 0x100000 bytes).

and completes the command with DID_ERROR instead of passing the CHECK
CONDITION up. On a tape drive this turns every read into a filemark into
a series of retries, and a Bareos restore failed when the first read
after a cartridge load returned DID_ERROR.

For DMA_FROM_DEVICE commands, report the part of FCP_DL that was not
transferred, computed as efct_scsi_send_resp() does when no response is
passed (exp_xfer_len - transferred; negative means overrun).
tcm_qla2xxx_queue_status() handles the same case by adding data_length
to the residual and setting SCF_UNDERFLOW_BIT.

Tested on an LPe31004 (efct, two ports) exporting TCMU tape devices to a
QLE2662 initiator, with 30 reads into a filemark: 120 "Dropped frame(s)"
messages before, 0 after. A Bareos backup and restore across both paths
(2.4 GB, three volumes) logged none either.

Fixes: 692e5d73a811 ("scsi: elx: efct: LIO backend interface routines")
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/scsi/elx/efct/efct_lio.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/scsi/elx/efct/efct_lio.c b/drivers/scsi/elx/efct/efct_lio.c
index e502f9b13..f5b70be4f 100644
--- a/drivers/scsi/elx/efct/efct_lio.c
+++ b/drivers/scsi/elx/efct/efct_lio.c
@@ -668,10 +668,17 @@ efct_lio_queue_status(struct se_cmd *cmd)
 	rsp.sense_data = (u8 *)io->tgt_io.sense_buffer;
 	rsp.sense_data_length = cmd->scsi_sense_length;
 
-	/* Check for residual underrun or overrun, mark negitive value for
-	 * underrun to recognize in HW
+	/*
+	 * Residual: positive for an underrun, negative for an overrun, as
+	 * efct_scsi_send_resp() expects. For a Data-In command, report the
+	 * part of FCP_DL that the driver did not transfer, so a data phase
+	 * skipped because the command ended with a non-GOOD status (e.g.
+	 * CHECK CONDITION) shows as an underrun. LIO's residual describes
+	 * the data buffer, not that skipped phase.
 	 */
-	if (cmd->se_cmd_flags & SCF_OVERFLOW_BIT)
+	if (cmd->data_direction == DMA_FROM_DEVICE)
+		rsp.residual = (s64)io->exp_xfer_len - (s64)io->transferred;
+	else if (cmd->se_cmd_flags & SCF_OVERFLOW_BIT)
 		rsp.residual = -(s64)cmd->residual_count;
 	else if (cmd->se_cmd_flags & SCF_UNDERFLOW_BIT)
 		rsp.residual = cmd->residual_count;
-- 
2.55.0

