Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436222;
	b=3lb+LrI1JojEZTJWKWQZPY0TRv7V/hUzezVNa5gtIKeJ6k9IOUGpmWIIAA2Erig1Knda
	 Iw1o8IwL1w/19p6T9mKEfF0fBfiUiJkykZpfcoQLk85ZqX3gZv+ZCR0+TP/ecd4barhLB
	 1L1uXnQ7kHPAhI/TeOadRVXbGjtRx2pEg3YLqmffu75SZL2saxY/gm9q9UI8TwIFnELP0
	 oakOiSSVGaEOci83HeyQ9JIeWN150qaA3WO+QDNm/8DTELT5od0PrId4GS0blUBhNf9yp
	 KgQzcGggRsKxdzVYfFt2Q1ZhNwbzR4i18L3+YhdF8hUGMLxIN6p/6WASDl9Z1fKtqPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q5b6wJA/JbK7wSj7yE+9dy/KQ5QadjfKzBILt3FTGTo=;
	b=4J5sPqOOmX7nflh68QQE2vsYti8nBqpoJot4nf3jFQuIqaVY5M1qH7TzC2r2pU1sh3MF
	 7TvtO6VpVFhMs3vSJts6esGGPeent9RicRbisb6Ng03weY1a9z1Hn4ooHwafipN83RBIr
	 pz/Np3bED9JKDa3+x5CKhhl7iVF+bkqkbrrvfQK7QN9EZhau7qmcUUwjdqI8osa7GVpAe
	 doFU0F2fWvlmxRiPASLjXjBsgR6u5aLYGchpBq2xVHEVh6zwJaNpNJirw5S/PyhUnvmHO
	 Bk1C46SmMwQLlA3LXLONg4A9hBVsfqCtV+r8826cR8QbsvdFKK/nl/S3BE6udV9+UWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oyptk5df;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC35606A339
	for <target-devel@vger.kernel.org>; Wed, 16 Dec 2026 15:50:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFC35606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oyptk5df
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1bf5f41deso1035193a12.3
        for <target-devel@vger.kernel.org>; Wed, 16 Dec 2026 07:50:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436221; x=1798041021; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=q5b6wJA/JbK7wSj7yE+9dy/KQ5QadjfKzBILt3FTGTo=;
        b=Oyptk5dfoIzHfdLqshFc67pdoj1HHyMEUNOotgMBTAReDXTdWTZhpVK490fQm3Bq1b
         iauF+8bR5b+p2lM1eh5gCG6wszCkuTL3G8Hoc9DP3+6Rjb6iEXSIEbbMWY8fxLB8Ltqx
         WFokRceuloo0HjRYiIDAaZ8RTZZx695Ra1Spjyl5GJJqL2qo+bzQTO80vhc/wG92wD4x
         +q2PuHZV/lNNvdCv/VwzjwTOGAGN+xQMVW2sO4Sq0lwsGV6WauRgO0p4os3HwDzUX//5
         dkej4yO6FGN0+vB2gu3MN5aPBAJ2r3z4CoYNDFJFSrsQykiykBzd/8HRY7VpR9AGppR3
         9Awg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436221; x=1798041021;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q5b6wJA/JbK7wSj7yE+9dy/KQ5QadjfKzBILt3FTGTo=;
        b=wb9KN0In813BZja5LfOHK3jJppQro59AdcY2u1iOUeIvf8nSC9aFjxSjFO/leMmz8r
         Ls8CPtFBuZcH6yQe6KWKuysOimj4s38S077U425OY41tql9XFi3+4GyQx1UYi9rSMxIF
         jXvFUJg2NE/SKXZwLRNmmjSMI8+8wsM6ei9D6w+9RfGEyDmVZ6KnNJe1b7KdVfK9ZJEa
         9fTFvWhBxGFoVsOK8WeoUFTRHm47ohWnS5Jr/FcZDcQhP/DUayEbfO5HvNAnEP9t6XLv
         ttWD2Xn4L7kixVSR4kNTIbhBim7A1TjzgNSV+BA6VGUcK/dHOquyzSZqPyQJ1OAV4zaU
         a2nQ==
X-Forwarded-Encrypted: i=1; AL+hErFjGv7pRqoMK88UCfBneuKYVSw3LBDMxMYkrtEaPIB9GFSMIiE5qpkIpaG+MwtGyST0cc73TCB+JZ6hoCU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaV+GnMb3u5A449OHDaRqbW/aTN0LA+n/1Zng1PPte+9GPbbpd
	a8WHN3I32ywDQv7VGteuuM02SpXoChQJB2Jdywj99hDKzevcFZ/O+pQHtrgSv31jWKk=
X-Gm-Gg: AZFdTZfIUw4KUVzHJ++bTPVOKyEJy7KAFPFWN6CdLk2ZAXv9Q+EDOtZ06BswRqpmL6d
	WCZPl8Qv4krLKwcYr7dAkZY778cKGbhdLnYXRDFeI+MFXUx0mGxcg1wk7iIgFTKRJ+RGtHLK5HC
	QyBPlDsb8UsscGgQ+/aHEIZ9IqaNwOfX7R365P7LirgISkN4uG089oFqY/PzIUlgwi8ZwaLoyp1
	tLVcnIFoLJIV6vLyfQ59S4neqt0df2cZQC040AT7W1f9uQrc3fAvf39JK0NHTjzz9nBiPuRNnFM
	qzPjqSe70LqjHBhPtdYNW5eLB7hE3CmLJqU6l6L5MiLM8FnvwEa6LdyP3AGt5+kqJTh6mVb5jN5
	FR17nntD5aOwvSHxKHfXSXDSg9pqr4MFryLLtrWz8RDKH8rqs4csNrweTGefc9AL5AN3zj6wk04
	k6LeAjrsHaWVpPNAHYcmh+wsJjTDHsWryZm9fRxsgPtQxNlWxWrJxLMWZHT/GJ6VOuKLcOdy6FU
	2BbizUTv1VBfhGax6UmKDsaArYoluXkvAbbKeMbVtwdbtqDAGZm4cRtLyDMx/dtm5JeJItIH4s6
	TrrxgE4VVT1tiOIzpxyUBemkzEuafnvJGRucTjbmc2YzELpHz6H0qRi6sKPgOzVhlZL8eCVZ2RH
	8tbowMNlwB70JWucaBWxN2UnmQkX4n16ocVpMkOZX+AIlLNsSJVKzRMj39YZdcZcTwC3Fz70ln3
	l19TY+YsFcarfYIPe6HKxPbpPSWhGWvgMwHMPwHrTYAQBKUHgDSxpbwQ24QCh0MtNt2wplSwxYc
	8FS88/Tl5Tv8VWI/o5ismuoX0b8iMXFEqtYcbkYC+iNJ9KLjAUaN6VAWX9wXtvnAuLVcqivzES3
	1Q==
X-Received: by 2002:a05:6300:210d:b0:3e1:e757:205e with SMTP id adf61e73a8af0-42860498994mr3293969637.42.1797436220868;
        Wed, 16 Dec 2026 07:50:20 -0800 (PST)
Received: from end (ec2-13-237-147-153.ap-southeast-2.compute.amazonaws.com. [13.237.147.153])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae66ee7sm3318918a12.5.2026.12.16.07.50.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:50:20 -0800 (PST)
From: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH 1/3] scsi: target: core: Don't abort XCOPY pass-through commands on LUN reset
Date: Thu, 17 Dec 2026 02:50:07 +1100
Message-ID: <20261216155009.93582-1-sujaltuladhar1231@gmail.com>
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

Since commit b92fcfcb687d ("scsi: target: use the stack for XCOPY
passthrough cmds") the READ(16) and WRITE(16) commands that EXTENDED
COPY issues internally live on the stack of target_xcopy_read_source()
and target_xcopy_write_destination(). They still go through
transport_generic_new_cmd(), so they sit on the device state list while
they run.

A LOGICAL UNIT RESET for that device, sent by any initiator with access
to it, finds such a command in core_tmr_drain_state_list(), marks it
aborted and takes a reference on it. The pass-through command then
completes with TASK ABORTED status, xcopy_pt_check_stop_free() wakes the
XCOPY worker, and the worker drops its own reference with
transport_generic_free_cmd(se_cmd, 0) and returns. The TMR worker still
holds a reference. It first waits for the EXTENDED COPY command itself
when that command is earlier on its list, and then calls list_del_init()
and target_put_cmd_and_wait() on a stack frame that is gone and has
often been reused by then:

  Unable to handle kernel paging request at virtual address 000000042543d951
  Internal error: Oops: 0000000096000044 [#1]  SMP
  Workqueue: events target_tmr_work
  pc : core_tmr_lun_reset+0x7b0/0xcd0
  Call trace:
   core_tmr_lun_reset+0x7b0/0xcd0 (P)
   target_tmr_work+0x260/0x37c
   process_one_work+0x5f0/0xcb8

core_tmr_lun_reset+0x7b0 is the list_del_init() in the inlined
core_tmr_drain_state_list(). The fault is a write through a pointer
read from the dead frame. PREEMPT AND ABORT drains the same list.

Making the XCOPY worker wait for the last reference instead deadlocks:
the TMR worker waits for the EXTENDED COPY command, which waits for the
XCOPY worker, which would wait for the TMR worker.

core_tmr_abort_task() never matches these commands, because they do not
belong to the session of the TMR. Skip them in
core_tmr_drain_state_list() as well. When the EXTENDED COPY command was
received through the reset logical unit, it is still aborted and the
reset still waits for it, and so for the copy to finish. A reset of
the other logical unit of the copy no longer aborts the pass-through
commands queued there, so the copy now runs to completion instead of
hitting the crash above. The pass-through commands also no longer
reach target_handle_abort(), which
would call the .aborted_task() callback that xcopy_pt_tfo does not
provide when TAS is disabled.

The problem was found with Claude, an AI coding assistant, while
testing EXTENDED COPY together with task management functions on a KASAN
kernel. It also helped write the fix and this changelog.

Fixes: b92fcfcb687d ("scsi: target: use the stack for XCOPY passthrough cmds")
Cc: stable@vger.kernel.org
Signed-off-by: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
---
Tested on v7.4-rc7 (arm64, KASAN and DEBUG_LIST) with fileio and iblock
backstores. Without the patch, a LOGICAL UNIT RESET racing an EXTENDED
COPY from another session crashes within the first few dozen attempts.
With it, 2000 rounds ran clean and normal EXTENDED COPY still works.
I can send the reproducer off-list.

 drivers/target/target_core_tmr.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/target/target_core_tmr.c b/drivers/target/target_core_tmr.c
index db7388e20..b69824231 100644
--- a/drivers/target/target_core_tmr.c
+++ b/drivers/target/target_core_tmr.c
@@ -321,6 +321,15 @@ static void core_tmr_drain_state_list(
 			if (WARN_ON_ONCE(!sess))
 				continue;
 
+			/*
+			 * The READ and WRITE commands issued by EXTENDED COPY
+			 * live on the stack of the XCOPY worker, which returns
+			 * as soon as they complete. Do not take a reference
+			 * on them here.
+			 */
+			if (sess->se_tpg == &xcopy_pt_tpg)
+				continue;
+
 			spin_lock(&sess->sess_cmd_lock);
 			rc = __target_check_io_state(cmd, tmr_sess, tas);
 			spin_unlock(&sess->sess_cmd_lock);
-- 
2.47.3

