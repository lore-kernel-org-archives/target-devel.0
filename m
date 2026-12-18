Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626703;
	b=zgWwqHSsmRz+OnbcykHz5KWeESR+PppHJCHXEc86d5mOO0kI/kXIIgaFeY/kVfeb7hxt
	 6g8/Tr2IIuN/joOjx/qNxI06dXzuxJKEpG+QvGWLMH8xmmlYtO83FZbNJTlI2n6jugquQ
	 buYlQmBwF+TQWZVxf8OyzQneOaRNGvnLP2jK2Mm5q+tFLe+rlM1uhMiA54XZEhD1qplgT
	 fuq0cZe4SAZWHEVzSSWMUQhQdX2SZHRK+333c37lA0vkX7GbLmEuFgOjLKbhSNZmNgmxl
	 Qyvf3CA0pvh7/UZ8HKzmSw5LY/l9ML+s1Y4HmDaJvaMg5in+PXIgPchrUwLM8S+nQEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626703;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=ydr+mKOWdnId9Xp3iUpiSWvywJGsDaVq/sAjyRH/nXA=;
	b=Fg9DbPYglIBiAwlm37/f8bHn2e7gBuqBrd8DJ7Mp2TALHdPHYOZek2RUzhyV9cZRheAl
	 jDzWPwUKOq++Y7zV1E2GEzZqKbNtYOobhQTA1tfk0VJNTKqL5Rn8lcox941+sds+PtO7Z
	 7MIVjps8LWNb/8SThpwloBU73yw0YuzFiq6hr92v6bf4+Iq7k4LKRgl+xe/QeLzTinaTj
	 Rao3npOIf9dL9Ox/1+8omGnb1fOzc5+CgTYSENJyJ5xTE58nroYMhUN5PFKZVP8BeJsPA
	 6UpWGudHpukEC41/CRjodPImU4JNOphhXZ7xi7U9Dc/Y1/nue88gGehsZWX8gz715cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=ZGf89lkV;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=P2xP717o;
	arc=none smtp.remote-ip=103.168.172.141
Received: from flow-a6-smtp.messagingengine.com (flow-a6-smtp.messagingengine.com [103.168.172.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DE9F606A6B5
	for <target-devel@vger.kernel.org>; Fri, 18 Dec 2026 20:45:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DE9F606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=ZGf89lkV;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=P2xP717o
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailflow.phl.internal (Postfix) with ESMTP id E3A9A13808D0
	for <target-devel@vger.kernel.org>; Fri, 18 Dec 2026 15:45:00 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Fri, 18 Dec 2026 15:45:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797626700;
	 x=1797630300; bh=ydr+mKOWdnId9Xp3iUpiSWvywJGsDaVq/sAjyRH/nXA=; b=
	ZGf89lkVU+V+et0cM8k1hx2tp4VVbRunbXOXumiHFO0FR249pMeJSoioNDoQPHUq
	FD4qg0Bnb/J+HlCU5MiY+eZgTppezPYggdsybkTpkNWoHAn76JTRHHE/1QTiCO9j
	lyczuAcm4VWZo5OqKMGMbHwCasQvSPrTuik0vE1NkPdqK4/o7nssUJbie8QWa9Xr
	+A5GLkX3byiYInc/gLU7WqF0LqTFWS7BhRyjNdqDJddSrtHDYMVjmEEZOv0LISM6
	1exUnCiDlS36+YD/4ctFj3eTK5ACJZX4iISiudNUrhN6SaVwnqhDADlRkMdB1aWe
	1czWh7WnCeMM/YoXUXpRKQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797626700; x=
	1797630300; bh=ydr+mKOWdnId9Xp3iUpiSWvywJGsDaVq/sAjyRH/nXA=; b=P
	2xP717o5ONJmamx+7flKN0ZEUN4UMeiZ7oTWEL/3SEu/+Ig1fE6hP3Q6vjw0vi/t
	kc/NUhCdycpnN1fuInH+sW2at7ezymDeknX2NBPj0TK9W5jfRdFGN6/O7qEeKsdw
	kAQSJbjQ/uxsUn9x3EhgrsshvwpPRepx/zhfMsixCeTtkK7TZtuJkuIGt3FM4jcW
	4SVYhiy3hrqZD5/6MbM1dD6fVswfhEZAtN+nXxoQe492J+vabxcjidDxbhzs1FAW
	Lf2h5lGRQggUy0An301g1tkskQuz+TqbWJ4FR862jjaPWi0sNkTmd+MQpDXI2O5K
	QWweXKdBKMmR0vXy4S46A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797626700; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PHRhcmdldC1kZXZlbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:gtEEEHtnRaCL60G3z/rGTroQTKAmtS7iltiUDhcTMTRXEEr
	AleBUMRuqt2vTRAY82XoI0Oj+3cBzXGoU+FH6+aOi3NXIDkUvGOCXSNDweyib+ag
	AyHVu/ID4mJKsSU/krsiuFphYioNVfd0KBTGtb8ohl/69M/GwWk96V0L/Z6cFzDS
	DB6hs5/+FMG6vnpgXExWvv9al7i1tP3I1772BieLZKQNKEPL+XqL08dODMYJep3x
	8zvX1yyVMDmJbDZBnIsWDq4jxZrkfdvAP9CBuNPH9oqq5nYzKRTcEwWfL7lm9TCK
	w6WO66y4IBYTq5ety32AoNIRoouAVqNEzqn57Bw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:dPh+KpamXBDNEX9zYGHIoReoanhLAKSKcyvXPTL24tQ=:eXDWjCa/cNlkHSU82Rv/SKK9SSE+fUW/ItQme3cuU4c=;
X-ME-Sender: <xms:TJsla-DtaTjtjOqdMaTsanD3UbVD035sY_cY6lRF36rhPF7i3J1Pcw>
    <xme:TJsla_AnvyD7VGfxMD5joPue4GGgf4Fz_pr9W5kWKCs4OZwydgwf4keXpmCQ821qq
    Mnfm5zT7ZIjP6L8hoCX7IcfcOEIhW_sN2WJX0YYT-8u101AMuErzItD>
X-ME-Received: <xmr:TJsla_mrbzlR85Stm5pdE5LMMcbcmvPv-1n8YqgCZk9-CCa4Bp8g301udWWQzsMBYcgC5zVa>
X-ME-Proxy-Cause: dmFkZTEP9oUb5LfO70oF3FjSHfH07yHioJP+GlVqqnJxivVumiJZA2VMPn/9b0M71daHCq
    /rG0MnRBrlHUIymn9qs2O0gfcHdMlbH5QFacwHlwSE9ZkRLGzZA0HfboFYfsKHxZ+LHoMj
    AM/Qbj5j4yBm237ygNdcSwpHQSogC8J89KStHD6UrxM3z8U5PExblC7YEbdVg7rd0B9ozp
    SjvVrtgOGeh0S0NfufGn4aSOBmktBD6FnJocgTArbPIkh0EViBAf40m3J8qNljdjrQE6ny
    6icTxIugZrUgbyHF4BKuy1H1E+uyGQ4rxztf0yG7k3lql7OiorpaJK7a51mkg24uS72QYx
    26gZ9WsfX0VIfnfkj5aY3Y5l10wiUDO2La1U3ui/evXbwUtqHIEYN0GGprL8HxZ52jODzC
    mdkhlPHiSc6SJY6CJa61zCuLVIxAOkaBS4n9vVFZ/ezwfrsdBT+nE49WSkbM1BzR+fQPG5
    LhjZQIz5YDtGZSSD6Syr43gZsXc/4oc17p/l4Rqq4LmrBq7LfoKK0mreXOrBO4DIn1RmWD
    6FVjVVgVYEPYHOb1VOs/EelCBzs5oACyRHDJM/Di/eXHmZ4ZZDHXpZJwEW3foz56Jh/m5Y
    1V3QKPHsVD5FE5USw/LzXEJrB4rHNcFNRTJ4qJb+diKXa/UqUaA+Tok//Ptw
X-ME-Proxy: <xmx:TJsla_g6RE6muQEvmeLWHXfXFKKb21JTAZGMRRR8h4U8zB5ImdhS9Q>
    <xmx:TJsla5jOlYYPCJJNGH4Nlmm-8p6ovrZmf5nXYFNO5JhBa-Soh2pXbQ>
    <xmx:TJslaxt6S8euaeQZN79jR05HyCNuIwKgiLJNoWG16mUyAQKXQ7IoWQ>
    <xmx:TJslaxuNMm0JTfzNXBC_-F440e7szitbnF22m0Yk8VC295QC78rnxw>
    <xmx:TJsla75dfK2oi0Q2DWjvHxkDkZONHQGMvhcpDwBdu4yR8Vkow5-DNHWz>
Feedback-ID: i236e4a9b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 15:44:59 -0500 (EST)
From: Josef Bacik <josef@bacik.io>
To: Jens Axboe <axboe@kernel.dk>
Cc: Christoph Hellwig <hch@lst.de>, Alasdair Kergon <agk@redhat.com>,
 Mike Snitzer <snitzer@kernel.org>, Mikulas Patocka <mpatocka@redhat.com>,
 Benjamin Marzinski <bmarzins@redhat.com>, linux-block@vger.kernel.org,
 dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
 "Martin K. Petersen" <mkp@kernel.org>, target-devel@vger.kernel.org,
 linux-scsi@vger.kernel.org
Subject: [PATCH 1/3] scsi: target: iblock: always pass on the FUA bit
Date: Fri, 18 Dec 2026 15:44:58 -0500
Message-ID: <20261218-b4-block-fua-v1-1-32ee5a629b93@bacik.io>
In-Reply-To: <20261218-b4-block-fua-v1-0-32ee5a629b93@bacik.io>
References: <20261218-b4-block-fua-v1-0-32ee5a629b93@bacik.io>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: target-devel@vger.kernel.org
List-Id: <target-devel.vger.kernel.org>
List-Post: <mailto:target-devel@vger.kernel.org>
List-Help: <mailto:target-devel+help@vger.kernel.org>
List-Subscribe: <mailto:target-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:target-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:target-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

If the disk behind a LUN has a volatile write cache but doesn't support
FUA, a power failure can lose writes that the initiator sent with FUA, even
after the target has completed them.

The target says that it supports FUA for every disk with a volatile cache.
But iblock_execute_rw() only sets REQ_FUA if bdev_fua() is true, and it
doesn't send a flush otherwise.

Always set REQ_FUA if the initiator asked for FUA.  If the disk doesn't
support it the block layer adds a flush.

With tcm_loop on a virtio disk, about 1000 O_DSYNC direct writes didn't
send a single flush before, and now there's one for each of them.

Fixes: d0c8b259f897 ("target/iblock: Use backend REQ_FLUSH hint for WriteCacheEnabled status")
Signed-off-by: Josef Bacik <josef@bacik.io>
---
 drivers/target/target_core_iblock.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/drivers/target/target_core_iblock.c b/drivers/target/target_core_iblock.c
index ea65d39fef884..a91eb58599daa 100644
--- a/drivers/target/target_core_iblock.c
+++ b/drivers/target/target_core_iblock.c
@@ -768,12 +768,10 @@ iblock_execute_rw(struct se_cmd *cmd, struct scatterlist *sgl, u32 sgl_nents,
 		 * is not enabled, or if initiator set the Force Unit Access bit.
 		 */
 		miter_dir = SG_MITER_TO_SG;
-		if (bdev_fua(ib_dev->ibd_bd)) {
-			if (cmd->se_cmd_flags & SCF_FUA)
-				opf |= REQ_FUA;
-			else if (!bdev_write_cache(ib_dev->ibd_bd))
-				opf |= REQ_FUA;
-		}
+		if ((cmd->se_cmd_flags & SCF_FUA) ||
+		    (bdev_fua(ib_dev->ibd_bd) &&
+		     !bdev_write_cache(ib_dev->ibd_bd)))
+			opf |= REQ_FUA;
 
 		if (cmd->se_cmd_flags & SCF_ATOMIC)
 			opf |= REQ_ATOMIC;

