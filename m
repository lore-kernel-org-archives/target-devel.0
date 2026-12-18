Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595442;
	b=ACV1u6MlJBMZEB/kvCRv5/lJ0wK7u3U2Gty0CSlSPxC44itxF0zArN3NIDtDnaQWLbIT
	 Zv/m00yh5j1hrdwactjBd3ug3uBuQ9Q3gqY0po78Q3VpHBAbvbA6AqIhNz6kUgcILj/Z0
	 YCyqHMJX0G2wLtDeHQhwlo1TTwdHSgEZwjwG8wTllnQR8YNKZFAbYlJG+IU+sjb07zbas
	 4y2myl7aGc/vLtmQyXGUKvJO+KsJm6K76EQx0HxZO4VdKAerfEHMoh8Tx6N9estaFQeEj
	 sF+sDxrDondeoHWWIY6/MmqB7qhFXOdlJeUugzqWQgF6MnR6vZUmiMn8dWbRoVxkWrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZN+NUeeZTnm2a9VS5M5XO+WUar/w1QUoMq2qMj6wgXY=;
	b=Nc1CorhcWpgxPvcnxsBH7ZrjN63GRuHMs/11esLvr80xtCbsUBaNP6FMwEuItz2QkjHO
	 L/Z2Gp0vPVD3SUYMC82zsVzStTjjily0SoJvHZrUBr91vQEElb2wq/nodG7KUf0l6q2KQ
	 Ca+vI/LGn+SejoKIu7E1tspY3OrzpQV0IWP5pC6jqHhx0t4qU9sk1P2JKyqLNhrQR82to
	 ypvkxtiNL/E9MGBwtVKt/MHy9ZW8qG1qrxJLsvev4zQrpM36Y1DNrvJHujRW54Yq8aF3R
	 vxKBNKwYRrVb2dRhVecnom2AifhP9k2JX44Gvee9Ig1DXgEirVRJxS1YxomA0p7h7dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="q/5kMFMU";
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C36F606A332
	for <target-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C36F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q/5kMFMU
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so835397b3a.0
        for <target-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:04:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797595441; x=1798200241; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZN+NUeeZTnm2a9VS5M5XO+WUar/w1QUoMq2qMj6wgXY=;
        b=q/5kMFMUDx2iUntxJu4PYQc05rOUn+csY5N0zUl9bz/vIndQ4bImH9UUVJ7/Mv1j/j
         MUwWhOkb6oV6Mq29iQybmRbfAHTWv2BQqzDAM+P2e1uMMZhI9HCTbmts93NAmXxidryB
         g5GHwdWCQKw+TsEI3Y1a3jlU8a6jxXm1GHUf2n7Ri3R140AvuDw47o/v6MobJLn7BCrj
         u6DocnlF6yI4DHCecdd8PLngHUUbkoDeDrJ0CqIypVwzQ35+SyOegPX2/9e9pfgv+ZYd
         ddBsbXiFTj46KZrngmBN206GhjzdrejiWMF43swJmHoElIyXDffDtx1gkVB4PLOn/L8/
         Ke7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595441; x=1798200241;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZN+NUeeZTnm2a9VS5M5XO+WUar/w1QUoMq2qMj6wgXY=;
        b=FbIgWOxqWwWDBKDhOcOyrXxRAu0kCYFfxkkd+DboWN7ANaErrzm94wB907mWRbOekZ
         G6pO6jbVsZf1n51xy3boD0+EsGBxkqjiUZHff7opT74U9C5St97ai2//NS7wIo6acVqC
         imPCBxveod9dOGnmjWdhygAFj5Mz2e6V8AlCtHw8v212QPGHK+R5B3AiOoW8wsxNFikB
         RNDtXV6twEaI7m5Z+XhaXMEVgqQuvljzi84SEYIbhMlJBoVwwePSEmwa/EECzwCULZbD
         DJcz+kXawmkPZlx0cnDCkyB8eczqPKm+h/OlcRC4osLij9KvCjHR1S3ULwGmAzrV5R8e
         pZ8g==
X-Forwarded-Encrypted: i=1; AL+hErGaRiv3b3ECfBOMoIYeU14j7vmNap0Rf2lPvi2mqQE/quOBeFcAty1WEcxRleNjKu642s2n1N8ffVa4oMw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRWzv/7sOp8NRjkIlmwqEK+bhjd8n6tiU/J9zyDlMXjVnbwDzE
	PQ8VnScsLkZ5AgmcU+HULrmRs6RW7jjLgAuGsqokCaqKlDQtHnJj+28C7DrrUuF4
X-Gm-Gg: AZFdTZdDO1DV8r6oFM08YNTAHvdHJSt3WVzL2CQ9Cdq5B1EyKho/B7jS5VTCj9Yu8ec
	Vz/wfWun8i6ToQkoro91R9EkUUOMsfkBS/uZwAZC+2uH/m+4/ZWisWue7Fhy+NC+a9OKC3m3rKg
	uFdjsiXVhDJ55AKPrlcvO1jZHbJ3ilJOJcW8ckk7EYaj7SCXB+9Ulq6w4qB3cV9HwIiMsR8Ew4c
	Vs7IPqI+6FBr9yDCn+ICg/hT8Y0lzpazAk95/NIb0b495loWie2Qsep3vjD0sna2HLwTJpovETq
	V/5jXBSFUP2OXPe+BsWRhoDHsGqbCRZEkcN1jypzf4OCdA9un/Dgo1Ppk0SHcRQOLr/sfQDPMKx
	TAU3oisBXMxy18SZ9gm2jcoVK3UV5+Chg4S2mUr9jvvrcy2R8s8BGRWnNJwZZ0qgYbtFXL6axSz
	gO0qAPc96ue0m7RVXKoqzrGRKKiLbSlwYfBo/YUf+85xNNRVASW5Br/uAFzsY3EHWZpC4YvgMF9
	jtfo8P4lVydMEddnLBNsdvt4TzsRuoEEw6a37symgkLneIi+a50jKTWZ0J8fRyawj+NzJXZE6Be
	nyeGlkFAprHvDD7KfljBFUwbb5pblqbTKLmh4FqrEzpZl2tT6IvevSPuVTTSIGuO9KDHE3Fl8NV
	yRG4mWyxWI+1GQLjDOzXF8UIEpZ3zkWZ9miS2/Si4d8y99S0rpXavLT44sNYVHnxOt+Kdj7aeyE
	img6HKgrBKFcz0QePAXMzQd9lzi6LqNwXGPFREqRUFbtsSuR84OQ0Hbl9noghRYCqY
X-Received: by 2002:a05:6a00:188c:b0:8e0:caa1:f44a with SMTP id d2e1a72fcca58-8f210f0c4e1mr4276916b3a.60.1797595441413;
        Fri, 18 Dec 2026 04:04:01 -0800 (PST)
Received: from end ([113.199.229.162])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9176sm10784275b3a.33.2026.12.18.04.03.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 04:04:01 -0800 (PST)
From: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH] scsi: target: core: Reject a data buffer with no data direction
Date: Fri, 18 Dec 2026 23:03:54 +1100
Message-ID: <20261218120354.45167-1-sujaltuladhar1231@gmail.com>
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

tcm_qla2xxx, tcm_fc and efct pass a command whose FCP_CMND has neither
RDDATA nor WRDATA set on as DMA_NONE, with FCP_DL as its data length.
efct also passes DMA_BIDIRECTIONAL when both are set. xen-scsiback takes
the direction from the guest, which can be either of these as well, and
uses the guest's pages as the buffer. The target core then allocates a
buffer for the command, or uses the one it was given, and executes it.

The fileio and ramdisk backends write the buffer for every direction
other than DMA_FROM_DEVICE. A READ(16) with no direction therefore
writes to the LUN instead of reading from it. transport_lookup_cmd_lun()
applies write protection only to DMA_TO_DEVICE, and so does the WRITE
EXCLUSIVE check in core_scsi3_pr_seq_non_holder(). Such a command can
therefore write to a LUN mapped with write_protect=1, and an
unregistered initiator can write to a LUN that another initiator holds
a WRITE EXCLUSIVE reservation on.

On FC no data is transferred, so what gets written is whatever was left
in the pages target_alloc_sgl() allocated. Unless init_on_alloc is set,
these are not zeroed for a data CDB, and the initiator can read them
back with a normal READ. With xen-scsiback the guest chooses the data
that is written.

iscsi-target already refuses a command that has a length but neither
the read nor the write bit set. Fail such commands for all fabrics in
target_cmd_parse_cdb(), after the CDB has been parsed and data_length
is final.

The problem was found with Claude, an AI coding assistant, while
looking into a review comment on an EXTENDED COPY patch. It also helped
write the fix and this changelog.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
---
Tested on v7.4-rc7 (arm64, KASAN) with fileio, ramdisk and iblock
backstores. I don't have FC hardware or a Xen setup, so I changed
iscsi-target to pass a command with neither the read nor the write bit
set on as DMA_NONE, as tcm_qla2xxx and tcm_fc do (test-only change).
Without this patch, READ(16) and WRITE(16) sent that way overwrote
blocks on fileio and ramdisk LUNs, also on LUNs mapped with
write_protect=1 and on a LUN reserved WRITE EXCLUSIVE by another
initiator. What was written was data left in the pages by earlier
commands, or zeros. In one run on a one-CPU VM it also included kernel
addresses. iblock LUNs were not changed. With the patch these commands
fail with INVALID FIELD IN COMMAND IU and the data is unchanged. A
command without data, such as TEST UNIT READY, that comes with a length
but no direction now fails as well, as it already does on iSCSI. Normal
I/O, WRITE SAME, COMPARE AND WRITE and EXTENDED COPY still work. I can
send the reproducer off-list.

This came up while reworking "scsi: target: xcopy: Honour write
protection of the destination LUN":
https://lore.kernel.org/r/20261217013904.30066-3-sujaltuladhar1231@gmail.com

 drivers/target/target_core_transport.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/target/target_core_transport.c b/drivers/target/target_core_transport.c
index 4629c9343bb6..bf8bc456f10a 100644
--- a/drivers/target/target_core_transport.c
+++ b/drivers/target/target_core_transport.c
@@ -1605,6 +1605,15 @@ target_cmd_parse_cdb(struct se_cmd *cmd)
 	if (ret)
 		return ret;
 
+	/*
+	 * A buffer must be data-in or data-out. The fileio and ramdisk
+	 * backends write it for any other direction, and the write protection
+	 * check in transport_lookup_cmd_lun() only looks at DMA_TO_DEVICE.
+	 */
+	if (cmd->data_length && cmd->data_direction != DMA_TO_DEVICE &&
+	    cmd->data_direction != DMA_FROM_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	ret = transport_check_alloc_task_attr(cmd);
 	if (ret)
 		return ret;
-- 
2.54.0 (Apple Git-157)

