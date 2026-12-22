Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983188;
	b=Ers43wwX4ismA9WXtWQmwP3ehtjOnhdVpV2NFMN35PKyZ4QqNG7OdUbIOan4+lXhiSUE
	 KAkNaDR2jX2dF+SIEV+Jk8fLzn5Ce1NuNBP9d244i8jsR6Qf2F+1bI/uC/XOPg0GJWNLi
	 idG0mZHDDSB2BC6xtAVNl2AAfeMci/KlqcRs7pzyYyYi231R7ihDPWS4ogPBqlzvqBsEy
	 z0VHy8UCSUyd9VyJIlDZMmU2SRXfluQWrjF8Pn4LPCn+QJVbiGijYQ9MCO/xex5nptCNc
	 eWRhdQPDp7+i7utp3oN72PHynRaBWrMdYm38ksEi5PqhJ6pbZCHlFKaMUGnnlI1RQCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=z2sIcg2sIuAJ41Kbzhb+loDWRF9XsamQBrgD0HJxt5k=;
	b=kfkYFX45kXDMTc71hpnUgR0/ZZbTcLGSj29EW0YI14J+Dlee9PtA80CVqkr8AgjYF6VN
	 OPyPos4Xspuy3Yqf68CgEoIDagOq/QMCELWjYbgfS9j0SqEC4Ki78IpL7HdNGbTQyNOLP
	 Vs1dkyduoNTSCH6iADYauQkCAwPyba2cwngFot396Q38yfK08NENo7aTSQpDkfaPQ5Pad
	 Fhw+AeZVCuKPZPvj2X9UWNvDj2y+9rJwAVszGhOahWGrZbso8GXsMu0ys0soRBQdDbU17
	 iEy5+yp9FHWBA0mCwPjeZtnC5Meq47L+F5Tiexp5i2Pzh0xk1CZKhL2/e0ix286+yqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OZ4p59jb;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A26B606A334
	for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 23:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A26B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OZ4p59jb
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b7839816d1so2368557c88.1
        for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 15:46:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983187; x=1798587987; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=z2sIcg2sIuAJ41Kbzhb+loDWRF9XsamQBrgD0HJxt5k=;
        b=OZ4p59jb3oVJFKkZvIAq0T7XtLB7j5039lT+VdGv6sOGKHyf+MFSb2G22J+fmtw2ws
         9iUFMA6uBkWWEJNjZqmN2cwJ4PfjYx8wKwNpRujPz3mEb3IEJuhLVG/q7ZWSYqrn9O3D
         7cFhRMt9rbhTdWGgohj9xQfWrg1pAE9DtfIyeyMbUD/7fxen+CZJkwqkcPBLBXZSE/pD
         XB2xqkSakc7CCu6nntp3+c7+H3bufRyRiTeeFKVzOTCjmQ6GRJUpUCDOcHIos2yjGYQp
         25hBFGmz5Ye81nHrEGo5L609mWY/FeFC8sj/0pSFEjWXsPDODCItJD8h6lAoi83TvGRe
         wpZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983187; x=1798587987;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z2sIcg2sIuAJ41Kbzhb+loDWRF9XsamQBrgD0HJxt5k=;
        b=Pizl1GaBBe/UfkXyMnAP62UGxOz6UEvdgb2BBvrnhR+O6xSHYDC6/T30JURpee7OAZ
         oPMMwzLz6UVsERtoqkIsA5mHv+m4rn5vCJSqkzornJmEL22tRGLziT66RLfQiPemDJeo
         fP2xzBito6r79S4lTcDJbbD/WXUYYN5jt7Vqqfp9ImSMisELmwFrp3Mt0iDBDF73zFBQ
         RQpIspESEsD3obnwHz1nmBezbcZy0w09pHimtELYQH4qSR6jsYwmNHGuWD0K2yEMr4qR
         JepkIw/pQJnpDEvLxGXj77j8y+hsniUjlD5venq5BFrnTfAmgKhiQMiudOan1SC0778F
         BG8g==
X-Gm-Message-State: AB4q+uFGxjgpvo6Y0sbNfKCkCGwszsznjdhSf06G5UOG1gBkS9nLWBN7
	zDZmUidXuOxvvLvaShJcVtPget8De5SWF2cFATun702O/S4mEV23IIX1
X-Gm-Gg: AZFdTZcNVLaaHJtgA2iBF+A3Wmm1H9oSTfkKTWc2YHlWbiiSiZdAc6KCKRrw49os7NH
	2Qs64Z8dXtV/hOHZlbu/wsao4RnzlaBzPeLixgPGV1NmZKAOH3DAeE9UqK05mfy00UgOz/zppdm
	9+zpSwHKD39zD04AHmZia53tJZBSfCkyP80AnVTLRvFm+CVeCk8ZOpM7EZ1nZKUqR8WpCIfy0zC
	kYepBQm015w/fb13/VUbH80PdHBU7slMxl0o5DjFsNrgoXMmt/y7ZXaMbuzWcT0azDPlUDCQvz9
	ffDFz0A6tT13L3cOA2cwUQ088R2VS5vNOXzTufE2YVYjQwWVncMf7ugznCXYL8oqkV3PwDshwxC
	zBQ7sIED/ujDPoCgQ+F2uHDkAxq6G6OyqbnWwTPpJ8b0IiEzq+5ebOyGtot2uBNMrLVIJGrLRHE
	5FrHVTANIBFUIx24WBzM0Qvk+aU7KQwCFT9uuV/NeYGsQz1s8/28jkmDY7XyepsnM89MkBcMtOC
	A18J09vz+M+7bbe+rRgyeSROM66jIsjHCYcTGZ/QRZDhw5e2fbqGkzWiyB/BzLzajlWOn92YEaZ
	YBN4qPf8nCIY6fzYq+Q2QF3BkYANQJbW1mWJmKz2fwVh4bAb+0ZQaHFgyluO+1OPvMpA9trFKwk
	GXudEm4ldN6a/9ePjqg==
X-Received: by 2002:a05:7023:e46:10b0:1b6:b42:34eb with SMTP id a92af1059eb24-1c9b8c29d6emr3585884c88.20.1797983187244;
        Tue, 22 Dec 2026 15:46:27 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm35118127c88.12.2026.12.22.15.46.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:46:26 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v2 2/4] scsi: target: core: Reject WRITE SAME and UNMAP without a data-out buffer
Date: Tue, 22 Dec 2026 20:44:22 -0300
Message-ID: <5737067b-9103-4592-b3a9-06b4cd0589e7@gmail.com>
In-Reply-To: <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com>
References: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com> <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com>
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

WRITE SAME without NDOB transfers one logical block from the initiator,
and target_cmd_size_check() only rejects a wrong transfer length when the
fabric driver reports DMA_TO_DEVICE. A WRITE SAME sent with no data-out
buffer (DMA_NONE) or with a data-in one (DMA_FROM_DEVICE) is accepted.
With UNMAP=1, sbc_execute_write_same_unmap() then discards the range
without looking at the data; with UNMAP=0, the backend replicates the
zero-filled buffer that core allocated for the data-in transfer.

Such a command also passes a Write Exclusive reservation as a read: the
non-holder check lets DMA_FROM_DEVICE commands through for registered and
unregistered non-holders. Reproduced on an iSCSI fileio LUN with
emulate_tpws=1, initiator A holding a Write Exclusive reservation over a
range it has written: from initiator B, registered or not, WRITE SAME(16)
and WRITE SAME(10) with UNMAP=1 and a 512-byte data-in buffer, and
WRITE SAME(16) with UNMAP=0 likewise, complete with GOOD and A reads the
range back as zeros.

Reject a WRITE SAME whose data direction is not DMA_TO_DEVICE with
INVALID FIELD IN COMMAND INFORMATION UNIT, the sense that
commit 5024fac61bb1 ("scsi: target: core: Reject emulated data-in commands with a data-out buffer")
uses for the opposite mismatch. A WRITE SAME without UNMAP and without a
data buffer is already refused by the iblock and fileio backends, with
INVALID FIELD IN CDB.

sbc_execute_unmap() likewise parses its parameter list from whatever
buffer the command carries. A data-in buffer normally reaches it zeroed,
because core clears the first scatterlist entry of non-data commands,
and an UNMAP sent that way over tcm_loop unmapped nothing. That
clearing covers only the first entry, though, and pages that a fabric
passes through (vhost-scsi) can be rewritten by their owner after it, so
require DMA_TO_DEVICE there too when the parameter list is not empty.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_sbc.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/target/target_core_sbc.c b/drivers/target/target_core_sbc.c
index d50be66d32..5f386233e0 100644
--- a/drivers/target/target_core_sbc.c
+++ b/drivers/target/target_core_sbc.c
@@ -319,6 +319,18 @@ sbc_setup_write_same(struct se_cmd *cmd, unsigned char flags,
 		return TCM_INVALID_CDB_FIELD;
 	}
 
+	/*
+	 * Without NDOB the initiator sends one logical block of data-out.
+	 * Reject a WRITE SAME that has no data-out buffer or presents it as
+	 * data-in: the UNMAP path below never looks at the data, so it would
+	 * discard blocks for a command that was not sent as a write, and the
+	 * write path would replicate a buffer that the initiator never filled.
+	 */
+	if (cmd->data_direction != DMA_TO_DEVICE) {
+		pr_warn("WRITE SAME without a data-out buffer\n");
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+	}
+
 	/*
 	 * Special case for WRITE_SAME w/ UNMAP=1 that ends up getting
 	 * translated into block discard requests within backend code.
@@ -1160,6 +1172,10 @@ sbc_execute_unmap(struct se_cmd *cmd)
 		return 0;
 	}
 
+	/* The parameter list must come from the initiator. */
+	if (cmd->data_direction != DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	if (cmd->data_length < 8) {
 		pr_warn("UNMAP parameter list length %u too small\n",
 			cmd->data_length);
-- 
2.55.0

