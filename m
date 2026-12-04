Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363273;
	b=iXV/g31MiJsrl7BGK1i7+dyvjlxezHu70y+SKfB8XZXWnDVkl2Wd1sEh3C2bS59MrwSe
	 +wbAIK+vp+VMKVEJogdg4Mw1iserOtCAo2M2Iwq6lgixqrAsFeZ9MelLKFzOvV+tdVhDV
	 ECt+co0UnGOgh2lXiHSbFo3T8xWoMspvhRSGFDKe6E1pDFZBX/NSRMNwFwwrGeCR2CYhq
	 zZWYUMtEgQwMaRACtUroYXuqdsn3FFWuWAggVv5aUVnp0KUF9vxQ7vryKcL790yDzImZU
	 ANa1JNA6t/Yc7XIxrKUnO2816nU3nfqlTtYo0wcA1mhdPk/Sh7SFTyT9pt2NAa6HaNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=inl9Ada8erZJmzlMf4CoeC2gcpLBQW8zy/naqRqEloA=;
	b=IC7e3iM9oSDRLoJ4OmRFeqrvjrJ813yLlxbhXRtmjzUEaqNhUcYpiTFuwh9Pbo43JHd1
	 DASNdy57oJFh9HUml6xHIgIRm5Uutu1D5BbEeZX3t9tXkSw1+7bLmMI8Sl4+zWGifbWuI
	 xisPYREy9W0YF4rxi3x1frpqt3MOejtTi0L9tn3ReaSP35Cox/DOiaxN6eVM21q09++t1
	 UyNEyeiGVpBsDI/X/lkbPQpYklhXlHF4sWyM/uVVkUZUvm7ZpuRX7r0alwLJL15Ciz/8c
	 xB/g8T6ZS1gLgYtyXkSSj+kGCSK9LjLrRFz8XWbi5ySrgoBadRozTRfiQTLfB77ouXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=djuyfjGj;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ECCE606A682
	for <target-devel@vger.kernel.org>; Fri,  4 Dec 2026 05:47:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ECCE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=djuyfjGj
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-9217fbf97fbso6264206d6.2
        for <target-devel@vger.kernel.org>; Thu, 03 Dec 2026 21:47:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796363271; x=1796968071; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=inl9Ada8erZJmzlMf4CoeC2gcpLBQW8zy/naqRqEloA=;
        b=djuyfjGjwJyI7yn0WEjzm2L/pJQVbjODcUsercWX2ezvTgnpy7eVJleqOGLf3BZ7/I
         E3/rkDMI3om82WABzH2nzY9inmWDC1lCgAZW3TgOCOAUP3E7RNHmLf6PzGrs7QxppYxa
         KdcubzQz5xcMn+CO6uuGSfhVkmshhp4o7SvmdAJHOTrOUDhI6G+58RehAHjpEunH/MVU
         lFpGN2VEPdN3YfmoD7D10yS9ZFvTvfhqc0/sCYjrDXc4pPGCdgieufSWvfkjYeGOGWSh
         fl6CUtEyIv0/eZnnXN3AJSh8Ei63NRBM/l5Ex1fk7KLjep7WXYm1TrfaSaoP57FxpKSZ
         7htg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363271; x=1796968071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=inl9Ada8erZJmzlMf4CoeC2gcpLBQW8zy/naqRqEloA=;
        b=Oya5h+dOk8e8o9kxuBKu01QJ6W2QJVYWUpo6z9DMGRrn7x4plIjfxVshAmF5tn+NG+
         iTpa8FUvttB3IBiKaU6MJyQtutJv6Etk3DkrZMp3HyCEcSrdmBFDdKeQQdW0K+fc8ZW7
         H/qysn3YbRtwLZapCSBZG/Tkvw8tVQaADyiucpN2NlpMlOcWH/E8mM8KEf2ajYGuhmxM
         Ax9sc/bd6fWYUyzY8rxHJBxJ0bGiED5md17Upng2vIAIN7OKuz8gW+tnQtqB0f8LiJCd
         kCIaAZJxX/bcgexEsl5Sv086LEU+UndGOBmcLlZ6i7ueLVBwH4Lt6Wz6EpoUj7Vx0OR/
         ghcw==
X-Forwarded-Encrypted: i=1; AL+hErHAdKmjeDb1sdrquemTgwag24srmmwUKLguH59izUjkllA4QtEfJuQGuVRNly7BhQNNicsU97/lAOu7SWU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+e4/iBLYORVJCrCOOzS/U5weq+bm4ovUJVBDSoJ7CYr9IWctI
	GtWl9tD8vfLPf1fhos3EHKSifA9tEfAGy55w1KbrTX0Yd2i4HHVkmDMnbeYc97JcwTU9RjR08KV
	MJGLpkrM=
X-Gm-Gg: AZFdTZe86tJOKPwqaACY0g+Vc02lr60wRuIXCrYCMjNmlqkG8ITZtOUZUpt15oF+2DC
	EbXN89KqpyWI3m2Zd8bZh015S8DdDBV2/xP5Kmv7M3fst7Dx27vwalGPOLbp8qPQWW19fUqXdpj
	4fRE+G15d+Quhhv9AAUyaxO3KReaLK9clsNxY1gdVjrPdS270a+QLde4SVBs6PlhW6Cdv2BIFQK
	9Kr9ePFle1w/DoGn7wF5ccKsYmmVNy2O1KWLFAZjijhFfJ/V3o4896ScFGfn61E6+xo1SroeDnJ
	VL2xlZr59saWibHlzoLQHCx1AXyny9FHYdZucAvyYWGt6CE3Hcn+4TRTZKJk8D6hF8PtO4DvxPG
	znY0jP37+tt5MznQtwc9Gg7LXVz9OOgKJBqhAU7v8N5Ktg4u4BuoGFmKnm6wQ95bFe8JageEefL
	G1zUnRQ7BNEK9cYaLjdqaEO7eCex2ZQGuPHpbdd/oWCuMgEmh0WCDgbviyKEHg2ir+7OXDWZO4K
	FodCj56eqXdWlZVxdKhBviA51qDmENONcF8/MdP6sT+x5jXb1Ucm5fvnFKO9FUZjnkp4uqTbpPj
	GamENyOxEPwB162PqzrFk4Mm11UkBQ59WQe6IXPRqOOWVrp0zREVwzwIujB9FbjyX2mJv3Wdhwo
	=
X-Received: by 2002:a05:6214:3214:b0:920:fc07:1e4d with SMTP id 6a1803df08f44-921e247a890mr12693226d6.43.1796363271564;
        Thu, 03 Dec 2026 21:47:51 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:62:766c:1c4a:276e])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05627a5sm14788926d6.10.2026.12.03.21.47.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 21:47:51 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Ziheng Wei <zihengw03@163.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v3 scsi-fixes 3/3] scsi: target: iscsi: Bound Status SNACKs to unacknowledged StatSNs
Date: Fri,  4 Dec 2026 00:47:48 -0500
Message-ID: <20261204054748.45560-4-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204054748.45560-1-bugs@stellman-greene.com>
References: <20261204054748.45560-1-bugs@stellman-greene.com>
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

iscsit_handle_status_snack() resends every StatSN in the requested range
without checking that it was sent and is unacknowledged. Its plain < and >
comparisons break across the 2^32 wrap, conn->exp_statsn is unset at login,
iscsit_ack_from_expstatsn() accepts an ExpStatSN that moves back or past
StatSN, and cmd_lock is dropped before i_state is checked, so a response
still being sent can be queued again.

Reject requests outside the unacknowledged StatSN window, set ExpStatSN at
login, ignore an ExpStatSN that moves back or past StatSN, and queue only
ISTATE_SENT_STATUS commands under cmd_lock. This changes existing behavior:
those requests now get a Protocol Error Reject, and responses in other
states aren't resent.

The issue was found by Claude Opus 5.5, Claude Sonnet 5.5 and Claude
Haiku 5.5 running Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix and this changelog were drafted with OpenAI GPT-6 (Codex) and
reviewed by me.

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v3: no code change.
v2: https://lore.kernel.org/r/20261202165734.51018-4-bugs@stellman-greene.com
v1: https://lore.kernel.org/r/20261130062812.56660-4-bugs@stellman-greene.com

Tested on 7.4-rc5 with this series (arm64 QEMU/HVF, KASAN, ERL=1, no
CHAP, 3 second reply timeout in the test peer): SNACKs for a Login
Response StatSN, and for an acknowledged StatSN after ExpStatSN was
moved back, got a Reject (reason 0x04) and BegRun 0 with RunLength 0
right after login got no reply; v1 gave no reply to the first two and
sent a Reject for the third.
A reproducer is available on request.

 drivers/target/iscsi/iscsi_target.c      |  5 ++-
 drivers/target/iscsi/iscsi_target_erl1.c | 54 +++++++++++++-----------
 drivers/target/iscsi/iscsi_target_erl1.h |  5 ++-
 drivers/target/iscsi/iscsi_target_nego.c |  2 +
 4 files changed, 39 insertions(+), 27 deletions(-)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 780adb06970e6..15810de53e24f 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -962,6 +962,9 @@ static void iscsit_ack_from_expstatsn(struct iscsit_conn *conn, u32 exp_statsn)
 	LIST_HEAD(ack_list);
 	struct iscsit_cmd *cmd, *cmd_p;
 
+	if (iscsi_sna_lt(exp_statsn, conn->exp_statsn) ||
+	    iscsi_sna_gt(exp_statsn, READ_ONCE(conn->stat_sn)))
+		return;
 	conn->exp_statsn = exp_statsn;
 
 	if (conn->sess->sess_ops->RDMAExtensions)
@@ -2558,7 +2561,7 @@ int iscsit_handle_snack(
 			be32_to_cpu(hdr->begrun),
 			be32_to_cpu(hdr->runlength));
 	case ISCSI_FLAG_SNACK_TYPE_STATUS:
-		return iscsit_handle_status_snack(conn, hdr->itt,
+		return iscsit_handle_status_snack(conn, buf, hdr->itt,
 			be32_to_cpu(hdr->ttt),
 			be32_to_cpu(hdr->begrun), be32_to_cpu(hdr->runlength));
 	case ISCSI_FLAG_SNACK_TYPE_DATA_ACK:
diff --git a/drivers/target/iscsi/iscsi_target_erl1.c b/drivers/target/iscsi/iscsi_target_erl1.c
index 3562e9ad5e4c8..bf7d7dcf2e334 100644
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
+		return iscsit_add_reject_keep_conn(conn,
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
index 12472eefe5598..81e7f7ad6f93f 100644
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
index ccd468e26fb92..be79f0f9bfa02 100644
--- a/drivers/target/iscsi/iscsi_target_nego.c
+++ b/drivers/target/iscsi/iscsi_target_nego.c
@@ -356,6 +356,8 @@ static int iscsi_target_do_tx_login_io(struct iscsit_conn *conn, struct iscsi_lo
 	if (conn->conn_transport->iscsit_put_login_tx(conn, login,
 					login->rsp_length + padding) < 0)
 		goto err;
+	if (login->login_complete)
+		conn->exp_statsn = conn->stat_sn;
 
 	login->rsp_length		= 0;
 
-- 
2.53.0

