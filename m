Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230657;
	b=EBn493HFp/VDOVdQKmbfm83JRdixG+Fo24NVF9nUeMl/LdmPxzkkurVREWzSleu2qrMY
	 PNxD0RPRPdPgxkx7cNRuvjDHFvuv5Lkl+9fWVK8gCtgV5yA1ga57hk/PE/eKIQVQupLh+
	 a/Or5HQw4TMVouRETYrhRR8YZcNI/owtYdpDy8yh1cL535xxC5U/P+bet1FZzwpiS/KUZ
	 90o44Jrrb0o+Cn0QtVa0n8K9Teghgc3D4UUbKV+PUzAir1sjle1ofcLzSIO3oqs2aLhA2
	 BshMarlbhpDG+vxxWiUIHlJNfFBJyWYuAWyfcZPh2rPE5rJERBXVLPLuevCS10Skk6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5Yd8atSFR7D/hmktjwmsFj3SF1qyML8crBLk8ovZAjk=;
	b=LJH1KOhhQukULg5pA9B4Y6eaEjq0Y5423nFy4xb3zNEXdXDHXT4F7GEvgyEca7OQr+HU
	 nAcC3yxBp84NgsGfC3Wm5+gZMZZRCGBAVloyMzx5yI+obyfc4UTA5K5oxxaiGMZFmemj0
	 61K59UVkL8tqAj/bb6Ax8szemquodW59XGLZJgl1W4x3sSUtKnMMtHxlvmFQAPinI7l9R
	 kt21b5Od/Ltw4NtZGyMR2xSVFzSJzMGM4HkZZj8RE1aDtEK818tdKU5+3TtFQi+efTIW1
	 rJhchIKn/QPbJbz3aYU0FO+U7iKV5AJps8H5od2zyGP6L/bMf9d550HuY9VaxDQ5YCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=S9xgDk91;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D589606A685
	for <target-devel@vger.kernel.org>; Wed,  2 Dec 2026 16:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D589606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=S9xgDk91
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94961bfe1a0so842955385a.3
        for <target-devel@vger.kernel.org>; Wed, 02 Dec 2026 08:57:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796230656; x=1796835456; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Yd8atSFR7D/hmktjwmsFj3SF1qyML8crBLk8ovZAjk=;
        b=S9xgDk91YisJLZ8Jw1s+a4wtMJa58vMwBrIutvS+6GpxlBb/arazAu4x2xpHXAemws
         1ynbnHggKiBHHuIFk7GxA+GKD6V/hdpTMQE5t3ekTTY+og+SX6HaP7m0/DOsVZSm3DvU
         i7FuoRBna0FHH0XCgtwWyA6xxUAfN5aq8SkOJSEm8EKypg7/mEe+JLj58RFcAPehYCPQ
         /bOUwraqY5F/NdbxK025dn9h2TRA4A/NbAq/BpAyXeSZYdBwrnfD3+HUS5UT1nWncMmf
         JBXnMwotDVyQNHDdXtTRxcP6uHT+eA0S99n/WIKFk1YukJxd6tYpjk8qVbhKn+QYHAMV
         KT+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230656; x=1796835456;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5Yd8atSFR7D/hmktjwmsFj3SF1qyML8crBLk8ovZAjk=;
        b=J7HvmRjyRbncq1WJBQt6m0kgWKkXysIziIWO91+6ZRWM6eKa5DxmoZiruQsPbPKkPK
         xJJvwuuEvAh4IoXFsIEnzWE7npjqhgbGWr8X81S+2slBD6/PiBZnolat1iMz0vl9BOTu
         9MiUESFWANVN7ahcaSCEWTtMvyGIucAIFXs2ek8vZ6+Ss3T2pamQ/tQB+Sf/fSDbduoB
         bqhIi/0WsYdzMTtLN9hf93rwT7AAuneRviW8K/MA+MkPUa2OejveiZDDe6C43Jo/TPDu
         7A9QZlnGTgHSdP80FoIy30m1d7onz4EVQEKHllFVa+vqdIjCsa1XZFNHyJ8a2IGTCsCW
         St5Q==
X-Forwarded-Encrypted: i=1; AL+hErFACMsPPbHM+he2v9X0hYDtOS92oxYPErCtMFn6S9UsoFm21OLTLZeO43YPgbDgSKbO7dkGGPOFA1Bk3sk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vMEy6Tq1qXRRTLUdSU6b0wW/CH9feAvF/Y+gvvFSE9TKasWLP
	3u4KdLy75KaUi++zphvLCycqvnClzzAiVNr2LMRCoxQ0di4WWP8XpQ+qLcQPtgarBXs=
X-Gm-Gg: AZFdTZewPY96PXZb/0W5buLKXhu+wsLzLvrXxfudSUEeW1IL4f4dCdaq+XDRkWMSi0H
	ntD5d4A7jNx16hoz5rpAvHPSzePJqDfGtAkkp8GPK8gbw1OYpMpe1RMGrbCtijcQop4PvHNX8zG
	B/4QxyQm/WSdzusGZxWnSViFGF8cS1UPCO85y2DYJjn5lQh3yZT5SmRwUf+urCYt/YmOk7Tbnmv
	UzNnGe0U2K7/uE5h69aNtetzO7BCm2PCAHeptKSGl3DLEQgWlaGbFjru7EuChOadWiD2qtM3GO1
	nAkA478Ome4wyFSC7M4u7ntQvEgmKF/4YxcWWboSw7j9CG7dQpZadjbMdayp6ZSHIUhO2GnZuNM
	WD+6CvrK88drJlXxjmOo2wbVVX48dtaMnovsEUtOvIbOAi379mBeGFZ3Bajv583ghP5ysKMw30Q
	REfrb6kOfb2wcHGpRvfeU/qtdiqnwk5bLBmLGgDu4o/ZbR1Zp12pHvtnfBx/JjoMgSsRFgZuVqp
	pMsKXhYYgLpQ9UsQrnoJdsp33UqES/5av5dE4+1I5GKNKxkCOxD6w9eZKci5CVquXcF8GC+/NKu
	7YJmCZFc0VGolbp5fPNbVvOBFYBhMLPOw0JdEnzHuKHAR8YThQp4xjLqwkcoFchlOFq5KyRIj+V
	Z
X-Received: by 2002:a05:620a:40cd:b0:949:5c62:e775 with SMTP id af79cd13be357-949ba9b991fmr8012507685a.15.1796230655716;
        Wed, 02 Dec 2026 08:57:35 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb40efc4sm3127063085a.36.2026.12.02.08.57.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 08:57:35 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Ziheng Wei <zihengw03@163.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v2 scsi-fixes 1/3] scsi: target: iscsi: Don't drop live command refs on SNACK Reject
Date: Wed,  2 Dec 2026 11:57:32 -0500
Message-ID: <20261202165734.51018-2-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202165734.51018-1-bugs@stellman-greene.com>
References: <20261202165734.51018-1-bugs@stellman-greene.com>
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

iscsit_handle_recovery_datain() and iscsit_handle_r2t_snack() call
iscsit_reject_cmd() on the live SCSI command that an out-of-range Data
or R2T SNACK names. That drops the command's reference while the
command is still in use, and returns -1, which closes the connection.
Freeing the command then underflows its refcount:

[   23.364112] ------------[ cut here ]------------
[   23.364117] refcount_t: underflow; use-after-free.
[   23.364126] WARNING: lib/refcount.c:37 at refcount_warn_saturate+0x110/0x1a0, CPU#0: iscsi_trx/501
[   23.365350] Modules linked in:
[   23.365548] CPU: 0 UID: 0 PID: 501 Comm: iscsi_trx Tainted: G        W           7.4.0-rc4 #1 PREEMPT(full)
[   23.366156] Tainted: [W]=WARN
[   23.366346] Hardware name: linux,dummy-virt (DT)
[   23.366634] pstate: 61400005 (nZCv daif +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
[   23.367060] pc : refcount_warn_saturate+0x110/0x1a0
[   23.367364] lr : refcount_warn_saturate+0x110/0x1a0
[   23.367679] sp : ffff800082c17ae0
[   23.367892] x29: ffff800082c17ae0 x28: ffff800082c17b00 x27: ffff0000ee3db000
[   23.368347] x26: ffff0000ed32a000 x25: ffff800082c17ce0 x24: ffff0000ee15ec00
[   23.368796] x23: dfff800000000000 x22: 0000000000000000 x21: ffff0000ee3db304
[   23.369262] x20: 0000000000000003 x19: ffff0000ee3db304 x18: 1ffff00010582eae
[   23.369710] x17: ffffbd0874ecf564 x16: 00000000f1f1f1f1 x15: 00000000f3f3f3f3
[   23.370212] x14: ffff700010582f3c x13: 0a2e656572662d72 x12: ffff77a10f045412
[   23.370684] x11: 1ffff7a10f045411 x10: ffff77a10f045411 x9 : dfff800000000000
[   23.371145] x8 : ffffbd087822a08b x7 : 0000000000000001 x6 : ffff77a10f045411
[   23.371603] x5 : ffffbd087822a088 x4 : ffff77a10f045412 x3 : 1fffe0001dbd0aa1
[   23.372068] x2 : 0000000000000000 x1 : 0000000000000000 x0 : ffff0000ede85500
[   23.372521] Call trace:
[   23.372685]  refcount_warn_saturate+0x110/0x1a0 (P)
[   23.373003]  transport_generic_free_cmd+0x2b0/0x2e0
[   23.373316]  iscsit_free_cmd+0x80/0x14c
[   23.373563]  iscsit_close_connection+0xd48/0x1848
[   23.373877]  iscsit_take_action_for_connection_exit+0x17c/0x314
[   23.374310]  iscsi_target_rx_thread+0x1e8/0x260
[   23.374607]  kthread+0x36c/0x420
[   23.374819]  ret_from_fork+0x10/0x20
[   23.375047] ---[ end trace 0000000000000000 ]---

Queue the Reject on a separate command with a new helper,
iscsit_add_reject_keep_conn(). This changes existing behavior: the
connection now stays open after these Rejects.

Fixes: 3e1c81a95f0d ("iscsi-target: Refactor RX PDU logic + export request PDU handling")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v2: no code change.
v1: https://lore.kernel.org/r/20261130062812.56660-2-bugs@stellman-greene.com

Tested on 7.4-rc5 with this series (arm64 QEMU/HVF, KASAN, ERL=1, no
CHAP): out-of-range Data and R2T SNACKs got a Reject (reason 0x09) and a
following NOP-Out was answered; in-range ones were retransmitted.
Found by OpenAI GPT-6 (Codex) while reproducing another iscsi-target
bug; the fix was drafted with OpenAI GPT-6 (Codex).
A reproducer is available on request.

 drivers/target/iscsi/iscsi_target.c      | 19 ++++++++++++++-----
 drivers/target/iscsi/iscsi_target.h      |  2 ++
 drivers/target/iscsi/iscsi_target_erl1.c | 16 +++++++++-------
 3 files changed, 25 insertions(+), 12 deletions(-)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index a8d44ac00abb6..91c95ee314d1f 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -784,10 +784,8 @@ static void __exit iscsi_target_cleanup_module(void)
 	kfree(iscsit_global);
 }
 
-int iscsit_add_reject(
-	struct iscsit_conn *conn,
-	u8 reason,
-	unsigned char *buf)
+static int iscsit_add_reject_common(struct iscsit_conn *conn, u8 reason,
+				    unsigned char *buf, bool keep_conn)
 {
 	struct iscsit_cmd *cmd;
 
@@ -814,10 +812,21 @@ int iscsit_add_reject(
 	cmd->i_state = ISTATE_SEND_REJECT;
 	iscsit_add_cmd_to_response_queue(cmd, conn, cmd->i_state);
 
-	return -1;
+	return keep_conn ? 0 : -1;
+}
+
+int iscsit_add_reject(struct iscsit_conn *conn, u8 reason, unsigned char *buf)
+{
+	return iscsit_add_reject_common(conn, reason, buf, false);
 }
 EXPORT_SYMBOL(iscsit_add_reject);
 
+int iscsit_add_reject_keep_conn(struct iscsit_conn *conn, u8 reason,
+				unsigned char *buf)
+{
+	return iscsit_add_reject_common(conn, reason, buf, true);
+}
+
 static int iscsit_add_reject_from_cmd(
 	struct iscsit_cmd *cmd,
 	u8 reason,
diff --git a/drivers/target/iscsi/iscsi_target.h b/drivers/target/iscsi/iscsi_target.h
index f4addae2aae45..6c31fbe58588e 100644
--- a/drivers/target/iscsi/iscsi_target.h
+++ b/drivers/target/iscsi/iscsi_target.h
@@ -30,6 +30,8 @@ extern int iscsit_reset_np_thread(struct iscsi_np *, struct iscsi_tpg_np *,
 				struct iscsi_portal_group *, bool);
 extern int iscsit_del_np(struct iscsi_np *);
 extern int iscsit_reject_cmd(struct iscsit_cmd *cmd, u8, unsigned char *);
+int iscsit_add_reject_keep_conn(struct iscsit_conn *conn, u8 reason,
+				unsigned char *buf);
 extern void iscsit_set_unsolicited_dataout(struct iscsit_cmd *);
 extern int iscsit_logout_closesession(struct iscsit_cmd *, struct iscsit_conn *);
 extern int iscsit_logout_closeconnection(struct iscsit_cmd *, struct iscsit_conn *);
diff --git a/drivers/target/iscsi/iscsi_target_erl1.c b/drivers/target/iscsi/iscsi_target_erl1.c
index 44b851e4a602d..312e0502b9f0e 100644
--- a/drivers/target/iscsi/iscsi_target_erl1.c
+++ b/drivers/target/iscsi/iscsi_target_erl1.c
@@ -129,7 +129,8 @@ static int iscsit_handle_r2t_snack(
 			" protocol error.\n", cmd->init_task_tag, begrun,
 			(begrun + runlength), cmd->acked_data_sn);
 
-		return iscsit_reject_cmd(cmd, ISCSI_REASON_PROTOCOL_ERROR, buf);
+		return iscsit_add_reject_keep_conn(cmd->conn,
+				ISCSI_REASON_PROTOCOL_ERROR, buf);
 	}
 
 	if (runlength) {
@@ -138,7 +139,7 @@ static int iscsit_handle_r2t_snack(
 			" with BegRun: 0x%08x, RunLength: 0x%08x, exceeds"
 			" current R2TSN: 0x%08x, protocol error.\n",
 			cmd->init_task_tag, begrun, runlength, cmd->r2t_sn);
-			return iscsit_reject_cmd(cmd,
+			return iscsit_add_reject_keep_conn(cmd->conn,
 					ISCSI_REASON_BOOKMARK_INVALID, buf);
 		}
 		last_r2tsn = (begrun + runlength);
@@ -398,7 +399,8 @@ static int iscsit_handle_recovery_datain(
 			" protocol error.\n", cmd->init_task_tag, begrun,
 			(begrun + runlength), cmd->acked_data_sn);
 
-		return iscsit_reject_cmd(cmd, ISCSI_REASON_PROTOCOL_ERROR, buf);
+		return iscsit_add_reject_keep_conn(conn,
+				ISCSI_REASON_PROTOCOL_ERROR, buf);
 	}
 
 	/*
@@ -409,14 +411,14 @@ static int iscsit_handle_recovery_datain(
 		pr_err("Initiator requesting BegRun: 0x%08x, RunLength"
 			": 0x%08x greater than maximum DataSN: 0x%08x.\n",
 				begrun, runlength, (cmd->data_sn - 1));
-		return iscsit_reject_cmd(cmd, ISCSI_REASON_BOOKMARK_INVALID,
-					 buf);
+		return iscsit_add_reject_keep_conn(conn,
+				ISCSI_REASON_BOOKMARK_INVALID, buf);
 	}
 
 	dr = iscsit_allocate_datain_req();
 	if (!dr)
-		return iscsit_reject_cmd(cmd, ISCSI_REASON_BOOKMARK_NO_RESOURCES,
-					 buf);
+		return iscsit_add_reject_keep_conn(conn,
+				ISCSI_REASON_BOOKMARK_NO_RESOURCES, buf);
 
 	dr->data_sn = dr->begrun = begrun;
 	dr->runlength = runlength;
-- 
2.53.0

