Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595428;
	b=WIkbueCFee7JWDes1CIPOx7WF6/Ep9nN9EKZpsevsrE1ysf/tw5hWgaBKOAm2nShIfkd
	 J7B0jQOndD+ylDUOw0V9nJtYxzwBkJILePtlr7IGMCqJKFR1qrP5eA/nf2yUH1dvU6+5H
	 KStFHv1rzGjysLAsLvcwGR6NoS5coeqQTMmafpQduHIPoHDMLIPBgdEQT+NcC9rxTcnFW
	 84pGWfEvyL5yaDhWwMJWbfGDkHg+n6qG4fhEO3YBPzlrysg1JzNXbd8LPcNZcdWpHScAv
	 ajzFiF/9bz4HqPrtxK898oeUTHnpNIfA5ZkY9jY80/PzE8YUAXrr23K0CqWGB/FopDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ewuaGAWtPg/mEpwdYlf8xazZCZ03yvU7t+MQhQc44CU=;
	b=wxiIQs0QJmfe323n0QrowBSZajaQ9q7VaWtWszLEhuZSFoNv6muWu0eRfxi1jEd0x1ZU
	 8tCAzOe+YrrvjaaoIkR50TH0+IAQsvpGtEpHQrtM1lbh+xBT94hJF9hD0r/xlK9z7cwgZ
	 wUph9DdKS70wowwTGKD0VJxx0C2/U7PyGosxbSSCxXGgfbXQrSdZqaTqAoXDBwcjKW8gw
	 nxSVvf0T6nMpAP3P1tMQ5LruD3aL8GVXtpM2trWVdXBfgI4Y86vQDbRZYElFgnds5MEJV
	 i7jqmbSZg3AGg7aCJEzNVhNdETNqPF6NdzKmp0ggGJBMWCZdnVHP9fI+nwWt//dJo8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ow1cRRuN;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E10EC606A32E
	for <target-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:03:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E10EC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ow1cRRuN
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso900667a91.2
        for <target-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:03:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797595427; x=1798200227; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ewuaGAWtPg/mEpwdYlf8xazZCZ03yvU7t+MQhQc44CU=;
        b=ow1cRRuNIJ4NCYvKbZ8XgxdB/nTuedw2ZebHTDy202nniWiTW9t38WrqNeh/EiJ/rH
         AjsFDIFcpFD28Fcvq2wSYqQkBMX8RnfmvCMZ9fxEzwAtqpsEQTWLEXDYluoVVk0AELIt
         2EZA4zSkcRk8XBbdhvyqEC/9TP4uKyLspV9UNGHu0wTXV++T/aZljzQY1FkdzKLNhxGM
         nZwdOsxNIhGZtTSZHj9KQ+elC2uqPMUB7lFsEKI/X5AqoqQW+UWzL3RzBhcJL7SD/Jxv
         mkz37r9P9h1PRQUJsB2OBCTi4ithTBWBIJ5PxouAtXogM6CaDOXTNtxh90i8k3KJKdUZ
         kZ4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595427; x=1798200227;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ewuaGAWtPg/mEpwdYlf8xazZCZ03yvU7t+MQhQc44CU=;
        b=LsUSeBzSlMGe1ev8uT0qAnrbQSU3K6+L0OGmvvM1+R+tDk7mIVi7SuW541yL0JRB1V
         piZMDGrZbu2oO9+PLYSqQT5J8wGY5BimgwSVE4HKryiUSHP5nF/ANYAU1hYJxBuI7Lg0
         r/2giWl8l9SnqB5y8vS36n5rXCwva8i1wExBxayyte6Nk5PgJ0qelgnVn+kY/BSl67qP
         hKkKclRSz6lIGemte1UoFJUcyZkdG/ZW5PtjALAHnJ0ic0Uw/sUWiA5rBuQpLPr/g7O0
         nQF5GPj2h/Ty2icT/qJdUzrU5mr7fVZ3w/yyqZ9Dfqpi01iTBT5VPSBZbH5+BP63kafF
         baEA==
X-Forwarded-Encrypted: i=1; AL+hErFiEv4hyOCrx1vilnMywU8BhrvNPXD49q9rb+7+Gcwzpi2KJO8LEiPqNp1VuIPn3xxh3Jlh6hD6kvocZl8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtG375DzrIWGydpmzEajZ5Ub9KKMl+FXmEjTGu2RPRNMgHTNsO
	IZN5YspehAvadizq0aEaQOOJRPhD3WxnRNbubICz7w4YlnGojI6L3mRm
X-Gm-Gg: AZFdTZebpfyz4u1mfHb0x6SqOUnzNI0hdT4XCxIroeBjLkxqh4i9GipFGAEVogG3qKC
	PSj2SjTBegWBY15o/TypUjQGTE5LLnZ6KdV7LNrSrLZwsa/hLCJcqHMC78JvAuMMoY5abt28TOE
	GSUBYdc0WEvcNX0QmE6DeETXzTQDAmYwl07MrWmhIkiZeBgCretz6wQvdqg7Jmv5LhTMPdcI0Y5
	9vJbOOFMbC1ij6XPLWnuR8aBKPNs7ymuvpxnlLGWmkIPsJ5JbVCuRnTv7XNWZd0L2yKQoz1/YIk
	w8t8PqUfSpA+EHP/tq+mdZxqUAks4XzEaTwVNX5w0eiqau/lq51Q9BqS40VD56M2XIi25tV3Ls9
	kYzjTpjp+YFBTgU+d1+V7jiKULv6qEd5X/WYWBkV9y+TRIwLSeQfAi6OzpsVlZ7v2v7eEaxi3yM
	/goZwpZKj8ootuw2r+FB4cjcsJtw91JP/bBHa3kVwqD5ECj3XU4g8D7s9tnAQB5xgYnzhsBqewC
	wMnRjrL0S/+NNXUopBE5t9rINYamt0kK2gVOkCL3HblRYOxr0yiGYBNhZgMwR0NGiudMo9nFWsm
	YRT3RwMnCT8ZpweZgALCUnQEDpHqH69vHyAQs1HFt3CuXsR7ICwCY2gKAxoNyAe4Y1ZzaLcs9eT
	OD+UglPEOT9QR+NKRoTJ9NNlWl5I2WlY6+jgskakUmeNHuXWa9bzMd+ZLIwT8pvPAZrz2O7Yvip
	E6I5epxtm0wo2hC06sMMRb1qabXAJF0cetJ7fqp/X2IVcE1B4EiPtrKwqfXbzuegbF
X-Received: by 2002:a17:90b:3c4d:b0:3b9:5cdf:685c with SMTP id 98e67ed59e1d1-3b970216292mr3895104a91.66.1797595426891;
        Fri, 18 Dec 2026 04:03:46 -0800 (PST)
Received: from end ([113.199.229.162])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f235d4015csm1376791b3a.36.2026.12.18.04.03.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 04:03:46 -0800 (PST)
From: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH v3 3/3] scsi: target: xcopy: Honour write protection of the destination LUN
Date: Fri, 18 Dec 2026 23:03:34 +1100
Message-ID: <20261218120334.45074-3-sujaltuladhar1231@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218120334.45074-1-sujaltuladhar1231@gmail.com>
References: <20261218120334.45074-1-sujaltuladhar1231@gmail.com>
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

Since commit 2896c93811e3 ("scsi: target: Fix XCOPY NAA identifier
lookup") EXTENDED COPY only looks up the second device among the LUNs
mapped to the I_T nexus that sent the command. It does not look at
whether that mapping is read-only.

When the command is received on the source LUN, the destination is
found by target_xcopy_locate_se_dev_e4() and written with WRITE(16)
pass-through commands. These are issued on the internal XCOPY session,
so transport_lookup_cmd_lun() never checks them against the
initiator's mapping. An initiator that has one LUN mapped read-write
and another mapped read-only (write_protect=1) can therefore copy
blocks from the first onto the second. A plain WRITE(16) to the second
LUN fails with DATA PROTECT / WRITE PROTECTED.

When the command is received on the destination LUN, the parameter
list is normally a data-out buffer and transport_lookup_cmd_lun()
already fails the command for a read-only LUN. That check only looks at
the data direction, though. Over iSCSI an initiator can send EXTENDED
COPY with the READ bit instead of WRITE and the parameter list as
immediate data. xen-scsiback lets the guest choose any direction,
including DMA_NONE, and passes the guest's pages as the buffer, even
when the CDB gives a parameter list length of 0. Either way the command
passes the check, and the XCOPY worker parses the buffer and copies
onto the read-only LUN itself.

Fail the command with WRITE PROTECTED when the initiator has the
destination mapped only read-only. Keep looking after a read-only
mapping, since the same device can also be mapped read-write through
another LUN. Also fail EXTENDED COPY when the CDB gives a parameter
list length or the command has a buffer, and that buffer is not a
data-out buffer. Do that in spc_parse_cdb(), so the command fails
before it is executed and iSCSI drops any immediate data that came
with it.

The problem was found with Claude, an AI coding assistant, while
testing EXTENDED COPY between LUNs with different access rights. It
also helped write the fix and this changelog.

Fixes: 2896c93811e3 ("scsi: target: Fix XCOPY NAA identifier lookup")
Cc: stable@vger.kernel.org
Signed-off-by: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
---
v3: Also check cmd->data_length, not only the length in the CDB. With
xen-scsiback a guest can pass the parameter list in a DMA_NONE or
DMA_BIDIRECTIONAL buffer with a length of 0 in the CDB, and v2 still
executed that (Sashiko review of v2). Only stop at a matching mapping
whose LUN reference could be taken, so a LUN that is being removed does
not end the search. Clearing deve->lun_access_ro before the RCU grace
period in core_disable_device_list_for_node() affects
transport_lookup_cmd_lun() in the same way and is not changed here. A
separate patch, "scsi: target: core: Reject a data buffer with no data
direction", fails such commands in the core for every CDB.

v2: Check the data direction in spc_parse_cdb() instead of
target_do_xcopy(). With v1 an iSCSI EXTENDED COPY with the READ bit and
immediate data still reached target_do_xcopy() and was executed again
once the data arrived (Sashiko review of v1). The pending "scsi: target:
iscsi: reject ImmediateData on non-WRITE" patch deals with that second
execution in general. Also keep looking after a read-only mapping, so
that a device also mapped read-write through another LUN is found. The
plain read of deve->lun_access_ro matches transport_lookup_cmd_lun().

Tested on v7.4-rc7 with fileio and iblock backstores. EXTENDED COPY
onto a device mapped only with write_protect=1 fails with WRITE
PROTECTED and the data is unchanged. A device mapped read-only through
one LUN and read-write through another is copied to, in either mapping
order. EXTENDED COPY with the READ bit and immediate data fails with
INVALID FIELD IN COMMAND IU and is not executed. Copies between
read-write LUNs and a zero-length parameter list still work.

I don't have a Xen setup. With iscsi-target changed to pass a command
with neither the read nor the write bit on as DMA_NONE (test-only
change), EXTENDED COPY with a parameter list length of 0 and a non-zero
expected length now fails with INVALID FIELD IN COMMAND IU instead of
being executed. I can send the reproducers off-list.

v2: https://lore.kernel.org/r/20261217013904.30066-3-sujaltuladhar1231@gmail.com
v1: https://lore.kernel.org/r/20261216155009.93582-3-sujaltuladhar1231@gmail.com

 drivers/target/target_core_spc.c   |  9 +++++++++
 drivers/target/target_core_xcopy.c | 25 ++++++++++++++++++++-----
 2 files changed, 29 insertions(+), 5 deletions(-)

diff --git a/drivers/target/target_core_spc.c b/drivers/target/target_core_spc.c
index 904e9a6b0a1e..65eec579b62e 100644
--- a/drivers/target/target_core_spc.c
+++ b/drivers/target/target_core_spc.c
@@ -2513,6 +2513,15 @@ spc_parse_cdb(struct se_cmd *cmd, unsigned int *size)
 		break;
 	case EXTENDED_COPY:
 		*size = get_unaligned_be32(&cdb[10]);
+		/*
+		 * The parameter list must come in a data-out buffer, otherwise
+		 * the write protection check in transport_lookup_cmd_lun() did
+		 * not apply to the command. The XCOPY worker parses
+		 * cmd->data_length bytes, so check that as well as the CDB.
+		 */
+		if ((*size || cmd->data_length) &&
+		    cmd->data_direction != DMA_TO_DEVICE)
+			return TCM_INVALID_FIELD_IN_COMMAND_IU;
 		cmd->execute_cmd = target_do_xcopy;
 		break;
 	case RECEIVE_COPY_RESULTS:
diff --git a/drivers/target/target_core_xcopy.c b/drivers/target/target_core_xcopy.c
index f5024672114d..e3f213b532ea 100644
--- a/drivers/target/target_core_xcopy.c
+++ b/drivers/target/target_core_xcopy.c
@@ -68,6 +68,7 @@ static int target_xcopy_locate_se_dev_e4_iter(struct se_device *se_dev,
 
 static int target_xcopy_locate_se_dev_e4(struct se_session *sess,
 					const unsigned char *dev_wwn,
+					bool write,
 					struct se_device **_found_dev,
 					struct percpu_ref **_found_lun_ref)
 {
@@ -75,6 +76,7 @@ static int target_xcopy_locate_se_dev_e4(struct se_session *sess,
 	struct se_node_acl *nacl;
 	struct se_lun *this_lun = NULL;
 	struct se_device *found_dev = NULL;
+	bool write_protected = false;
 
 	/* cmd with NULL sess indicates no associated $FABRIC_MOD */
 	if (!sess)
@@ -94,14 +96,23 @@ static int target_xcopy_locate_se_dev_e4(struct se_session *sess,
 
 		rc = target_xcopy_locate_se_dev_e4_iter(this_dev, dev_wwn);
 		if (rc) {
-			if (percpu_ref_tryget_live(&this_lun->lun_ref))
+			/* It may also be mapped read-write through another LUN. */
+			if (write && deve->lun_access_ro) {
+				write_protected = true;
+				continue;
+			}
+			if (percpu_ref_tryget_live(&this_lun->lun_ref)) {
 				found_dev = this_dev;
-			break;
+				break;
+			}
 		}
 	}
 	rcu_read_unlock();
-	if (found_dev == NULL)
+	if (!found_dev) {
+		if (write_protected)
+			return -EROFS;
 		goto err_out;
+	}
 
 	pr_debug("lun_ref held for se_dev: %p se_dev->se_dev_group: %p\n",
 		 found_dev, &found_dev->dev_group);
@@ -258,13 +269,13 @@ static int target_xcopy_parse_target_descriptors(struct se_cmd *se_cmd,
 	switch (xop->op_origin) {
 	case XCOL_SOURCE_RECV_OP:
 		rc = target_xcopy_locate_se_dev_e4(se_cmd->se_sess,
-						xop->dst_tid_wwn,
+						xop->dst_tid_wwn, true,
 						&xop->dst_dev,
 						&xop->remote_lun_ref);
 		break;
 	case XCOL_DEST_RECV_OP:
 		rc = target_xcopy_locate_se_dev_e4(se_cmd->se_sess,
-						xop->src_tid_wwn,
+						xop->src_tid_wwn, false,
 						&xop->src_dev,
 						&xop->remote_lun_ref);
 		break;
@@ -280,6 +291,10 @@ static int target_xcopy_parse_target_descriptors(struct se_cmd *se_cmd,
 	 * 0x0d/0x02 - COPY_TARGET_DEVICE_NOT_REACHABLE to request the
 	 * initiator to fall back to normal copy method.
 	 */
+	if (rc == -EROFS) {
+		*sense_ret = TCM_WRITE_PROTECTED;
+		goto out;
+	}
 	if (rc < 0) {
 		*sense_ret = TCM_COPY_TARGET_DEVICE_NOT_REACHABLE;
 		goto out;
-- 
2.54.0 (Apple Git-157)

