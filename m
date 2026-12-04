Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409805;
	b=J4hwrnOV9vasjl4KvR9IwOojHafcMVO5O7//+gVi6t2RwqRRthMa6dWAcoDQ7dDN6v+q
	 ABGYo58wYrcw+ZLzxbmdwxY7w5dxxCrjGbRFkw/KG4CdaTBfnfVwGaxRHk9BnICxejpDV
	 Q2P1ArbpmlTDMMbKiWqd7UmjQNxJF4w5/4B2IoDoDh5MRLviDYVitixvX2XI56vPG9Wjg
	 dY814mdx9/iSaC8nWG1aBy6vWoYR/MfgD8gMAEjGoEUKL8PF2PK1ue5QKrYB6+Tr/1uGN
	 8SDuNeERXtP83HD7OIF1Qn5/J4TW+hWRL6YirPMDEZGiiQR+5VRZn2yLSIPuua/Q9Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M4fq8z2G3SpdIxk3VXQNO/f9b9p3KlkNgWGl18VRwlo=;
	b=Ok4CQPakTLF8tbN+t2c+yUnkwSxHsXyjPy148CE9FSKeDXGZ8NpwqhKHq7Y6KqIB2lLK
	 n4fOBFah7vZqrT6EWD6rTJOOmLgpR9X/mt78QlL3A1sZdztYQN6fQnm2tte4+sIN90BVf
	 DoiIL+lm0IGSq7tfqPlX1oC67Minpu/vPIqaASW0Qz5fLyXrRT0V2DZBDxANNj2e/gq2p
	 xxWEluqIpO4EExDbtKZptPppotEoBh9r255a8JqhRVo3Y3oO+9N3zf+9H+MC4w+gp8+vu
	 v9ZVXYJvo0uPjYMfGSLXHz33yAITp9zJyFhwugE8Jn8vj6tTwVqmQbNbfbnNp+J3uug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Gqw8x1rf;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5291E606A33D
	for <target-devel@vger.kernel.org>; Fri,  4 Dec 2026 18:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5291E606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Gqw8x1rf
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55b8cd4e2abso10836291cf.1
        for <target-devel@vger.kernel.org>; Fri, 04 Dec 2026 10:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796409803; x=1797014603; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M4fq8z2G3SpdIxk3VXQNO/f9b9p3KlkNgWGl18VRwlo=;
        b=Gqw8x1rfDJIy3JR9yF6sSuDoGBIlVo/gPwQJFJkTEHCPRLzxkNc72lr7pBPc3jcVta
         iWWxovPtp4iwDuaOcu+wV24cQvgS71vEagKF6cmI66ryfMafEC/yjUYIwF4RnRPYEhx2
         dc0eP4bLczAtNOxSTxIRcz86Tlv0IoS9cDbFsz+D9AGCNlfQyAdOmWDIH7unfGIUcmVq
         AY53whPsZXqSFsJ4AvFrbKpJG10atEEz4acxEBFdFzwzx4A6zvo7Mp9OL/pjByCjtcMG
         BZLeXv5E8XVL8Fp9SrD+IgC57FPhLfE08zb9Y0wmZf1mqSkF/QR4Tuhguqyq3n64lVnl
         AfzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409803; x=1797014603;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M4fq8z2G3SpdIxk3VXQNO/f9b9p3KlkNgWGl18VRwlo=;
        b=wCvNZGD9UUjXLNDFHoLUO7tmZLtmKEvvha+YO0AGqziQDN0resxbmKwIoyFQ/Z4KQz
         wz1L0m6xqAlGL2BIAPsQjJt6zH4vNmuvjRKQ/tIKvNycfrR4tsOI7EYeIjlDc4Nhbmux
         g4rJNNqO++DdXoKB+o3nlWLDqM1Q+dRXrkf1nXMXctoHuQb4lpUZ2RTOUYeShtFv7i/s
         nGOdwGppwV4D78Hcbw+oGahYCNMrlj95RsCaPPf77Psm0SJIuNzlUuQDIrk8/h68l9lY
         Hb95wKvIsfee5llftQU9nFo5ckzDPxDiGasdokvcTWyyVutmvjk2Mo5SAZnFQRKd/qut
         LdHw==
X-Forwarded-Encrypted: i=1; AL+hErGmgNR9tYJw6quDzIPJbxabAq0kmGOpm9JOqliEEiGxPAcrLcLZo9KBnO+F7Dpevj+Pw/Xp6qAVKdWlMMU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/D9gtLMu7y+pQRksKP1bPzB7dThw1YVn9qnV1DKtkyloF2QVHe
	7JkAVPSm+767Kafbu0EXRt+cFxK9GX620a1qPLM+13VfSDjG0sS72ZZPRRgmCHtQv04=
X-Gm-Gg: AZFdTZc7fIKEJMWz+4bAFIEU4IcIGoUn4aJ/iZubcxl1JfhTLY/BuWG0rpN1rArI2ga
	mb++iN6/L0Q911mR7SlLv5oeGw/M6eDx82/lK7G/zrS8T94ENTet1GAlDUEKGitaoIpONAN13E8
	RQaXh5/KdgdqSfNRi2siDc7rGTZBclUIcViRgco4HxO1HcLN8yXKk06vpUYyhfJ3GE2cSzczqJq
	p1C4DrmGP69YilE8IVJDeP6+8WeYvY5UZjD3onSNi94a8eW2kYBBlV0d5L789qdH0eTGnqn8TjY
	6Pz5xULHBKCC/R5F614Wco/P1CeSR36FGbHXEyAjLVbeuzKqh/s0HWzYDxRKMwoHIgFEQEn0Pbs
	Cn0dIQwFU8hTBQJymqMkTyXdd5hU3P39XbtqB3bECgd6fFAdOHnuzVkDXHzKtazyncPSpdHeIYt
	+2A6mTY+e4dHrLKDkNU75Uue7fSogwB4CqbUCvH1X4+olQ38msWymgqeq8UTrq61aEIgJ9WlFC3
	wrW3EzVYrimzocI81QBbwWBfeY7bkE1twtCuo68Mw847dQtWf5p76RaRf5rzRdcyVDrgQ8rCxoq
	HQvWvE6VCDgEQA24ceHyMqnkE4Nd/1oWCRbRavlcryA0yCwEZYsT3tpaAd7fXiRhM75RJWPUdk0
	=
X-Received: by 2002:a05:622a:2589:b0:55e:2d5e:b250 with SMTP id d75a77b69052e-55e3897410bmr44702601cf.17.1796409803412;
        Fri, 04 Dec 2026 10:43:23 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:62:766c:1c4a:276e])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e3662391dsm26838331cf.4.2026.12.04.10.43.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 10:43:23 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Ziheng Wei <zihengw03@163.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v4 scsi-fixes 3/3] scsi: target: iscsi: Bound Status SNACKs to unacknowledged StatSNs
Date: Fri,  4 Dec 2026 13:43:20 -0500
Message-ID: <20261204184320.71059-4-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204184320.71059-1-bugs@stellman-greene.com>
References: <20261204184320.71059-1-bugs@stellman-greene.com>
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

From: Andrew Stellman <astellman@stellman-greene.com>

iscsit_handle_status_snack() can search beyond sent, unacknowledged
StatSNs, and stale ExpStatSN can move the window back. Initialize and
validate ExpStatSN, bound the range, and queue only sent statuses under
cmd_lock. An out-of-window Status SNACK now closes the connection;
before, it got no reply. A BegRun of 0 with a nonzero RunLength now
means StatSN 0 instead of ExpStatSN.

The issue was found by Claude Opus 5.5, Claude Sonnet 5.5 and Claude
Haiku 5.5 running Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), this changelog with
OpenAI GPT-6 (Codex) and Claude Opus 5.5, and both were reviewed by me.

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v4: Close on an invalid range instead of keeping the connection.
v3: https://lore.kernel.org/r/20261204054748.45560-4-bugs@stellman-greene.com
v2: https://lore.kernel.org/r/20261202165734.51018-4-bugs@stellman-greene.com
v1: https://lore.kernel.org/r/20261130062812.56660-4-bugs@stellman-greene.com

Tested on Linux 7.4-rc5 plus the two prerequisites in arm64 QEMU with
KASAN and ERL=1: an out-of-window Status SNACK got no reply before this
change and closed the connection with it, while a valid Status SNACK
got its SCSI Response resent in both cases.
A reproducer is available on request.

 drivers/target/iscsi/iscsi_target.c      |  5 ++-
 drivers/target/iscsi/iscsi_target_erl1.c | 54 +++++++++++++-----------
 drivers/target/iscsi/iscsi_target_erl1.h |  5 ++-
 drivers/target/iscsi/iscsi_target_nego.c |  2 +
 4 files changed, 39 insertions(+), 27 deletions(-)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index a8d44ac00abb..7a6e07b2f521 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -953,6 +953,9 @@ static void iscsit_ack_from_expstatsn(struct iscsit_conn *conn, u32 exp_statsn)
 	LIST_HEAD(ack_list);
 	struct iscsit_cmd *cmd, *cmd_p;
 
+	if (iscsi_sna_lt(exp_statsn, conn->exp_statsn) ||
+	    iscsi_sna_gt(exp_statsn, READ_ONCE(conn->stat_sn)))
+		return;
 	conn->exp_statsn = exp_statsn;
 
 	if (conn->sess->sess_ops->RDMAExtensions)
@@ -2549,7 +2552,7 @@ int iscsit_handle_snack(
 			be32_to_cpu(hdr->begrun),
 			be32_to_cpu(hdr->runlength));
 	case ISCSI_FLAG_SNACK_TYPE_STATUS:
-		return iscsit_handle_status_snack(conn, hdr->itt,
+		return iscsit_handle_status_snack(conn, buf, hdr->itt,
 			be32_to_cpu(hdr->ttt),
 			be32_to_cpu(hdr->begrun), be32_to_cpu(hdr->runlength));
 	case ISCSI_FLAG_SNACK_TYPE_DATA_ACK:
diff --git a/drivers/target/iscsi/iscsi_target_erl1.c b/drivers/target/iscsi/iscsi_target_erl1.c
index 5d59f409b225..b4502bdafa0d 100644
--- a/drivers/target/iscsi/iscsi_target_erl1.c
+++ b/drivers/target/iscsi/iscsi_target_erl1.c
@@ -468,28 +468,32 @@ int iscsit_handle_recovery_datain_or_r2t(
 /* #warning FIXME: Status SNACK needs to be dependent on OPCODE!!! */
 int iscsit_handle_status_snack(
 	struct iscsit_conn *conn,
+	unsigned char *buf,
 	itt_t init_task_tag,
 	u32 targ_xfer_tag,
 	u32 begrun,
 	u32 runlength)
 {
 	struct iscsit_cmd *cmd = NULL;
-	u32 last_statsn;
-	int found_cmd;
-
-	if (!begrun) {
-		begrun = conn->exp_statsn;
-	} else if (conn->exp_statsn > begrun) {
-		pr_err("Got Status SNACK Begrun: 0x%08x, RunLength:"
-			" 0x%08x but already got ExpStatSN: 0x%08x on CID:"
-			" %hu.\n", begrun, runlength, conn->exp_statsn,
-			conn->cid);
-		return 0;
+	u32 next_statsn = READ_ONCE(conn->stat_sn);
+	u32 exp_statsn = READ_ONCE(conn->exp_statsn);
+	u32 sent, offset, count;
+	int found_cmd, ret;
+
+	if (!begrun && !runlength) {
+		if (exp_statsn == next_statsn)
+			return 0;
+		begrun = exp_statsn;
 	}
+	sent = next_statsn - exp_statsn;
+	offset = begrun - exp_statsn;
+	if (offset >= sent || (runlength && runlength > sent - offset))
+		return iscsit_add_reject(conn,
+				ISCSI_REASON_PROTOCOL_ERROR, buf);
 
-	last_statsn = (!runlength) ? conn->stat_sn : (begrun + runlength);
+	count = runlength ? runlength : sent - offset;
 
-	while (begrun < last_statsn) {
+	while (count--) {
 		found_cmd = 0;
 
 		spin_lock_bh(&conn->cmd_lock);
@@ -499,9 +503,9 @@ int iscsit_handle_status_snack(
 				break;
 			}
 		}
-		spin_unlock_bh(&conn->cmd_lock);
 
 		if (!found_cmd) {
+			spin_unlock_bh(&conn->cmd_lock);
 			pr_err("Unable to find StatSN: 0x%08x for"
 				" a Status SNACK, assuming this was a"
 				" protactic SNACK for an untransmitted"
@@ -510,20 +514,22 @@ int iscsit_handle_status_snack(
 			continue;
 		}
 
-		spin_lock_bh(&cmd->istate_lock);
-		if (cmd->i_state == ISTATE_SEND_DATAIN) {
-			spin_unlock_bh(&cmd->istate_lock);
-			pr_err("Ignoring Status SNACK for BegRun:"
-				" 0x%08x, RunLength: 0x%08x, assuming this was"
-				" a protactic SNACK for an untransmitted"
-				" StatSN\n", begrun, runlength);
+		spin_lock(&cmd->istate_lock);
+		if (cmd->i_state != ISTATE_SENT_STATUS) {
+			spin_unlock(&cmd->istate_lock);
+			spin_unlock_bh(&conn->cmd_lock);
 			begrun++;
 			continue;
 		}
-		spin_unlock_bh(&cmd->istate_lock);
-
 		cmd->i_state = ISTATE_SEND_STATUS_RECOVERY;
-		iscsit_add_cmd_to_response_queue(cmd, conn, cmd->i_state);
+		ret = iscsit_add_cmd_to_response_queue(cmd, conn,
+						       ISTATE_SEND_STATUS_RECOVERY);
+		if (ret)
+			cmd->i_state = ISTATE_SENT_STATUS;
+		spin_unlock(&cmd->istate_lock);
+		spin_unlock_bh(&conn->cmd_lock);
+		if (ret)
+			return ret;
 		begrun++;
 	}
 
diff --git a/drivers/target/iscsi/iscsi_target_erl1.h b/drivers/target/iscsi/iscsi_target_erl1.h
index 12472eefe559..81e7f7ad6f93 100644
--- a/drivers/target/iscsi/iscsi_target_erl1.h
+++ b/drivers/target/iscsi/iscsi_target_erl1.h
@@ -19,8 +19,9 @@ extern int iscsit_create_recovery_datain_values_datasequenceinorder_no(
 			struct iscsit_cmd *, struct iscsi_datain_req *);
 extern int iscsit_handle_recovery_datain_or_r2t(struct iscsit_conn *, unsigned char *,
 			itt_t, u32, u32, u32);
-extern int iscsit_handle_status_snack(struct iscsit_conn *, itt_t, u32,
-			u32, u32);
+int iscsit_handle_status_snack(struct iscsit_conn *conn, unsigned char *buf,
+			       itt_t init_task_tag, u32 targ_xfer_tag,
+			       u32 begrun, u32 runlength);
 extern int iscsit_handle_data_ack(struct iscsit_conn *, u32, u32, u32);
 extern int iscsit_dataout_datapduinorder_no_fbit(struct iscsit_cmd *, struct iscsi_pdu *);
 extern int iscsit_recover_dataout_sequence(struct iscsit_cmd *, u32, u32);
diff --git a/drivers/target/iscsi/iscsi_target_nego.c b/drivers/target/iscsi/iscsi_target_nego.c
index ccd468e26fb9..be79f0f9bfa0 100644
--- a/drivers/target/iscsi/iscsi_target_nego.c
+++ b/drivers/target/iscsi/iscsi_target_nego.c
@@ -356,6 +356,8 @@ static int iscsi_target_do_tx_login_io(struct iscsit_conn *conn, struct iscsi_lo
 	if (conn->conn_transport->iscsit_put_login_tx(conn, login,
 					login->rsp_length + padding) < 0)
 		goto err;
+	if (login->login_complete)
+		conn->exp_statsn = conn->stat_sn;
 
 	login->rsp_length		= 0;
 
