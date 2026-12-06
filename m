Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796574764;
	b=YCtz/hbuEIRFqiR82U2sdajEaJd3l9hVi8npg761HyXpy1IpPMcP1CKVQX7kTM/2fkIP
	 skm1ZOxKYV+ZucktT1QSvTplceaCwXEOFqY2lM08s++UIvDUf/oHM3/BLDP4aA70R31s9
	 AHW8moElZorI+XK63c6X+Ep29tzXvnMpcC9zzDMcmqt34vf7TcIXNtkODWZFpWVW8I/Q2
	 8om8bXRDO0bZZHCPY+ahd6+dR4Ig4EHPkf6Yuurk8KjAipUAr3hEQsIkEeQhHFSBKns82
	 GIyP4uEGBhvpY9uqKIRXMuxkGxJnQcyD/u7WPxdZTB22fhc0u/JaPctcSmJbl+46q7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CpBP9u2nP9TuD2vET26W2bW8r1y7CYUMpdmt+uASVuY=;
	b=lmR6Fsvtpmws2Y1wYgNpTYcXHKuQQ5WoKVk0ZEOsE583Hsxe5/WDPIuVmKJ02iv5DS9x
	 O9YinG/6Kb8RydoZCsKOzuQ7PRTS+Pf+IAn2XukFNvrr4ApXgb8RubqPNtJje66To8iDg
	 jZg/r0aCB3cKpQTO5GzQ6Vt7waHSZMrZbeROuPfvTM8tUhQNSNj9OS6f+bOsLa5oEN7Tp
	 KWIkcWjZBrLyba8cCBmMQkZcaeKv0PTUK9Xcx0tzPP64Ob2OasLfvFMVmuEaIHLlfO/Lz
	 Zlx6lRQtPllylVJEBRQz4IoKEKRhQHyBMEKPeV/XgtYWCnNBmK7T6TDB/rFT5uoU80Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QaR8beOQ;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFF8B606A33E
	for <target-devel@vger.kernel.org>; Sun,  6 Dec 2026 16:32:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFF8B606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QaR8beOQ
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94a7badcc59so252845185a.2
        for <target-devel@vger.kernel.org>; Sun, 06 Dec 2026 08:32:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796574763; x=1797179563; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CpBP9u2nP9TuD2vET26W2bW8r1y7CYUMpdmt+uASVuY=;
        b=QaR8beOQMTcewRUpBgzlH66bA1tL3P0DBzqekTE4my3e8+pAdYQ4fXhMtzNvr6smKE
         GWHrE4uhYL5Pj3fPj801f3wCM9oWsDXtKs2rfFPXmMQYVGlSgNNyNL+Z3eFJT8Vvqn0E
         ywsgf6iai+9B5cozcUYgdxWHjw8cpkTD+barBanQBgLY12Szz5CqtIcNVul4N/4QuMCe
         8ZCFsTzEXrm5unPF3C4N2D/U/bkLMMtueEV+tZItcRl53cVWNRH5/I2OwzipCZLQroCD
         f7IR5P9YsRF6Bld8BJOADwoHX4t6VbUh/TNI4zPkf0gsrCm/LgREucX73ha7DLYR4kO7
         EnBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796574763; x=1797179563;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CpBP9u2nP9TuD2vET26W2bW8r1y7CYUMpdmt+uASVuY=;
        b=WFJN9M/pGmEOpyG0wK3LKOi2u4ONY8g8q/4FB5Mq5DGI89NgZcarDYC7Y/TpZU0C9L
         EZ9X15CvonXdrc4V7sHszKys/34a4qDx1LJw5S/SW4cI5BvAyPA3mmIkq7DCvXHX7tW+
         wzovHYmLMHw8PmYwxXIFPeLnPwRJQu0lHntpeuXNeGsTWslW2xrRPOuMUN91QMMe0Eqy
         e5fS1KtoT+QKb+RO7qeWTzUJrLilYnSWUxumUgATv/9SHQEkAYzg8wjkhQEusUYDVNp9
         lZyzJvtaRZIo9JMesCo/a4ppmz+MzRw5jrR4xN85iYDVYf4nmg1AL9oQP3ggVdJtDdGl
         hdgw==
X-Forwarded-Encrypted: i=1; AL+hErHg5ZU8u+6R3K5E/ge/I3e6IqJiPIZct8eQMpCzYRbrCR4swjMUuz4n+OhHlaFzb2hARxglG/UZ8IIJydQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8IlAIEGO98f8BAokDGEQ9XobJxAoFGuUj70B0YAf4ohn8iJnPa
	BRQiIP9jvEQHc3adjlh+ml7lWQSgq3Y28YCGBxX4hP3whYq/EXmcw2h1O5FYC8RjYwq2odA7Iek
	lAvHeXC8=
X-Gm-Gg: AZFdTZf7oLxX7+CT0vq1det1tAEUjVD7nQDKrmJXfCutbS/osMRymP20WaTyGejFnuK
	buGc/pflMxmJXk9CLhsxq2itHzZ59gEkerENTIylCH/UAHIMqtrpG7f8eE3dpBjJFpWVIaF97ME
	LTB4WDYcYpFpDWhq/1Esq+ulBy4I9pYdogIVzu4lZ8Xw0l1mY0x7W2SWOwB/bvhFw1iIXhsggtt
	nDnx5ghUlHAmkAhmtSMo79/Kl1je71UokjMGXZSCwSnHDelksTgfe6gRJAiugRhEM4cstsrdkNa
	KaxpNlrY5AWJsTrHgTK6e4TXN5Sav9gL7AdxI7P8NPwE0LagHweWL+EcwL49tI/G0XS77Zn6C51
	s2/8EkbP5pbtJ3v33YvTaFSkkJygilAiiykb7i4eKfMbTJkwxPbLRzAZHQUDZJpHHpGDouLpuQ6
	OOo4wz8Y+Xd2sssoNZmt5FuzhdGebCAba+agY9hp9rf8Ch55jOtqImWfwIjkHq1fbkHQl/1OIJx
	LiJ8QjhwBz3P/CstBPV8UJHRAtOWTYclHcJmd27eJ1phP1G1oOxqPs9vhUc4jjZO8FhrU3UAPrt
	3jylrsqZSauCItfIdH1Ec0WnmYkmtkJoM9qsEj6QsK9YFMsh4CmgZgSEoXFzSef9LDZLe2UCpBx
	L2iesrB8A0Ychp4U0qcCWBe4=
X-Received: by 2002:a05:620a:472b:b0:94a:5dbf:ce63 with SMTP id af79cd13be357-94a827e33d6mr1143590085a.19.1796574762800;
        Sun, 06 Dec 2026 08:32:42 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:a0a9:e75f:a076:a29c])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e057db21sm70843306d6.18.2026.12.06.08.32.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 08:32:42 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Ziheng Wei <zihengw03@163.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v5 scsi-fixes 3/3] scsi: target: iscsi: Bound Status SNACKs to unacknowledged StatSNs
Date: Sun,  6 Dec 2026 11:32:39 -0500
Message-ID: <20261206163240.88044-4-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206163240.88044-1-bugs@stellman-greene.com>
References: <20261206163240.88044-1-bugs@stellman-greene.com>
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
StatSNs, and stale ExpStatSN can move the window back. Initialize
ExpStatSN, ignore an ExpStatSN outside the sent window, bound the range,
and queue only sent statuses under cmd_lock. An out-of-window Status
SNACK now closes the connection; before, it got no reply. A BegRun of 0
with a nonzero RunLength now means StatSN 0 instead of ExpStatSN.

The issue was found by Claude Opus 5.5, Claude Sonnet 5.5 and Claude
Haiku 5.5 running Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), this changelog with
OpenAI GPT-6 (Codex) and Claude Opus 5.5, and both were reviewed by me.

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v5: Return without closing on a Status SNACK with BegRun at the next
StatSN and RunLength 0, matching head.
v4: https://lore.kernel.org/r/20261204184320.71059-4-bugs@stellman-greene.com
v3: https://lore.kernel.org/r/20261204054748.45560-4-bugs@stellman-greene.com
v2: https://lore.kernel.org/r/20261202165734.51018-4-bugs@stellman-greene.com
v1: https://lore.kernel.org/r/20261130062812.56660-4-bugs@stellman-greene.com

Tested on Linux 7.4-rc5 plus the two prerequisites in arm64 QEMU/HVF
with generic KASAN and ERL=1: an out-of-window Status SNACK closed the
connection, a valid one was retransmitted, and a Status SNACK with
BegRun at the next StatSN and RunLength 0 got no PDU within three
seconds, with and without an unacknowledged status, and the next NOP
was answered.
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
index 5d59f409b225..d8b91db0eef3 100644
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
+	if (offset > sent || (runlength && runlength > sent - offset))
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
 
