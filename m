Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969561;
	b=rUhgc5VVfO1Qb4iTWjmYVeV1Ua/YBWbv/27te4jujDGdWWFt1aXCL59Mc8N3mqTRs9bI
	 VNiPzTG+udM+uh10YpDlqkyOi8G/5zBGb7Am3IdW/o7cv9/X+g3bBAjb+iux69659l4Mc
	 lgCh2klf0mvZPye4qZ2Ypr5WadlVZ7K+V2yPsfEwRKplGn228cBy1a/cK0m2v74NHOqmZ
	 xgCklw+e2CiEXGaBoJp+Go2td21MizpQjTfc/5IEdWF7eDX3+6W9zroumBKP0NauElZBX
	 b0Ql3mBOxbfJOK3QsJj0uisdnSasPLEpyyjBG3zQ9aKy5E57APdT6+kyHwsPvaFc/vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FF/7WIkALA21BAjTKy5nIGyUDvao2VciyWZwi9XBDc4=;
	b=AKG5daspZi0mBBg+vYO/Icpfov0QwazvgQNpcO5tzKrkPljKF4Na220kQExQFBGeJ3jk
	 t1fmn0akbPCxUUDf9dOGl8e2btQJETJxCQer4kGgSDGXRt6Gx3UlqqTZnoKn1LXYiZXmF
	 yAy8LvSxACKHiPBu06sfMy/U8k0bZ9zmRdB7wYgSHabr1CPurWkz0YvOHhNKhCR1a707v
	 8IUfOAAFxKVlNuMwEXNO8A5K26ZXGzZ6W8LKPxg7lg8j/M6u6pkftcrW9jp54+OV9IfkF
	 +DXX5crxZp9x9970+x5Q9VCplE4daV2Y3hHYNLPAuOpAIpdVZ12Qw72dvPJDmvCf1JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hyuYLb51;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F7D606A31A
	for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 19:59:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00F7D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hyuYLb51
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso688596a91.2
        for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 11:59:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797969560; x=1798574360; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FF/7WIkALA21BAjTKy5nIGyUDvao2VciyWZwi9XBDc4=;
        b=hyuYLb51YIH0CLMiRlZLDIyS0WPY3gFaaOp9xzWocWriUCOxQ1UL9+0e1DoBoVAn7z
         Q2HMa+VeRwrx+q6HIq+8k01mrZHGKy331IMM5xVY9V9JQWw4TSyQvAJO++iu0B4V5uSr
         b4847eNzPdkM2SdbNhIL7RbVX7Aq+BFMU7XAj/T7g2Mk3FYD2aqfFSrJc/lJgLqFWRrI
         0JB/gEXlvDA35v5Yq15Qeq10MW2+GxT6g/gy3IgYDZlZVGLykULsw27A7IIhB1gLJPZh
         dJ0t2ibvFaUolZQUazVvBxg2vywy2m+MfSDUhEaaFJVy8q9LNNRofb5OUugGXvtbDrt7
         QO1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797969560; x=1798574360;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FF/7WIkALA21BAjTKy5nIGyUDvao2VciyWZwi9XBDc4=;
        b=HzbUWGCU8HEVOU5S13JBbx2ud41hpx0MzStcsiccuA4Jvs4svulVQnCG3mrZXBNjoi
         2RGWuM+v1XcrEqwp41yOBeZasdhGsad2S56XAnzx4vfUeASVe1UH6X/LId0G/4Uftm6A
         BLL1m+8kHpUJOmTQTiYoaHwY1zFbbu0Ojy89y1zsd2eQyXN36IhpL7Dy9dxo0/yEyKjU
         sOuHAQkY8PKNm+YYxKThGY2ZetHVKqnALXZglamfY/L+HcuwX+Qij4S+0pYN9b4TpPPJ
         ZMxt7biVrCFX/k7DYTRL7U57buIYytNHzttHemuqkdiI5PVJsIstv9wsfvP9rDd4Bn4y
         cgdw==
X-Gm-Message-State: AB4q+uFn5bccdPdaqRHDiHQKuj/h1isHiAfyW+uwtvaGcHfHOhR45Ukl
	qNE1/jZ2yosN/VusK3hFWFUNScZAyjVHNfyVTMAIauYX+rCZeGgy9892RWe8fmxJ8qVwtg==
X-Gm-Gg: AZFdTZd8YlSyFBINiw4mI3rS+Z8UnSsZ7EjJy0upnCg4l/ztOFJodccPFkSka0Gs730
	OOW6DDpQdHpfz03+3oKD5Un+uBuV/6wG29fK63OKYkD08O9J41qZ2n7kTlki8MY5oEZMdEmSe/W
	UPbpJbGeDPT5TqU5Fi3Ae7XCLKaAMD0sLDRVQ2Nc6pUvhXtrEFs+bKlkzOVzhFYAuO5yGfk3HeX
	gLddQgQ1aIwBKn1//QflouqUX9zyefLQsuH8pI1zWK1aBlCXLEnlwE6t5BywV8KPAO0sLUPRV8B
	ymAwxvdFqb9upCD3h2SkoqLZZvCyjt2I6NSjnhSpjTneT+GHfAZIeSQEwVXsnPPFtk8zdx1ubQf
	ZUSOFjaS8hMcbjL+aDiuVusN/LT1d1vdkR/vWwWg0QVFOh5ttA0rixvN17ZTTdcACbvzLPlg/XL
	j1pXMp9uyNW3sXEldNcrPmGoMxMxotHErpWp3aTK87Wyh9ERtD0tsc7kHUENTAgPFD8sxA+Qo2+
	nn6zM6ktS+11ur4ivsiJzv90FV5bKWNgl4H5mnLKfxxdF7UAM2OGBdhsd9CxtTKysjUKNPs/4bt
	+BqJ16AOYKCxzoCTOFDM3mWWi8xU/9MnKR3GDGHVCpRVsvjhi51ubGM/FJ8QgjBbP/8UEgZBvyk
	JOmjJX0VQ+8tuWveYfg==
X-Received: by 2002:a17:90b:5748:b0:3b9:9380:7b81 with SMTP id 98e67ed59e1d1-3bbbb48d65bmr2986968a91.10.1797969560187;
        Tue, 22 Dec 2026 11:59:20 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f76b81967dsm26589315ad.3.2026.12.22.11.59.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:59:19 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] scsi: target: core: Fix pr_kref double put in REGISTER AND MOVE
Date: Tue, 22 Dec 2026 16:58:37 -0300
Message-ID: <88d5e94c-4704-4d32-ad5e-08f354102e03@gmail.com>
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

core_scsi3_emulate_pro_register_and_move() looks up the destination
se_dev_entry with core_get_se_deve_from_rtpi(), which takes a pr_kref
reference, and releases it at the end with
core_scsi3_lunacl_undepend_item(), which drops the configfs dependency
and that reference.

If the destination I_T nexus is not registered yet, dest_se_deve is
passed to core_scsi3_alloc_registration().
__core_scsi3_do_alloc_registration() takes no reference of its own for
a caller-supplied se_dev_entry, but __core_scsi3_add_registration()
drops one once the registration is added. The reference from
core_get_se_deve_from_rtpi() is then dropped a second time by the final
core_scsi3_lunacl_undepend_item(). This puts the se_dev_entry's initial
reference, so pr_kref reaches zero and pr_comp is completed while the
LUN is still mapped.
core_disable_device_list_for_node() then no longer waits for PR users of
the se_dev_entry before freeing it, and the next PR command that takes
a reference on it triggers refcount_t warnings:

  refcount_t: addition on 0; use-after-free.
  refcount_t: underflow; use-after-free.
  refcount_t: saturated; leaking memory.

Take a reference for __core_scsi3_add_registration() before allocating
the registration, and drop it if the allocation fails. The reference
from core_get_se_deve_from_rtpi() is then released only by the final
core_scsi3_lunacl_undepend_item(), as when the destination is already
registered.

Reproduced on an iSCSI ramdisk LUN: initiator A registers and takes a
Write Exclusive reservation, then moves it with REGISTER AND MOVE to an
unregistered I_T nexus of initiator B. The next REGISTER through B's
mapping logs the warnings above. With this patch pr_kref of B's
se_dev_entry is back to its initial value after the move, no warnings
are logged, and the mapping can be deleted and the modules unloaded.
Moving to an already registered I_T nexus and a failed registration
allocation leave pr_kref balanced before and after.

Fixes: 3ccd6e83df8a ("target: Fix PR registration + APTPL RCU conversion regression")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_pr.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 7b0a328766..f7cd5dee57 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -3498,9 +3498,17 @@ core_scsi3_emulate_pro_register_and_move(struct se_cmd *cmd, u64 res_key,
 		struct se_lun *dest_lun = dest_se_deve->se_lun;
 
 		spin_unlock(&dev->dev_reservation_lock);
+		/*
+		 * __core_scsi3_add_registration() drops a dest_se_deve->pr_kref
+		 * reference once the registration is added. Take one for it, so
+		 * the reference from core_get_se_deve_from_rtpi() is still held
+		 * for core_scsi3_lunacl_undepend_item() below.
+		 */
+		kref_get(&dest_se_deve->pr_kref);
 		if (core_scsi3_alloc_registration(cmd->se_dev, dest_node_acl,
 					dest_lun, dest_se_deve, dest_se_deve->mapped_lun,
 					iport_ptr, sa_res_key, 0, aptpl, 2, 1)) {
+			kref_put(&dest_se_deve->pr_kref, target_pr_kref_release);
 			ret = TCM_INSUFFICIENT_REGISTRATION_RESOURCES;
 			goto out;
 		}
-- 
2.55.0

