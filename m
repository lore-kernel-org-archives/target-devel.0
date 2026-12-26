Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798245599;
	b=aARhIEx0yuVlFXpN56PbxWFSBy9nlBYsazHxwogkwZ/IcN/j6kA1GWmq7fXywd3aHiCd
	 pSCxpyke8a0u6QZIHJHKFcULokCquZ9lm2uuZTYELMIxLUp51/xV5IQCRoADrDYsreznS
	 mIqGXpMT0PuC2LPz15wKyYLtK2ET7a7ykbcZK9Zm9Oh12VDkCyZxsjZuzV9yM+H85ygKv
	 PP6sm4l4nCD7PfEmle5rL+kk5vdRpr8pGYpO1HCg9XYh8qRGfHk6pmvcrPlX1Qs0yqt5b
	 1/lMk4fP0FRDJ5KeS/QBly48/szZCy8jpUjFwkOJQ24B0toQrQ8XE9N0P9U9ihfIn9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798245599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=AYiQK6uZ0krWB0HeVnmxvro9rMwD8+U9oikwZP2yaAg=;
	b=YMVK9/ISPmxQFsKS74IqL4G7E6E0gUJ/VHdf57saeaSr6iTPArrsLeisuV1zvsfxrRSM
	 FUC8FV7Pxq+8sYpO/TlmdvO2TNzbM2tyyNfybJJKlK0zn/nbueMrhXB848y/AV1LSHDsE
	 HraPxDGrcqAUnjr4ak6goTdhOmFSYMPsz3C1PRMG9d5e/kb7Y5jJadGQzVyF90yT8TLpp
	 w/He3rTH2cK7mXQ//i9+So823v6Rjdna3HdhWJjzL2jzNylUQHqcLiHcpSTUZynchEQ1I
	 wd7eA94BuCuVWQ4YiU0vHZEm3a/SjhnOstFCLPmKef4xIEXWybbaREV4fPnwkXQnwJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XjgWnQHZ;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32E6E606A336
	for <target-devel@vger.kernel.org>; Sat, 26 Dec 2026 00:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32E6E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XjgWnQHZ
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so5353860c88.1
        for <target-devel@vger.kernel.org>; Fri, 25 Dec 2026 16:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798245598; x=1798850398; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AYiQK6uZ0krWB0HeVnmxvro9rMwD8+U9oikwZP2yaAg=;
        b=XjgWnQHZEUzwNLvb8w/00pdatRjlaoJMkJnZHpYFSyIZ5oHujJEd4ZfjBYIm1/+jLb
         bIFxwmT61S8ibC0QENk3OoyvSReV/LUP+Pa5905wKzmNbyy49yQNr4SpEAXM8gbXujuJ
         f13NjbcLAdm0q9KJ3o49LrWn8jiLcjgonjKrk5isSUQvzQQpcpSfagKQy0NxbQ4kLX2E
         huHYdD4kRnoX3wTcTO730WazpKD3/BSu6i7xZ69Z6mWb8j7fzzc1V9Q2e2FnkI0XWqZb
         du7rQPr+khJUDreCj6YL7H/N6nUNp/7VCqySt5dXgNcHvu2Y6+1R4OqxYW0iS5xTg73Q
         jNPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798245598; x=1798850398;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AYiQK6uZ0krWB0HeVnmxvro9rMwD8+U9oikwZP2yaAg=;
        b=cu0p8q+F89wiPsa7+m9WBV8TDdCO9cYUAn1dHhrs7de7/9P4Tt9vJs5rq9Z4rJ4bji
         da9ppoJWAAWgkl52lexHUIFS+FzSQVI059T3Q4w2JLMoAyppHRQKczNqExkzsAUBByNb
         fWNlI3VM9JcW4cn0CwFHYt+SrE8QiJhhF9zmYeoe4MvGGkQW7c46vezf2P8STD6F6q5C
         FVrHarT0hU/6yOsFCdrZA6uy8xRlOvhneUP5UJxaenJ+vrSrhlvKB8HwHjaeA/dRKCSF
         R0lrLzhn3UhOwIaYhiok6mLYWDQNGl+xiABU9DQtChe52cKtduWsgP1u0uiLTgdBou7O
         gmfg==
X-Gm-Message-State: AB4q+uFU5B5IP0dOkRvu2tl0e4i9wBC/VsiLcmKL111HQtX0gViR/cUC
	1MCXJrtRmT+hvGlvgcJVc0uSRuTkrwPhFuNsyyi6plQ/I4SyWl7DTg2w
X-Gm-Gg: AZFdTZeGUog3b6G7ZL6AJ0eznPPGx8sqCbxN5ZnFQGVcSEsvcOxeotarn3R9Kycj9T8
	n4cs051ktlCjsMXHwPy13te4JuJga9ZdhgMgJmgFiuNnBz0pVFYvT/piREDkIwZETG9FRKHdumu
	7OdiqjLRdVVRKokP5dB6wu8o78Oc4flfQi8e2Vsyid25nbIPQXiFyGMK6tMtaSZ4QAza114BANC
	U2juloLDtW2e0WLvMjUwx+optl60gMvAiMpqfFTvWCzBPhQ7AJBXEIGMJFtQdHNkwI+4oecWQ3a
	EuyuCTt9emaykbdYH9K9MSLuZoN0jId1fDoBjXVYJp5OueyQ/RqrUu/mU1oWzuKqIhFvSJBpXJP
	HMXmaI0kk+l2SlgVJmF/OYNUxQmZQul1DbnYRK7ykw85xJnqOAbkdymGJN1APOemlfUzOrqJozI
	MK2TmKNYeCG/ZUNl4Kfguza5f+C5/p7fufQtVISUQlrnHZBNK3MSUiH2qrW9cr7nMoNrAJQ2MC4
	+E8HFgzhGZ6qre8x9+Rpg5qRR0lP6KCtm2J2SxLcR82tsiRdciCmKP8OvKN51Lf1erbIVF4Sk3L
	qUkzDRjjlpvQ2BbvMKLvlVg/6xJDniAPucbccxeE8Uog1LxrsQ9JDMA9H99lING/BwY1tb7yfTP
	NfhAxPRGsRa5vzjahwg==
X-Received: by 2002:a05:701a:cbdd:20b0:1b7:7637:2511 with SMTP id a92af1059eb24-1c9b731b75cmr12012474c88.13.1798245598184;
        Fri, 25 Dec 2026 16:39:58 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm61708765c88.14.2026.12.25.16.39.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:39:57 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v4 3/4] scsi: target: core: Allow VERIFY and START STOP UNIT from non-holders
Date: Fri, 25 Dec 2026 21:38:20 -0300
Message-ID: <87b215a3-a769-4fc6-8c6e-d4eb85413c55@gmail.com>
In-Reply-To: <7a36a63f-cdf0-4453-9243-0214b6a0b8fd@gmail.com>
References: <fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com> <7a36a63f-cdf0-4453-9243-0214b6a0b8fd@gmail.com>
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

core_scsi3_pr_seq_non_holder() leaves VERIFY and START STOP UNIT to its
data direction fallback, which lets Write Exclusive non-holders issue
only DMA_FROM_DEVICE commands. Both are normally sent without data, so a
registered non-holder gets RESERVATION CONFLICT for them under Write
Exclusive, and now that the fallback treats unregistered non-holders the
same way, so does an unregistered one.

The table of SBC commands allowed in the presence of reservations
(T10/98-164r1, Table 3) allows VERIFY under Write Exclusive like READ,
and START STOP UNIT with START=1 and POWER CONDITION 0h under every
reservation type. Linux sd, for instance, sends the latter when it spins
up a disk. Commit 1ecc75869226 ("target: Allow Write Exclusive
non-reservation holders to READ") let registrants read under Write
Exclusive, but by data direction, which does not cover these.

List the commands explicitly, for the backends that use the SBC
emulation: it completes VERIFY without reading the medium and accepts
START STOP UNIT only with START=1, IMMED=1 and no load or eject. A
passthrough backend (TCMU) may use the opcodes for something else, such
as LOAD UNLOAD on a tape drive, so its commands keep going through the
fallback. Other no-data commands stay refused: the same table lets
non-holders issue SYNCHRONIZE CACHE and SEEK only under the Registrants
Only types.

Reproduced on an iSCSI fileio LUN, initiator A holding a Write Exclusive
reservation: VERIFY(10) and START STOP UNIT (START=1, IMMED=1) from
initiator B return RESERVATION CONFLICT whether B is registered or not.
With this patch they return GOOD in both cases, and START STOP UNIT with
START=0 still conflicts.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_pr.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 0d8452a2f8..27885d0a2b 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -470,6 +470,25 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 	case TEST_UNIT_READY:
 		ret = (legacy) ? 1 : 0; /* Conflict for legacy */
 		break;
+	case START_STOP:
+	case VERIFY:
+	case VERIFY_16:
+		/*
+		 * Decide these only for the SBC emulation, which completes
+		 * VERIFY without touching the medium and START STOP UNIT only
+		 * with START=1 and POWER CONDITION 0h.  A passthrough backend
+		 * may give the opcodes another meaning (LOAD UNLOAD on a tape
+		 * drive), so leave them to the checks below there.
+		 */
+		if (cmd->se_dev->transport_flags & TRANSPORT_FLAG_PASSTHROUGH) {
+			other_cdb = 1;
+			break;
+		}
+		if (cdb[0] == START_STOP)
+			ret = ((cdb[4] & 0xf1) == 0x01) ? 0 : 1;
+		else
+			ret = (we) ? 0 : 1; /* Allowed Write Exclusive */
+		break;
 	case MAINTENANCE_IN:
 		switch (cdb[1] & 0x1f) {
 		case MI_MANAGEMENT_PROTOCOL_IN:
-- 
2.55.0

