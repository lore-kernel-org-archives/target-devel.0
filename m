Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203729;
	b=LmfiLpV2UMrULeSYxVHlSqReIrJ3jtQMl3CrcoqpGPDDWz4AsE7ElqpFCvwkdYN4bL82
	 7pg5vaBAGoxDW/N4Uj8IFvGg+RSweDw2l1R+kFfQRds8vmVSRH0XHSwItTpZvf8rllwMv
	 5ywpmdEQRwiuZd6nqaLM4GRF4LmdT1N+qMLjYLZ7zhF62fJTZqiR9YTyfaSWlR9wFVtQF
	 jC7TwshW1LCqeJo3cIl4iE1HfzC9g2EdTSsUAXtMguXGmKboU+tLgl6PspzGUTZSq4hhA
	 JoUSn6+VYKPZ3gWqVt5fCEMt9cA8SOJyp1rc9P+Qt8xOMsN+4yA6VxTtlEli5jIuaVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VEtNQHULe5Ku5fNV8vcwLexfx2F/2QNdCbVQbVJsxU8=;
	b=xm5tUbyTEHKkdYrBT/EirvFb+7mT/o3VLgXwtY9sd57jt9EBfvFO7NHMeLncra36U6aY
	 ni6LrmZxgj1xgYW2i6H+YdyzXQby7QyxLt2E47exSCpHwuOZvdrV7MhrLbUsrMnTiEdH8
	 vQWoGJOFemuEQm9exL8jOyNAuKS2nt4xv5qkJn8m6qtGCnsFAnD4jpuZFP7I8sUDVcqY4
	 gIXN/uZC3l5ZjEtIEXxpcKO04b0MtG2+N0VuNPeD1XsPsA+w7b7ICQXu0RTtcaV40lg+J
	 o9m7YPnB8PC36nHUo7oP21rkJUwuiUDonE2Jy7nu0OalU38/T43r5Ye0MfpoN1JlScA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0qEbmZK9;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F9E606A32C
	for <target-devel@vger.kernel.org>; Sun, 13 Dec 2026 23:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4F9E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0qEbmZK9
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so2300858c88.0
        for <target-devel@vger.kernel.org>; Sun, 13 Dec 2026 15:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203727; x=1797808527; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VEtNQHULe5Ku5fNV8vcwLexfx2F/2QNdCbVQbVJsxU8=;
        b=0qEbmZK92k6LV4RqmP90DAf9nHsU8ovoQg7C81ggWGVrD8Yz6hU1HEq0g3noo6ZeDb
         VSsw8gnIKBUeawYCnYnsvYMX7V/UZO8VHt4ociRWMpchcVOy4HX1mcnp0ARzmNmboULj
         co4rW5qoq0/FwUto01MeQTMj7IZjXNEp7LGrvdNsr8I0ofF/xUHTuEMKGJnGX1tgCAfb
         nH/OHQBvMvM9m1CjP2gcWUuVuaaYvkHG6eKGqDX8rFX00NBhCGejdJDdFuuoQMn6NsWS
         +dx3uqiZXlmKIVHs+03UKFqS/16bUPw0G88zqc2M7W/OKskYrYEkKQIXTRWt9XYCkirh
         4Kdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203728; x=1797808528;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VEtNQHULe5Ku5fNV8vcwLexfx2F/2QNdCbVQbVJsxU8=;
        b=OKLGCuhxP5lT+cll2uA70jzv3JCtfoITCvz8uDzNl8JPqKevnlZQ7K1eTrBt0KHBb3
         +GW/NMfxyTFxk2p25fxLFXmMXJIuuK6ENCwDVEY21DVJsfVRfBEyDqwg3SFJ1esNPVnT
         X5TUjAcXVgBSngp+8ls+xkyHp71GXe9nBQBfPzs90Ec47z3J+B+D1ka5nEOeSX1Py+1N
         h+XqyJ9tKioKF/DMby4VwtxY7nNJpd7t9p0Yy5eaFh8NlfRWMHF8fz+mwg/hSYd9fa/P
         ESe2RZoOoWbzaXyp3qwfFGo6gnyPJvQWQnzEVK3YUOEANk5jGTaOGbDZSRQpBOKSmJVZ
         pZ1A==
X-Forwarded-Encrypted: i=1; AL+hErH7jvvhlh8xSqXZrMLxRQRKT6J/5NNCiFgXyH0U38i4p7IUQmR9GeIgiAsM3OiiljyRrZ658iz8d2pe7Rs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9591n6A14pMUpWI2DMU6tlb9QNxYGINQ1fvGvMxtUeLiBsaJgx
	9RwrD7erxSVEargR7FjBZfqam9vrlD5ICBb7iHyD6tCnNccRQ6A7cyEP
X-Gm-Gg: AZFdTZfcaq9Bp6CCw48yQ8R5xoH450RKdlUK7LSNwRP5LdzFWZi88IohGRggGc26IgT
	LFK+6Uw7Zj8YW9/0FSM+qkmx+TRfh6TdtaNAle9SQfCgMMv35s+thQsIFx+Tqa7ykrHvNsSwMdr
	RwXZ9NmunlQLcTD60pzHgoIZe9Lq7ym+mz0IcHzjwQOOsbrAjOe62wqmLpq4qdpPHTWekF48IvI
	oYVeOF3cmmTBvQcUPj+ZD3o9qijzBrkQJALU7S26xd+aGDEv545eGQxFQ9cVItSoPX0pHzBwWBZ
	0b/Axl1XqD2w3VxXPRWN0438SwnxehEwQY4SznyYyAX7awTA3vCSBocIJm4xCOUw97+a5Ucya3Z
	9WDkwAk2YoC/oMZ1XlgJ4Un3QOLQTyKg9R314Tf0otSjmpdl4MyIBDckE82R0FX/28aD0jwdNpk
	fBbpzhE5u5ESDOyKTfMOMgU7v+OX/NQOVmt8TNP5msn9UHdOQn4Uq5ZWw26jz5SezWcUf07oe6Z
	fI1jgWRONjZwrQ+7Zj2GA98fQ+la7+kk0xQuIzxUGlLi4fSMiMt5UgRiyif9Rz7b+v1lZjMJsbG
	eWTo8f2km20DWBH4gTMITm7MqhdkfJzwYrZIgFJu
X-Received: by 2002:a05:7023:e54:10b0:1b5:43f6:74ee with SMTP id a92af1059eb24-1b6250e20e4mr2885065c88.1.1797203727525;
        Sun, 13 Dec 2026 15:15:27 -0800 (PST)
Received: from kq.cs.ucr.edu (kq.cs.ucr.edu. [169.235.27.223])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622138eabsm17068229c88.7.2026.12.13.15.15.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:15:27 -0800 (PST)
From: Zhengchuan Liang <zcliangcn@gmail.com>
To: Bodo Stroesser <bostroesser@gmail.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	Andy Grover <agrover@redhat.com>,
	Nicholas Bellinger <nab@linux-iscsi.org>,
	Zhengchuan Liang <zcliangcn@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] scsi: target: tcmu: Fix kernel address leak via UIO sysfs
Date: Sun, 13 Dec 2026 15:15:19 -0800
Message-Id: <20261213231519.1506827-1-zcliangcn@gmail.com>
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

TCMU copies the mailbox pointer returned by vzalloc() to
uio_info.mem[0].addr. UIO exposes this value through the world-readable
maps/map0/addr sysfs attribute, leaking a live kernel virtual address
after a TCMU device is configured.

This copy is unnecessary. TCMU handles mmap faults itself and already
keeps the pointer in udev->mb_addr. Use that pointer in tcmu_vma_fault()
and remove the assignment to mem[0].addr, which remains zero-initialized.

UIO uses only the address's page offset bits for its mmap length check.
Since vzalloc() returns a page-aligned address, zero preserves the mapping
behavior.

Fixes: 7c9e7a6fe11c ("target: Add a user-passthrough backstore")
Cc: stable@vger.kernel.org
Signed-off-by: Zhengchuan Liang <zcliangcn@gmail.com>
---
 drivers/target/target_core_user.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/target/target_core_user.c b/drivers/target/target_core_user.c
index 481b16f3e61e..6348a5ef0457 100644
--- a/drivers/target/target_core_user.c
+++ b/drivers/target/target_core_user.c
@@ -1892,7 +1892,6 @@ static void tcmu_vma_close(struct vm_area_struct *vma)
 static vm_fault_t tcmu_vma_fault(struct vm_fault *vmf)
 {
 	struct tcmu_dev *udev = vmf->vma->vm_private_data;
-	struct uio_info *info = &udev->uio_info;
 	struct page *page;
 	unsigned long offset;
 	void *addr;
@@ -1910,7 +1909,7 @@ static vm_fault_t tcmu_vma_fault(struct vm_fault *vmf)
 
 	if (offset < udev->data_off) {
 		/* For the vmalloc()ed cmd area pages */
-		addr = (void *)(unsigned long)info->mem[mi].addr + offset;
+		addr = (void *)udev->mb_addr + offset;
 		page = vmalloc_to_page(addr);
 		get_page(page);
 	} else {
@@ -2258,7 +2257,6 @@ static int tcmu_configure_device(struct se_device *dev)
 	info->version = __stringify(TCMU_MAILBOX_VERSION);
 
 	info->mem[0].name = "tcm-user command & data buffer";
-	info->mem[0].addr = (phys_addr_t)(uintptr_t)udev->mb_addr;
 	info->mem[0].size = data_size + udev->cmdr_size + CMDR_OFF;
 	info->mem[0].memtype = UIO_MEM_NONE;
 
-- 
2.34.1

