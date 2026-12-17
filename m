Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797471561;
	b=I6GUHKihNBmk7+AN1pZaCS6R4+0RjKvG+eZV4OXpGkgwCG2OCuJ0QF1yg7uOBypwNtO2
	 nlWX/am5QBGCBsMUeEls08yIYWTvATXbVywKgwtgSDniZ0e9g0om8oNyxyrohmo+/mhlX
	 7jkk+PkvCuEAdkj71CgMJCdoQ8F16LOvp710FV9F5jsnnwz2iV7RdHpJI1f6XmstfPRa3
	 L18w42embyc7VZI8AwiF22e9IznLEQjJ17IRYLt++Hsq6EgxTR7kozlBvfl5UIoSUdOxJ
	 CILpScyezYFALOZ2X1UZDqhxwZuUjlWzx1rpQ4hwIhRHbNtXv9LplLCJDvSszyYWxUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=khqGlsKUK8Vyh0i/PQckMklf69atfnNSKRb9AVcAzts=;
	b=bOveRJfrl79HIhfU5j3x5k00o4ogl7NjdAP1uyuQa8Hd8xVJMY51DUCsb0cLwyMI2J5q
	 VSPZmSC9aV4Kt07M+pE1WqR/CqFBfhaYfk1KBo5EplZLwsu/IL5c/GuEufmFHOAJ4JFQt
	 JPy6sIrsFtwogFcftD86U/mlyLKsradM9UJ84QhwwJKQpDi/r6Y0jswMLq5AXddIY6Qx4
	 Fx68z5kNTUkYPVfSSG7vGRFJvrCSbiuWVHWHFDrx5iTXh8SfhAZJr5G7WXzs9KwIYM4zK
	 h8BGREHZKDoA5PjpSkIrhyN95YmI1r6rUEx7FfQwSqJKKK00Zdt5ApcCnZvQ3o/xXrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JaikPLkO;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CED67606A320
	for <target-devel@vger.kernel.org>; Thu, 17 Dec 2026 01:39:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CED67606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JaikPLkO
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1a2761c69fbso551935c88.0
        for <target-devel@vger.kernel.org>; Wed, 16 Dec 2026 17:39:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797471560; x=1798076360; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=khqGlsKUK8Vyh0i/PQckMklf69atfnNSKRb9AVcAzts=;
        b=JaikPLkOXVehepJxUkUsoQp2/ATwid0QVD3l4X2DKEE6uaawhX1fIi9MJavEuFkbnz
         nYrPCLYJ65rrRPqqTf2bzpTw6NnZBbGBPjoyO1+YRHRZqeOpkUgpGNjeJcVZ9ZY9uxrZ
         VoJDTTEirJ5DgweaVSkpnd9EFywG3F/nRZ7spwRmmx5+cfrTugjmT9ZP1GfbdlLlRMsE
         9gsg/xHlviqYpY+H/vVvIvrCBWwPIhhHsVYoPkVLyv5SMlBwbQ+q58vxK0W4PMqKg0tN
         VhIJDivoeumBWdYvM/UxUYmmfYSfZvKVNVcl9nA5KzYmRbcvjO9SvZ6km6aSoXgw21za
         BH1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797471560; x=1798076360;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=khqGlsKUK8Vyh0i/PQckMklf69atfnNSKRb9AVcAzts=;
        b=iPPkb8DjmcqnxBy1gBUAe7bIBgVgcf2SEvIhyHIrqu/Yo007Z+RuTplJxhs9Loy+I3
         FsySQv+CsOs6SdH577i+8D0vueDPlSUWt9IUlXEyOonKsWFwZJuZDZaLw52gBCJV/x/2
         FCZF1L9nDKTj8dD5rp1TYltxkOXuqZOsbuqFd/NSqpqk96R2AEUtl8WyEn0ngkItccup
         vYpgcbp7eZB2gNksjx0L1voVd8cajTfnpUGXip+2PMdMAgl1ZN5E8e3U59To9AbIQS2G
         ZTpS3/k1EGUVyoNP26qkPiXYMwj1v/5srW5wWLbLYM1o5k8S1DU/mxyV30G3Y1Q7M0oZ
         cd7w==
X-Forwarded-Encrypted: i=1; AL+hErFSIYo6OAETeJkDD0UdNugQ9NJh6bqm0MTjwPoSIj1tMKJ9UBH9Bp/GQCyC1R5NjLnC4GXwoeEFAZ3JHeA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFI5L/tWus4SkNAQ/EiR14rpGJAVBO9nVLJ4F5oHBkCIDT8LX5Q
	RHRJ+QDfpIuQuZgsjdWLSspCkUxXmc7n/R71N6rYFbzCN9b8onMiBYH45r4+u3cVdpE=
X-Gm-Gg: AZFdTZe8cvdUK4bf/11/R5QNMeB9KycE/yQdoNudtoSTtk5zfhcj9Lvb5IosdeHUaFq
	DuajM9F3zl6h5zFAfAUNRAJXN0f/h9B+D5rKxy3mwxSP57b+xkM8bG5NSXuhFaBIV8CrAdSbMmY
	e+J1cdaFmn5qBt+8nlJVjB9AFLV+MQYvDDJnW514CVmEuGtZIc5M/mh1vzK/Xb3h4aGPyjbHS4l
	TX3vO1tpWvRUS96O2djeWQX9Z6mKH/RSX+xqOXCtMwz6006ekRuxqfsKvqBs4ymLvuinLCQ/GtN
	6T76/IoQcthFLCvJDhGsFdCbdYYEFnPmjAR4DJo5gUNXBYIzkS95jdJm4bGRIxdWQ0VHNlGC6Y/
	ORI0HWE/+6XbUAKsVZ+WV394LyXAkobQldFIbUqrk0n+G875OnT5YG7Xgd9BGOjInj49ZJSNK+3
	X8W/h9evJ8Z6w5NFFn2zFukx+DeT72HG1082nGCkBs8EWPSqowjj+RcDfg5yJHadVMdwZe53hP3
	MJykDyENGQVqvzQs4ui7U8EbbBuj5Me7ZjTiw/s0F8KW1cqIJEbEm1LXUEBrAkTdRHwU+q9ys4i
	Z5b5ULs/Houqi3yOHhv5qaaqgtyH41ERvy5I5ykd/1hySUfZh0BjGM5LYa4gLWjnH+mKnwLYbbU
	3eKlohpX+F15LmGS2ZZBCRLla2+g+CVo09WJUsgL1E3uqF+b++hhiaCzFAWM3G9p8ngY/9gRfEn
	q7UnjTt47/+WIf1c8B3VJPSR1mjunTo7fDizxKucSswsGt1wbZskp4Jy5lFPR5Y03NvLZupq23g
	5b0QYHV1hydG8Tnebx+zQ1mvMaXoGIeT36jducCO+RO926AKqbSP/Zv
X-Received: by 2002:a05:701a:8159:20b0:1b5:ff03:a5d6 with SMTP id a92af1059eb24-1bbff490299mr274311c88.0.1797471559866;
        Wed, 16 Dec 2026 17:39:19 -0800 (PST)
Received: from end (ec2-13-237-147-153.ap-southeast-2.compute.amazonaws.com. [13.237.147.153])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm14075002c88.3.2026.12.16.17.39.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 17:39:19 -0800 (PST)
From: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH v2 2/3] scsi: target: sbc: Reject WRITE SAME without a data-out buffer
Date: Thu, 17 Dec 2026 12:39:03 +1100
Message-ID: <20261217013904.30066-2-sujaltuladhar1231@gmail.com>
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

NDOB is not supported, so WRITE SAME always transfers one logical block.
After the existing NDOB check, fail it unless it comes with a data-out
buffer.

The problem was found with Claude, an AI coding assistant, while
testing commands sent with an unexpected data direction. It also helped
write the fix and this changelog.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
---
v2: Check the data direction after the NDOB check, so WRITE SAME with
NDOB=1 still fails with INVALID FIELD IN CDB (Sashiko review of v1).

Tested on v7.4-rc7 with fileio and iblock backstores, both for an ACL
with write_protect=1 and for demo mode. WRITE SAME with the READ bit,
without data, and with UNMAP and no data (emulate_tpws=1) now fails and
the data is unchanged. WRITE SAME(10), (16) and (32) with a data-out
buffer, with and without UNMAP, still work, and NDOB and ANCHOR still
fail with INVALID FIELD IN CDB. I can send the reproducer off-list.

v1: https://lore.kernel.org/r/20261216155009.93582-2-sujaltuladhar1231@gmail.com

 drivers/target/target_core_sbc.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/target/target_core_sbc.c b/drivers/target/target_core_sbc.c
index d50be66d32b9..48a9d98ab710 100644
--- a/drivers/target/target_core_sbc.c
+++ b/drivers/target/target_core_sbc.c
@@ -319,6 +319,14 @@ sbc_setup_write_same(struct se_cmd *cmd, unsigned char flags,
 		return TCM_INVALID_CDB_FIELD;
 	}
 
+	/*
+	 * Without NDOB, WRITE SAME always transfers one logical block. If it
+	 * comes without a data-out buffer, the write protection check in
+	 * transport_lookup_cmd_lun() did not apply to it.
+	 */
+	if (cmd->data_direction != DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	/*
 	 * Special case for WRITE_SAME w/ UNMAP=1 that ends up getting
 	 * translated into block discard requests within backend code.
-- 
2.54.0 (Apple Git-157)

