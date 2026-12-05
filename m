Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452394;
	b=snIWgnNcvBOJOg3dTYo6/yKMXBVYzkwS2TpcpGViIx/8xLVWNRFfYkTtBcNkBPu+0GmY
	 1vP6rL3L+gdomqI/b65jbWfknyf8fM/Tb/hVgzlIB4R4dSlDN/bi6dsfPEiwrr/HhqVY5
	 90NUUnTetZAG/zeY5dcgQS0jxfoZzpSIVJgaG3e7CD/39Uv/ByXLjO4DFJN5qPP7Pr4jO
	 6ujXqKlhigyTxw/hPWlzx1MUd/JnpQw/NSi1vU/3lMS0rgArlgh2WRPismdjmhXbzCDMk
	 tUsNPtDGFxzJG2ag8QXjrmQikNbVZMaSq3Q/aI3NP9nP71r+KFoZfjCJbhCNkrzwA/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0zETCN+/cXF7KvXqMDeI/wMgwnCW5xb+k+ggk9TGe/E=;
	b=F/DkkxQesgK2cnsFfqfCCQtgYUUr9BKQ3xFwfQU0LHJWMcbjrrNeJmM9Kgz4JKKvzUcm
	 yKF0u18dPgjF8WHGerqp8UiHAK79puu34hqC/7+tVTXk4NFMa8td7sBI8rkrhYIWE98zc
	 T1QmqnR0diD9O2cyM2uh9o/VZvNpcIqZ0Xc6IbveAxbollu8IQ/I4GloasVv9tarIb8tN
	 6nzt+XahUhjOCP70B3LxfmpFf2vdudHNqrNRwEFqvMeIJNwS6YUPWMuGajJ1mpKliwhBj
	 kR2j1099BbazlSsy7J1KJ5fa7+6zILAUy4V2IGWkfSzQvdpwGxHqI2NuVckFLspTDsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nOjFQ1DF;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C211606A330
	for <target-devel@vger.kernel.org>; Sat,  5 Dec 2026 06:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C211606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nOjFQ1DF
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1766594c88.0
        for <target-devel@vger.kernel.org>; Fri, 04 Dec 2026 22:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452393; x=1797057193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0zETCN+/cXF7KvXqMDeI/wMgwnCW5xb+k+ggk9TGe/E=;
        b=nOjFQ1DFQxQA1j8COKpKBotRm8fHpRq0o1GK/h8/oqnSOpA9c3GS4Qf1/UFI/Tk3Ew
         c9YhH1gYlGcDcsN/ttgaBaX1D4yrlxk37DZloVzcpnBo2+ZGmdDqCM9rwEJX4QsFARCH
         3NQh8BJPJPPMwdsCYbEFIIDRvGxLoL+t7qwKcuM+jw6wMga+7+1nlw4OR2/DGvRsxp5+
         fe+8SIQtn/pMrLwWdgX9M4kJDEgzgMkQQ3E9fC44S6Mrd1sRozllD4vMi0WDxZOfJ0Ea
         Q0xMbuebEYeRYB8X/u8G6/HnDm3MboqXouO5zJGbIe0sEoGzPfmJbVuGfC048luxPMc/
         4VKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452393; x=1797057193;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0zETCN+/cXF7KvXqMDeI/wMgwnCW5xb+k+ggk9TGe/E=;
        b=cZFFx5sM5NTBMAiQ0toPnp5G269DLbJhoOnTzeHLVIEeAw+L+YKPg6oJCEHCApq8iH
         CY/uRu8bbkjnzzjxq8qli/eVEPOi1pBjuw5RiRsYUQvukK+QkRfMcXrQSXD83eDQBKFZ
         Td3zcydvseHNWjOgP0VANHqV6pA5mOPZ1GYWPLvidxHYvdGwItzfY7/J6zj49Z7SGInl
         KHoxgnAbUk6or6NmYJdZsvJssbia+zeRzyUw+zO9w4l4NcqndWe14r9Bwdr6aH77965u
         b0bs0aVzygf7P8VH5wGb7G3mgFY1PLzN/iP/uAFYYa9WBZSBtKRHSbJ2ixTlfuAPe6vi
         Y5UQ==
X-Forwarded-Encrypted: i=1; AL+hErHYz0G2ibCuNBQ/tYTJy9cfGM/fzNQioAgNC0v7cBzcbz3s0WCYs+7IVGsB4YAdMWBmgKfi97cIih0p75U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGZxdr2+aOOKV27HFX2DsMgaAdMoB7p5W+CbbTeivfq1NzAxMz
	S14TH1IG2MS7YRoEnTtaVgyPrFgGByV1xENmhSWTWFSUxvYeaf0hNW3f
X-Gm-Gg: AZFdTZeU6ngrrPyP4vdPwLGkcw2Jnsku+c+3wYY+a0yO3JM6LanMTJZZLJc+CFRvLfQ
	K0Q/P7RBU7xEJgmyUW6e364f/nh/m8GVusDuHK/cu4bUAr7X+cTP5NPOm40EHWzo+LzChDzwtAn
	83ah4gf5BXy5TFZ4YXGYQCdmBxkMYSUGKJDvPzPIiJ6n5YXVuCeMbp4cO8Oy2EbzjI6bdrZ9GH5
	evEU12hWqEQP9xDRR+h5kvaOKUqSyHBMySNQz25Z5wWqJD8ASKGP+MauzuVbN66Yx1KoYAvtZ+K
	uO95G/NzdeBFH30+hZwsZ7Qso6g09v4dG06BRI9ItvZuZsm5PXzoZOsxO/xcC18SjyXVxu6tGOA
	05bjKizgawYgTC/cekjMwgJxEMeW5l6C8he9yE/Ci8JXhSvliKDtepjCUxf0GrRwwAtLaH/X7vh
	cfqXi+sX7u1w11T6CZCYm5+HV5dfKEWxKLbp/ivgYEdW/pcQbo/X3ud/S9fKi8s/ATGEthxeCh2
	QggI21ff+8gDNJ+NPu/uDaH9XbORp/izy7ekAQe9ZFIDUPgX5ug11kP7FjTMhRd+97m4ZrxzNH1
	8o44Sxby7ogamB4hOfR/qgEd6efZmzjG22/xFvv0WtM0GBCLvRBULFEQ/C6TgcK9diQ=
X-Received: by 2002:a05:7300:ed85:b0:387:43ad:1d4c with SMTP id 5a478bee46e88-387520b0abbmr5398598eec.7.1796452393097;
        Fri, 04 Dec 2026 22:33:13 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm14612341eec.15.2026.12.04.22.33.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:33:12 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Nilesh Javali <njavali@marvell.com>,
	Manish Rangankar <mrangankar@marvell.com>,
	GR-ETH-Storage-Upstream@marvell.com,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Sathya Prakash <sathya.prakash@broadcom.com>,
	Sreekanth Reddy <sreekanth.reddy@broadcom.com>,
	Suganath Prabu Subramani <suganath-prabu.subramani@broadcom.com>,
	Ranjan Kumar <ranjan.kumar@broadcom.com>,
	Brian King <brking@us.ibm.com>,
	Russell King <linux@armlinux.org.uk>,
	Satish Kharat <satishkh@cisco.com>,
	Sesidhar Baddela <sebaddel@cisco.com>,
	Karan Tilak Kumar <kartilak@cisco.com>,
	GR-QLogic-Storage-Upstream@marvell.com
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	MPT-FusionLinux.pdl@broadcom.com,
	linux-arm-kernel@lists.infradead.org,
	target-devel@vger.kernel.org
Subject: [PATCH 0/9] scsi: fix missing locking and dump length checks in several drivers
Date: Fri,  4 Dec 2026 22:32:20 -0800
Message-Id: <20261205063229.2518424-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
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

These 9 patches fix bugs that an LLM-based audit found. The audit checks
code against the rules stated in kernel comments, such as "the caller
must hold this lock" or "drop the reference when done". Each changelog
explains the rule and the path that breaks it.

The patches are independent of each other, and each one can be applied
on its own. They are against next-20261204 and also apply to mainline
(007722b8211f), except patch 3, which needs linux-next.

None of them was runtime-tested. There is no reproducer, and I do not
have the hardware. Each one builds without new warnings with W=1, and
checkpatch.pl is clean. Details are below the --- of each patch.

Tools: GLM-5.3 drafted the fixes and changelogs. Claude Opus 5.5 checked
each one against the source and rewrote parts where needed. I reviewed
every patch.

Praneeth Balasubramanian (9):
  scsi: bnx2i: Hold the session back_lock around iscsi_itt_to_task()
  scsi: mpt3sas: do not keep an enclosure pointer across a host reset
  scsi: pmcraid: Take host_lock around scsi_report_bus_reset()
  scsi: ipr: Skip dump entries whose length is not a 4 byte multiple
  scsi: arm: Fix eh_abort race against the interrupt handler
  scsi: csiostor: hold hw lock when issuing port stats mailbox command
  scsi: fnic: Hold fnic_lock for the oxid calls in the FIP timer work
  scsi: qla2xxx: Hold qp_lock when completing command in abort timeout
  scsi: target: core: Fix PRgeneration race in REGISTER AND MOVE

 drivers/scsi/arm/fas216.c            | 11 ++++++--
 drivers/scsi/bnx2i/bnx2i_hwi.c       | 11 ++++----
 drivers/scsi/csiostor/csio_lnode.c   |  3 +++
 drivers/scsi/fnic/fip.c              |  7 +++++
 drivers/scsi/ipr.c                   |  3 ++-
 drivers/scsi/mpt3sas/mpt3sas_scsih.c | 38 +++++++++++++++++-----------
 drivers/scsi/pmcraid.c               | 13 +++++++++-
 drivers/scsi/qla2xxx/qla_init.c      |  6 +++--
 drivers/target/target_core_pr.c      |  9 +------
 9 files changed, 66 insertions(+), 35 deletions(-)


base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.25.1

