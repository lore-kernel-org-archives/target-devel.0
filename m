Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934625;
	b=4xWk6nj4g8LnVWq/mnyZcvR9RD/nfcPQNFQfeQcCDLIhZHPMw0V7/+zuz1sW2m5UX46J
	 PhXSLNoXtEv5ciJeykrjnAx7fi0AcmiAjhizOdWVLncPLtWaeQqWhiZiY89cslOqcUDlp
	 g2KMdcGoOVB6Bi88bQobK07Eagu88kd7Hrd7JC3rbLIv8dMF6fMo+5WZREE8Vwk7Gx/bn
	 tWUoG4dwiJvEcoNw8D6518XhdXk8eiTGrrNe2neW95WbCf4nHwTMUfK8IP0yM66ZUiK6T
	 v+tBqFCDUVDpMfcnTQOETtmhXkuJeFU2dGQNBtui5T3+6lwnOM+XjNLnL9CLWeolIkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7GafNPU4Fp7LV41Yjn2U2Fyu0h7MAQlfF9hsUBi1vPI=;
	b=tKWcTvCBg/yRwusZMo+NY5LNUCyEGojPpa3ckBEmTlCkyfuxl65E5NhS7XjqkL3NLANx
	 738tkbhsQD/frMD9t/uBMwvkRTHCqihsHAYekQebuq40ay+ZgAXlkoRU6bG7d+fWNt7XX
	 vnuXAiNZsJjuvXJJFa2vCqlBoK02mUpqO7S4+kMWV86PCrMa+8lxneQ0jlNain6wLqv7M
	 7ZNyCrt4PrOZKEMqfCAoRblLPEzRiCV4T+3MAKX+9bJUVWxBDPd9p2nNuhXRHEZ7t3aP/
	 yRX5rkwomIQGe83rOIPHTlUdokXZX04T1oVCRaSqMrP7scEmn7c2PzE3onwAzlhMAHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PVpTXNDm;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2833F606A337
	for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 10:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2833F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PVpTXNDm
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so405225c88.0
        for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 02:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797934624; x=1798539424; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7GafNPU4Fp7LV41Yjn2U2Fyu0h7MAQlfF9hsUBi1vPI=;
        b=PVpTXNDmwLrEjJo8zuLekeX9gg79l/gjJ0XAxSPNjkOHDCoFoZDppPCbN+pF0ziHlL
         jChLIfsDsiEsT4KPij3VmiGW16mrLU6oiahlG7/du89KpPVBJ+YzEKsWxb5T+TsFNiYX
         Wzh2F+S8VJRJfzVE07qeqiqBUr2H7etX17xj2c2+yRhZ23js5jTWc/3cZm4QqnUe6ebO
         /7ohtyT+9SWBBSHrLebBN0m1dwBc/5LDkB7bHAdjyp7OyVTmWZdRSsgtuqTcL2lfSAyF
         oVM5qDESISWIMfOTliXgVrg8tnRKc3y7GO1+jYSgJ53x8be8+BB/I3fBZ5O89+9aUPHM
         AETA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934624; x=1798539424;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7GafNPU4Fp7LV41Yjn2U2Fyu0h7MAQlfF9hsUBi1vPI=;
        b=LRK1J4k172Xw75JLlmUNwYMRKZigKMPlANxxvOJXurg+5RrBCsGGWhbpuJao8dzEc+
         K/Gq7UvUrWJlNUEhxVJ8dJBpkbb4WRqMt5AbmixVivXd54CK0eJC3Gu5zyINi/IRGEUn
         8VKoaIRPx/eLn7JUO2I7ufTnjsG2msjNXOWBt1nhqvaWo2/laRb3tlwFbyUW0EwpZ8Ie
         6ctzs76oJLuql08oMVCH6LafkEVBZcsi4UG6GB49eIqJ+qJTZhnyVRaobACFcGQg4Lmh
         WlmmLW6xNDhpaY3W4fzx5hXKsGKlKsin1G0/HB6bv+EOl32fvi92oeBHFv12f4AMf0Kj
         pZFQ==
X-Forwarded-Encrypted: i=1; AL+hErGW5Vj2oRltvDqNT9tiE5jt2WBTZcNjRN92CjtmdnJIySL9dxDTBBl7S4fP/17XtudWQgvGVMnwMXWNL60=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4Mtvs+i7qt8hfqrP0QZuxsH54pfwoB0kW7v/fzTYVZgb7Y4mR
	2A4eb3pilrXZOdABU9s9ddArJimodWb9p6Qjh4mijfBLJLdYvV9nlG+F
X-Gm-Gg: AZFdTZfUWFH9Kw3R5TgBCPnhM1lt5TuZb1WhIstNP2I9vfxwO1PlDVmpcBLQbg50XkH
	x6nRvCIZPBj34BCGyxQz7yaeeha51hNS7oSt0scRU7Mjp/jEZ8YrMQFvBorQFwQkh3wDZJQOWO9
	Ju3sDTfI8+p0oYok32j7pgE5Z9qPGZacRiA1zSuvt6+8JYhPfERKwKdsp5nnO0V8A/aC4IPTh37
	wUei1gPBfAt0j/oNSboFqemadT9j2BEGV7h2i3xPGOqrUQ7Diht6XkCGjsWc3quGrjKbAGsIAp+
	c6rEglM6Vs4qYhxP1bk5/Gn1qMHg8lVM7ktULmfChzpEt1OsIGHrSvY52EzDzCSDuRY2IJ4upQL
	RElPaFk149t2aF7VOt+vHRb1BVWmXJdQi9s3u7QMog8qL8gOpDzPpK8cVBERZAxWUQrYfF8btmW
	i9xG4FcFmk1gIM5TBFtyLz+RU43JkRQdhi/TF1CarUd/3ugj4UQ0MBGa/ilhDQUZi22AgFMqXPh
	Plor57EfUoGYfiAqLrPTJLaNz1QrH6bISz95UyNc5G/IXkAFPLBSlrdNSzgX/63lmTGrHendnYg
	Wrz0QyCRZgFhrJt+Udp9jbZ6vObysidMxJK3+XC1Zd7tKfUYGJ1O3l9BudUAlh3gU6aea6pDdNW
	3IXNWidkGQPWYjExKh/yQHkaGDqpXkllhDJyRLXwX6F0RirnCNr+qDd01iIm64Cn9EAD5I0d+6z
	7kHPqqHquzycv6aKY0+JwAEyLRbrW71vDoyv7XXHoE3sWfLpv1Fmb/1u/vWf4oi0ep
X-Received: by 2002:a05:701a:694c:20b0:1b7:7b48:31b6 with SMTP id a92af1059eb24-1c9ba356197mr1407011c88.31.1797934624062;
        Tue, 22 Dec 2026 02:17:04 -0800 (PST)
Received: from end ([113.199.229.131])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm34218755c88.10.2026.12.22.02.17.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 02:17:03 -0800 (PST)
From: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH 1/2] scsi: target: core: Don't warn on initiator-sized data buffer allocations
Date: Tue, 22 Dec 2026 16:01:51 +0545
Message-ID: <20261222101652.24000-2-sujaltuladhar1231@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222101652.24000-1-sujaltuladhar1231@gmail.com>
References: <20261222101652.24000-1-sujaltuladhar1231@gmail.com>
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

The size of a command's data buffer comes from the initiator. For CDBs
with a 32-bit allocation length, such as REPORT LUNS and RECEIVE COPY
RESULTS, it can be almost 4 GiB, and target_alloc_sgl() passes it to
sgl_alloc_order() unchanged. Above a few hundred MiB the scatterlist
array needs more than kmalloc() can provide, and the allocator warns:

  WARNING: mm/slub.c:5459 at ___kmalloc_large_node+0x120/0x140
  Call trace:
   ___kmalloc_large_node+0x120/0x140
   __kmalloc_noprof+0x338/0x448
   sgl_alloc_order+0x74/0x324
   transport_generic_new_cmd+0x1c0/0xad0
   __target_submit+0xfc/0x2a8
   target_submit+0x2a0/0x330
   iscsit_execute_cmd+0x4e4/0x680

One REPORT LUNS command from a logged-in initiator is enough, and on a
system with panic_on_warn the target crashes. The failure itself is
already handled: transport_generic_new_cmd() fails the command and it
completes with CHECK CONDITION.

Pass __GFP_NOWARN so a size chosen by the initiator can't trigger the
warning, as commit 737a3b535247 ("nvmet-tcp: Do not WARN on
remotely-controlled oversized SGL allocations") did for the NVMe target.
ib_srpt and the EXTENDED COPY code allocate through the same helper and
get the flag as well. A large legitimate I/O that fails because memory
is fragmented now fails without the allocator's warning; the command
still completes with an error.

The problem was found with Claude, an AI coding assistant, while fuzzing
the iSCSI target with a raw initiator. It also helped write the fix and
this changelog.

Fixes: ec98f7825c6e ("target: Eliminate usage of struct se_mem")
Cc: stable@vger.kernel.org
Signed-off-by: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
---
 drivers/target/target_core_transport.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/target/target_core_transport.c b/drivers/target/target_core_transport.c
index 4629c9343bb6..06ea3274ea6d 100644
--- a/drivers/target/target_core_transport.c
+++ b/drivers/target/target_core_transport.c
@@ -2822,7 +2822,7 @@ int
 target_alloc_sgl(struct scatterlist **sgl, unsigned int *nents, u32 length,
 		 bool zero_page, bool chainable)
 {
-	gfp_t gfp = GFP_KERNEL | (zero_page ? __GFP_ZERO : 0);
+	gfp_t gfp = GFP_KERNEL | __GFP_NOWARN | (zero_page ? __GFP_ZERO : 0);
 
 	*sgl = sgl_alloc_order(length, 0, chainable, gfp, nents);
 	return *sgl ? 0 : -ENOMEM;
-- 
2.54.0 (Apple Git-157)

