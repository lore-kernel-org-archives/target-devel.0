Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797471564;
	b=5W2OcXKZjkL8AqE2yyobUeVrE+6/IZyRAAbogpOhmgMo8e7hClS0hOpPJGQEoH87N97d
	 yDQ2oYr1/Mcg1V+lFhJXX5G6257DaTUrXI10ATywy0DofDL6vqe9h8eDZuSp65rw1X1Ra
	 sUQobH/IazQadPdh5SKuHEowh5azIDtImZn8W59b6NoFVknWZlXcaJ5nCqjmAKXD0tsTM
	 eKo8wTcdijO82tjeAGP2Wb20JcPmWxI8/5USFWwz12Xpr/7iBPWSi4UnXou2F2oE6b9WR
	 5k2LN5nuZbxc2hEjmfArlvUlPyw8bwT1kLYHEINd1hi8qBBEQUz+IGryPXnHNfvKlcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T2jhmm8EYW0+sGRBnv1cLyEBXLlzDddDeIe7yJl3asU=;
	b=JrY3pDnL8RpWVenQ30D9mz8vksbvyPkX7jmYX9B1KMHCwOXphMETHKlCVY0pctkfdh2W
	 GP9rzP6RQgfiyc304u05GpNTpeysAiGdrWyxe1Xu07NJJ8qoBNkW8WxixqhL1puLueRN6
	 Sr3rslilx+qJv1ZZPtbc1brPNzVHxDauWff99vGAPdWC9VrHFNK8PgQKEtTRiaNg84NLv
	 kX2DRywjMAb+7ilSl6vdWQDeSTMZqP0UB8F3suuTee7NKereSIiTvJWS/EQ1FgN7DxNVH
	 rxTYgUkq+8Xq2SgyAdugWL2iKw9cZIOa2Znuj0mjMTJW+cATz4loX7f4CzwsHGwNQmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ikv2HjX;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE7E606A320
	for <target-devel@vger.kernel.org>; Thu, 17 Dec 2026 01:39:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BE7E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ikv2HjX
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a2761c69fbso552022c88.0
        for <target-devel@vger.kernel.org>; Wed, 16 Dec 2026 17:39:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797471564; x=1798076364; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T2jhmm8EYW0+sGRBnv1cLyEBXLlzDddDeIe7yJl3asU=;
        b=0ikv2HjXmDyBYfaIHBRXra32ulMGMU5Oj8g04IRjBSam++UZ088Gc34kOdom2w+1/A
         r/X858/MgTL07qwMvw0oXNYSGORI6WiPJ35JWgKNBjfG2so8DFWpIXpmQzz+19vfn1qt
         s+kIGDojz1t6WO5bi42nCLXewf3qH+TBWd+AS/OUftbkJgTI/75WVEjC7WtRkeoBXECj
         YEUian+msSEU5dEw2uiMkCuUAEHtf3JIRr+g4PCYuN78O/TDBif5XfPoA7CQEOWuYyP7
         mdI9RNTVCGFeWxfhGEGO3wlL6r8uSRVK/rlnk+AK1nHk7q4ug6p+CSUvnlAk6rLPQD83
         RT1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797471564; x=1798076364;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T2jhmm8EYW0+sGRBnv1cLyEBXLlzDddDeIe7yJl3asU=;
        b=KmD6BDznk3RC/DoBH9woCaT9MqTE1hkB0U4iB4OK9b4/5V50iMcT3BgTw3TPkzNbue
         Luo0O0EXbrqqNA8pOIGmg3fshwWSo1EZMAGwEJmS5ufOU3QT6VALpXglcMLscO9cArPl
         JQgYYJ+0HCALOx79Nzy0Y9R3ualWj8YTKFlcHhPkBFOOS8FUGiIL9r/7ckvOocEDx74i
         CL/t71Q7CpkGBS239eNk5Bd6isQy3dB6P3skOeDQSfnlVaS2YQ7Z2Y3f98CV4/GT/zqa
         JlG01r0g3qdT2UySXqZe0+grFi6ukG4+A3RwFF6agHkgppWTbE80RbrZeHzqIqnD54Wt
         yEiw==
X-Forwarded-Encrypted: i=1; AL+hErE633YVlt97grO6EablP5FH6thJCGhkyND6BpjqOXSOa+P2WWNvMPn04KHP4SudT7Y9MndfoPP0dwcxe5A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgI2+RHwkJzJSd6LHX0o1U3K+0LVv3m8CWZzMpPGIqduOGb6im
	p5P63dxSg1rCgBIOmp2I6RLhRa3m56kCSLez/aDx5cJMXIHpBV5JX9to
X-Gm-Gg: AZFdTZehGp3RhiKlkTv3pN42mDKuK5WjfrRKazioI2kA0+35MJFpiOPKfnZpMd92oEC
	nWdI2E9sQpHG0jNAt3yfcz5PV3+nESKpraLmqYRl06oYAEDEQkaXOyuNicNhIAp3Zt5XjunJXZA
	akp0QF/XhvrI895asD5sfiBH+MQQvcf4Tix3+PQpP14QgX10VDaSx47H3Ez6So4UkNAecA40ikb
	IRJObzl7HjlkpKDnIgRbTiI9KY17mjtJLzYL3DiXI22v0W6cw9uDFnQzm3eCA/DDBwyw+zmUhB1
	uofy1eTjSNHZZoelCc2jSJSWvGuesv+3t6DeLwbY/cKAloZ3Pa8ae8x6KkGr5B5MOmHezHdc0ab
	rLaCSWuYR9QDkbrnG2BaOaFOyDykSV0dViUtH4Kb2w08oMEzIH8jZ9vqxQ0DqEXqrGvO3sg87Q6
	clzir4BXjzQpyYwBixruSDf55hClReQrWWScUYfOC0A1xVTJS18vnwub1iqRpb/g6AyqD0vUfrS
	oapfi/SXmW4hh/9HoaAvTJMDwE0y/o1mcJIBqwd0MApgpO9VqHlGFm4MnpkajmLLOphSoPyD6XL
	VjtKP3Yr+7RuH1+NXJKQV7XM4cL7BRJOCP3DOuvoPwoH7vZa2j4NdxSz0ake6UHb6j8h1ZIYZ7y
	P4QE9hzgoGBrHVjris10TpgwK+UxvsOuR2MkMazF1+XahgMt8vBt0dOqvxYRG6nG57fdvmtPo0i
	W6zpUw4tDqRQc8k1/0ExR1u7h8IqrmlrQ3NptLVUYr8+fC8lqoWbDq1zDmY8ZCch4fJ0hrbJHoT
	0UwKhMl8F9L1/hnH5btw7UQwRE2R5SitaisSeMjkmkf5MRDxau7efjD
X-Received: by 2002:a05:701b:54:10b0:15a:2b63:a0cb with SMTP id a92af1059eb24-1bc0acc8113mr210331c88.13.1797471563466;
        Wed, 16 Dec 2026 17:39:23 -0800 (PST)
Received: from end (ec2-13-237-147-153.ap-southeast-2.compute.amazonaws.com. [13.237.147.153])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm14075002c88.3.2026.12.16.17.39.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 17:39:23 -0800 (PST)
From: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH v2 3/3] scsi: target: xcopy: Honour write protection of the destination LUN
Date: Thu, 17 Dec 2026 12:39:04 +1100
Message-ID: <20261217013904.30066-3-sujaltuladhar1231@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217013904.30066-1-sujaltuladhar1231@gmail.com>
References: <20261217013904.30066-1-sujaltuladhar1231@gmail.com>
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
immediate data. The command then passes the check, and the XCOPY
worker parses the immediate data and copies onto the read-only LUN
itself.

Fail the command with WRITE PROTECTED when the initiator has the
destination mapped only read-only. Keep looking after a read-only
mapping, since the same device can also be mapped read-write through
another LUN. Also fail EXTENDED COPY with a non-empty parameter list
that does not come in a data-out buffer. Do that in spc_parse_cdb(), so
the command fails before it is executed and iSCSI drops any immediate
data that came with it.

The problem was found with Claude, an AI coding assistant, while
testing EXTENDED COPY between LUNs with different access rights. It
also helped write the fix and this changelog.

Fixes: 2896c93811e3 ("scsi: target: Fix XCOPY NAA identifier lookup")
Cc: stable@vger.kernel.org
Signed-off-by: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
---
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
read-write LUNs and a zero-length parameter list still work. I can send
the reproducer off-list.

v1: https://lore.kernel.org/r/20261216155009.93582-3-sujaltuladhar1231@gmail.com

 drivers/target/target_core_spc.c   |  7 +++++++
 drivers/target/target_core_xcopy.c | 20 +++++++++++++++++---
 2 files changed, 24 insertions(+), 3 deletions(-)

diff --git a/drivers/target/target_core_spc.c b/drivers/target/target_core_spc.c
index 904e9a6b0a1e..0b91e8c44f1d 100644
--- a/drivers/target/target_core_spc.c
+++ b/drivers/target/target_core_spc.c
@@ -2513,6 +2513,13 @@ spc_parse_cdb(struct se_cmd *cmd, unsigned int *size)
 		break;
 	case EXTENDED_COPY:
 		*size = get_unaligned_be32(&cdb[10]);
+		/*
+		 * The parameter list must come in a data-out buffer, otherwise
+		 * the write protection check in transport_lookup_cmd_lun() did
+		 * not apply to the command.
+		 */
+		if (*size && cmd->data_direction != DMA_TO_DEVICE)
+			return TCM_INVALID_FIELD_IN_COMMAND_IU;
 		cmd->execute_cmd = target_do_xcopy;
 		break;
 	case RECEIVE_COPY_RESULTS:
diff --git a/drivers/target/target_core_xcopy.c b/drivers/target/target_core_xcopy.c
index f5024672114d..dc18d17593a5 100644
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
@@ -94,14 +96,22 @@ static int target_xcopy_locate_se_dev_e4(struct se_session *sess,
 
 		rc = target_xcopy_locate_se_dev_e4_iter(this_dev, dev_wwn);
 		if (rc) {
+			/* It may also be mapped read-write through another LUN. */
+			if (write && deve->lun_access_ro) {
+				write_protected = true;
+				continue;
+			}
 			if (percpu_ref_tryget_live(&this_lun->lun_ref))
 				found_dev = this_dev;
 			break;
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
@@ -258,13 +268,13 @@ static int target_xcopy_parse_target_descriptors(struct se_cmd *se_cmd,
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
@@ -280,6 +290,10 @@ static int target_xcopy_parse_target_descriptors(struct se_cmd *se_cmd,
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

