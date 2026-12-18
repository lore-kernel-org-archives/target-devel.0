Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597035;
	b=bOoJUY+cPlOP576zm5JzO6CxM8HsTn5UvIVdhBzdqrHf2eLrrkwsqlFJEgefhup4yjS6
	 aRNSfIFg31Z8da2fHbNceJpTpSOU8pWcINHG4Rr8Tzi5A0VljY1u4jnjCfdRWEXVF5MXb
	 LgTlG/F1Q71H+9ZPGxI/SOO/yftddlkiE/9USP9X0ggEHUGfvFUviXDuGQ1jsB9nHuE1c
	 zVryD3C/FSkQKTQKdefw46xs5uj6i/IXZvLrb36bK+WjhEWjwDxjE4dRP72QPV/CRYFgj
	 xgPxIb2Qmr8CblsHz+PpoctuCZeDSYOSK2+p45QbzyQkkk51gG1kj9DYIM1mmdpcYpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1MZ1CXaRpl+De4J8Opnx9OQEnz8UeGC78OSUslZ2Zmg=;
	b=tBZ0MihlUOIJRvjRyhpGDu3VGnJxOzWjVKV0EgX7+GB2cIccvysDVAxwey7vMPRnpeQt
	 hZAqCaqDIaDu3OZUWttYVJ2E6u7zUzoLc0VMDJXH7Ax7kuugaDC/ExS7JLuobgjpymKT1
	 Lkw8FhMTWTR2Mt0r3daHcGrSSoyhNOUlQGidJeuyBTEOf1umyWIQaGrmhf8d97BO2FJSH
	 vSH+oEWFRvuTmMNAhyHnMQI7XOI78mhAWO7zZRVsAFtaQ4V5v9Tf+iOL2VTCJOsHSsi+7
	 wn0E0D7OjzH5Y1NWS5d1FwK/sc0XmKMi3+spMQNBpimjFZwwoNtnnOlvXso3h/Tj2bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cb1jZFTZ;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70444606A331
	for <target-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70444606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cb1jZFTZ
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso1062022a12.0
        for <target-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:30:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797597035; x=1798201835; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1MZ1CXaRpl+De4J8Opnx9OQEnz8UeGC78OSUslZ2Zmg=;
        b=Cb1jZFTZfD4wIqumj5o9rX1xeJ99F72HZDmNA6Lw7oJSjymU5FA82RmFX3KMwi2X/b
         sRqERO6rgyCm0/8di/ycBi2lMtUVY02QKuY2B4WQRhslXVvi5jBs93J3hizndAUPwgIu
         rL9lI1MjsksZzEoQ/VYLE8TmWEGFdYEs1ihl0zD5yms0qkmdv+BR5gIp3JB6kt0gqDpC
         jlhsxev7mwwF3iZZoEF42NUpXWJJ9PgQ4cI5Bl3NC51yJMuwuGXpB6jY4NwS4gfe2jRl
         /wvpLlxnVY/0Y7ngUjzP4ufcNAlE9zXncbIYsNGQs0CQdKyWQpYu9kSfVRLxJe6rOmGi
         vQug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597035; x=1798201835;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1MZ1CXaRpl+De4J8Opnx9OQEnz8UeGC78OSUslZ2Zmg=;
        b=p80NCaGiMstYMI14QQPP0KLSrXaJrC08w4n1KkTiBfN7TDhpm20lElF4YqAirpthpK
         sT2ocKNXm2oBZ1QjVrluUk/jz5RNIv9FKofJKp2FEJrkFaTyP2HhC8LGaptdESjC/moe
         Y3zJns4FfzOpp3loGE7Nj60RaR5ckch9ifrDpLoj2DHrQmrews/78c1+fJwKbhXgx4ku
         XDWMIBw6bar2zetIF176h3UJN9EdTJ3pDiKCLYfrgWjtSeX/HH8klRYHsaFM9uVlgZnJ
         xVpqtSNHumIhLjZCpHOGzBRSWIiN8iSGm/7oWsD20ucQBje4ZDhIRUNqvHc4oMDXg8CO
         r1Sg==
X-Forwarded-Encrypted: i=1; AL+hErHzyMuWa1LJo/+seMlMHI1FFxUtVcp4Kwaj/G+9VziL+UvQkzCrsuXCFCvo1CZThvwK3W53dHRo7/6WOSc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGh1+NOHKE91iRrO6bgRtXGMfUfWzw4tJrTYS3WvY58SYuncGmV
	FPz3dKkdIh9wOSVcTD7o3yh8xJKncNkL31antaBIJlzKfYE3ZP552w3T
X-Gm-Gg: AZFdTZdUBVNGpS8El/QtwbPAJmQ2qeh20cozbeOv9oy4Cm54oKBz8BC34kSKGTQb4Qs
	6rvPcLHhMwlz5zvBpWXNOFYuhxaazSQITHx1ACLy16TygFrwpmDeqkVUN51yrgJ0KmeOCkskUnb
	K0uk6jmsnOMssUMk6mputVOtohEworPRf7euI1kOjFdDVTpCMEx4IHE0I5PCA99/0oW33f0/5lr
	9oSF76i+V05OICYuOsF/hloUPfeMF/iMEPNpIk2ELi8ixh8BtdLee0v1wx8Ov6tiFqJgJy2zv/E
	vWblEPf3LK3uwbQowAxvCjyk+mTanUgZE0m9Q4051KiAf6ZwJXdJPboJ1LebXni0OfPAgvOE6hh
	ktqM6VQjzd+37MQIffhLV+9mm+hcGUQShmAQVxBBYoNjagBFlg2SDrzBbtJEE+Kufbf9/qnnBC4
	sCAa7Xy4yX4HIj+9SrtpRyJ8dEskjNpb++gOMQMSHPTQ118iaRp1eEXYDP1A8zXeJ17ARqW36ru
	NixPxJ9v8pOE1UUhB1B3K2m3wnEVwelDZxp5Ol8SFJelS1aIny+cGWWvMi4wvXkiA08u/ASCS3D
	Gg/VpSAHoUGjnMToj7KhJlEvbNPs/YqkuCwqajwc+7wzFkDTRrTYoBIXgYBc9d/0f9xe8rVVep/
	PD3brsybz2kwAh4V7hC2I1+Am9oIIaIcvu7CPF4qIjc3WMnygzI8eAN3W/RZPvaDtCo+0VRQdMK
	4DklC908TIhZzoC3ppx4lBGD6RWUAuKTwLBI9j8AwMhDnwe5WwdTfCEX3aSI7AStTW
X-Received: by 2002:a17:90b:264e:b0:3b3:cae0:2b68 with SMTP id 98e67ed59e1d1-3b9702a2162mr4193117a91.48.1797597034658;
        Fri, 18 Dec 2026 04:30:34 -0800 (PST)
Received: from end ([113.199.229.162])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc2f8sm22182358a91.11.2026.12.18.04.30.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 04:30:34 -0800 (PST)
From: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH v2] scsi: target: core: Reject a data buffer with no data direction
Date: Fri, 18 Dec 2026 23:30:26 +1100
Message-ID: <20261218123026.88326-1-sujaltuladhar1231@gmail.com>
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

Leave out commands the core sized from the CDB (TARGET_SCF_UNKNOWN_SIZE).
Their length does not come from the fabric, and the USB gadget UASP
function submits SYNCHRONIZE CACHE and VERIFY that way with DMA_NONE:
sbc_parse_cdb() gives them a size from the number of blocks, which
fd_execute_sync_cache() uses as the range to flush.

The problem was found with Claude, an AI coding assistant, while
looking into a review comment on an EXTENDED COPY patch. It also helped
write the fix and this changelog.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
---
v2:
- Leave out commands the core sized from the CDB (TARGET_SCF_UNKNOWN_SIZE).
  The USB gadget UASP function sends SYNCHRONIZE CACHE and VERIFY that way
  with DMA_NONE, and v1 failed them (Sashiko review). I did not take the
  suggested sbc_parse_cdb() change: fd_execute_sync_cache() uses that
  data_length as the range to flush.
- Tested with iscsi-target changed, for the test only, to size SYNCHRONIZE
  CACHE and VERIFY the way f_tcm does: v1 fails them with INVALID FIELD IN
  COMMAND INFORMATION UNIT, v2 completes them. READ, WRITE and EXTENDED
  COPY with no data direction are still rejected on fileio, iblock and
  ramdisk, and the LUN data is unchanged.

v1: https://lore.kernel.org/r/20261218120354.45167-1-sujaltuladhar1231@gmail.com

 drivers/target/target_core_transport.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/target/target_core_transport.c b/drivers/target/target_core_transport.c
index 4629c9343bb6..9894b2a38cd7 100644
--- a/drivers/target/target_core_transport.c
+++ b/drivers/target/target_core_transport.c
@@ -1605,6 +1605,20 @@ target_cmd_parse_cdb(struct se_cmd *cmd)
 	if (ret)
 		return ret;
 
+	/*
+	 * A buffer passed in by the fabric must be data-in or data-out. The
+	 * fileio and ramdisk backends write it for any other direction, and
+	 * the write protection check in transport_lookup_cmd_lun() only looks
+	 * at DMA_TO_DEVICE. A command the core sized from the CDB
+	 * (TARGET_SCF_UNKNOWN_SIZE) is exempt: UASP submits SYNCHRONIZE CACHE
+	 * and VERIFY that way with DMA_NONE, and fileio uses that length as
+	 * the range to flush.
+	 */
+	if (cmd->data_length && !cmd->unknown_data_length &&
+	    cmd->data_direction != DMA_TO_DEVICE &&
+	    cmd->data_direction != DMA_FROM_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	ret = transport_check_alloc_task_attr(cmd);
 	if (ret)
 		return ret;
-- 
2.54.0 (Apple Git-157)

