Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972365;
	b=V8DLvzMEddnzCVzTpdMeX5tBm7fTu29To/MX7xRuCL5TfUfPckb6bVdoJu66SrE8H+iR
	 p9lrasCmNQPKiPNJu/BtUBcOgL/SQAwGNnUroTio0P2DHZFpbZXrKg8wKtMWtNCsV2Rjk
	 2di9n3BZWvRRnwzbnN5sSmh0yo/deMzcO4iKob3C8CpK8T1eudM++UoSq/09A/OLDV+ly
	 woTUIHFHwu+2vblej6B2VeD431lL7CrFW96VDcKscD25e+h88Gbxo8Jchg+JSGuODea3A
	 xGuvbRRIQJQQ0mF2L9oHeeriM8om2TCGC9j1LELXREtGrg6gf95t7OHH5UDp8B9WH8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7wdX1UScd6/UlfSB3bcXz5Ub1v+LTB0ZPGVLujB74Y0=;
	b=OG4BVHi3aRsAIAT44tWOdd04MKCR/iAGa1IUkuW6qykurmFvWMxBeDQtfCY/y4AV5MK8
	 wQ+aE+ajCSDypkZMMJZwIi1Knx+I+4c14kM5a9W+Eo70LoQIApnTY3VIrdHXLrWWU5bJE
	 gDu528sQOlniDaw1XVg2gKQTswL1TwvVkkzkAf2v4u6+pYkaNkv979/YxwKuPCti3mzlt
	 LXykdpBvHElSy4EJFVGAfDaHlU2E5NVLl/Oxm/ZzD2UvTPQwWUm0W8UGyGkyqZdY0q+Th
	 MjcHljLQ+3XASuR/KGW3iaulj4EP0z2W4S47Aejw3mVB2QztIOr6Z96X6IH9/a98RUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHY3zadA;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20F54606A33C
	for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 20:46:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20F54606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHY3zadA
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f72cbf9d45so9168085ad.0
        for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 12:46:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797972364; x=1798577164; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7wdX1UScd6/UlfSB3bcXz5Ub1v+LTB0ZPGVLujB74Y0=;
        b=EHY3zadAbElIBW+ZWveiEsy7USdoZBmDWi8FO/b7ue/i+tm9BEujRjgakvBaMQnQL+
         Wr8tKKzXneCGWv1oWo337gEilKOI7NGm9U9mMHk5xGOKcp/fvxMgqPg3szN/fHBTc+bJ
         9HFt5zrGALBHm7i4uN5W0AH0pDiTpKwSgRIXtdFfEwLn4xQ393wMhrjdJ/Ibxt8esVFx
         iDXIqE/zXiNIvc+proMLQBnzEVNtn0wzYGLlCYXwowSTR5yebCxXI+MjR8nhdqenPmK7
         pNcT8pu7FxvPEsKub2EwmqTp25v0TeHBfMkMaVMUsx+tmMHxKOY9WmThkoMdsIi64twy
         rQuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972364; x=1798577164;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7wdX1UScd6/UlfSB3bcXz5Ub1v+LTB0ZPGVLujB74Y0=;
        b=bQksTBD0HLAh9zsAJWYJFoyxcoYJzZ/4kpiP4xjEGCuIzDyT+n2vn11vFh6gZMF73J
         Gt6iYBzvTGFt6ucw2nPbKyftjwy/z5MPrD+LiDNgk+2A6qNp6UvyULDRNkuW2+fxZNQw
         ItS+3vum7kJCfy2D7TdvjYCfYs4+w8bUlZ5c+z7pZYAeswubJSWfDtzWY1QWPvFgTZG7
         9mkjOUHmfoaRO1WEx0GyqjKkhBc/wmeWtlaFzNwkFDk1druZ0iC1AIaZAVKKpgvnM26C
         IK2pk+LpGs7ZpRc2tHI8retKE0p6c4pTZ42bG2BoINFBSYWTr6VwLz3b8vgCxfWBN0mT
         tKWw==
X-Gm-Message-State: AB4q+uF5c7y8s4a1ZiAfUx7ttKWhLVnQeTGRNrHMEKb9BgPwDmTlpoqp
	vn0JL30YWwC0GI52j1vWKQJPN+wZFgmetz5+DAhbIgAV1ULNhe6ltZOE
X-Gm-Gg: AZFdTZcmKGpYPp+3nYyYgaiRkPkckgdfJFx8mOlwi5bKuAojrvDtGousBigMlXDpuqd
	KNbTYCWHZaVArfnIetaiFEDLIYip4KAJ5Bklew/bTvFzgAebjKI5xnflBv/uVBG0ztVMXRconh6
	Q4xPZix/LVdtf1xl4cjtzKJvNoHmfbAL0T6YmWi+s+zk3hiip+Tz0ZSySOqri66hSmuAa3CSgvZ
	7sr6MSJQjKxajyMINCAi5dNqlFqGxsnyv2KvWY4g78zEe02NVXCLJpK06K9MnUeVGSd+Jmx9Jqn
	sZd/pgmHGaV2a5DKjce6uZF2KH2Foe+UpHk04YRxg7Y0GLiXzAa6AYvyxaAq8AJw4GscEE7o79v
	mpvJmlkk6PSpEzm/PmbeXj3s4UdPOwzyZfVMvwFAhxCjs3SZKukzUxBNklLYphx7FqOpGglMvBh
	BKRcn3FVT5eckG2l09Qwk3isVhdlB9tWpkTEn+FfJwfMKY94we67zzVdtK7h+7kJH5/bwae3Q5l
	GZPe8mCh4RzmzXKcqAtQEV+B8NwDmZRkJH7YSgcvBMY2V4Sj6z2ta4uIYyZbvmSXfaB2XRHPCq8
	U17oE/suXuThv2iP4A5bwwd2I7WLni2tUKjZ2YCxzKjTNDq9KFWLS5cbEi9ogFCRYgXQcJsPNJN
	9NLr39gONM39q01vqqA==
X-Received: by 2002:a17:903:32cc:b0:2f7:4b45:29a3 with SMTP id d9443c01a7336-2f771d44002mr26193545ad.6.1797972364289;
        Tue, 22 Dec 2026 12:46:04 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f594cb6e6fsm74898965ad.30.2026.12.22.12.46.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:46:03 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] scsi: target: core: Three persistent reservation registration fixes
Date: Tue, 22 Dec 2026 17:45:05 -0300
Message-ID: <587aaf39-8803-4dd9-b42d-a132f4a2fae5@gmail.com>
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

Three independent fixes for problems found while testing persistent
reservations against LIO with two iSCSI initiators (6.12.113 target,
fileio backstore). Each applies to mainline on its own.

1/3 makes an allocation failure during registration report INSUFFICIENT
REGISTRATION RESOURCES (55h/04h) instead of INVALID COMMAND OPERATION
CODE. The failure was forced in a debug build.

2/3 releases the LUN ACL configfs dependency that a SPEC_I_PT REGISTER
takes for the local and every destination registration. Without it the
mapped LUN cannot be removed afterwards (EBUSY), and after a bad
TransportID following a valid one, removing it hung in
core_disable_device_list_for_node().

3/3 stops three lookups from taking a pr_kref on a se_dev_entry whose
reference count already dropped to zero. It was found by reading the
code; an injected delay in the lookup reproduced "refcount_t: addition
on 0; use-after-free", a 120 s stress run without the delay did not.

These are separate from the REGISTER AND MOVE pr_kref fix sent earlier
today:
https://lore.kernel.org/all/88d5e94c-4704-4d32-ad5e-08f354102e03@gmail.com/

Not tested: SPEC_I_PT with ALL_TG_PT across several target ports (the
test setup has one TPG).

Ciro Iriarte (3):
  scsi: target: core: Report INSUFFICIENT REGISTRATION RESOURCES sense
  scsi: target: core: Fix LUN ACL dependency leak in SPEC_I_PT REGISTER
  scsi: target: core: Do not take a pr_kref on a dying se_dev_entry

 drivers/target/target_core_device.c    |  8 +++++--
 drivers/target/target_core_pr.c        | 29 ++++++++++++++++++--------
 drivers/target/target_core_transport.c |  1 +
 3 files changed, 27 insertions(+), 11 deletions(-)

-- 
2.55.0

