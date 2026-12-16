Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410826;
	b=Ui/qHfMyLZM+zllod2jfwB5PoW45Jc6f+bpqXz/dnYa4nPWd9LCrP+em1I+1OrcLmEAD
	 8OWjWf3r9Simf0KL/Rrk61FHwqSdXrb3wy+9LcVKFhnQiT819unD3s7E4NAFVd3bpH3KQ
	 Teo89IV/BZG7Q8NymEkInhafVdLuP1cUn7MEXLUfwRBcqSmToq2LFtYqXlPSpYjYjixgU
	 usFgLUEwTlPOoTaHKL6nyFs4JVAIBGTvih41mKTazrXuPBJdYREgTGLvAKwmHYlIWT7WY
	 rQLJVQlQZpDfRbj4hlLtGvUTek0jqlE9GwOYedFH7yKYI4fOIKbue2BpOeHg/X1NIaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ncHw/MDJ1V0wVUGyl643Y7TIB6mELg2NVgFY+Q4kmZ0=;
	b=CDvGmtkmdjjvY5Y4sBYt1TJheKXiC84j/M0qrPT8GyqoRYpSg4wleJ4CzL8SuJlQMY58
	 lZJUc8gS0z9/pSMHqvMs0qzJElnbG8N4KCNrrZwAGe06Hn4T9DyraFKviqUJmc23pKLAA
	 Q/oerqXAzzfiPMHQzL7ldUVBKGcKMwg0W4Rd5urFu68d4JCpIJT2Ak/NYfTVHsZS+pTqx
	 YkJHOBiKC2yGkV2n7kwfWog/tvt4FA/+aDkHN3VojO88Gvj6e/NSfmeRLXCDmulbxCmRY
	 k1pB+fd5BN/BCJVgQm7eKpOY/Hfxl3FK0BDvQkvcLmA7OtfAOCnSAkJEJfF9fpgSPIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YO3+U48M;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E1B2606A321
	for <target-devel@vger.kernel.org>; Wed, 16 Dec 2026 08:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E1B2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YO3+U48M
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso1503436a91.1
        for <target-devel@vger.kernel.org>; Wed, 16 Dec 2026 00:47:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797410826; x=1798015626; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ncHw/MDJ1V0wVUGyl643Y7TIB6mELg2NVgFY+Q4kmZ0=;
        b=YO3+U48MU+0tIfTa63DNHrZcZWjOYH9QJgypeDFDwqkTYhCVG3WqahvRLdqZPOrXXc
         d8/1B4DA6DRJkNg4iDUGt3CQliBY9MFOskWq5jeohmzKGAXAz33cHMpSahT7uCwhAl4i
         QZhBxTtHFGPt8DkG32z+SGZkBdVp0e4BgYjQXykE0nxsiE6IF1jS2pxH2B6Y/EJh1dI9
         sR260u6yVxHlNrQKJclBsp8c3AX7zKYir7eLfI27zisn3Ov3R3tRuJYsOy1JZYE34fdF
         z5w3265ynk6gNhgvPwjFMsURwCi00O2fTDcFFAYuvRqlqSwOD7YGfmmK7zPWNxsjMQ5i
         Mscw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410826; x=1798015626;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ncHw/MDJ1V0wVUGyl643Y7TIB6mELg2NVgFY+Q4kmZ0=;
        b=CclrwELYb2iR97Bk6bc5ywOURAjEvJEAFBMC6DjIH0AT8k3Iy7OQZnLbcOW9GzhpKT
         yn4MD0wXqeV0hX0jbaz9fJOtRiwzE3ilEJ3E/LjQD7h/jBq4UOrTwS494X/ZewuNLvhv
         4NH2OlFgGKgyJzVG0vZI69vste+cPKDtx8WILXZmYLg6pjjk23CMEGiKX5gvZY80oIoJ
         9kUHw9mCw2TL4gYYB4u410bgDvjis/ACXZWEqnoiPL2iYdMXVIeOZvMCKN8sBpx2Emyr
         /8i5Yel5PNWRIRjRvdy0zFH+Vhu/Jdw57cOxzeGsYmbFatrwx6Z2trYB3ahjSWZqIaC+
         DCeA==
X-Forwarded-Encrypted: i=1; AL+hErFyHYJl302Od528m99LA+dA+9NicuhZWECfeL4d6yDItoQJSKITpFfwO6kezRzaR+jyr2LCFPyxZMXD98M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFj59n0tqGbfaL4hhF14wp/+lE941JdzFqC2KnCHz7ifUeLCO0m
	REkM9dwrXEMElREiqXuEeGZNOrdkNy6sRe2Y2TZy34ao42tWVpSoFcBiZAbRxGuZVOL5IA==
X-Gm-Gg: AZFdTZeG3weoXIFvA1WA507Z6y7+dIq4DMV9IpPVuS+HBC4AtE0RaKtQxnPwTQ5RroK
	91D3AYGkUGq/8SYLhBASqjZAuf//PETrPWS6pB1Msm3vRygfvAspzSdybVD46cX7ASc9nfcW2vj
	OuuomYIfsAYjMcGW21gGDjdlovh54IzOmqKacSgMjgUwiNrjkmNaV75lY0zxYV6gh+c3mvEvnyW
	WrZ9RzsxZ3cBb9lo36pBUBjUXNeAc8kOXvk037bhIxJckSb3WzcPvIa7GmUxSKNZCOROAA5tSrh
	vqkEiKDy/2Sji1jcuHgUtZ6Qi/BrLlre2yES4HWxO5HanhOvFk4hgYVRYoVCbbDUFQqeHscA3sh
	8f5xnWvDcbB8iGbaM0OMmQhPw37IfZX/WB2jXSoUjr0SGrmVYEdIQtl/C3N2TPAd05Xh8yDCnFs
	nzrg0YkNylSqR+Cv6E6Z5UoqMpK3Np6oPk7dIMIj8lgyugH7P0I2xSC1TaF/7bLFTHcuMkZId+7
	idy5PnYJTeXU8s374L7rmAoYmvmz3n/gNs+yjlboj6geIMaH+fVxctOp9ekpf8KWhRv3t4wkpAD
	+SyDnwbQx5NIj1LlXkrTGpejJQD0Pd99jvPtcavK39ChcTGT4mVciiTW22+xF4TzFhOCKiK8h3L
	5+cz773CMS5/iyIyvb3B7JqPffML8duw2hib8n9pvnYKJeZJFKoC74CMpEJUaR1zrw7PgdKwnyo
	dpHDYSElbo0hVPX9narftdlrmNeibi/vpZHEbig0IrpIkvLbjCb9UBqMTWq5jWevKE
X-Received: by 2002:a17:90b:33c1:b0:3ac:9ed8:f301 with SMTP id 98e67ed59e1d1-3b94d18e50bmr759553a91.30.1797410825603;
        Wed, 16 Dec 2026 00:47:05 -0800 (PST)
Received: from end ([113.199.228.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78dfsm8636643a91.5.2026.12.16.00.47.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 00:47:05 -0800 (PST)
From: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH] scsi: target: core: Fix use-after-free in all registrants PREEMPT
Date: Wed, 16 Dec 2026 19:46:59 +1100
Message-ID: <20261216084659.38871-1-sujaltuladhar1231@gmail.com>
X-Mailer: git-send-email 2.54.0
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

With an All Registrants reservation held, a PERSISTENT RESERVE OUT
PREEMPT with a zero SERVICE ACTION RESERVATION KEY makes
core_scsi3_emulate_pro_preempt() remove every registration except the
one of the I_T nexus that sent the command. The registration of the
reservation holder is freed along with the others, but
dev->dev_pr_res_holder still points to it.

__core_scsi3_complete_pro_preempt() then does the implicit release of
the old reservation through dev->dev_pr_res_holder, and reads and
writes the freed registration:

  BUG: KASAN: slab-use-after-free in __core_scsi3_complete_pro_preempt.isra.0+0x460/0x49c
  Read of size 1 at addr ffff000012601c28 by task iscsi_trx/128
  Call trace:
   __core_scsi3_complete_pro_preempt.isra.0+0x460/0x49c
   core_scsi3_emulate_pro_preempt+0xbcc/0x1140
   target_scsi3_emulate_pr_out+0xfb0/0x1d5c
   ...
  Freed by task 128:
   kmem_cache_free+0xe4/0x41c
   __core_scsi3_free_registration+0x3b4/0x460
   core_scsi3_emulate_pro_preempt+0x334/0x1140
   target_scsi3_emulate_pr_out+0xfb0/0x1d5c

PREEMPT AND ABORT is not affected, because there the preempted
registrations are only freed after the new reservation is in place.

Release the reservation before the holder's registration is freed. This
is the same order the path for a key that matches the holder already
uses. __core_scsi3_complete_pro_preempt() then finds no holder and only
establishes the new reservation.

The problem was found with Claude, an AI coding assistant, which ran a
PERSISTENT RESERVE OUT fuzzer against a KASAN kernel. It also helped
write the fix and this changelog.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
---
Tested on v7.4-rc7 (arm64, KASAN) against a fileio LUN: the report is
gone for both Write Exclusive and Exclusive Access All Registrants, and
READ KEYS / READ RESERVATION after the PREEMPT show the expected holder,
type and generation. PREEMPT AND ABORT behaves as before. I can send the
reproducer off-list.

 drivers/target/target_core_pr.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 7b0a32876610..563ddfafb886 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -2994,6 +2994,14 @@ core_scsi3_emulate_pro_preempt(struct se_cmd *cmd, int type, int scope, u64 res_
 
 				pr_reg_nacl = pr_reg->pr_reg_nacl;
 				pr_res_mapped_lun = pr_reg->pr_res_mapped_lun;
+				/*
+				 * Do the implicit release before the holder's
+				 * registration is freed, so dev_pr_res_holder
+				 * never points to freed memory.
+				 */
+				if (pr_reg == dev->dev_pr_res_holder)
+					__core_scsi3_complete_pro_release(dev, pr_reg_nacl,
+									  pr_reg, 0, 0);
 				__core_scsi3_free_registration(dev, pr_reg,
 					(preempt_type == PREEMPT_AND_ABORT) ? &preempt_and_abort_list :
 						NULL, 0);
