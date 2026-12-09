Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785278;
	b=XSdhyOkf87TiVMFQbi8oYCgh15fqILTBLf2KSjTCRsZpAexXtI6y6PMq1y5uoNAhagif
	 PI4JTIXSs9iuzomn9OOymHOOeF6x5P6vCjBERIiqEsG6dtN2aRbK3+rSEQM2vBgFuOFjF
	 rr43DZuS4i2OCNAU62Q+vSunyf3K9MSPKPKJBo9hH08FzGY7mowuIUZ32OM82KKyfZUOQ
	 6vsRrKPuXeWFybNFH+tPrEGRarT/AjrhC3rRvEA0M95kGlB4Nz06AEARALi29IxRdAElo
	 QXnlj5kAuBipLKXO7dZOZZwKZQ6ZiBq/gsWnAOrF5IWB3SJ/BbkFgwDFWuyBN9Nxmpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UA6n2xQKlMIkto1oRe+TKGSTPvzIhe0Mm2OO+uhDnnA=;
	b=aLvPn2p0Yinoe0B3pZz0D1UDfdtI1eAQTWoKdGQqJfZswaXzHXkyQio7DEMN84fISwkC
	 lnwgOg7j/LQSRPAhsmku2FiyGf2niX3SEb94PW6sNgDSt8uIhnk/NwSPB9bJfsmg17Z+Q
	 gMnqU9iOxx8JSADeHNvJ6rT8bX+4hhJbkDz2I3KxuRMSKe+u5wYQH5TN/4Erx6RSa5wgn
	 GJVzSsL8XgSlh29ZsAro2pno9GIFqcesVMX+2zQRH0W3BGXlutSsDH6sjEBtZSRe6Lj5m
	 wRTdvSfmiGof+ThNH7ughfqm77nQEAZ6/+EJnaxN63gAdnlUxUwVSYEIlEgnJaCj9gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solveintelligence.com;
	spf=pass smtp.mailfrom=solveintelligence.com;
	dkim=pass header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=Cv3Rmqk0;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56272606A31D
	for <target-devel@vger.kernel.org>; Wed,  9 Dec 2026 03:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56272606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=Cv3Rmqk0
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so296141f8f.3
        for <target-devel@vger.kernel.org>; Tue, 08 Dec 2026 19:01:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=solveintelligence.com; s=google; t=1796785277; x=1797390077; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UA6n2xQKlMIkto1oRe+TKGSTPvzIhe0Mm2OO+uhDnnA=;
        b=Cv3Rmqk0QcIvP5MmFPaJINJO04zCzOyLzltVyMtP7pdGzsatJB7Mvg6cjlEyi52pOL
         aXwUACepu/gESS8aTHj8ax3+KIa9wqGJr3MFehUCW8/rV6ImPT59F/kaKAKUX8KI+s2w
         uBJnwurG7kN1zMMMxeNEZmrUUcP6DnV8Dl4fVxM7K/PR8Z2PdJa9jLBGNj2sUKYZfWMc
         9W4VQ55E2l8+HG/TRjbowtEurbK85OiKUK5E07FEWx8fkwfKdQAtT/qWU0atFAfmGG7W
         qAVy0b1pL5KMtQEmLvTTivx2MClO5e3mlT1qft0OfZSEiA8QEUwJzSaZkuWcg2PGM4e9
         W1Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785277; x=1797390077;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UA6n2xQKlMIkto1oRe+TKGSTPvzIhe0Mm2OO+uhDnnA=;
        b=ZXjPLiixFMYfDQySl0DebJr8/v9SuL30YOZeDnDdFDEUFrUeSThoEalIPnmtyX4pgm
         /TqVeIfbbSqRmBhMNmwsFJ9fmNHOdnREzvauR2kUjWdM/KaS704M2wFySjQOdAFFqOb8
         7rjXRQ4IEiqzU4VP3Vit+lMHgcOsenCvK2tGYihRBUrGG2afXrKQL4BaDhMy0W8reuxV
         3useGbSKYKjjy4Cc/7k8e61gf9Dc4C5iVplrqeqlMqgeYkDMQZBN2vfKt5/isS4F/NZn
         Z5r9FA5ShgLGqtJS1T9FThbTQtMNLhJQOOwsElWUE58Ya2nXVtWltdAQnyZYeGqXS8yj
         iQwg==
X-Forwarded-Encrypted: i=1; AL+hErHldK2Bbusb2piTlMWjjF1lrXpvkrxc8wZRWrbGldWcH0vcdwf86xaUAwKcMlOkrJW/pDkIHeOPQxBgNeU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgJq9s+Q7yH1JGVDYDDksx19X0rRV9ZFAOdeYXsg9sxhlTZbBC
	8IPuGEfz/wMO1UV7AaReksUi7DNiQhsgBxs7osA7hVs4Vp9VRPnQdhmKGQ39DGphJqg=
X-Gm-Gg: AZFdTZcdrxXrt/cJp6Wi9mgbcvWmwaV9+6Yv0SUdKbPb3tqtBv0HxBkYeVbMzjQPgIx
	Y+hCDlLSZL378nP0LnzSjyUAN6xiEQEqME7TVc9o8EDB/7MeC3mUHaqwR26MXRmwSG8UqjPKRYA
	TZNtBehwyS1D+NzwO1Pt7q0GOewycBzulyxi6UBC4npRtMmHWDS+JiBknoNElBxgM71LiJXCdLp
	yUfEGhTAqDct75w5Csq1QugwEC2mieaTm6gyw2O31mE2SFQI3JOwCUistXTd2S9JOLY1uVSVzRu
	bt2T9+DNe4g9GeUVhghfYhuvBc2UTIV9KU043KsKS9+xMSSe2wDtwJ63uaIF7tW9TN7EoNlcVlL
	8O4M2oRs6sgyGXZ0vuOwVEuqjqCYtiKc2WJpU6Mazx0w0sjVZbGi9m9VZS1MUMt7khpU6+IO+re
	AWpxEnxWXIixbK55pEMxUAUv0GIKvlMc173c6PlfB9z1TQuSaL1+79jnGoPH5jGMMGx6XRNpNNL
	2hZSBEpCw3DJgGtZdma/NrvIC4MZBYLt2NhrfzCUgTVNjSRhChz8h+ZgX11b5IKdsMMyx6XFdCO
	9LBqAOonCLghPCWIF6Zo9dx8LUqsWTs9CWLj1AlOYjexCmAFboOz7Ij0rl+nVhUHUVy/kec0LSP
	589Nkx2b9ZIwVsvDMTmsoCKHyE3zjyI5LGT81eLzJnJo5bEY7758tSAGC8Zp5QiKGLm9LwUTK3c
	T+P5fNEhai2tGaNxGEun52JFLTkA==
X-Received: by 2002:a05:6000:40c8:b0:498:1a65:50ce with SMTP id ffacd0b85a97d-4e0466ffd73mr2653652f8f.22.1796785276658;
        Tue, 08 Dec 2026 19:01:16 -0800 (PST)
Received: from localhost.localdomain ([213.86.244.133])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028671642sm2846664f8f.26.2026.12.08.19.01.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 19:01:16 -0800 (PST)
From: =?UTF-8?q?Tom=C3=A1s=20Perestrelo?= <tomas@solveintelligence.com>
To: mkp@kernel.org,
	sagi@grimberg.me,
	jgg@ziepe.ca,
	leon@kernel.org
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	=?UTF-8?q?Tom=C3=A1s=20Perestrelo?= <tomas@solveintelligence.com>
Subject: [PATCH v2 0/3] scsi: target: iscsi: fix Text continuation handling
Date: Wed,  9 Dec 2026 02:55:39 +0000
Message-ID: <20261209025542.89773-1-tomas@solveintelligence.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: target-devel@vger.kernel.org
List-Id: <target-devel.vger.kernel.org>
List-Post: <mailto:target-devel@vger.kernel.org>
List-Help: <mailto:target-devel+help@vger.kernel.org>
List-Subscribe: <mailto:target-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:target-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:target-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A Text Request with a valid Target Transfer Tag continues a SendTargets
response that did not fit into one Text Response.  The target matches
it to a command by Initiator Task Tag alone, and that goes wrong in
more than one way.  This series fixes the ones I could reproduce:

  1/3  The request is accepted for any command with that tag, in any
       state, and also a second time for the same part.  A discovery
       session, which needs no authentication by default, can use this
       to make the TX thread free a Text command twice, or use it after
       it has been freed.

  2/3  An initiator that follows the protocol crashes the TX thread when
       the reply to SendTargets=<name> needs more than one part, because
       the text of the request is freed when it is continued.

  3/3  Every continued part leaks the buffer of the previous one.

Changes in v2, after the Sashiko review of v1:

 - Patch 1 no longer requires ISTATE_SENT_STATUS.  The TX thread sets
   that state only after the part has been sent, and isert only in its
   completion work, so a request arriving earlier was rejected: on TCP
   the connection was dropped, on iSER the request was dropped without
   a reply.  A part is now marked ready to be continued when it is
   built (ICF_TEXT_CONT_READY), a claim is recorded with
   ICF_TEXT_CONT_CLAIMED, and a claimed command is not moved to
   ISTATE_SENT_STATUS after the send.  With a test-only msleep(200)
   between the send and that update, v1 rejected a well-behaved
   initiator's request over TCP and v2 completed the exchange.

 - isert set ISTATE_SENT_STATUS, without istate_lock, before the part
   had been unmapped, so the next part could be built and mapped over
   it, and patch 3 could free the mapped buffer.  isert now builds the
   next part, and frees a command on ISTATE_REMOVE, only after the
   completion of the previous part has unmapped it, and handles that
   completion as a Text Response even if a claim changed i_state.

 - Patch 1 also requires F=1 and C=0, so that iscsit_setup_text_cmd()
   cannot turn the live command into a Reject.

Tested on mainline a881f0a88e12, arm64 under QEMU, with KASAN and with
a non-debug configuration with SLAB_FREELIST_HARDENED, LIST_HARDENED
and INIT_ON_ALLOC_DEFAULT_ON:

 - The reproducers for patches 1 and 2 trigger without the series and
   no longer do with it.
 - Over TCP, SendTargets=All and SendTargets=<name> complete in one
   part and in several (12 targets, one of them with 24 portals,
   MaxRecvDataSegmentLength=512), also with the msleep() above.
 - iSER over soft-RoCE (rdma_rxe, open-iscsi in the same guest, KASAN):
   33 of 35 discoveries returned all 57 records in five parts.  In the
   other two the initiator timed out although the target had sent the
   parts it asked for and their sends had completed; v1 showed the
   same.
 - W=1 builds of drivers/target/iscsi/ (cxgbit included) and
   drivers/infiniband/ulp/isert/ add no warnings.  cxgbit is
   compile-tested only.

Not addressed: when a target has several portals, the later parts of a
split reply repeat entries that an earlier part already carried, as far
as I can tell because iscsit_build_sendtargets_response() subtracts the
TargetName line from skip_bytes once per portal.

The reproducer for patch 1 went to the maintainers separately.

I used an AI assistant (Claude) to find and analyze these problems, to
write the patches and to run the tests above.

v1: https://lore.kernel.org/r/20261209005237.41766-1-tomas@solveintelligence.com

Tomás Perestrelo (3):
  scsi: target: iscsi: only continue a Text command that is waiting for
    it
  scsi: target: iscsi: keep the SendTargets key across Text
    continuations
  scsi: target: iscsi: free the previous part of a SendTargets response

 drivers/infiniband/ulp/isert/ib_isert.c     | 65 ++++++++++++++++++---
 drivers/infiniband/ulp/isert/ib_isert.h     |  2 +
 drivers/target/iscsi/cxgbit/cxgbit_target.c |  2 +-
 drivers/target/iscsi/iscsi_target.c         | 43 ++++++++++----
 drivers/target/iscsi/iscsi_target_util.c    | 49 ++++++++++++++++
 include/target/iscsi/iscsi_target_core.h    |  4 ++
 6 files changed, 147 insertions(+), 18 deletions(-)

-- 
2.47.3

