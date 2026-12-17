Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485556;
	b=zy5ptlsfSFhv2/4jZf8T9m3G5CpIqnZJ1Uz4AigLmQJiVHGmJ4hgNkGhtdsbYAdIv0VM
	 GtsNxlOANRjX4dlcTvTWdA9YFhN5MOIka9kbm6Sm6i/b3CVxe/zpObaE/xJg6D5KHynm6
	 lbhI3zmF0ZYdavNunfxYciESvHmucynQpbb+tFSLMPtb3HgBFPao2HvM/FVMie6rWHHJg
	 wbI+lzjJcC+0D7S7FRGJKCOfzfjNay2ReQAerLXb7j1QN5h84+sIfBYJsOepgZYx051+x
	 JyiXupNVv8BZjvW5g175HBzZ2T2+raA5DFMvT8xHppPxrXIgOWbcmsY7ZYQ9Yk3Luow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=DWjLevA9OOn1XkanS+/q6csxP2uIO9vFbok/ZrP8aZ0=;
	b=BDoooeqgtULBT6yu7LhYlKqU95NpK72sAjqyYzbULBTegZ/9d2JkeH2/PYSRZ0Yd0uJ0
	 0+zRPwHK0Cj4KdSrfC182/pcL/LQdzNugpIWU0+JJk2JJU0UKy09I8y+3tHgkmIByWoix
	 y8uXMrEAWUQ0PisddWFr75a/j5o8FYKKCyvR6N6F8gx9UUYNg8Dv5DZuZdPKOhXPhoOg8
	 mM5lYx4EiY0rgW0Fbfv7uxLeIlAimHoLB4DRQQJHwR5Kc483FHoOTrEmGGcigQeIf/TQ2
	 +yCC4g4uZJ4TpMsXycRw72MHI+NUO88uQu/WmSBxwrPYRXCyaOYCqyI3mbnhTgbABTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MjqtC039;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE01606A320
	for <target-devel@vger.kernel.org>; Thu, 17 Dec 2026 05:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EE01606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MjqtC039
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so368697c88.0
        for <target-devel@vger.kernel.org>; Wed, 16 Dec 2026 21:32:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797485555; x=1798090355; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DWjLevA9OOn1XkanS+/q6csxP2uIO9vFbok/ZrP8aZ0=;
        b=MjqtC039D5XaqkOAs6EmPQYRI+KrlIDLbpxi25TxPqofjb5+TQqZNHyaZDhYR5p5YE
         Lki49hI0czbt1YJ8YENWouS99jFAy8jroQT2NlrPJPZfKZqIy+6kOI1fBUGeix/nhacw
         iJkrAtBuDdhBTrw3bx8GUcEM5VJv9zI+cF+S6b89E4kHYawzp2tW3oZbko5HQEvGfHe3
         8tY17iqpJMWK3NkIqhPXdgUON3wy8I94FMrnFqvi5iJarvoO591mIQlFRWX6m3zffW3E
         F6N8LF75NeBO15A0cD256v7LGnyND66NnR4aBc/Kw7iQiRczUYYcsD0YB+ctYNPJfTiz
         NLWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797485555; x=1798090355;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DWjLevA9OOn1XkanS+/q6csxP2uIO9vFbok/ZrP8aZ0=;
        b=Z2xV1ZLHD8N+3J0iGPF0b3c0s/ia2hI1yshXVAF90VeNz7gMcgwhahY/53cb9iRAcl
         AYfOzOz5kMn7d1Ke6Olnd21dn9jnII1VNy7/0b7XYy9sblNK9w7/u1hn1aEEuanWruJU
         4jaSsJWrmPoquZHF9ogXTVtH30ndoJiCHGHIVeSR9JBIf29+fHI1rJJ1jtZ9ffngc0Vm
         AOqFIH5ojv65GhoAQ+oi17jAlPvTXeo1NIEqW8+voocCBdvZt3Gm23m2Wif9yJpLkt5d
         BWXqqt2bwfc4Yy/xJcMNhCFPYwvY8JtJs+sO/wFUSN42q/diPXdu1UO4US80TQg0ej+x
         Ab/Q==
X-Gm-Message-State: AB4q+uEVssa91axphQ4PDmaLOUR1LXpwUOp0fC30OsCfHLaHQaOFh/OY
	nsZp1h4oWo95Z9gNQQ3eFYtYrN/Hm4BujctreTLJ/CqDk+e/eK3qk1L4XxHmMysopwM=
X-Gm-Gg: AZFdTZeq9PR5vJFWnYx5QQMvd9AGyrM3/BZkrZgy11B7/Q61JJ/Fp5b0Sr0zq4BfaKM
	JPqDqA977Y1jm8bDpCYNneU5hzp1+GXGdzNCTdS61nh/Z0UJ7wfFgyuNimm6Bi+0Uj9kkON04oi
	pi9QaA65jS0TWHLKLBWB1QTDJ1u+K91ltSbBZZmRXy7dMnw+mQNwPG2S3Wze7AhOYBFf1cJNCH8
	QOTOvz8tYX6X3Qvo+B7ohNLA9GggJmS6vjs6oV1Vr7f45rDw+A9a2uF4yeLJdHgF9ZbeOaq0Gh3
	31Wmmy+UMUwy1bDJnH6EPjc7AO8sJej3HwAYUnfiNJaxw5E6ZU8HuvFdcVZG7D6UHf3R/d5MhAL
	E4QBTPJ1gkJ5jau1lsZ3q3vaFPWoElkDeXk5Is/DDT+gvdbuss9kqxavUuuLKLCNjfpxr9Nq1ZB
	qgqJ1ac/GRnBRUDfzEBQkiePdwNu7pfMK7l9Og4Zn2zt6jWTR3g1hXskrauNBOHnWdz9ADdqBJt
	FRKOsrZDXVZbCvQsRGYurJB/JOmg5IItXeS8HTcuIdt+Sh4J6tcbT2kF7bUeRyS89Tg3Hivx3Cw
	mQg56j3S1OAQWMo5cj8QtCdO87G2q3ro4D8kfDAY0xtfXKl+yRs+XG6asw4rlicel68btKji9B1
	O5uCOdZP4rX9FW+2lHqwSCsGFhC2rnP3/6zDQXB8=
X-Received: by 2002:a05:7301:6783:b0:389:aca9:1cb8 with SMTP id 5a478bee46e88-38a7265e002mr796717eec.28.1797485554951;
        Wed, 16 Dec 2026 21:32:34 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3cf81sm16653308eec.20.2026.12.16.21.32.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:32:34 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v2 0/2] scsi: target: core: Check the I_T nexus registration for non-holders
Date: Thu, 17 Dec 2026 02:31:17 -0300
Message-ID: <362d9b46-7a57-41e6-baf8-d281479beced@gmail.com>
In-Reply-To: <2d7f0a3b-b11b-4787-aea3-b4aabdc0f495@gmail.com>
References: <2d7f0a3b-b11b-4787-aea3-b4aabdc0f495@gmail.com>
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

core_scsi3_pr_seq_non_holder() reads DEF_PR_REG_ACTIVE, a per-ACL and
per-LUN flag, to decide whether a non-holder I_T nexus is registered.
All sessions of one initiator share that flag, so with iSCSI an
unregistered session of a registered initiator gets the access of a
registrant, and a registered session loses it when another session of
its initiator unregisters. Patch 1 looks the registration up per I_T
nexus; patch 2 removes the flag, which nothing reads after patch 1.

Patch 1 is for stable and depends on commit fb8fd1da808f ("scsi: target:
core: Compare all six ISID bytes when identifying a nexus"), as noted in
its Cc: stable tag. Patch 2 is a cleanup and not meant for stable.

Changes in v2:
- Patch 1: replace the core_scsi3_locate_pr_reg() call with
  core_scsi3_nexus_registered(), which walks the registration list under
  registration_lock and compares the binary ISID (pr_reg_bin_isid against
  sess_bin_isid, as target_scsi3_pr_reservation_check() already does for
  the holder). It does not build the ISID text, use strcmp() or take a
  pr_res_holders reference.
- Patch 1: look the registration up only in the branches of the access
  check that read it, so INQUIRY, TEST UNIT READY, PERSISTENT RESERVE IN,
  REGISTER and the like under a reservation no longer walk the list.
- Patch 1: the comment no longer describes DEF_PR_REG_ACTIVE as current
  state; the reproduction text says which READ(10) results were wrong
  (types 6 and 8 only).
- New patch 2: remove DEF_PR_REG_ACTIVE and se_dev_entry->deve_flags,
  which are write-only after patch 1.
- All of the above from the sashiko review of v1:
  https://sashiko.dev/#/patchset/2d7f0a3b-b11b-4787-aea3-b4aabdc0f495@gmail.com

v1: https://lore.kernel.org/all/2d7f0a3b-b11b-4787-aea3-b4aabdc0f495@gmail.com/

The binary compare in core_scsi3_nexus_registered() gives the same
answer as the strcmp() of the ISID text in __core_scsi3_locate_pr_reg()
for every ISID the kernel produces: iSCSI sessions print the six ISID
bytes as twelve lower-case hex digits, and TransportID ISIDs are folded
to lower case. It differs only for an ISID written in upper or mixed case in
hand-edited APTPL metadata, and for a TransportID whose ISID field is
empty against a session whose ISID is all zeros; in both cases it agrees
with the binary compare that already identifies the holder.

Tested on v6.12.113 with fb8fd1da808f backported, open-iscsi against a
ramdisk LUN, with the different-initiator matrix from v1 (types 1, 3 and
5 to 8, holder A plus sessions B1 and B2 of a second initiator name) and
the same-initiator suite: results are identical to v1, with patch 1
alone and with both patches. drivers/target compiles with W=1 and no
new warnings after each patch.

Cost, VM over a virtual NIC to a ramdisk LUN, 4k random I/O at iodepth
32 from a registered non-holder under a Write Exclusive, Registrants Only
reservation, 3 runs of 30 s (IOPS mean, min-max):

                       randread               randwrite
  bit (before fix)     50441 (47991-52569)    54678 (54494-54872)
  v1                   50363 (48953-51734)    54414 (53953-54934)
  v2                   51193 (47651-53026)    52875 (50840-55554)

These do not resolve the difference; run-to-run noise is several
percent. Time spent in target_check_reservation() per command, measured
with a bpftrace kprobe/kretprobe pair over about 1.9 million commands
(the average includes the probe overhead, so only the differences
matter), two runs each:

  bit (before fix)     804 / 782 ns
  v1                  1158 / 1211 ns
  v2                   834 / 844 ns

So v2 costs about 50 ns per command over the old flag test in this
setup with two registrations, where v1 cost about 390 ns.

Ciro Iriarte (2):
  scsi: target: core: Check the I_T nexus registration for non-holders
  scsi: target: core: Remove DEF_PR_REG_ACTIVE

 drivers/target/target_core_device.c |  1 -
 drivers/target/target_core_pr.c     | 99 ++++++++++++++++-------------
 include/target/target_core_base.h   |  2 -
 3 files changed, 56 insertions(+), 46 deletions(-)

-- 
2.55.0

