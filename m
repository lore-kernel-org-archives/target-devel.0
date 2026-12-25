Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235806;
	b=eACuHH0rDHkathQ/HWY0+nqO2+gKSDuGmr2le99fsNOlMFwAWKXe2zRNraIYY4amycAn
	 XdSsQrLDsGLwqbOXlADecuzjM8Kn35iZ6yxieenoq4U7bUXxOxtTf0LRXuypNsdwYAsz+
	 FWsWte/XegZOoEOQqj0aESNF5k3PuKaKzn+VdFe9ak6CJPVhMNv3Bmf04A1OrJ/ZDCVe2
	 aR4RXzy/fY5q+GSyOpFLu6VQ9HzfNIy3itVsMiA3AlE7xGewPecUbnNSOFJsU8L+Z5kZj
	 n5hedYFbn1HT7lc2ozKCbWYEaDoxA0UttYI3nF6ZQSTmvmEDFZEGMYbWFXjTjUd10uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=jEaEb5KoFofY6Sn2rZNGPPIhIyiGQ1Ay7j+a17IN6uA=;
	b=di8GSpTjYWaFDhwUgUqVIAF3GD3Ypp8oJSAkloliS6dXh8fH79gx7h7UzFwFnGRRcjnT
	 43aEo9t8BgWmU95oEVaxGUOFK411E/ndwXECba4z678wEN4D6lfeba4F9HNpIO8UZd0hZ
	 AwbZ31ZIEZc/Dolquhy3JQ32kMLcWA1Fzz130pthAiLR9RUf7qveJA2ThmB48e+nAW2Q4
	 BPFX591IfdOUbz1NtECeQFKQyojE3Jmke+8M8MixDz187M9C7cqSl+wpjwlbUqMEdafUP
	 L6x/d0eK+OGtFVvbayLbjG5LNYQ6LDWKyrwgSdsim2A814SL/7MRrVMKkmpWOwyQe5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avhoK2mq;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A51606A31F
	for <target-devel@vger.kernel.org>; Fri, 25 Dec 2026 21:56:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9A51606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avhoK2mq
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso3988547c88.0
        for <target-devel@vger.kernel.org>; Fri, 25 Dec 2026 13:56:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798235805; x=1798840605; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jEaEb5KoFofY6Sn2rZNGPPIhIyiGQ1Ay7j+a17IN6uA=;
        b=avhoK2mqTEcrG0ByU2aDKEIaG3Dx4l/1CvxQFW1zytVEJeb2Yoy0pPbqVAZogVadaW
         Im1n2K1KJsqhQ9JwbD0uwliCaYswk2R/MjSC0IImnfvd0qBMiRfTEz+kGx/KM5hwuWuX
         pOyeW44Rjfq9idGmcHlSu/4dltmK1M+EXJIoMknh1RidgQOVevNSddgVfaFkZKMEa3Pc
         YkLCJgoXDw1xZ1J31JEoT8lUznzO5sJUzWK85ByYlKi2LQWdkOKA8yugEdXM+aaeftWi
         p+CKS0ssmdUV4hkuIluaqh3242Z12YtCtvsnBV1pBhrLkSiWzQepfm6i8iNA7bHN2RSL
         wefQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798235805; x=1798840605;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jEaEb5KoFofY6Sn2rZNGPPIhIyiGQ1Ay7j+a17IN6uA=;
        b=VBlKjVbxbZoSBiCY+8nXw0tq094po9xuR0U7HlbonM/gKgvcPiwBghaYlodRTQzZLS
         CBN7d0UV2a2e2lPk/+3ceNEBi1M+7oTBSYA42CBSZawED/1p80YwLbUCrk2ETyudfZxM
         57aPh00RaZDaBPSCx/5izTOUbVQYijuNIekVMLyZBFbUDhqy53EMnbJDpXbqYOGzQlHN
         CkAei/MPeRLZgUK1oegxhy2nk4pSxUxAguXMiqkumxcBDtDCxWoL1AN+MYNMFp/7/+EF
         8/fDucmI5BI8QCnhN61El0yFdzwGuFPVhHU20wPtw/ZRjgSEpoxTM+k57rh2GHY6/Vtz
         VBwQ==
X-Gm-Message-State: AB4q+uEbeVozXnx+5e3HZnyp9kl/irOVSxgSj+uw2pLN0SwNcdUOLXNz
	9ASr0ExFJE/4xy376LPMCZ/ITDeCoS/UfX9hYO4DcMjYMLG9XUlLGlzQ
X-Gm-Gg: AZFdTZcP3StX0IceF9Cemuhz75fGOJ7GMu/jFZme+BfWsM/nQbe4c/m+sM0bdB/1jCW
	m37XcIwXPZktgMzeJQS1bApcLF9f8HlU9pwaZZO4s1u8ebnpd1d6p9mq5Jlj+KjMQq1UzNA1bSc
	XSqFIF+jccFua3Hfkr8GYekAn+wBVZtuSo5bgSWBP3iJ9yHR5OlqEbfef3Bb2Zr5/68eh63qMHE
	J4DdNo7YHSBWc2+g+0Phaq6o/zzMG4RRN+47VJEIs9R7ouuVynkNIhBr8mEm9u2VZvJX4yWsVsv
	nPYuyB0zs24rOps5X2giWC+wMTZ9e9lhecg+l3H76cBJiy/HZZJqN5QPe8DC+UlX+tUgljz1SBa
	UPKsFwV3THnj3zIknw31KQh5/dY7gja/McxhHe4Y2HXo9Yw7AFSzhPPnHM5HgxH3jag1C8qMJl2
	UtQmBnGI/YIPxYmEfwnmA/5wrP/QKWV0zSzUn1Uhp2ivC5kaNhuw5PoEO9Dgm+OecJ3XNF/Svz1
	1n5PAD8MoeXfv/MFD4qEuPUhhgbsU1ROjE7H19CUXsgJu0crPsiEDaPWu8GQg3gMXQg3yq3zogj
	26eMySs0oxeZHU463yGlTJrQFsHufFPQ6O+Jq0GXu4ZzwLV8eZ98l96RGnV+cC1PVtyVB6t1b3Q
	a+KqqLfh3ZlN4d6iY1TUE4hk+g9mftPDeS1vG5Q==
X-Received: by 2002:a05:701b:4518:10b0:1b7:7f4e:7fbd with SMTP id a92af1059eb24-1c9b8c29e89mr12695182c88.19.1798235804119;
        Fri, 25 Dec 2026 13:56:44 -0800 (PST)
Received: from nb-x1-03 ([181.94.226.15])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm59777685c88.3.2026.12.25.13.56.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:56:43 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v3 2/4] scsi: target: core: Reject WRITE SAME and UNMAP without a data-out buffer
Date: Fri, 25 Dec 2026 18:55:37 -0300
Message-ID: <ded9d2f6-2725-425f-8bf4-6f202cd6a2d6@gmail.com>
In-Reply-To: <fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com>
References: <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com> <fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com>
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

UNMAP has the same gap for its parameter list. Sent with a non-zero
PARAMETER LIST LENGTH and no data-out buffer, it reaches
sbc_execute_unmap() with a data length of zero and completes with GOOD
without unmapping anything. Sent with a data-in buffer, the parameter
list is parsed from that buffer. Core zeroes the data-in buffer of a
non-data command before execution, and over tcm_loop such an UNMAP
unmapped nothing, but pages that a fabric passes through (vhost-scsi)
can be rewritten by their owner after that. Require DMA_TO_DEVICE for a
non-empty UNMAP parameter list as well. Both checks run while the CDB is
parsed, before core allocates or clears a data buffer for the command.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_sbc.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/target/target_core_sbc.c b/drivers/target/target_core_sbc.c
index d50be66d32..c8443134d3 100644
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
+		pr_warn_ratelimited("WRITE SAME without a data-out buffer\n");
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+	}
+
 	/*
 	 * Special case for WRITE_SAME w/ UNMAP=1 that ends up getting
 	 * translated into block discard requests within backend code.
@@ -1041,6 +1053,14 @@ sbc_parse_cdb(struct se_cmd *cmd, struct exec_cmd_ops *ops)
 			return TCM_UNSUPPORTED_SCSI_OPCODE;
 		}
 		size = get_unaligned_be16(&cdb[7]);
+		/*
+		 * A parameter list must come from the initiator.  Check before
+		 * core sets up or clears a data buffer for the command.
+		 */
+		if (size && cmd->data_direction != DMA_TO_DEVICE) {
+			pr_warn_ratelimited("UNMAP without a data-out buffer\n");
+			return TCM_INVALID_FIELD_IN_COMMAND_IU;
+		}
 		cmd->execute_cmd = sbc_execute_unmap;
 		break;
 	case WRITE_SAME_16:
-- 
2.55.0

