Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080016;
	b=LTrPl89L68NtuYlzF5ulBn2vLFygbS+0Zs93/HVbwF7uT9Vlw/foLdYnY41dbl/vbUsY
	 +516RYaxYdukWCnMMOqT9aOB67edhLwAc6r6PyzWYv6h94q0ayQCPcFIEkxZzsltfQe5F
	 daFVrC6MGcHKmkeB70wRqEROodNEqzhU9trRDp5JI8O1/xNYoDldss8eoxAvrrXvyOz7V
	 fybu3n2NzdUkVbeQu4pCPTnyoKt+75i1g7jIiif14sH+x9cZw08xdP5R4wE8rAK753To1
	 gaHtGZvb260xYNbeEqyjjJAWgi0CR3RFVc6JI8Tjh+XO9I3wG0hjBNcKrnZx3Bwp1Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W6ByZw+xCRrhVpnQvtMgTGjsvmo7sZ5a4TvaQDC910U=;
	b=owGhmBuPRfuHIm2mxnHG6rUgHVdWSMBA2uaS+3spnRrVH0FtYUSzODPabGVi0KMhX8X3
	 wupGhRGi6EWMVaX4rCkt5FsAcXYp0o2vBu6DtdTbAiPoz09mXbml2kkRGn7mRLg1WGz+p
	 a2n3c/C0nan6qR8HSNYxhtbpdFyPPxY0CgyyyMvbXA7j0XhiaIZQfaqE4/kM3pyc7M0uH
	 cWPg1U0+y4jFW/OJBEGHp31S62yMhC5d8geZVQD3Ade+AcgWDbjM9OyE5nlixzaEDL1FK
	 VK5OB1k/axPPi6NR0agJU2ggcUKpSkJrAMBgYqgIvEiGWIQyEKKNCSXgCGNLD7iJ8SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=np7Pb2l0;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E970E606A331
	for <target-devel@vger.kernel.org>; Sat, 12 Dec 2026 12:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E970E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=np7Pb2l0
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so798090b3a.2
        for <target-devel@vger.kernel.org>; Sat, 12 Dec 2026 04:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797080015; x=1797684815; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W6ByZw+xCRrhVpnQvtMgTGjsvmo7sZ5a4TvaQDC910U=;
        b=np7Pb2l0FfjDG0HHdDAzU7D3tG2HxFP8zx5aA9xppQUkOFIyBHx1RHWm6D624SXdCK
         A3hwvJ8KCporrTpO1SAYMqb6lEjlU8Q/zm6rtBEKo/orec+AN1Rv60CpbZ95NHzk5dNe
         NPFyVCWrtoONAVew385niIQYpg3NkBHqybYmcT3LNu7J2uDe7ObiHEQMTwW14HFa8tUQ
         T6r537Qk1b5lUkzZmEF2XCWS4Td0znppjHs09wYk75tfg8bvcVUA17pz/UAhe1z2tB/H
         CjadiUqaoi5KRTdaO2jPMFvhZOy+RU/DwIWja97BFnndz4rtorkiDUdpkr38yXj8/Fco
         UKHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797080015; x=1797684815;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W6ByZw+xCRrhVpnQvtMgTGjsvmo7sZ5a4TvaQDC910U=;
        b=tu8YVP++RmSP7Wx4gs2vjApwx+n+iwVSj5TLH9Vhj0pduCmFQD0LkbxD3zLnQ9Ux5S
         zAP2TsNzDmiLrxHNWfxwwtrhL3+umlSY7lv5XFtYkvw6eFSY+GsAeytw/V0PG/yfcUzq
         4I1Vk6U43fOyNobdn+IqSngIJ1VIVX6a5oEwGLnvUFWqGmq9/f3iBnDFtg/JcXJoKxME
         b8znD2TTwI1MyAyz4bCpeOf8hNq63AfIauHA70vRaDEfnm3u30mfxyt7qP598kokc9Ef
         tL6mYF9+zZQs2a8oiXm/GhePH7OrCaUpvDIJoVyrau6h1q+RW8MvV5pJeOJvra48YtK/
         qN8A==
X-Forwarded-Encrypted: i=1; AL+hErE4XzuiNBhgcOIojr/MAee4fumKbuuS2nhCq5usLXotrNsljIPu/r3uYKpDzSxkgvULnM2DQrtDSMcSKRM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWCwQCq/If062/KTr6o+1sTiE6DOAbMD+qjmVDnsdy4qu7oeW7
	cIpBb3tkA4X9IB0+d85JQQugx+Vk74OoPapvWuLjXI6jPFNp6A55bqL/
X-Gm-Gg: AZFdTZf+upaUVhKub7M+GyLIhU0I2zrN3YWK16udkBIhy/GY1OxmCX4zzWGJeCNLKal
	6JiUKSUHnQ4+UTI3MxJBLNdjyQdH3qseggCGdAgepcVPyfuV+unDlOJZ0obwwrav/zkx1UbW1CP
	O31Ol8oV37CeuL62D2fpZ0ZrmLSEClwt12zXdUgsv0QG5VlP+hsTnyxvl33wm6A3L5yck+fp1jF
	8LJ4Kss9AZ7VGb6FEB/tdNnvievLnIL3DFNWvKhfyxLcq35P6NmpZ5CS4Lr86bP4VSGXsPYDwrR
	sOMNCEzPEg7s1eGmhoSS+hCXDZTGdVr838wPVpc49hX+2k5ty0ZpCv747z8GG2uybwGzCpvHIeK
	ReVdKR3GtAOwTjJecAd4U5r0KVFRjAhDG2ehlCmgoYmgWp3vIcGXuNLV74saRljAehoofE1rBI+
	4CcLyJiZrCqKDRRQge6X/skgS2X7rhY8VawkSSn5TKtBmBJNDKcQMYA0IQdSwdwokd3g8lsA4Gh
	QD+tAtgYrsK1ysY/i843RO8lrf24ORcdMwotT/TQOmtIpsn6h2Qww+Jd5jtGGKSClncZhEBlSHL
	CbLG6CnQZU53F6wiNymraaB4BNc4ZEYdQ+T5WyBYZdmYC8Y=
X-Received: by 2002:a05:6a00:421b:b0:8a0:1e49:71bb with SMTP id d2e1a72fcca58-8e9848f4e80mr1323330b3a.57.1797080014878;
        Sat, 12 Dec 2026 04:53:34 -0800 (PST)
Received: from dbg-srv ([188.253.12.39])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4535df30sm188521b3a.42.2026.12.12.04.53.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:53:34 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: "Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] scsi: target: sbc: reject protected WRITE SAME before DIF processing
Date: Sat, 12 Dec 2026 12:53:13 +0000
Message-ID: <20261212125313.16890-1-physicalmtea@gmail.com>
X-Mailer: git-send-email 2.53.0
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

WRITE SAME carries one logical block, but sbc_setup_write_same() passes
the destination block count to sbc_check_prot(). With WRPROTECT set,
this can inflate cmd->data_length beyond the supplied data SGL. A
protected WRITE SAME spanning multiple blocks produces this report
before the backend is reached:

  BUG: KASAN: use-after-free in crc_t10dif_update+0x91/0xf0
  Read of size 1

  Call Trace:
   crc_t10dif_update+0x91/0xf0
   sbc_dif_verify+0x549/0x790 [target_core_mod]
   target_execute_cmd+0x16f/0x580 [target_core_mod]
   vhost_scsi_write_pending+0xe/0x20 [vhost_scsi]
   transport_generic_new_cmd+0x2d5/0x690 [target_core_mod]
   __target_submit+0x93/0x190 [target_core_mod]
   target_queued_submit_work+0x56/0x160 [target_core_mod]

The fileio and iblock backends already reject non-normal protection
operations for WRITE SAME. Reject them in sbc_setup_write_same(), before
protection SGL allocation or DIF processing, using the same sense reason.
Checking prot_op also covers protection insertion with WRPROTECT=0.

Restore the original data length before returning the error, since
iSCSI still uses it to allocate iovecs and drain Immediate Data after
a CDB parse failure.

Fixes: afd73f1b60fc ("target: Perform PROTECT sanity checks for WRITE_SAME")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
Changes in v2:
- Restore the original data length on rejection, as suggested by Sashiko,
  so iSCSI error handling uses the length supplied by the fabric.

 drivers/target/target_core_sbc.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/target/target_core_sbc.c b/drivers/target/target_core_sbc.c
index d50be66d32b9..b25f7de20e06 100644
--- a/drivers/target/target_core_sbc.c
+++ b/drivers/target/target_core_sbc.c
@@ -285,6 +285,7 @@ sbc_setup_write_same(struct se_cmd *cmd, unsigned char flags,
 	struct se_device *dev = cmd->se_dev;
 	sector_t end_lba = dev->transport->get_blocks(dev) + 1;
 	unsigned int sectors = sbc_get_write_same_sectors(cmd);
+	u32 data_length = cmd->data_length;
 	sense_reason_t ret;
 
 	if ((flags & 0x04) || (flags & 0x02)) {
@@ -342,6 +343,12 @@ sbc_setup_write_same(struct se_cmd *cmd, unsigned char flags,
 	if (ret)
 		return ret;
 
+	if (cmd->prot_op) {
+		cmd->data_length = data_length;
+		pr_err_ratelimited("WRITE_SAME: Protection information not supported\n");
+		return TCM_LOGICAL_UNIT_COMMUNICATION_FAILURE;
+	}
+
 	cmd->execute_cmd = ops->execute_write_same;
 	return 0;
 }

base-commit: 0caf783ff13f7742f816097f9beab830026a5983
-- 
2.53.0
