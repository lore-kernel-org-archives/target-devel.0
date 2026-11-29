Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960386;
	b=NVOfIIInyOQL3m65brCvFX/SytBtyn3CwpklszP3OFaxQQOjpOhFrqUoadRK3VrcX6uk
	 sTP1rL2bNTluoJG9NMG/zCoyTvAQXY2hTIaEiiyQadzzz38T6tx+G3UpqWdXOUKqbFCCv
	 /fi19girvLTY4bqiMvryfMJINcacldC+LKjupLUM2UBCV7bgnlxL0ifkWVgOsmdN45QPd
	 eKu7iHhSZKWSyXtmNDwjE/KFBAarnvO9igLw2Va3ETifsCZwoTXlF2AyixdwMBjwkzlB7
	 NHGp/xz7aEjn1l1VQmO83q/ELQtIa4ur5ti3QoHP63kQTzWnYaA6CULzMrqhqmyt15Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NJRLPD/9SPwDP2JofskXMv+2yoKmM7RqATrYJT9iTM4=;
	b=P7NZvi5uP8KR2RxO1s0UrHrFTQRQ6S3mXPZA2DADaUF0D/KQTOZztx4f91ihuBDlSPKl
	 sc9cJWuihv5eTwiZjGRSj5cSaCgMDHhtkl9lrSKGJxNL2RSpMm0cco9y3//auGPcJCtMl
	 l1hxS0vmd/DLOry8yxRawNPvZzCmFA+p02tnqlFZaGtrLFKW5FoVqKcO0g4yMBX9fW2Jl
	 85cG8of4bCpzgzDlAAOreIJenrqAb8djlykTDCFXutbvSgqKSADzPe+ALLojQTL35yOl/
	 7Xt658FPgPgI7qb8cEiYDUP/6MwbcmB9GIj2rGoMpEf6wmCrdxZhOuF7vmkTvsLxxDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nYeqvirU;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 415C8606A32C
	for <target-devel@vger.kernel.org>; Sun, 29 Nov 2026 13:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 415C8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nYeqvirU
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-5365d26ccbdso104604271cf.0
        for <target-devel@vger.kernel.org>; Sun, 29 Nov 2026 05:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1795960385; x=1796565185; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NJRLPD/9SPwDP2JofskXMv+2yoKmM7RqATrYJT9iTM4=;
        b=nYeqvirUyINRhRFOgDoWcFHK5MgwAPqcN2vKUvDjIZRm8zlU1lyqpM3pmVazzjZgO+
         Rwc3fzvTafZvMdPBJhhHjckUZ3q22hmxD8tjccxqUbd+jJzDshaelDetGryM5BGoGIeD
         QIf4b6kDAlsGfGDVie/cCticL+4Fi7K2sDFCi1Dea80Zgg9g95DNAw9jCeAATvijr9kT
         yuLtR2GLmNvbQetUkRsaIrwQVkQ1t+0u4HMXQxCP76hKyOX2MH7ZsVufA09OlTzvkyPS
         C4i76KN22cRHLJ2/edELthU+go9lD0+IB3z9K94GHVCy4Oa5IlHRW0TX5c6irenll6eW
         FW6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960385; x=1796565185;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NJRLPD/9SPwDP2JofskXMv+2yoKmM7RqATrYJT9iTM4=;
        b=ji+jq7FkNsUSKxGcrYMTwgkw+TvslS6g2DnXM9Hyxd+XCv1WkPWQzJ7TtIv37O8oAp
         3MUynLZED8zO+wD3dcJDt/1tyA5pD9VlueiMD3xKgn2taUigpEum/b44w1qH1Egj+EEd
         CUNpxSoLRiIxUGz0MblB3jEhVnw8HEEEBOeTWLfOIMQ518/YDidTu3RtmEW54bm594VR
         b+OtKBU4GAMrY468lNTaK8rR/HHz/0IKbtfYa+yx1nkwUljeWe2I5osKgbTRxnWWXlSU
         mq5So6w/yALz4AK3Ie4prHA2RGBP5YNX57UpY4RP834yDvjHadnp+pYqB+QjZnvyPO+b
         riqA==
X-Forwarded-Encrypted: i=1; AL+hErEiVVbRVSyXjFtaEZxJCIfO5TQS10oMyjp/SnUdjkkDzXg8gLLum2Wzum+gclZted9v04FMGy1+Bpmv+1o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qofWgpQogM57CapK4dupu8rwhWgZYzjj5+YKyz+KP3WdXvMoj
	0Z/6oSDtA8bQtBfRpiJhJ7jcslKWZPYmBYrAl31RvM/UjegD0NGiCu66YDgCpoMNTtM=
X-Gm-Gg: AZFdTZeR/kntpKcQQangsFSzmvorJGLgHCrS42SFz/HBOMjrjX0uVWv+dvTD5jju+FK
	246U0+3H/jqvTPrla9S77kBuQjeCNH0oeY8YCH1O/eqI2699eQtlgZDzx/TTpsBf7SEyTeX5suw
	P1kbaOIPX0kYdYC+A6gn+AHSu8rpG8MljNZKtVWQ4bfEgxgNuzYsxsrBj7sy+2m3CXwVlBBbLSz
	dymHwrsu5CQxwAl2lsQI7NSd9XtCwHCpLOoTCTg1AwGdgRrPD8Np0Pn4Xw60ULIN35pqmA8++Nt
	PuVTp/A53yrFBDCM9ggHtdaXX5nkfd0ewHe0m/ZuNJ065D1lgZK11MtbwHvQwt2B20b4OCktcn4
	HrcW7a0tAapUhtz21AkWQOESyJNA1IxfpLRU6aiq6r3MNUvsJI5Bs4NA1JDuHeSV7GcfM6lqfCA
	CEK9kp/qs9Wwe4YK0Yc38Dt+86tQA5bLMKCyn8kMgfTd2e8AcRTzQXPf1tWCa5KGNKIle3DzVHr
	xvPEZjyj+NQCnjTfFmI5JJHYB181GQRj8HJqOI95ZVzIV6WiLel6N/R8FxICSyOHIHMHVHfP5v6
	ED0GCTAMPT996yy2cmKnjCzwk2rYZVFa/FEPzGRPvXNB+4gimOka/anMTKVYDucOCZRiCJDu6LR
	Seg==
X-Received: by 2002:a05:622a:5984:b0:54f:863d:92c5 with SMTP id d75a77b69052e-55d76a8a4f0mr584275101cf.68.1795960385270;
        Sun, 29 Nov 2026 05:53:05 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:3c29:a645:a023:b4a7])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a15b99sm267880426d6.38.2026.11.29.05.53.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 05:53:05 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH] scsi: target: iscsi: Free dropped Text commands on DataDigest errors
Date: Sun, 29 Nov 2026 08:53:03 -0500
Message-ID: <20261129135303.80812-1-bugs@stellman-greene.com>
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

From: Andrew Stellman <astellman@stellman-greene.com>

At ErrorRecoveryLevel 1 and above, iscsit_handle_text_cmd() and
cxgbit_handle_text_cmd() silently drop a Text Request whose DataDigest
doesn't match. When the request starts a new exchange (TTT 0xffffffff),
the receive path has already allocated a command and a session tag for
it, but the drop path returns without linking the command to the
connection or freeing it, so each such request leaks the command and
its tag.

Free the command on both drop paths when TTT is 0xffffffff, as the
NOP-Out DataDigest error path already does. A Text Request that
continues an existing exchange uses a command that is already on the
connection list, so it's left alone. The PDU is still dropped silently.

Tested over TCP on mainline in an arm64 QEMU guest with KASAN, ERL 1
and DataDigest=CRC32C. Before the fix, after 140 Text Requests with a
bad DataDigest the target logged 136 digest errors and a following
NOP-Out got no NOP-In within 3 seconds; with the fix it got a NOP-In.
The cxgbit change was compiled but not run.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex) and this changelog with
Claude Opus 5.5, and both were reviewed by me.

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Fixes: 9730ffcb8957 ("cxgbit: add files for cxgbit.ko")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
A reproducer is available on request.

 drivers/target/iscsi/cxgbit/cxgbit_target.c | 2 ++
 drivers/target/iscsi/iscsi_target.c         | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/drivers/target/iscsi/cxgbit/cxgbit_target.c b/drivers/target/iscsi/cxgbit/cxgbit_target.c
index 3698f2eb097e3..b9abc735284ee 100644
--- a/drivers/target/iscsi/cxgbit/cxgbit_target.c
+++ b/drivers/target/iscsi/cxgbit/cxgbit_target.c
@@ -1179,6 +1179,8 @@ cxgbit_handle_text_cmd(struct cxgbit_sock *csk, struct iscsit_cmd *cmd)
 			pr_info("Dropping Text"
 				" Command CmdSN: 0x%08x due to"
 				" DataCRC error.\n", hdr->cmdsn);
+			if (hdr->ttt == cpu_to_be32(0xFFFFFFFF))
+				iscsit_free_cmd(cmd, false);
 			return 0;
 		}
 	}
diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 2b4956f46c132..9810e3dfcc1ce 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -2300,6 +2300,8 @@ iscsit_handle_text_cmd(struct iscsit_conn *conn, struct iscsit_cmd *cmd,
 					" DataCRC error.\n", hdr->cmdsn);
 					kfree(text_in);
 					cmd->text_in_ptr = NULL;
+					if (hdr->ttt == cpu_to_be32(0xFFFFFFFF))
+						iscsit_free_cmd(cmd, false);
 					return 0;
 				}
 			} else {
-- 
2.53.0

