Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972371;
	b=C9BwuiZxCSeAS3rDxDH7mHprt+gze5bI7EOs6dMKRfjDOMFGBbKbMdtVxwCPtcQmSLy3
	 Ha8GLFEwrPQUAIiB3iFhm7V1C6huO6s2iR/dlb0T3SOrJOHAuRN2I9q9tugYYoP50S+5v
	 Y8gr3yrBm62a8NwO8eAn1T47KUPVA2/PSGVtEb4J57f0i4KzrIuFmv40f5NZ8BE0qROeK
	 T51Z2nErpUXkqpa7sXRpxiywoSlDMq5VMa41ln4P4nTIWBaZgxAu8ymjSmdJ5mRyEbvFg
	 5Jk+ITqMpwJwXQYGbLdfaLUaB6czsXNVb8Jl706rHgTmtTfKDRsA1YaaQSKJuPpYiHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=GGFT+PcBeERqDoIPoRg3e+Cc/mpSPYWvBNzKzdeINOI=;
	b=n4f0eztUp6R7jddsoLGS8JA+9rKa0xNNn5vRUlLE0rzbCP7g8xP8Nikkkzwai39FAhzY
	 JczYoy/gx8XpoCFAGm8M/1YuCJ9SXEXMXl+5XG+RmILapPsmIdi1K0I8wGR6DYme1yaq4
	 +O5XO4OY+LL4sqz/I+eb1o2cbgjX/ptXY4dkHpTLeIA0hXaIgUBMU4bi0df021vlJk/fQ
	 iDiJEDuduXUyR8+fdGEhOvTg6JMyP1EpmEwuNmhT1Ojl7KxohE/4A4i7WWobb57A66JTL
	 1+QC7d+RyN0lJrdEWIthb0MkFEDXm01qTXphqAVAnvF/f7EoCKEQfGQY5OBwHWCs3oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ijnDQT/n";
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AEBA606A339
	for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 20:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AEBA606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ijnDQT/n
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bbce259cf9so518290a91.1
        for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 12:46:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797972370; x=1798577170; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GGFT+PcBeERqDoIPoRg3e+Cc/mpSPYWvBNzKzdeINOI=;
        b=ijnDQT/nbcl6oiU3K+zWpXCAnsUnliw4C4QrNtjm2Xj6z69Jh45fGTChmx2BQOwUcH
         n+arcXRi0kKyY1bZtp+VJ7arCVTMXUtRA03vx0jhGF/wEmTLZY4XsntYX8IlP/Fm6rho
         EjqJM+JSyPRzjHhDyfWi9gVPq3I/QbKP4fwpYJjoxcD2xEXzQKmPXuex+MQ6yptbqVnW
         PYemxxeenJlOknchVOKC6YZf/P1mFsivI4gyX3/kRBsaVROzExnA/Dw/xUsX8eGbIs2f
         cldMzSAg6WhohyT/1FnWTEtGqWUGJz3fKZlpPiVsh6XWFX8E6zv+slXIVd49LSy8QWOV
         AZZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972370; x=1798577170;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GGFT+PcBeERqDoIPoRg3e+Cc/mpSPYWvBNzKzdeINOI=;
        b=wFoB5kGq3WUYtgoMH7/I5WaftRIhI4jt8VKOxvOaj6KQefoI711Ol1Ypba7oDyIeyM
         9zEFkkbIQRda77jn2BBYcQsi7Q8H8bPFgCnsj+ievicytLKoLnNbq5VycJOiVC0MFrW4
         BteultbmqJE/EybvJzssrofb8zLitiOlKpZSggbrcJpSgLLlNrSMIjYoArpVx/nDdD5v
         yQ+2xY6Xyu8zYxMbFfDIW3a07HznDSpiMpOg6iC+s3b4YlbDu17ObMl/mVReg4BZDABD
         VLm806t0tBRx9aiw1pCQhL3WDnAd9HVl14650QTWfX/42ONb0zmZmoB2RlxFug7odgPZ
         w2vA==
X-Gm-Message-State: AB4q+uFMQUgnVmAZxB6N76PBMK2ttKcTbJgaM5NmwwZg2AQtF9ZI1qgw
	YW0gVyNqnIcd2y0VMh5FURp5iv9FSkseImpEnl01fu+VD3eOxNkEVUW6
X-Gm-Gg: AZFdTZfvxzN3NjmKdU0/R2vOlvPt267lxHodxVZEQowZI7EAWKml+0shZDxr/WXGf91
	+UIUz8yg49f40OEcgUnvJv/poNRY3UjIBKtZo+/GVMd32ewv3yApKzn2L891vRs3I4hSjAdoUXZ
	buH65I3T1DiyrKzswUy63lDVcNoYo3QDokOZL5PMTf+pSyXGrV3jxxtCe4UaLct+46k9u3dtcGi
	1n3Tid23KRdwEEyQaGBxmvzV4VT0nxVZ6mJmhhbsEm0hu6H4UwMf4582jQHyTxYIgLnaJ49jSE3
	Wx5JiZjxCcQBRWrGvuNX1fv0/6+01f0mnIs0yhrPSLPM46HtfMqVC0YD1r6nceT+moFuqIdGzMU
	GysTDXjXlbU9fnwr45+eWdJ95hLBGJwXukkOOAjriI/PDyfa4ZcRcHy/tiLAaG5eBzvIIMbHuCn
	Ot7/0VbHgfS5O621JFvVayE3Tkk5kj6FxoU0YKZ3Jg/n9jxQvdmfuer/PQFWPXJHWy5DYqE7uEf
	2RLlMPKhi20WKC1AkJ/AbwaSalL35Ih5G6B+b5+O5+szzgBFmyHoUWZPvhsIqcVoXDq42Cp9xi/
	/wieH6VnvVO1iUmrVA+ctc6ei/+6De/R9vPORBcuKUrfg9HtmySjPu1rpyIQ/nyhD+boEB7ePkU
	TeCJgli0p+JIpjDXnMyJPzlp31BndvpL2y1Yilrg=
X-Received: by 2002:a17:90b:5590:b0:3bb:88b7:ff74 with SMTP id 98e67ed59e1d1-3bbbaead447mr2088417a91.4.1797972370291;
        Tue, 22 Dec 2026 12:46:10 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c27e43c6sm17271962a91.12.2026.12.22.12.46.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:46:09 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH 1/3] scsi: target: core: Report INSUFFICIENT REGISTRATION RESOURCES sense
Date: Tue, 22 Dec 2026 17:45:06 -0300
Message-ID: <3a55c949-fc4d-4059-bcb1-0e1299eb3858@gmail.com>
In-Reply-To: <587aaf39-8803-4dd9-b42d-a132f4a2fae5@gmail.com>
References: <587aaf39-8803-4dd9-b42d-a132f4a2fae5@gmail.com>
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

Commit 79dd6f2fd170 ("target: add sense code INSUFFICIENT REGISTRATION
RESOURCES") made the PERSISTENT RESERVE OUT registration paths return
TCM_INSUFFICIENT_REGISTRATION_RESOURCES and added an entry for it to
sense_info_table[] (ILLEGAL REQUEST, ASC/ASCQ 55h/04h), but it did not
add the new reason to the switch in transport_generic_request_failure().

The reason therefore takes the default branch, which logs "Unknown
transport error for CDB 0x5f: 29" and replaces it with
TCM_UNSUPPORTED_SCSI_OPCODE. A REGISTER, REGISTER AND IGNORE EXISTING
KEY or REGISTER AND MOVE that fails for lack of resources completes with
ILLEGAL REQUEST / INVALID COMMAND OPERATION CODE, telling the initiator
that PERSISTENT RESERVE OUT is not supported at all. Before that commit
these paths returned reasons that were in the switch.

Add the reason to the list of sense reasons that are sent as is.

Fixes: 79dd6f2fd170 ("target: add sense code INSUFFICIENT REGISTRATION RESOURCES")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_transport.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/target/target_core_transport.c b/drivers/target/target_core_transport.c
index 4629c9343b..1d83388953 100644
--- a/drivers/target/target_core_transport.c
+++ b/drivers/target/target_core_transport.c
@@ -2129,6 +2129,7 @@ void transport_generic_request_failure(struct se_cmd *cmd,
 	case TCM_ALUA_TG_PT_UNAVAILABLE:
 	case TCM_ALUA_STATE_TRANSITION:
 	case TCM_ALUA_OFFLINE:
+	case TCM_INSUFFICIENT_REGISTRATION_RESOURCES:
 		break;
 	case TCM_OUT_OF_RESOURCES:
 		cmd->scsi_status = SAM_STAT_TASK_SET_FULL;
-- 
2.55.0

