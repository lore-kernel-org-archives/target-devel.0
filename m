Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795967576;
	b=JilhCi0e2upYK8fjJDBtzBO53zK0bOGpwJ4MhkkWDFJNwJLnewwksYKljSOIRXEcxYIK
	 gYkX0frpJ31rZDGhLsufCygwEXTgK75m8g5reieP9+r1J4XN6gzf/gn3jVqv+4Kab9Wy/
	 sEF2/olRkiz20guNfQfVnSEwuFJRy7mONL3qYyYRqVbbtjdSCJJqlR9A9yqEkZh4KnGxu
	 INiw1M6zUURsObGcDUuCuWuaiw40P5Yg/JJ1yougUh6q0I8RZDw5Gu/qbeYpLrlyAtr9z
	 CApkYCHh5FciU2o+UcxxLYSbgkkSuv/DZ4ZoEaBMPS+PaAn0r156kUbU03yfiz6B0qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795967576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xapLrfcD9QDi80ig8syPbeL5IhLmCRiTq1nAER6OjR4=;
	b=JKAAi+K6AvOGTz4xIf8s+AXvOcg9iuaSRXqRVifEokpZJg1D/Z7BSmr5IfCyNUJrDu3h
	 5zvSo4GU+W4TQtHNKDVy0BjPEUOV3xKG7FOqYJJ3De6AV6qsFoAUYh9BMUwp0a5z+3Zle
	 uYbmUMNx3wQb7b2Bu+Dz+Sp22B8mEqzfls/my3Fu53uj8rws0dd+Wv9AhTg4ZGHojYki6
	 9SWP6pbEVkq75DN9OGdrE8vgvwWN67RfcLpLlmnKnz3as/OiZT5OyhH5cVKo/vqtcj3sg
	 /ZrysnjoTMWtkw9csf1iJcUaqvb9I85Ay986fMQUpDtmkhzeCno6YorzZDIT5ztZHHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Kn7+VqxV;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB44D606A323
	for <target-devel@vger.kernel.org>; Sun, 29 Nov 2026 15:52:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB44D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Kn7+VqxV
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94959217274so1000941185a.0
        for <target-devel@vger.kernel.org>; Sun, 29 Nov 2026 07:52:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1795967575; x=1796572375; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xapLrfcD9QDi80ig8syPbeL5IhLmCRiTq1nAER6OjR4=;
        b=Kn7+VqxVga8mI8ck1XBi22EGTn63iWOY5dPfIOx12EoC/fUvYSsJIXoRLCAruAzQ3d
         CHliICVJLG7sviFiLm4WujS5Zs8L3ClX52SFwRGd176IUudwFRENZA5oPpMxd0fLNQ8F
         xwT3qG0ky4KEOeOszQ/3nX0Mm9tdRRAobWXojHnuKyW6EsMryJfj9SnGjAAoECxHFg24
         rxNSBcGOy9m/2OtdYEwCepZMb/RJc0rdgAT1g/kSNgQ64A3K5jZpDo2DotN6UFxbco+W
         jm/oSzQ3tP5vV6zLoGrPChwW/Gxc0WnjzDP2amGOPQ57syaanFLw1gYyyMf6pDSBi+vf
         BiGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795967575; x=1796572375;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xapLrfcD9QDi80ig8syPbeL5IhLmCRiTq1nAER6OjR4=;
        b=ApEPO8EKieVgH0kxzW4RWB4SNySXerFOTKgF2ZvbNV/lSEFwknoSAQrcrwhSkJAvo8
         9fFCq/0OaNdwPiemz+2BNqspFL2UT7Qm6x8Zf+DMeLiV3PSX8wA34sXFQSgeZrQtVQ2O
         o1dVXMaTRl3EaFMM472jSkVUDrpkkIYRDMY9TLsID6qs3s/UZxWIokongB6fJxxBrqnW
         41YLrx5cWByvUS9I7jUZRIg1YlvEJSfgLOHCJrYzJsVy7g3Yv+3JMLXEw21GkqSMDiFr
         7KhgkdGugpVyCE2gpizS1iiWPLAz/UErbVN7iYOwBlEhUsEAD1g9R5/0t1MazGQ3/mKb
         XwjA==
X-Forwarded-Encrypted: i=1; AL+hErFrwGfAxHkmuvuqcZfnH+W166j82WaIIbqwR3ZuzbNzaLmuSr9KCqqG3QjvV8x2rC0mlA9ipiAWAL0M7mI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8N5CR8gzpj0fFgKzvaMoiGbH0Aj0iEHj5PLGjZRspLhxqT/cB1
	Z4btZmt/SIYqiudhi1ltCkRo9v0uCfyn0I7N9d7ttikt8nw03ve/44x67h9G2zaPU0M=
X-Gm-Gg: AZFdTZcEWFjv6dM+v8mpoIIweMfyBoil08zIUI9l1Own1/7hk74J8GxiMoFcLN0+TIG
	cYA2lJqwYs2L/V2rZPDM5irY+PcHLajmgaQfiSwgYt2IcP1OxS2pG0PJ86lz8uVjhzZQRlqmp+T
	ZF1os5gTMi5TUHBdKLGwO4t0yQFJN3/xRWH94HiCu7D4oIVVUeRO8tRemr+J3MiULrfiQIP2paL
	iAJ/709x9pgaYLzpBDm+Lhq8VlM+yPrW7Ang2wKrx+pwzS6b3CPin3925P1tNJ8fChPvxsk+RG6
	YENwsbCbQfP62nAOAt+loB7n1RH6TIL/6Xml3zOaY4M+pv8klb969iyZBeRimN9BdK1JkYerke9
	gXGiy1mt8IpJ3oVljPd3+o+AzT/7o3OcMWuq7ll5RhkPAs1fYKUUGObZVOBwHzRVCuiWOHgVKy5
	fx5buTwHHoqC8U6psaZPDUBLMCYNmdO9ObPerTxBwkD8QwVPVh9rC7iDk5Sw6ukK3BdOy7Lma8f
	VAS4WF5JnhrLujx1Ec3+8gf8Hy5cFL2QBlXlz/GuknivU66nR8kj/bT+Zy0zkg0rm52pNmPQlCI
	5xeEghGUjXP2md9JtEUiN0g3vmRj58kd6vCQrAby2V/xt3HFozBUXJ/0mIJr0ZdPtj+X8FZN7Oj
	PIr0YFMQeUKFYoiAPOE+t3yE=
X-Received: by 2002:a05:620a:1332:b0:949:402b:f1b3 with SMTP id af79cd13be357-949bab3e8f5mr4858569985a.70.1795967574532;
        Sun, 29 Nov 2026 07:52:54 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:3c29:a645:a023:b4a7])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb34a8d3sm2330569585a.10.2026.11.29.07.52.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 07:52:54 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v3 scsi-fixes 2/2] scsi: target: iscsi: Fix UAF on an immediate data digest error
Date: Sun, 29 Nov 2026 10:52:52 -0500
Message-ID: <20261129155252.2217-2-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129155252.2217-1-bugs@stellman-greene.com>
References: <20261129001755.78909-1-bugs@stellman-greene.com>
 <20261129155252.2217-1-bugs@stellman-greene.com>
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

At ErrorRecoveryLevel >= 1, when the DataDigest of a command's immediate
data doesn't match, iscsit_handle_immediate_data() calls
iscsit_reject_cmd(), which queues the command on the response queue as
ISTATE_SEND_REJECT with the Reject header in cmd->buf_ptr.
iscsit_get_immediate_data() then also queues the command on the
immediate queue as ISTATE_REMOVE. The TX thread services the immediate
queue first, so iscsit_free_cmd() frees cmd->buf_ptr before the Reject
is sent:

  BUG: KASAN: slab-use-after-free in _copy_from_iter+0x770/0x10d0
  Read of size 48 at addr ffff0000e43f4b00 by task iscsi_ttx/376
   iscsit_xmit_pdu+0x62c/0xbb8
   iscsit_response_queue+0xa84/0x1340
  Allocated by task 377:
   kmemdup_noprof+0x34/0x60
   iscsit_add_reject_from_cmd.isra.0+0xc4/0x2e0
  Freed by task 376:
   iscsit_release_cmd+0xbc/0x2c8
   iscsit_free_cmd+0x80/0x14c
   iscsit_immediate_queue+0x104/0x8ac

Before commit ba159914086f ("iscsi-target: Fix iscsit_add_reject* usage
for iser"), iscsit_add_reject_from_cmd() waited on cmd->reject_comp
until the Reject had been sent. That commit removed the wait.

Send the Reject with iscsit_add_reject(), which copies the header into a
separate command, and free the failed WRITE directly, as the
ISTATE_REMOVE handler does, instead of queueing it. This changes
existing behaviour: the failed WRITE is now freed by the RX thread
before it reads the next PDU, and the Reject is sent from its own
command. The connection stays up after this Reject, so this relies on
the previous patch giving it reserved tags. The cxgbit code has the
same paths and gets the same change.

Tested on arm64 QEMU with KASAN, iSCSI over TCP on loopback, ERL=1,
DataDigest=CRC32C and InitialR2T=No. Without this patch KASAN reported
the above. With it the Reject (reason Data Digest Error) was sent, and
there was no KASAN or refcount warning when the Reject was acknowledged,
when a Logout left it unacknowledged (also with a test-only 100 ms delay
added to connection cleanup), or when the initiator dropped the
connection. When the rejected WRITE had F=0, a Data-Out sent for its ITT
was dumped as an unknown ITT. The cxgbit change was compile-tested only.

The issue was found by Claude Opus 5.5 and Claude Haiku 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex) and this changelog with
Claude Opus 5.5, and both were reviewed by me.

Fixes: ba159914086f ("iscsi-target: Fix iscsit_add_reject* usage for iser")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v3: Code unchanged from v2. Sashiko's review of v2 pointed out that
the Reject from iscsit_add_reject() has ITT and TTT 0 while the
connection stays up. With a test-only 100 ms TX delay, v2 gave a KASAN
slab-use-after-free on the Reject header when a NOP-Out with TTT 0
followed the bad WRITE; with 1/2 applied it didn't. 1/2 reserves the
tags.
v2: https://lore.kernel.org/target-devel/20261129001755.78909-1-bugs@stellman-greene.com/
v1: https://lore.kernel.org/target-devel/20261128191722.30110-1-bugs@stellman-greene.com/

A reproducer is available on request.

 drivers/target/iscsi/cxgbit/cxgbit_target.c | 13 ++++++++-----
 drivers/target/iscsi/iscsi_target.c         | 17 ++++++++++-------
 2 files changed, 18 insertions(+), 12 deletions(-)

diff --git a/drivers/target/iscsi/cxgbit/cxgbit_target.c b/drivers/target/iscsi/cxgbit/cxgbit_target.c
index 3698f2eb097e3..0b0a3cc3361f3 100644
--- a/drivers/target/iscsi/cxgbit/cxgbit_target.c
+++ b/drivers/target/iscsi/cxgbit/cxgbit_target.c
@@ -871,7 +871,7 @@ cxgbit_handle_immediate_data(struct iscsit_cmd *cmd, struct iscsi_scsi_req *hdr,
 			return IMMEDIATE_DATA_CANNOT_RECOVER;
 		}
 
-		iscsit_reject_cmd(cmd, ISCSI_REASON_DATA_DIGEST_ERROR,
+		iscsit_add_reject(conn, ISCSI_REASON_DATA_DIGEST_ERROR,
 				  (unsigned char *)hdr);
 		return IMMEDIATE_DATA_ERL1_CRC_FAILURE;
 	}
@@ -946,8 +946,8 @@ cxgbit_get_immediate_data(struct iscsit_cmd *cmd, struct iscsi_scsi_req *hdr,
 	} else if (immed_ret == IMMEDIATE_DATA_ERL1_CRC_FAILURE) {
 		/*
 		 * Immediate Data failed DataCRC and ERL>=1,
-		 * silently drop this PDU and let the initiator
-		 * plug the CmdSN gap.
+		 * reject this PDU and let the initiator plug the CmdSN gap.
+		 * The Reject uses a separate command, so this WRITE can be freed.
 		 *
 		 * FIXME: Send Unsolicited NOPIN with reserved
 		 * TTT here to help the initiator figure out
@@ -955,8 +955,11 @@ cxgbit_get_immediate_data(struct iscsit_cmd *cmd, struct iscsi_scsi_req *hdr,
 		 * intelligent enough to determine the missing
 		 * CmdSN and issue a retry to plug the sequence.
 		 */
-		cmd->i_state = ISTATE_REMOVE;
-		iscsit_add_cmd_to_immediate_queue(cmd, conn, cmd->i_state);
+		spin_lock_bh(&conn->cmd_lock);
+		list_del_init(&cmd->i_conn_node);
+		spin_unlock_bh(&conn->cmd_lock);
+		target_put_sess_cmd(&cmd->se_cmd);
+		iscsit_free_cmd(cmd, false);
 	} else /* immed_ret == IMMEDIATE_DATA_CANNOT_RECOVER */
 		return -1;
 
diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 359c66d1051ab..fafd3d31a2a5d 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -1360,8 +1360,8 @@ iscsit_get_immediate_data(struct iscsit_cmd *cmd, struct iscsi_scsi_req *hdr,
 	} else if (immed_ret == IMMEDIATE_DATA_ERL1_CRC_FAILURE) {
 		/*
 		 * Immediate Data failed DataCRC and ERL>=1,
-		 * silently drop this PDU and let the initiator
-		 * plug the CmdSN gap.
+		 * reject this PDU and let the initiator plug the CmdSN gap.
+		 * The Reject uses a separate command, so this WRITE can be freed.
 		 *
 		 * FIXME: Send Unsolicited NOPIN with reserved
 		 * TTT here to help the initiator figure out
@@ -1369,8 +1369,11 @@ iscsit_get_immediate_data(struct iscsit_cmd *cmd, struct iscsi_scsi_req *hdr,
 		 * intelligent enough to determine the missing
 		 * CmdSN and issue a retry to plug the sequence.
 		 */
-		cmd->i_state = ISTATE_REMOVE;
-		iscsit_add_cmd_to_immediate_queue(cmd, cmd->conn, cmd->i_state);
+		spin_lock_bh(&cmd->conn->cmd_lock);
+		list_del_init(&cmd->i_conn_node);
+		spin_unlock_bh(&cmd->conn->cmd_lock);
+		target_put_sess_cmd(&cmd->se_cmd);
+		iscsit_free_cmd(cmd, false);
 	} else /* immed_ret == IMMEDIATE_DATA_CANNOT_RECOVER */
 		return -1;
 
@@ -2656,9 +2659,9 @@ static int iscsit_handle_immediate_data(
 						(unsigned char *)hdr);
 				return IMMEDIATE_DATA_CANNOT_RECOVER;
 			} else {
-				iscsit_reject_cmd(cmd,
-						ISCSI_REASON_DATA_DIGEST_ERROR,
-						(unsigned char *)hdr);
+				iscsit_add_reject(conn,
+						  ISCSI_REASON_DATA_DIGEST_ERROR,
+						  (unsigned char *)hdr);
 				return IMMEDIATE_DATA_ERL1_CRC_FAILURE;
 			}
 		} else {
