Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436225;
	b=ciVftnJcVEHZaA1dRdToXilQ8PeTAjcFxamKv/Dc4j02IMhQWYrGbWML7zyLMCmj2PPU
	 KlbIKlX1itQifG83CWaYzD8g6aXJPscL8YLgg2a/5Z31ppEGLOTGdLZPjF9aNKmPEwmlr
	 JgCiNVywf9wvDaNvJ7721nIGuZ02tufVn/maDwgW4iZxZehy1jsxbysHJMPf55SvRvOSq
	 fUC9VAu2c3P+Ra4On75SRnQyK+YGi1WpICi/9bCIpbRZxcaL+Kfp/QRI5BqFwnv5rDucv
	 2XKmqKPfbxF4t+rORgbGwCUIHuvrh0ZErn3YPDxZ06fV7a2dutr9cXYquZf5glM2H5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UXRphhRCg5+XjwxmCRtytXJ0ICL3XAAmF1f4C362+pE=;
	b=s3jU49jMg/Eu4JilezapplmRrP2NB9h6KllQunxM6jCd4p4HmN3y6lHeRPocAAoWzxfH
	 WVNHg+C8VYItOAGtag3qN2XyXLn5yOuBlxovOG/awWDbqcXv8sK4lXp4J5xZF86VCDr+l
	 A65oo2YG9LCE8y10b4CSQH456fO4GoSRKmHi7QSDKc58oqyqL6QNR/WnmEFvuR8czmdzB
	 9lSbC9mEtONlzbN/VhrjDHh2ocWVWl4N3mZjUBPOPrF2Dnvj5omqiZZxKrUcnXKrMtqkb
	 vBX+xVdwdNomahtekn5qeQAIKJhW9HpAF2p9Bc5vbtELOVUwDNXusuYifKKG9RLPntw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=plQhWOL3;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10364606A688
	for <target-devel@vger.kernel.org>; Wed, 16 Dec 2026 15:50:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10364606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=plQhWOL3
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so1004795a12.1
        for <target-devel@vger.kernel.org>; Wed, 16 Dec 2026 07:50:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436224; x=1798041024; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UXRphhRCg5+XjwxmCRtytXJ0ICL3XAAmF1f4C362+pE=;
        b=plQhWOL3/ehwkjHXXI1QsyNKzy3YAxvl18RauWEF6Q2k+r160cLZ7ePNSvNxW0L0jC
         FRzxUNK0uB7+ZIEWGAd1JhyLW86AtnU9l56qrfvTtKMaf/z/p+hCla/1DdESriEwxkVo
         8MqFjZ3qEBetHq+6RHorEMrghmYQyznPlVcc3u1Hlp9ZFpf/Lfj/pY9CfZAelxmi6P/a
         /xaOtt16ZWjrqRiiCAYz3OmeGEAxhZS9zmK5CQCa5wZGiJ1w3T6vJ8sz60w8+MXRw62v
         veK/tZP8Ee4YVqNIKXGrdiyt25U+uKE8aZ8iTaXyTv3a+RMlJTauPyh9mzgPq6LuZbBW
         Y6MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436224; x=1798041024;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UXRphhRCg5+XjwxmCRtytXJ0ICL3XAAmF1f4C362+pE=;
        b=lwCTZpMEZNFD6SZMVvRn5ffA12khXfqZQLuSoKZZ0sk/RR5khBdnH2l88bzNCuVhEJ
         CTreR7YHPEDfm9zwXzOf67MWVa6xdC7N/JLwJH8bh2zZ4bgE7kb8vEyeSF38w6ShpJ3m
         UvYgERqd8vscNkXfIZeTeRRmlsEEI0YdWuvTwLlS0MNgQlodlPWGZMoTCqUj6ZkOZ8/1
         yhMywk/HXpQtPzy9fp8Qhka8huhPA3J3jNvwLugG5xd6Sk9zNV42S7jpN2OQBsu8VUdK
         7mET9vwqm4UFCSFQgFh1AY4uhHDHDGyOjjswtP3Mvfff167f2o6PqvL2kWAEeQJFLczR
         KzXw==
X-Forwarded-Encrypted: i=1; AL+hErESD+/tgLVU+ro6Gp6krLhcStKu32bX3ZcXZIFOC31X4AwPRePdkH/fPkmnk6OgTg0TXL5KU9KfXVyFKhI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEK1W+RsSeVKqn7epRNXGbCjs0TaBpt36DcKpXbdGScWxQwSwFh
	mATPz12OoMVpVeK9n4fS8dIaowG2l7d2ue9BcLjitCZp44Fk2lfzOKAqkh5GekFsJLo=
X-Gm-Gg: AZFdTZcIKWbfvWjKAM15x3WS1rPczDlIsLFeXPJg+iVHlFUPdIMpTCSs5GILd4tiGNQ
	ra5OAWk7QJn/1WNFMUTFZAx3GWl6ITEwjvo6feEO4s14dlfZheKKpKe3PKIdjlKIjwdOJXwf0qP
	9XzwxD6INgeBnVwfe19W/rJBfJSqe5cdrAjdjdqq6yxLMsICl0KIGD/UJfuko2IyTsNyJ2SAGIz
	THpFftE5aomRgqxX1Dc3eg+166Gl0pmsNd+heSHHO9FUIgc9afP6/zCidCUBp+grg4AZuWd5SFa
	o7MGpeUHgSxOvBMZEna44x64SfCLfRltpvqKSutbi11HA3WzFj6+qUGfHdDxbbq0a2pk0JfO717
	aqCSWEM0P3sT1ny2k6cb+Eh9MisOhDLxUumFEvlHrIxqxU7db5dy9msiOp0UmumcXOLHFj2Je48
	J7WfSALsZ68w3A/uBsza5iF1aprfX5LLwJ151zLihHPTK42KbgQH2zAg72MlJuyJTTFG+t6cB2O
	gecnZ79u6SYZrCAa8K2wLIRNFpR347M/+FVjB3cACLnMWJmt/U+dD2jTd2Vy+QOHLl7eND3rnfw
	/DqfXm0nckrW/G1XezfUWumh0Uuj0SiB/UjAwlLUTkHyxbPylF4WgoZYm0vMNzhu19/jIRasIdw
	EGhlgxaA91eOS66qIbxucfU6Ulz/GDNho6Q1kuxPy9jiIZcSi58oQhwj+dyDRHAB64EJzfweL/6
	iVzG3ZabK4/Wzn4PMkQXxSKN3Jq/peOBI071J0z9kM4W5Ypcii+RSj0sgSY+CJpJVbq91TWqatN
	3rdk7Jn+hxUXixgwZK/Nn/2FufwdNlJlyajNW+gzfdBw2Wh+ZR1feCN
X-Received: by 2002:a05:6a20:7f9b:b0:423:8c6f:1dee with SMTP id adf61e73a8af0-428307f1c36mr3201382637.37.1797436224356;
        Wed, 16 Dec 2026 07:50:24 -0800 (PST)
Received: from end (ec2-13-237-147-153.ap-southeast-2.compute.amazonaws.com. [13.237.147.153])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae66ee7sm3318918a12.5.2026.12.16.07.50.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:50:24 -0800 (PST)
From: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH 2/3] scsi: target: sbc: Reject WRITE SAME without a data-out buffer
Date: Thu, 17 Dec 2026 02:50:08 +1100
Message-ID: <20261216155009.93582-2-sujaltuladhar1231@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216155009.93582-1-sujaltuladhar1231@gmail.com>
References: <20261216155009.93582-1-sujaltuladhar1231@gmail.com>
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

A LUN that is mapped read-only (write_protect in the ACL, or
demo_mode_write_protect, which is the default for demo mode) is
protected only by the check in transport_lookup_cmd_lun(). That check
looks at the data direction the fabric gives the command, not at the
CDB, and only fails commands that carry a data-out buffer.

An initiator can send WRITE SAME with the iSCSI READ bit set instead of
the WRITE bit. The command then gets a zeroed data-in buffer of one
block, passes the check, and sbc_setup_write_same() and the backends
write that block over the whole range. With the UNMAP bit set the
command needs no buffer at all, so a WRITE SAME with no data transfer
discards the range on devices with emulate_tpws enabled. In both cases
a read-only initiator changes data on the LUN. On a fileio LUN mapped
with write_protect=1, WRITE(16) fails with DATA PROTECT / WRITE
PROTECTED as expected, while WRITE SAME(16) with the READ bit set
returns GOOD and zeroes the blocks.

WRITE SAME always transfers one logical block, since NDOB is not
supported. Fail it unless it comes with a data-out buffer.

The problem was found with Claude, an AI coding assistant, while
testing commands sent with an unexpected data direction. It also helped
write the fix and this changelog.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
---
Tested on v7.4-rc7 with fileio and iblock backstores, both for an ACL
with write_protect=1 and for demo mode. WRITE SAME with the READ bit,
and WRITE SAME with UNMAP and no data (emulate_tpws=1), now fail and the
data is unchanged. WRITE SAME with a data-out buffer, with and without
UNMAP, still works on a read-write LUN. I can send the reproducer
off-list.

 drivers/target/target_core_sbc.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/target/target_core_sbc.c b/drivers/target/target_core_sbc.c
index d50be66d3..ec7da901f 100644
--- a/drivers/target/target_core_sbc.c
+++ b/drivers/target/target_core_sbc.c
@@ -287,6 +287,14 @@ sbc_setup_write_same(struct se_cmd *cmd, unsigned char flags,
 	unsigned int sectors = sbc_get_write_same_sectors(cmd);
 	sense_reason_t ret;
 
+	/*
+	 * WRITE SAME always transfers one logical block (NDOB is not
+	 * supported). Without a data-out buffer the write protection check
+	 * in transport_lookup_cmd_lun() would not apply to it.
+	 */
+	if (cmd->data_direction != DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	if ((flags & 0x04) || (flags & 0x02)) {
 		pr_err("WRITE_SAME PBDATA and LBDATA"
 			" bits not supported for Block Discard"
-- 
2.47.3

