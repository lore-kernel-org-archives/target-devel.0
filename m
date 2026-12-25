Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166084;
	b=KB1gzbnjsv+BvNwkGGbYbcvZXveVUpbLUxj/kVqvSe+SLkCdHXnwzBh17Z1vBhegJ+TU
	 3n1LL0avJp/llEZO25RaM8AYfXGoMLiS8c1ehqGHVzohpZ6bOzZAnG2BmRKgFbyqO6Sfg
	 uGH8b/iuf/a+pXV+QeyGe7AcjEYJuqqaIyskwmCDt04IJdoKYlZ+VQJ9gBqQviMfVNCts
	 tMVo8Io8e1OAKps64wvL8pNxMcB4VNeiTc0ZuDNsgQIfBv/9pDIadIJJ9vQx8rRamCY6d
	 7inAlYLMFJ7of8cFNlA4QzslqmeJpGZqCJn2DY/2APUsNhTA8G93L8gYl1tzlX3VA4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166084;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=4O+x8fUfy0EJAUGcPS4U5qU5qrBM6/EEnAQIaiNx5qc=;
	b=13q7koyGVS4tOO75YZgWzmd1ZL2sg5S7WEEV0VlJcH2/aLHUblgYRUMvnkkKahAoXJfK
	 MIcUUzohKht3a7xH/wrGYrr21H8l2kBvF/1gafYxJBvPIwJAAwWMNSrUk8eRC2vgf4g4h
	 +VGzbM77+uxvfBNoX1KbAhr6OKASCvAbGFNZLK6NetJcYd7pdnrOlHFsuSeylowPFRlNy
	 P9mV6sEVC+U1d6EVitJoRag86eoL4qmp7ZLllmqau8xLz4RpnNtFxgTgHgEWd8yT9dQKR
	 3nKWvYMfC/+qL9sRQJBksjkThbSk9/ckH9tigxS52WJN2ctEFoJ55g2Inkyo9HT86oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=ui9n3HFJ;
	arc=none smtp.remote-ip=79.135.106.113
Received: from mail-106113.protonmail.ch (mail-106113.protonmail.ch [79.135.106.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70364606A31F
	for <target-devel@vger.kernel.org>; Fri, 25 Dec 2026 02:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70364606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=ui9n3HFJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798166081; x=1798425281;
	bh=4O+x8fUfy0EJAUGcPS4U5qU5qrBM6/EEnAQIaiNx5qc=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=ui9n3HFJ7PSh+vpe9m37RuB6UmfST1sk3AkNBs06rWe0Q+ncBQfVyLY3XtIr+JoQ2
	 yVBk9L8b+Pjx5E+qIoUTMvTFieMKodNQJszhEqHgDH2VFaDbWIYJfX65NJYKAGqrUj
	 6+z7vRWTYcJvPsIqLGR5R9ntGmw5TGCbrAku58OZaig3mLW3iBDcsdti1WyPsQsKYg
	 zLwNtyVbJhFi2FVsEhk096iVhoMA1xgLuMn/czpQOAWUD5vlu0f4/jQokp8v/XfIux
	 q6LGiL5olO6ZORaG5T960yeOhKWuuez/SwJXxZ+QrZRBIJY0EJ7Q6BBDa4Z3I3FRUH
	 EZy5gGBAVC4VA==
X-Pm-Submission-Id: 4jwVDt2zKgz1DDKk
From: Miroslav Cimerman <mc@raidlab.org>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Andrei Vagin <avagin@google.com>,
	Mike Christie <michael.christie@oracle.com>,
	Stuart Hayes <stuart.w.hayes@gmail.com>,
	"Bryant G. Ly" <bryantly@linux.vnet.ibm.com>,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH] scsi: target: file: Honor O_DSYNC with fd_async_io=1
Date: Fri, 25 Dec 2026 02:33:52 +0000
Message-ID: <20261225023352.513286-1-mc@raidlab.org>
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

The file backend opens its file with O_DSYNC and reports no write cache.
Because of this, the initiator never sends a flush, even for an fsync().

With fd_async_io=1, fd_execute_rw_aio() sets ki_flags only to
IOCB_DIRECT, and the O_DSYNC is lost. A write completes while its data
can still be in the volatile cache of the disk. If power loss occurs,
the data is lost.

Copy in the file flags.

This makes writes slower if the disk has a volatile cache. To avoid
this, also set fd_buffered_io=1: the write cache is reported and the
initiator flushes it.

Fixes: 769031c92c8b ("scsi: target: target/file: Add support of direct and async I/O")
Cc: stable@vger.kernel.org
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
Hit by FuzzyRAID, a fault injection tester for RAID.

Sashiko noted this problem in June in a review of
"scsi: target: Allow FUA if no write cache enabled":
https://lore.kernel.org/r/20260609203953.154771F00898@smtp.kernel.org

 drivers/target/target_core_file.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/target/target_core_file.c b/drivers/target/target_core_file.c
index ab9824a4852f..ffb64e5eab5e 100644
--- a/drivers/target/target_core_file.c
+++ b/drivers/target/target_core_file.c
@@ -293,7 +293,7 @@ fd_execute_rw_aio(struct se_cmd *cmd, struct scatterlist *sgl, u32 sgl_nents,
 	aio_cmd->iocb.ki_pos = cmd->t_task_lba * dev->dev_attrib.block_size;
 	aio_cmd->iocb.ki_filp = file;
 	aio_cmd->iocb.ki_complete = cmd_rw_aio_complete;
-	aio_cmd->iocb.ki_flags = IOCB_DIRECT;
+	aio_cmd->iocb.ki_flags = file->f_iocb_flags | IOCB_DIRECT;
 
 	if (is_write && (cmd->se_cmd_flags & SCF_FUA))
 		aio_cmd->iocb.ki_flags |= IOCB_DSYNC;

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.53.0

