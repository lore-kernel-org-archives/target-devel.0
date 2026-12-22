Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983192;
	b=EAVZxwqkKEATNg8rQG7bSueM+LdBlHjLskn2hGLxx4F9zQPdBO69S3EO7dFlTIqiRcmM
	 I7/60ttCbzDHc6PCrc3ehzZ34yCuhFDrz2CZMc+WSJEq2oHNwoIZjxrg3q4pleQ5YSMnF
	 ajjLqoFStV1aGLKy1IUtRGmLmwf/vEcp3eVps8sWPabst+yqI3ipUA+fJ4UqkM4+IOepA
	 1wWerjQ4UgvCy6lGjYKlu/FOIszFWC5iKGkD+GF/E9HjK7pf9O4pbJcJq/DKT07JpKgrO
	 bFp/N1Xe5r4JPThok/S8dbZbjtleX763rNNi/XgOD+7VxrUAc1/TjhlUC4CxfOrbsNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=14c4u3voQ6tY9az8xA0ILjAPhEgiLS7KCDUOPJEDs/0=;
	b=m0I3J+Qb1zCMJjHw90+HC0jMeAeSKIbCd1nB3LGcCy0awl5EVJYaxBLjxDyyckpv4y71
	 4yyOn4BSiYNkNWgO1NLar3O5y1+llZt0TtmeBNT1r6fdXdEEyNcnRrA7z2rIE3MMwYZPk
	 sN5hFPs072X/bXsXldQFvpYcqzM662jeAfoyD9tlb9ZSPy+LC6jAZFlnocn/6m09e7goi
	 lgEyWt8dShiKfxZzoL+utg53n+xJeVmLNgpjgFnsiFvEJLR/9UjZ0DctZbKwX+SM2z8u7
	 UYVu6yT+SyImpdcz+TDvNesurPp9uxK9AFWtxXvCNZ22rtw9ujoYyKYAW29pF8VCaPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pdKjO//K";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CD9C606A336
	for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 23:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CD9C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pdKjO//K
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38ab327ff1bso819092eec.0
        for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 15:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983191; x=1798587991; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=14c4u3voQ6tY9az8xA0ILjAPhEgiLS7KCDUOPJEDs/0=;
        b=pdKjO//KNbJaXsT48Qt91H+b91kEwMt8LT4qYDrdE07wKNmhMvZqeMZvPp1gHDMLQ5
         XHYTBdp76nNcVX1DTjjwZfpiEBwvduepiofOC6wxkIxLmDsZQvEFma5pfZBrh/Jaj1HD
         qLhDUGZfQuS0fK86JMJQnUez0VvF52GIKJbKPwpXzWjRACLT2a90MIiugLbmuina8p1k
         fnkcX9ILMOP5wa/YZ44gg+ie0NSc1ydhNpgI1i1gh2NqtNpDYgJTi+d2vDKs0ZrGa5g3
         IGY8dTSbA9x1H8BQSiXH9FISflDbswh91LFUM1IJsfHaiKNU0W5I+xN3pcUDb2NJ6hVd
         1IXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983191; x=1798587991;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=14c4u3voQ6tY9az8xA0ILjAPhEgiLS7KCDUOPJEDs/0=;
        b=jnAN3tLt2qd2F3+Dt1Ab6eF27R9UTWYTjvQOAmnxWozr+S1sqBJhQD+sTOlNdcmAxu
         tb3P/A82UhvKY5VktK/M+0cADaWb5PBBloe4bBVeEHVcZntc1l5qGijbpfbuCYjP1Mza
         yQrFIsHR2se7lfrAnGVGJevPv1DfPLNND2Ev2+k+PygmW55J2jdh8tIq1kZ+NZgk+5uS
         UhESYzWFrynNGGHfIXpWgGEv98xGrKEtFs9zZkdz/eD0k3+ar1lH4OEP87Ds1WWlz3f+
         jMH3ur5m5s+juK0I6kSy+DDGF1Xqtny4LUarQyE4y2Tka5UV3moghhXnb8zstZseIYGJ
         LNaA==
X-Gm-Message-State: AB4q+uGWjyZBZduVWa4IaYog09cjk605evIn79Fslaphfy2EzdY8DE63
	cGjK/GnArDjKGe8fqEkwZwaQ/2K8amszfLs8/130VxYo5R9HUfglekRL
X-Gm-Gg: AZFdTZfvquET9hHcaSk6rd+PrNpqWB2TCHzzdQis9nIUUh9qH00GGfUhPN514eCu+Jq
	4vGfLU6HcPZk5slG9QOIPoesQayD8lowW2SOD4Aa5wricj+RDXeONScaBXnPt6ptNylnIPQRiE8
	zUU8m+as37m+41mXl/uvVJ8y6MQr7xrmUFyUO+eTyCeOXgrSebGRTndnKKNrSjVpIkKt5aeHA+Z
	tlzArQD4LEp2M6LLpmFTiUsWsci4NiQk25Ppwfs5tC/m8PycAiQmAi8im+BUO/bGTYG5y41rwLg
	m6E+G7i+Z1VkWG9JxRERBo0USaKQyD1LuFWcJmcm23Eh3WPE6BtF7i22WwUNU2NdCy0FcZemUw+
	LzfCRE2+LHWfrH9nCgwJA+nhS+rUjCvMFy6zPUmc98uJsNFy2CIDJVGVmlZiGATM7k7eMuMEbXE
	QI+RP4KAX85qUKOBtnTCSK0TiX/67Fc9OxFy5CjJh7vuB0GFtXZRFwMdFa5HAoORLctUpGknk1d
	UR9ufPfuI+HTqIse63M1D0jAc2o9tDPksM4jDOtSAmPI5SHGWDQlgr5Cej8AG8rbyw956bRRwpK
	UjkCwOX9PKA6YRUkjKMwU8AMAO8DbUNdqOQLmL7xM76+M+TS1dzL7HkYav+USLeLIb42aXbh0GI
	ZF9KHQkojATJ/dfAsIQ==
X-Received: by 2002:a05:7300:6d22:b0:38a:cb9a:8a8a with SMTP id 5a478bee46e88-38b278ae65fmr5400313eec.3.1797983190765;
        Tue, 22 Dec 2026 15:46:30 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm37179459eec.18.2026.12.22.15.46.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:46:30 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v2 3/4] scsi: target: core: Allow VERIFY and START STOP UNIT from non-holders
Date: Tue, 22 Dec 2026 20:44:23 -0300
Message-ID: <65e24827-0578-40e6-91ac-e9b57459cbb6@gmail.com>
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

Fixes: 1ecc75869226 ("target: Allow Write Exclusive non-reservation holders to READ")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_pr.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 479d075d42..7d024a49ee 100644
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

