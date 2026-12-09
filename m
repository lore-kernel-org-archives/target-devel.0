Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785288;
	b=cMgfxLXKwPl6sJ57K18G2m6jXTnpmC2r7DU2V4mxQzT/djk6nR29PnCvcEGm5NLMFlZk
	 82WItl/WPlcB2i+sXy8zQ6ILyzD9qSw2PLOUOA15FlSoaI5TUxoRF0XAtohacs/EKAsTx
	 BdQy9Ub5eR5+0hQ3nI6LIzuwiaJsOc/p3+QRoVPaoQw4Ts6L+VEgq7PvAZGkrEIzt8YP6
	 Ms86a/wP6qNhiC7SKhCBq/LceT/3kBZG4Fa7sP5wHC1+MHonf/9koBqlIDyBtbIuA7snZ
	 ytHhCwu8vx615h5B1RKHSJk43Wiu5+SAJrosKGvsIH+mFCT62ZMC1iu0IqB2wlgRhIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aMIRUVjYorgU9OZGDfP2yVo5Goyv/hCf3d/B8+pmQNc=;
	b=uh4c34X+Z9yeOQG2YV+GWF8mbZUseKEoKXMw2/E4usaMCKy3gtk0ys91KMCaLeh7dWya
	 ceLIsu8eEWVOnRNS4DHsNWAq+VNLwX8S0RRfDBImF1jXrHB8a/CEEKpipxPRyk1P9YU11
	 GQs6AGJ9ttnijOsxTQZkoPXC87tftKI02vsvP0ricM/tC3h8jl53SbxyrGyiuk33HCyit
	 B8/LJwNDtsHLtY9RgLnkdgWsCvccCSOSXg9GVj3u4JdU6Q87SjstC6Jzw4+V2NTVd6YmO
	 +fUfM7I6iA7ek+kXrTJuNfAp6Z4Xow0NcjejPoUKUZqM/eVZDwnMsSa3r27Vlsa29JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solveintelligence.com;
	spf=pass smtp.mailfrom=solveintelligence.com;
	dkim=pass header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=crCIre96;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D4F0606A33B
	for <target-devel@vger.kernel.org>; Wed,  9 Dec 2026 03:01:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D4F0606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=crCIre96
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso3026025e9.1
        for <target-devel@vger.kernel.org>; Tue, 08 Dec 2026 19:01:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=solveintelligence.com; s=google; t=1796785287; x=1797390087; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aMIRUVjYorgU9OZGDfP2yVo5Goyv/hCf3d/B8+pmQNc=;
        b=crCIre96cIrVAgcYvqqdZJOIb1nl4d45o7mN7R/6dxvmGwSYlbfTaUSqoLPRhG5Dul
         GWpewj6gj33Lte1CQn35h5/w4jvYFIYs39eq04b7YEb8T/Ys7TAuK2l6mGDyuT/5bgP6
         L1c2GFa0A5m6Dgl9VxgRvtSElIW/jk4yu2aq2uGdbm7OgnatrZb/X83wNndJDCO7Hz1x
         D9llgXSgc1RPudw2CrjNA7rl6jtThHjGngmLUQBFA76YOxRqjiI2++St6JpAkb6cQybA
         +rbQuZrQ7QE4MuYyahFESBJ1ukJylxoRyelOtm7h0FhlxHBNR7Jd25OrlbpGVOzHLBx0
         kYEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785287; x=1797390087;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aMIRUVjYorgU9OZGDfP2yVo5Goyv/hCf3d/B8+pmQNc=;
        b=ZV0vP4ddxk+70a7G8D6gBTwil9zRr591O4QduwdO59qnpWM2O1JCyjqTAkYRnhj86X
         hQYHX8FTKFWqYaxC19f+CYu7Gqtr/zJudcPFSE4I5BWXJR0JPp+F7P1kFV2jDZ/k4BAk
         /OK0BZFmuGZylLP/HC88FkKeXPe9GKOD+FMQ2YarYCikZiwIj5ycHaNY1gIwnj7hCduw
         TcM6nbAM3sgJglVtr79CuF0nyPJuv8TpSWg107JVcTxYysmP/MP8txBQhb9oOdZTGCQ6
         hSv6EHaM6SZEMGyAQH2lhNY/wq53w9++MIN0S8AGxaNa0Lnm9KrfgdJB8blN2rEy01EO
         oHPA==
X-Forwarded-Encrypted: i=1; AL+hErH/nT5Y2S6bUC7hCVwfOmd8CD9kkmaQfP3k27YNcN7ZNo0tFONrueF0fFr1n7GKTvWD/n9S4LccxNzBYUo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/RExBChi/cJZMjbIpQP0Lyf5xRHVUVXdFeG2Hmgq46jbPxs7Ry
	Aou92Fib9350wpIPOwnrWPO9LLUitwcqJJtEx1k63mciBuLfIoj8NaArQizE4ocOPc4=
X-Gm-Gg: AZFdTZccyh703wJi3kWmBL1PVSfSwFF2isO34EBioHCVxKgFjq++UhuiapiLp2734Rm
	LaUbg99sgGmLTpDCjG8vYtkGuXvPBkLoaTA6xye6zcnGsrJMWm/zCsGup/EwjDwKellAL8lr3rU
	X2eKxdlrB+/ocv0BOrkl+4FjHAJwzfK2CC9XOE+vlCH/JxdWslf8lnNtaqo64n2Awk7MfL6ecuw
	ewQz0sFdkqHwp5DEF2msqt0kbzKrbDzuXQvDU7Up/Ba8QrTtWgXlqaHpDhOq6WPAdXB3h+Du8lK
	A2N5YZ4txAm0AFKXFaykoa8a64HFs9ZKerTOraUd84OpuqkF6h+xwnLbNdxM9Alx1PGIblG7ZOc
	5I6kS4lB3NMKlNZlYNEIKFuaUTSPbVjiVBH9J8rPxMXlHLLrZ66LP/B+GcA6a4JIbWMT771vHSL
	P41vkUsYihxZJ+9MiT5bJYp5d30yetItL/gk6XLV2n15754SJMztGJjnFSB7Swo5pgAimUOCSzb
	X1dqbvXe7VQaEq2gZ59iTXabFj405S0kKWPMoR6HtKdlKhpcuPCQkBFkGQJuOOoiXxueWMlc80x
	gQmqvLRxCDSGi1ywOATdww7s7nKPImW7iIkioTyqLgf+GYR5zPwAZ8YB0K5P2z9bOcFUIfeHLrT
	ob6hQZ262lnAe3KGzO7hA9GiaWGOycUafONQo0z3OI/wh0Gy22Vc7yLC95LL90ELi1ubZLWzbcZ
	Cp4eJ+EIFZSMUnqZphnSS//01mUQ==
X-Received: by 2002:a05:600c:3b18:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bc0ed14a7emr28560885e9.9.1796785286879;
        Tue, 08 Dec 2026 19:01:26 -0800 (PST)
Received: from localhost.localdomain ([213.86.244.133])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028671642sm2846664f8f.26.2026.12.08.19.01.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 19:01:25 -0800 (PST)
From: =?UTF-8?q?Tom=C3=A1s=20Perestrelo?= <tomas@solveintelligence.com>
To: mkp@kernel.org,
	sagi@grimberg.me,
	jgg@ziepe.ca,
	leon@kernel.org
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	=?UTF-8?q?Tom=C3=A1s=20Perestrelo?= <tomas@solveintelligence.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] scsi: target: iscsi: keep the SendTargets key across Text continuations
Date: Wed,  9 Dec 2026 02:55:41 +0000
Message-ID: <20261209025542.89773-3-tomas@solveintelligence.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209025542.89773-1-tomas@solveintelligence.com>
References: <20261209025542.89773-1-tomas@solveintelligence.com>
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

iscsit_setup_text_cmd() frees cmd->text_in_ptr for every Text Request,
including the empty one that asks for the next part of a SendTargets
response, because iscsit_process_text_cmd() takes a missing text_in_ptr
as the sign of a continuation.  For SendTargets=<name> the TX thread
still needs that text to select the target, and
iscsit_build_sendtargets_response() passes the NULL pointer to
strchr():

  BUG: KASAN: null-ptr-deref in strchr+0x1c/0x7c
  Read of size 1 at addr 0000000000000000 by task iscsi_ttx/135
   strchr+0x1c/0x7c
   iscsit_build_sendtargets_response.constprop.0+0x10c/0x520
   iscsit_build_text_rsp+0x94/0x2c0
   iscsit_response_queue+0x330/0x8e0
   iscsi_target_tx_thread+0x1c8/0x2dc

An initiator that follows the protocol gets there when the portals of
the target it asks for do not fit into its MaxRecvDataSegmentLength.

Keep text_in_ptr and recognize a continuation by its Target Transfer
Tag.  isert_handle_text_cmd() stored its local pointer, which is NULL
for an empty request, unconditionally; only store it when the request
carries data.

Seen on 7.3.8 and on mainline a881f0a88e12 with a target that has 24
portals and an initiator using MaxRecvDataSegmentLength=512; with this
change the response arrives in three parts.  isert was tested over
soft-RoCE.  The analysis and this change were done with the help of an AI
assistant (Claude).

Fixes: e4f4e8016e68 ("iscsi/iser-target: Support multi-sequence sendtargets text response")
Cc: stable@vger.kernel.org
Signed-off-by: Tomás Perestrelo <tomas@solveintelligence.com>
---
 drivers/infiniband/ulp/isert/ib_isert.c |  6 +++---
 drivers/target/iscsi/iscsi_target.c     | 18 ++++++++++--------
 2 files changed, 13 insertions(+), 11 deletions(-)

diff --git a/drivers/infiniband/ulp/isert/ib_isert.c b/drivers/infiniband/ulp/isert/ib_isert.c
index 222cf0cef..4a38c49f3 100644
--- a/drivers/infiniband/ulp/isert/ib_isert.c
+++ b/drivers/infiniband/ulp/isert/ib_isert.c
@@ -1214,10 +1214,10 @@ isert_handle_text_cmd(struct isert_conn *isert_conn, struct isert_cmd *isert_cmd
 		text_in = kzalloc(payload_length, GFP_KERNEL);
 		if (!text_in)
 			return -ENOMEM;
-	}
-	cmd->text_in_ptr = text_in;
 
-	memcpy(cmd->text_in_ptr, isert_get_data(rx_desc), payload_length);
+		memcpy(text_in, isert_get_data(rx_desc), payload_length);
+		cmd->text_in_ptr = text_in;
+	}
 
 	return iscsit_process_text_cmd(conn, cmd, hdr);
 }
diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index fa12b209f..06b8e3702 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -2165,8 +2165,6 @@ iscsit_setup_text_cmd(struct iscsit_conn *conn, struct iscsit_cmd *cmd,
 	cmd->cmd_sn		= be32_to_cpu(hdr->cmdsn);
 	cmd->exp_stat_sn	= be32_to_cpu(hdr->exp_statsn);
 	cmd->data_direction	= DMA_NONE;
-	kfree(cmd->text_in_ptr);
-	cmd->text_in_ptr	= NULL;
 
 	return 0;
 }
@@ -2179,15 +2177,19 @@ iscsit_process_text_cmd(struct iscsit_conn *conn, struct iscsit_cmd *cmd,
 	unsigned char *text_in = cmd->text_in_ptr, *text_ptr;
 	int cmdsn_ret;
 
-	if (!text_in) {
+	/*
+	 * An empty request with a valid Target Transfer Tag asks for the next
+	 * part of the response.  The command keeps its text_in_ptr, which
+	 * names the target a SendTargets=<name> request asked for.
+	 */
+	if (hdr->ttt != cpu_to_be32(0xFFFFFFFF)) {
 		cmd->targ_xfer_tag = be32_to_cpu(hdr->ttt);
-		if (cmd->targ_xfer_tag == 0xFFFFFFFF) {
-			pr_err("Unable to locate text_in buffer for sendtargets"
-			       " discovery\n");
-			goto reject;
-		}
 		goto empty_sendtargets;
 	}
+	if (!text_in) {
+		pr_err("Unable to locate text_in buffer for sendtargets discovery\n");
+		goto reject;
+	}
 	if (strncmp("SendTargets=", text_in, 12) != 0) {
 		pr_err("Received Text Data that is not"
 			" SendTargets, cannot continue.\n");
-- 
2.47.3

