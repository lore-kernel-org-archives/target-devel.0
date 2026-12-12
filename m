Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071449;
	b=xUvA++VQ3NW5K7TK1lcqjKs6n4Pq932Scl7we1RRaIMI2xwlpg9gIpwjaWdzZlFIBIBH
	 tEVDnqAppt0TKDjk3X0h0TwIt1GnHtxZOldy5e+PpHO2A+VAHSkCokoL5o2NSGbKIdq6W
	 Q2TRKg+uUBUgY7f/TKymK/gzQpEczLH+qqh3n6Lq+DlPNYk7JxolUp8NezkrH8KRLoEI7
	 gdFDYPIcxVHdCtF/aXxglu3H6kAsZh3aqHpDBhmOFVeXuRu2dJ227YYOp4/ZXKtlrtKm1
	 iPVPwhbmNG4r0M8nm+fA4Bstjxq6ETPCG0XjkUjFjioJVvpBNrF9zXZK2IiNCWeqing==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=asfI7Aq7UwLUtmgcxoFUyvzgN2Ei1UZ8KGdRaZM9alk=;
	b=fI+1P+JhQYJPDxzlH15VsN5FKhBl0UJg8/HlElEdeOV7UeHNuD92ENkN3jlY8jU7XGlJ
	 97IP9smGbTNBOvPjDXFGDg3cDNd0oo3WzG3CsaAi+THNU5evPaUdHTVLuKDu1z8A+FD0R
	 bNGffquYuLEiXK2+o3vitVuBAD6a5z9oKxEe9KT1PNq0b8Mxgg33lN4bTORoZ0GzOakQO
	 2xw3d91FYYcrvLfEx4UJtQqEkrwr5nuaONGO6o8VpoweKd8oJaCs9M5rNm+7p2gn2fU3m
	 J/3Lc+IeyeWQ4h1VCDe3Km7CNO8Bwbya6MgcIUCwjKJ/eSe7SNz5tVcg8XUDLFx62Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWMjpgYo;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE948606A325
	for <target-devel@vger.kernel.org>; Sat, 12 Dec 2026 10:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE948606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWMjpgYo
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so966815b3a.1
        for <target-devel@vger.kernel.org>; Sat, 12 Dec 2026 02:30:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797071448; x=1797676248; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=asfI7Aq7UwLUtmgcxoFUyvzgN2Ei1UZ8KGdRaZM9alk=;
        b=NWMjpgYo+s1LN0RKvslqyk0yqgATusM/RXIn8HuC8jb0PdYjASOzQG/R3A2UhCPVpR
         WWd/JV8WZe/vQZdnzGOXnnSv/hAiNx9DzsmOECbk/B713YV4L3gDUAecobgUKr7S1AZe
         /1aXlQqvkDGKZHuep4B3Mf+H0L4cxcFNf5v6avzTf1IeSF6aT6MQCyIdGXs5P0ZQ/t8z
         Ke/4PBsHARCZc/tMYdCebTULwSAzgzquMhqMxhYApYqnbI3tRc45HqER3kxUlgTrJTZl
         LnJJG5601T6l/zg0g56Xk/fmLuAz3J8VkrHHLpNTBW0WEhMTiCd3sRvWpPxNXvMJaDC5
         E84g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071448; x=1797676248;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=asfI7Aq7UwLUtmgcxoFUyvzgN2Ei1UZ8KGdRaZM9alk=;
        b=gkTXSo4ISbh/a5YnrzNbzAdoBmD/6I5IktxNiJM41fAQ4ILqbJHqfxrpz1c6P6CDcW
         RVY0RlJEJZSZXUUvNiyJ6MD6QNZBimSigkhFw6lgT4PORoQc115Jqxzn7lByShdvaspx
         7kf5PM7PGRCdAOVCelrcKf4JpKWbr17iANs6ysvAAe2ywBOpmDhOQjDZ7voYWOB3vrqj
         IBnYAkFvxOmCtdeOU5scVdZvsuSlhdnJzvYasoGyW7ea9FPmxaXJ9yHmDDYAG7B+sXOT
         PBcGNiGUOKpJWn62KDOBOJC2Fxem2QzxCPRnKL3LUqeb9enYfdOCMETwmi+nWNLpvECq
         5bSQ==
X-Forwarded-Encrypted: i=1; AL+hErEzwCQtBUw0M24Sb+D21qQ7VvcJXWKNIplnQouIAfv1XICzUkFRgIAjjuRh5aLHny2hSX8rwffWX/lXKTU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWSwQareVDYnbWM4r1/lvCkgMtWTeQyVN0S8vH9YU72cmFZCxb
	nFi4VkqxMIy8gr8/eTV0zmrePG0g0IN5kmK+M0B+Wb3QzO/HbmOQ7mmMGb1g3ymI
X-Gm-Gg: AZFdTZeS2enEVuRq7CnDrVO/lWg70mtnartzXswKbgvxT6jLfK+/zVUovEuF5FLAtQE
	iq0EQMH6IIY6EoWgkrArVOfSY8uC42qcqpJ4EEAoQcnAhIGCStTiIVN0pmfretviACjWyyqVZBw
	+lOm5XsKwzNxZM2XnVWuOsQ4gtraT0vugIFbtnc6dhVxQ1JCZikhe2VKnaXwviwDHCQEwNSsZ8L
	msX7VW3PnBFDfKRf8J+2g9rx9AAjkRZ0Ymjxxo/fmuRPFV56PcGAvW7d5WElPAgR04uXQkDoQFN
	qo6dSUGXsj47Flyvd5VOEsncK8AAxzuoe4Mx6suEzkRyhq+I6wmsD52B/DGEy+oGc5VW1bnzone
	h3xhrjPvapPuibCHsqBjHmsryKWrQC8KD+KkI3yZSbABvBytYqqhCFO2UQm/opCPnYQd7xA/2Lo
	T+necgptqUlwYD6eDKmB+DIABXBamF2t3s5HACCWeTvKieGWYviE/ySAwHE5F+srmdnG19b/TH+
	bwIQu6sSiv+zufs7nxiaWIQq5SIn1UDnHdTOz8Egg/+h8bsZ8h14mItV+eX74VEQ8BWfQYkH79o
	6EwBsHWCVAvGCH/bJPEKnAUFkIpNlg==
X-Received: by 2002:a05:6a00:179a:b0:8e0:2018:1480 with SMTP id d2e1a72fcca58-8e98402d1eamr1142503b3a.42.1797071447547;
        Sat, 12 Dec 2026 02:30:47 -0800 (PST)
Received: from dbg-srv ([185.220.239.100])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44d93828sm9724b3a.31.2026.12.12.02.30.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:30:47 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: "Martin K . Petersen" <mkp@kernel.org>
Cc: Sagi Grimberg <sagig@mellanox.com>,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] scsi: target: reject undersized passthrough data scatterlists
Date: Sat, 12 Dec 2026 10:30:36 +0000
Message-ID: <20261212103036.13461-1-physicalmtea@gmail.com>
X-Mailer: git-send-email 2.53.0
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

transport_generic_map_mem_to_cmd() relies on SCF_OVERFLOW_BIT to reject
short fabric buffers. For protected I/O, sbc_check_prot() overwrites
cmd->data_length with the CDB data length before target_cmd_size_check()
runs. A short data SGL can therefore reach the backend and software DIF
processing without the overflow flag being set.

Check that the supplied data SGL covers cmd->data_length before accepting
it. Bound the walk by sgl_count and use the existing failure path for
short lists.

A protected WRITE(10) requesting one 512-byte block with 256-byte and
100-byte data SG entries overruns the second entry:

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

Fixes: e2a4f55c6498 ("TARGET/sbc,loopback: Adjust command data length in case pi exists on the wire")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
 drivers/target/target_core_transport.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/target/target_core_transport.c b/drivers/target/target_core_transport.c
index e029b8303aa2..85107acd5f2e 100644
--- a/drivers/target/target_core_transport.c
+++ b/drivers/target/target_core_transport.c
@@ -1678,6 +1678,10 @@ sense_reason_t
 transport_generic_map_mem_to_cmd(struct se_cmd *cmd, struct scatterlist *sgl,
 		u32 sgl_count, struct scatterlist *sgl_bidi, u32 sgl_bidi_count)
 {
+	struct scatterlist *sg;
+	u32 remaining = cmd->data_length;
+	unsigned int i;
+
 	if (!sgl || !sgl_count)
 		return 0;
 
@@ -1692,6 +1696,15 @@ transport_generic_map_mem_to_cmd(struct se_cmd *cmd, struct scatterlist *sgl,
 		return TCM_INVALID_CDB_FIELD;
 	}
 
+	/* CDB parsing may have increased data_length without setting overflow. */
+	for_each_sg(sgl, sg, sgl_count, i) {
+		remaining -= min(remaining, sg->length);
+		if (!remaining)
+			break;
+	}
+	if (remaining)
+		return TCM_INVALID_CDB_FIELD;
+
 	cmd->t_data_sg = sgl;
 	cmd->t_data_nents = sgl_count;
 	cmd->t_bidi_data_sg = sgl_bidi;

base-commit: 0caf783ff13f7742f816097f9beab830026a5983
-- 
2.53.0

