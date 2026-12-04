Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407757;
	b=0UwSuANhu8LUrU2EsLOpkcnAY4mW7Qum7znVIqjTsCQtjk5igmOsmTA7Sj1fNiDnq7AE
	 p6Y+/JJ5Zk+2U/sa4Uc50R47r4BaduNWDzH9rlUE4CpkBUvlYPAaYqMqd9xpw5SdwTL6D
	 NKumxUDsXfW6bPnDrfl1u7DIPi7gzsnRvxk0Et08IiUeYHWLSn1a/3Ctqxyr+wEGBES2c
	 9v+44OGEdPWGZIjJVA0iULvwfxqdk0ULUVAWq7rgemqM9p5Tu8fRW40+xQUz+MNsnh6zM
	 VDpELGbXVv0iA4FM2NNTujnbkKwepS76m+KK9AB5eJuWi0wxfaD45OOYMk9XvWczh9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LdfAD/0y27rbHFBvRV2UuLIh3Zx2U4Sq9niEoEu94yU=;
	b=vv5ii+WKURjXKcSEX4wh8NO8tDFE5SHUYdegd9lsBQJuJUjvESCr+lKIfUBTlvfaExx/
	 WWG+9AqLUK5QIGnf/rfyNq8tv3U1382H3ZvVo4RaHhp6NMXKObhdDmgdT69Ywnp3uU9hV
	 gzmoalKkB0EeZzUQreJ+R3RBazhReWil8xVklhQj6t5fn9BI2/KbuqdQQE1ZWvBBctnmB
	 JNo7RACuzaRW6nsNWMcWdIuJcjqhKlLPmn7F0f37/MqC/A1LiNlat61Ct2i4KxIDI6y8q
	 m7HnsqMSgA+iKG4PZWVllNVmsEydFQQ9iN9BnvHrUvulfJwKkU0+5h/5alD79EJ7aVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iwMtwr96;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 955C1606A32F
	for <target-devel@vger.kernel.org>; Fri,  4 Dec 2026 18:09:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 955C1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iwMtwr96
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f048476ab9so10468635ad.0
        for <target-devel@vger.kernel.org>; Fri, 04 Dec 2026 10:09:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796407756; x=1797012556; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LdfAD/0y27rbHFBvRV2UuLIh3Zx2U4Sq9niEoEu94yU=;
        b=iwMtwr96U+nf48YkTBYQVLJLLWt4dOXoS6nuZUaSNL0GIEwCu1PXt8JrRo2DQa4eTo
         hJdOgGCz35ChfCNDLTmJvmCvxge/fVWQsEBXWPuOHvNmDzzDrAiF6ZUW17f2uZvVcdX5
         u4bgS9b3ksIPzU1F5GPQ3th4d/M86vRTlz4OIHL4F/Zjt8/qSyZXt8XJVVF/H4OzeiCd
         lhabflKA6xczNCDdq9VnAAf0iWMl0XUqk/htXpIFIyLTJPPdaREywhYUvA+EcCGHSP1t
         RMS017LNyTnDNbbYdYLX1LzhEX7Q0GCygCzWbfJjj1o6RVaAUXV0MrP6qfiYOu6sZa4D
         v3xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796407756; x=1797012556;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LdfAD/0y27rbHFBvRV2UuLIh3Zx2U4Sq9niEoEu94yU=;
        b=YindYXofqSRJf8OLFYAZiOGxruv8NoVttLJNov/bNzuOe+MVuGbMhH0ufDrXByt9Pl
         9r/r8QxEXjuAl4OHeT3773JS3oWLkl3CqDroVsgj1Gd4WxxkyrKTtXPSEOvU/UvmwOXT
         UcT6BJ7ewbB3sn6sb3XjKDDbp1KiStHP60ZZWeay9iVCA3kymNTHv/9DX70i8mtqoxo3
         HOm+EmJvBgWHRNXrvqUIqa6b3AwRquNkOU8KjBfeoUK48Dc75FtxToMKEogBG/Ox01bZ
         sCnyfSqYsowssFSH/HWqWNEMdkQcAeEwqM15ncJ5IKdpJPM1gm1LAbvJ6zCgyRxkr/L3
         qzHg==
X-Forwarded-Encrypted: i=1; AL+hErHUS2UuVDlOvSihTP0McTIiBxzSH0G5vBYiQpkgY9JtaZOjJ8cBw7nOdLw+BFpCACFKyCK+zg9ff7Ywdjk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEw72sM9ymlNNe3dv15XtoI3CbULCbjVOMkrzSuEndJ593e5dND
	XktW7+9pJwUyjH06b/or6TWOwamvNdXuIjPaAKicVQas0PH3mxo/TTbkDCmSc+k/
X-Gm-Gg: AZFdTZeT2tbXKTABbNfBpWKkweFzZ8l9EChv4YL8HJCPKXGsinunBZx7GKWutJGfga/
	fp1XrSF9Pt7nKeFfZTZIUuvlUu/xLbXijiRa+y8Pkr2AytdtNPLxKN3SpVZNixaBnCr1V2eCSnr
	pihTbNpMI5qkDdCulcwNFvobLRvw/XOVcsiALTryxfK4WTJc0uB4aXz5Xkh+fGamxO0WIzBoSZs
	AwEuK7rzwz7wt2sScN2an4m1QFd63zZ/X53ZqpVwEBDByi/YZmMzstw70z8SQrXou1UztOEZcRZ
	Zx39jGbDSf06qrn0OW9DCaDuW0qqvTVgyBrDRNzLixyNNGSkUXEsA4o/3BZLIUVq5H+laTU1duB
	5mK81KsdGwH/Ka/pjgwEntJ9D6+H2GgDh/3gZTRJH7LeiVPBTx2gbxUxorm8mwPOMWC/Pqhe6i9
	xGBbjHBVOztkPmjOitirlI5TvE62ij9Bzxb+D/zOAXXnf+5FgKfIh1lj6pllpYoJQAMncj4QdRe
	eemokD7GAhrcQLkFZ3Q6r3aya0V3u5JyMIGYVfHPbb3u1Af3mSKeiIOSvEWEDSC6iNaJ3NIATFa
	xxCXsdPVaYvtP3IngSrlQIDj2/pRB6/9Pq6BFvoeBaI/nfJ8KP7tdKG/+VT5z1PD2dWPVD9wrw=
	=
X-Received: by 2002:a17:902:f54e:b0:2f1:1e93:9f23 with SMTP id d9443c01a7336-2f1ba224b18mr27106275ad.49.1796407755588;
        Fri, 04 Dec 2026 10:09:15 -0800 (PST)
Received: from nb-x1-03 ([181.120.144.175])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78f9e55sm16797535ad.12.2026.12.04.10.09.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:09:15 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Ram Vegesna <ram.vegesna@broadcom.com>, "Martin K. Petersen" <mkp@kernel.org>
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
Subject: [PATCH] scsi: elx: efct: report residual for status-only Data-In responses
Date: Fri, 04 Dec 2026 15:08:17 -0300
Message-ID: <b82e2805-2368-43c6-9686-927fcf8731d6@gmail.com>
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
 drivers/scsi/elx/efct/efct_lio.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/elx/efct/efct_lio.c b/drivers/scsi/elx/efct/efct_lio.c
index 67d686dd6..033bac685 100644
--- a/drivers/scsi/elx/efct/efct_lio.c
+++ b/drivers/scsi/elx/efct/efct_lio.c
@@ -671,7 +671,15 @@ efct_lio_queue_status(struct se_cmd *cmd)
 	/* Check for residual underrun or overrun, mark negitive value for
 	 * underrun to recognize in HW
 	 */
-	if (cmd->se_cmd_flags & SCF_OVERFLOW_BIT)
+	/*
+	 * For a Data-In command, report the part of FCP_DL that was not
+	 * transferred, as the initiator counts it. LIO's residual describes
+	 * the data buffer, not a data phase skipped because the command
+	 * ended with a non-GOOD status (e.g. CHECK CONDITION).
+	 */
+	if (cmd->data_direction == DMA_FROM_DEVICE)
+		rsp.residual = io->exp_xfer_len - io->transferred;
+	else if (cmd->se_cmd_flags & SCF_OVERFLOW_BIT)
 		rsp.residual = -cmd->residual_count;
 	else if (cmd->se_cmd_flags & SCF_UNDERFLOW_BIT)
 		rsp.residual = cmd->residual_count;
-- 
2.55.0

