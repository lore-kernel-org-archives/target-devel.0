Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595423;
	b=zLJNsTWg+c4R52pitLAyfZ5MJK32tY4xuALBxLbjxTsK+RfzrbtGy6t6lHI9vtFkX5Gd
	 UHmNJI/R/5o10jwM9Tbu85UmWgCCgOROeJIAo4goXnzpfnYIwFAJBW+7zBxUXYu6cc4Lg
	 GQp0/Hkyk0O2anRq3kkqWUsBbjZz07N/ZzrBOrRJHTQqqHdvkFlKixx0/TuAQCPmkg8LZ
	 au3OPZkBEixdiell1Bp3VahXiSOWdB2hv5vQbHFGvIht5n+LXPULzdo4/OQIO2ubrPipQ
	 4bNUNbN+CKqGKzoo3u++GlgqLshfb4bFQ6QZPhtv+23PfaVQxOK+GKe4S7MB0ow30Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ajYOQBuLGT2fT/rlyCwJ+b3VldRtY3rzq6o3KWY6DNg=;
	b=inHBlPX7uUOWH7hTLiz7rlwP28baiTLaQIHjA/pIlAjE5FJS69l5JST5fiE2BT43Fhr2
	 VNQACXgHoOYV5+BwOQvjw/y4pC6gVEspRavWYioxyq/ILRatGJzuF/S+olKp8dbmJr2Mm
	 k/HT7pdnqb/z6vb+gjoyH6XVungKeScytcp6vsoW0Mllr+PXRITyjdq7jmGHV64qSVB9k
	 Prrw06vmRip3qrFYQwU1XTFDsQMpG4pbutF3E+9/5kHkO+DotnriekFh3Q5SWgqljXurQ
	 7kVKjElwpP0/cF/Aj0zZv7+lw6cdU5JFjjnqqisj182hTvQtDE7Bm2DsSOTISNjakEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zHS650Bn;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F9A6606A32D
	for <target-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:03:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F9A6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zHS650Bn
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so897206b3a.3
        for <target-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:03:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797595422; x=1798200222; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ajYOQBuLGT2fT/rlyCwJ+b3VldRtY3rzq6o3KWY6DNg=;
        b=zHS650BnJcz7brqPs8eYeqV6Jj04GKTQLLUyTMGsqJWq2dROy/xAZAfyTNw2ab2Yhm
         5TjBAO1mm2VXk29Tys/yVl93RM4JwkJHHuH6jWikVM5ZCPoniF3ye0Ddv8JOdMenSSaL
         BcCypp9G7V5l9J1QhuR5Qhn2STXAySf3z4NuzuWo9tEVoN98eucCmJTlDSF3KpbI/f20
         y1wYKxeysnhOQwtXy3uK9qzaXroM+djJMfSpYK0w87O1rp56ALo9s3Rl/Z070UwZMPRi
         K+vicOgfaIy3y45qtPM7Z1/PGZcrFAobSg2bRvLPgWxGSsgy2s7t8AyPNSqoUHj5Mq7/
         DtDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595422; x=1798200222;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ajYOQBuLGT2fT/rlyCwJ+b3VldRtY3rzq6o3KWY6DNg=;
        b=cchqfKFSQr6oeyXbaYomANwtMIMNpGhTexAoX2wr/nNDkiYf1Md+6q4qoWY5yWq4jS
         5D0GWBqXMFQWc/PJDhl36cqWWK0KPGkHigeqOnTL5C6J2yLNeODyQcd1RR1otvE/Wb5F
         VMDtOP4WwGVyhXDiFMSWMAMUe2ydpAmvr4atLjS/J2XHEqgWYz4orBuj7aPTJVQd0nRC
         0SX/E4HTBYRm38p35MkaHuzFx/svsFDLAjGTTpw17fNjVIYR17qBFi3oAmJnapYwAuJH
         bihW2McRzKcuE1zJtFnVRIV3KTPuYsydK/mkHAWijeTew5K0xdXqn/d7xAQt4nZXg4TA
         3QEQ==
X-Forwarded-Encrypted: i=1; AL+hErFNwt05K2xdXGHP08OpeWVTU+FC5clsd+dCCoyQd3Qud8VJ7YyGd2kXSkhD0PtBJmiR2wsRJF/JRmV0nUw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE84LqdQPKltUyOX3pnXEmqK7DsLOT6CSmwjgzuSdqWGJWNkd7t
	2N81yUb280a37QlARk4OFKQcRzUoOg1Ay4JrGFqKGPzyb9axMIqFU3ny3EIv/Zxs
X-Gm-Gg: AZFdTZd2Qb4trToxbhcpmYZFS0pmVB9c3tKTo7ghcAN2daYkJ+ITs1cbqrBDIfhpwwK
	2hyEKMCRuN/c8vOwfVZYLTFtlI8/rED4tYxlWOw0FgxS/iNrLN4MgKLFGch1bLOpWZ0DzOyX+eJ
	2jOQVXBGTd/cXIQafudPPYKVCKNnwpM9ukCSVP/uGOf4sBS9dILv4YIuzn+NOyhJyhaZhdzJ4Hn
	91isWVCstVAcdf4842ipXNXe70hY1hHW5p7lUYkSlutyGcefdEesQp35vUysULywiTrxlU3Diw6
	4voqK3TNoubL5JKFy9tVJlM+7yHd/131jDBlBNpfb/DZEXpk0nyiavsHeBuzpvN/x+eNhQND6u1
	S5vbNXAGExY4v5DMXG38iM6Fe72iGdmr1pWdVOGHSdRUn7OQMrcleGcry3b0S+lhfWYfpT9yLJY
	VWd29D10FLU7SVo/eowEgTxWuO2qWSY194JpyuqlW/sN6lQa5Ue6Xp5Cz3btKm6t0ULScjjf/1H
	0ByYDcoP/8TXTKMyYonmhKvElmitVhcEe6MqX1tJJYXRVbtl1ite45/Zv7V750BJ8oNgXX3OiZU
	M1RJevylcqRHQib6hm7QMK8km4m/Ut+cUPINiAF0AxdIHoTaM6Qwi7xrnzgCAfGrXGSmnGdwYH6
	p488pT7dm0c6kueDLj1wVwT6gC+GLgzubvLphGON3GlbUr96XDkXPD8Ap5k1h8boryl7wlxawdW
	K1onzOW+KQdcLqsn8I47UsmCpmcK6RbucUDgJOATiIzK8fyyT8ngOZPxRq4TJrzMX0FA==
X-Received: by 2002:a05:6a00:3d42:b0:8e2:78ae:80df with SMTP id d2e1a72fcca58-8f20e2cf997mr4056630b3a.1.1797595421683;
        Fri, 18 Dec 2026 04:03:41 -0800 (PST)
Received: from end ([113.199.229.162])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f235d4015csm1376791b3a.36.2026.12.18.04.03.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 04:03:41 -0800 (PST)
From: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH v3 1/3] scsi: target: xcopy: Fix use-after-free of pass-through commands on LUN reset
Date: Fri, 18 Dec 2026 23:03:32 +1100
Message-ID: <20261218120334.45074-1-sujaltuladhar1231@gmail.com>
X-Mailer: git-send-email 2.54.0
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

Since commit b92fcfcb687d ("scsi: target: use the stack for XCOPY
passthrough cmds") the READ(16) and WRITE(16) commands that EXTENDED
COPY issues internally live on the stack of target_xcopy_read_source()
and target_xcopy_write_destination(). They still go through
transport_generic_new_cmd(), so they sit on the device state list while
they run.

A LOGICAL UNIT RESET for that device, sent by any initiator with access
to it, finds such a command in core_tmr_drain_state_list(), marks it
aborted and takes a reference on it. With TAS enabled, the default, the
pass-through command then completes with TASK ABORTED status,
xcopy_pt_check_stop_free() wakes the XCOPY worker, and the worker drops
its own reference with transport_generic_free_cmd(se_cmd, 0) and
returns. The TMR worker still
holds a reference, and later calls list_del_init() and
target_put_cmd_and_wait() on a stack frame that is gone and has often
been reused by then:

  Unable to handle kernel paging request at virtual address 000000042543d951
  Internal error: Oops: 0000000096000044 [#1]  SMP
  Workqueue: events target_tmr_work
  pc : core_tmr_lun_reset+0x7b0/0xcd0
  Call trace:
   core_tmr_lun_reset+0x7b0/0xcd0 (P)
   target_tmr_work+0x260/0x37c
   process_one_work+0x5f0/0xcb8

core_tmr_lun_reset+0x7b0 is the list_del_init() in the inlined
core_tmr_drain_state_list(). PREEMPT AND ABORT drains the same list
and hits the same use-after-free.

Allocate the pass-through commands on the heap again, as before that
commit, and free them in xcopy_pt_release_cmd() when the last reference
is dropped. The XCOPY worker does not wait for that, so it cannot
deadlock with a reset that is waiting for the EXTENDED COPY command.
A reset still aborts a pass-through command that is in flight on the
reset device, and the copy then fails.

With TAS disabled, target_handle_abort() calls ->aborted_task()
without checking for it, and xcopy_pt_tfo has none, so aborting a
pass-through command jumps to a NULL function pointer. That has been
the case since ->aborted_task() was added. Add one that sets TASK
ABORTED status, so the XCOPY worker fails the copy in that case too.

The problem was found with Claude, an AI coding assistant, while
testing EXTENDED COPY together with task management functions on a
KASAN kernel. It also helped write the fix and this changelog.

Fixes: b92fcfcb687d ("scsi: target: use the stack for XCOPY passthrough cmds")
Fixes: 131e6abc674e ("target: Add TFO->abort_task for aborted task resources release")
Cc: stable@vger.kernel.org
Signed-off-by: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
---
v3: No changes.

v2: Allocate the pass-through commands on the heap instead of skipping
them in core_tmr_drain_state_list(), and add ->aborted_task(), following
the Sashiko review of v1. With v1 a reset of the other logical unit of
a copy no longer aborted the pass-through commands running there.
Chunks the XCOPY worker issues after a reset has completed are still
not stopped, since it does not check for a reset between chunks; this
patch does not change that.

Tested on v7.4-rc7 (arm64, KASAN and DEBUG_LIST) with fileio and iblock
backstores: about 4000 rounds of LOGICAL UNIT RESET racing EXTENDED
COPY (from another session and from the same session, with TAS on and
off) and 420 rounds of PREEMPT AND ABORT racing EXTENDED COPY, with no
reports and no hangs. Without the patch the reset test crashes within
the first few dozen rounds, the PREEMPT AND ABORT test within ten, and
with TAS off the first aborted pass-through command oopses. I can send
the reproducers off-list.

v2: https://lore.kernel.org/r/20261217013904.30066-1-sujaltuladhar1231@gmail.com
v1: https://lore.kernel.org/r/20261216155009.93582-1-sujaltuladhar1231@gmail.com

 drivers/target/target_core_xcopy.c | 48 ++++++++++++++++++++----------
 1 file changed, 32 insertions(+), 16 deletions(-)

diff --git a/drivers/target/target_core_xcopy.c b/drivers/target/target_core_xcopy.c
index 62d42944c07b..f5024672114d 100644
--- a/drivers/target/target_core_xcopy.c
+++ b/drivers/target/target_core_xcopy.c
@@ -418,8 +418,17 @@ static void xcopy_pt_release_cmd(struct se_cmd *se_cmd)
 	struct xcopy_pt_cmd *xpt_cmd = container_of(se_cmd,
 				struct xcopy_pt_cmd, se_cmd);
 
-	/* xpt_cmd is on the stack, nothing to free here */
-	pr_debug("xpt_cmd done: %p\n", xpt_cmd);
+	/*
+	 * This is the last reference. A LUN reset or PREEMPT AND ABORT can
+	 * still hold one after the XCOPY worker is done with the command.
+	 */
+	kfree(xpt_cmd);
+}
+
+static void xcopy_pt_aborted_task(struct se_cmd *se_cmd)
+{
+	/* Make target_xcopy_issue_pt_cmd() fail the copy when TAS is off. */
+	se_cmd->scsi_status = SAM_STAT_TASK_ABORTED;
 }
 
 static int xcopy_pt_check_stop_free(struct se_cmd *se_cmd)
@@ -450,6 +459,7 @@ static const struct target_core_fabric_ops xcopy_pt_tfo = {
 	.fabric_name		= "xcopy-pt",
 	.get_cmd_state		= xcopy_pt_get_cmd_state,
 	.release_cmd		= xcopy_pt_release_cmd,
+	.aborted_task		= xcopy_pt_aborted_task,
 	.check_stop_free	= xcopy_pt_check_stop_free,
 	.write_pending		= xcopy_pt_write_pending,
 	.queue_data_in		= xcopy_pt_queue_data_in,
@@ -574,15 +584,18 @@ static int target_xcopy_read_source(
 	sector_t src_lba,
 	u32 src_bytes)
 {
-	struct xcopy_pt_cmd xpt_cmd;
-	struct se_cmd *se_cmd = &xpt_cmd.se_cmd;
+	struct xcopy_pt_cmd *xpt_cmd;
+	struct se_cmd *se_cmd;
 	u32 transfer_length_block = src_bytes / src_dev->dev_attrib.block_size;
 	int rc;
 	unsigned char cdb[16];
 	bool remote_port = (xop->op_origin == XCOL_DEST_RECV_OP);
 
-	memset(&xpt_cmd, 0, sizeof(xpt_cmd));
-	init_completion(&xpt_cmd.xpt_passthrough_sem);
+	xpt_cmd = kzalloc_obj(struct xcopy_pt_cmd);
+	if (!xpt_cmd)
+		return -ENOMEM;
+	init_completion(&xpt_cmd->xpt_passthrough_sem);
+	se_cmd = &xpt_cmd->se_cmd;
 
 	memset(&cdb[0], 0, 16);
 	cdb[0] = READ_16;
@@ -592,9 +605,9 @@ static int target_xcopy_read_source(
 		(unsigned long long)src_lba, transfer_length_block, src_bytes);
 
 	__target_init_cmd(se_cmd, &xcopy_pt_tfo, &xcopy_pt_sess, src_bytes,
-			  DMA_FROM_DEVICE, 0, &xpt_cmd.sense_buffer[0], 0,
+			  DMA_FROM_DEVICE, 0, &xpt_cmd->sense_buffer[0], 0,
 			  NULL);
-	rc = target_xcopy_setup_pt_cmd(&xpt_cmd, xop, src_dev, &cdb[0],
+	rc = target_xcopy_setup_pt_cmd(xpt_cmd, xop, src_dev, &cdb[0],
 				remote_port);
 	if (rc < 0) {
 		ec_cmd->scsi_status = se_cmd->scsi_status;
@@ -604,7 +617,7 @@ static int target_xcopy_read_source(
 	pr_debug("XCOPY-READ: Saved xop->xop_data_sg: %p, num: %u for READ"
 		" memory\n", xop->xop_data_sg, xop->xop_data_nents);
 
-	rc = target_xcopy_issue_pt_cmd(&xpt_cmd);
+	rc = target_xcopy_issue_pt_cmd(xpt_cmd);
 	if (rc < 0)
 		ec_cmd->scsi_status = se_cmd->scsi_status;
 out:
@@ -619,15 +632,18 @@ static int target_xcopy_write_destination(
 	sector_t dst_lba,
 	u32 dst_bytes)
 {
-	struct xcopy_pt_cmd xpt_cmd;
-	struct se_cmd *se_cmd = &xpt_cmd.se_cmd;
+	struct xcopy_pt_cmd *xpt_cmd;
+	struct se_cmd *se_cmd;
 	u32 transfer_length_block = dst_bytes / dst_dev->dev_attrib.block_size;
 	int rc;
 	unsigned char cdb[16];
 	bool remote_port = (xop->op_origin == XCOL_SOURCE_RECV_OP);
 
-	memset(&xpt_cmd, 0, sizeof(xpt_cmd));
-	init_completion(&xpt_cmd.xpt_passthrough_sem);
+	xpt_cmd = kzalloc_obj(struct xcopy_pt_cmd);
+	if (!xpt_cmd)
+		return -ENOMEM;
+	init_completion(&xpt_cmd->xpt_passthrough_sem);
+	se_cmd = &xpt_cmd->se_cmd;
 
 	memset(&cdb[0], 0, 16);
 	cdb[0] = WRITE_16;
@@ -637,16 +653,16 @@ static int target_xcopy_write_destination(
 		(unsigned long long)dst_lba, transfer_length_block, dst_bytes);
 
 	__target_init_cmd(se_cmd, &xcopy_pt_tfo, &xcopy_pt_sess, dst_bytes,
-			  DMA_TO_DEVICE, 0, &xpt_cmd.sense_buffer[0], 0,
+			  DMA_TO_DEVICE, 0, &xpt_cmd->sense_buffer[0], 0,
 			  NULL);
-	rc = target_xcopy_setup_pt_cmd(&xpt_cmd, xop, dst_dev, &cdb[0],
+	rc = target_xcopy_setup_pt_cmd(xpt_cmd, xop, dst_dev, &cdb[0],
 				remote_port);
 	if (rc < 0) {
 		ec_cmd->scsi_status = se_cmd->scsi_status;
 		goto out;
 	}
 
-	rc = target_xcopy_issue_pt_cmd(&xpt_cmd);
+	rc = target_xcopy_issue_pt_cmd(xpt_cmd);
 	if (rc < 0)
 		ec_cmd->scsi_status = se_cmd->scsi_status;
 out:
-- 
2.54.0 (Apple Git-157)

