Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972381;
	b=TfR1XimCNmAYKd8YoWEymg6NtlC3yJFm6aa7FGYlgtkMCQwSAXkflzQiULkvA0E5eTh8
	 uXr++TqI5FuMUFwq9b+NVw2RNs7RwiDP+q1ThN45K8WZG1uEINJU16T/e+Fwmc2MKFyh9
	 TiWU52buuazukPBl48wtKMokn2JV20GfM60i4sa8uvkSikUYB1QBAO3HJ7ZLisjhCmYVT
	 /aMPtOVkL1UQzEBD70nsQElEtZPi39wSe81IOMvpynAQBbte90CGv07v2CmUwE5Utpffr
	 NOqLwXNXegi7/aa2VDFmHdrYssFZankcE9Lns7nkfQFCE5RVG6oqQbRJe2r/vdUOQqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=YlfUVpA57LM9FdPrkLQTKcpYysKd6RhJ1TkyZSMjHsE=;
	b=S7grtexlHv7maoywlBmNKH0nX2/tytu5e0WAEkcwNRYOwrrC56wR6HGP12tqnWiIJdLo
	 Vg1EjWGOthJj5erRixftGkpqkxMhQGuX40RvkHuhaYRpM3sFh1bEZM1xu9gwUJ7d4WCkB
	 XGqn4xqYwpDn8EBooEK5e3+doml9cVoMKgdIPxQyDvt1r9M+q84anmN5J5+1Q57d9TnN8
	 NHgPgSqU0zTcFed6CxtqTD/58CsnJkzFU52bVv3MXE8G7nn1qt0/1urPChMRE0EQIg5U4
	 Pq68050wVK6yD1NEhK2vEMD0JJkVekw0eA2OyT+B2QyOoRy0t/D55X5Z8SFJb/lU13Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CS+Pro9L;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC318606A68D
	for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 20:46:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC318606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CS+Pro9L
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b546061d58so2565066c88.1
        for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 12:46:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797972380; x=1798577180; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YlfUVpA57LM9FdPrkLQTKcpYysKd6RhJ1TkyZSMjHsE=;
        b=CS+Pro9L4dGX5zAz98g9K4Tq8IBhogs/qdQJW98U5VB7cXEiKy2v9JzAKdWZowXA/A
         eXvTBgzYPE90D06xEjXTlXmrdozplMlWUFD+vm9Led2m1x/+zUho+Oe+e1c4oRnNjgDF
         NtDlg452aHW8xcn2oP5/PNSL4zx36PDksg8uvs6EuTOMQzDcwliajLDpuRsj1dvAqLrM
         jt/G6JDnNj3a526GjDqoij/94twui8FNDQloFYKG0QN7jnJLTMOIvQk8pI8h5geZbilw
         bmyHY2lzXkruM/4AxXpr0CrZyy91GgWvXK1udfliuAcXhY1GDNrEFw1GI1habuHGbO3v
         y9jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972380; x=1798577180;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YlfUVpA57LM9FdPrkLQTKcpYysKd6RhJ1TkyZSMjHsE=;
        b=z3ed7Dfqtok1fOCpEvu6lQqPfrR58ZRuEBP6xniz7NpzFH2pEIOIaxXgTsAAydJhbl
         +4j4+LDsduTmCDTpfm93L1amJ6sWqpoQcV8XyLj2gHSBhc1w6pQpnB9HDg7Oh4h5J0tU
         ga7XwdixOZAb3321OiP7tLODE/nOBA1p8OScdPwgeEZNUecqel34gJ8+3OjG07yQ5mrw
         gO8cKuhWYRmdN4FY+gFk8df39VPQoDJ755ZV1IAFJjEtcnGeTJj6gxRqgdy7hxxhqflX
         RTjSYrv0PccBKPmEpn9yqckaKr+ksFanVJvK6saKnDNrA11s8P+dQFpzM3dQQK8i+Rv4
         gLKw==
X-Gm-Message-State: AB4q+uFR7jT7/8FkvnVpPvtpmiHnw1FLYMmQpDLMjpS88jCJcRrFiUk/
	xmRnMw1WhVm3+VOHBBrJcYBOu1P8yDvg4MhHERhFjsWSN0nB7PrI5p0O
X-Gm-Gg: AZFdTZdpek3XzUIr5R1t7qWvhq7XtZzH1sqyhxCJcuMrKpqv74LOdsHnF07JJNCUQ85
	xrdao88f0mPUkI/9XtrRQNPdXTUAzdR7LTChHeHKF4AutmQADU5dm0m/a+e835+JLDI9KiUoMNj
	67ZeZrWBvl63cr4fxNHHGlq1/8J6waB0q5ZLc7/LLdNkDGGbygFtIM+tVCLj5oJ496PbmbJvBTf
	XE6S9sOmWm18JM4aQ0A7GgHfOZlGBsZqqHd7ooqVN0LiiHuqJvc9KdG0ezHMfQeibvT4E3npVP0
	LYyzf0Bh7gHbVpPF/Pkz3v4VZMbIllp4yOS9QCZBBD7mj4KC5Y3A6vJdyD3k9raoILHXcYzXP4z
	S2p6ym8zW8sSz54Tkkoe1YgIMC8JnQAnAC+gL4/Y4VXiBI8aIhR/VA9gmNbbaHemzNKhoDeuqio
	SPM3FceeAP8AQW2z7VVl8RtyL4o0wmhOGyWEl2fw2VNI5vbsXE2cxN8Rb9CWW43Amq77KZNyqnB
	6o3OJWPwUzKSBMZRNal/iC7M7SoOh+X8otkPfXdh/VpnHCQeaVVGW2Sq/jt/vvNXnL5h+8LbJN6
	Fyiw2PUJC86DufFUhDMh4Rk0jH+TyN8D75Mz0J3GcDqbH5IKx/YSG1utmfgDpc0mwY7GlU1dLZs
	saP6NMFIlvithSoQuTQ==
X-Received: by 2002:a05:701a:cc8b:20b0:1b6:2db5:7882 with SMTP id a92af1059eb24-1c9b74152abmr2993358c88.9.1797972379886;
        Tue, 22 Dec 2026 12:46:19 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm34481490c88.15.2026.12.22.12.46.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:46:19 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH 3/3] scsi: target: core: Do not take a pr_kref on a dying se_dev_entry
Date: Tue, 22 Dec 2026 17:45:08 -0300
Message-ID: <3a1da98d-cdc2-42c0-a5b5-e687f28a0a06@gmail.com>
In-Reply-To: <587aaf39-8803-4dd9-b42d-a132f4a2fae5@gmail.com>
References: <587aaf39-8803-4dd9-b42d-a132f4a2fae5@gmail.com>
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

core_get_se_deve_from_rtpi() walks nacl->lun_entry_hlist under RCU and
takes a reference with kref_get(&deve->pr_kref) on the matching entry.
core_disable_device_list_for_node() unlinks an entry with
hlist_del_rcu(), drops the initial pr_kref, waits for pr_comp and frees
the entry with call_rcu(). A reader that found the entry before it was
unlinked can therefore call kref_get() after the count has reached zero
and pr_comp has completed. The removal then does not wait for the
reader, and the entry is freed after the RCU grace period while the
REGISTER AND MOVE or SPEC_I_PT command that looked it up still uses it.
The dynamic to explicit mapped LUN conversion in
core_enable_device_list_for_node() retires the old entry the same way.

__core_scsi3_do_alloc_registration() and
__core_scsi3_check_aptpl_registration() take the reference on an entry
returned by target_nacl_find_deve() under RCU in the same way.

Use kref_get_unless_zero() in all three places and treat an entry whose
pr_kref is already zero as not found. The ALL_TG_PT lookup in
__core_scsi3_alloc_registration() is not affected: it takes the
reference under lun_deve_lock while the entry is still on
lun->lun_deve_list, and the removal paths take it off that list before
dropping the initial reference.

Found by code inspection. With an mdelay() added between the lookup and
the reference and the mapped LUN removed during the delay, a SPEC_I_PT
REGISTER naming that initiator triggers "refcount_t: addition on 0;
use-after-free." in core_get_se_deve_from_rtpi(), followed by an
underflow when the command drops the reference. A stress loop without
the delay did not hit the window.

Fixes: 29a05deebf6c ("target: Convert se_node_acl->device_list[] to RCU hlist")
Fixes: 3ccd6e83df8a ("target: Fix PR registration + APTPL RCU conversion regression")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_device.c | 8 ++++++--
 drivers/target/target_core_pr.c     | 9 +++++----
 2 files changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/target/target_core_device.c b/drivers/target/target_core_device.c
index c5d5d6a91f..97e6084bc1 100644
--- a/drivers/target/target_core_device.c
+++ b/drivers/target/target_core_device.c
@@ -219,8 +219,12 @@ struct se_dev_entry *core_get_se_deve_from_rtpi(
 		}
 		if (lun->lun_tpg->tpg_rtpi != rtpi)
 			continue;
-
-		kref_get(&deve->pr_kref);
+		/*
+		 * A zero pr_kref means core_disable_device_list_for_node()
+		 * has already unlinked the entry and is about to free it.
+		 */
+		if (!kref_get_unless_zero(&deve->pr_kref))
+			continue;
 		rcu_read_unlock();
 
 		return deve;
diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 74b201511c..059ba8a452 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -691,14 +691,14 @@ static struct t10_pr_registration *__core_scsi3_do_alloc_registration(
 	} else {
 		rcu_read_lock();
 		pr_reg->pr_reg_deve = target_nacl_find_deve(nacl, mapped_lun);
-		if (!pr_reg->pr_reg_deve) {
+		if (!pr_reg->pr_reg_deve ||
+		    !kref_get_unless_zero(&pr_reg->pr_reg_deve->pr_kref)) {
 			rcu_read_unlock();
 			pr_err("Unable to locate PR deve %s mapped_lun: %llu\n",
 				nacl->initiatorname, mapped_lun);
 			kmem_cache_free(t10_pr_reg_cache, pr_reg);
 			return NULL;
 		}
-		kref_get(&pr_reg->pr_reg_deve->pr_kref);
 		rcu_read_unlock();
 	}
 	pr_reg->pr_res_mapped_lun = mapped_lun;
@@ -997,13 +997,14 @@ static int __core_scsi3_check_aptpl_registration(
 			 */
 			rcu_read_lock();
 			pr_reg->pr_reg_deve = target_nacl_find_deve(nacl, mapped_lun);
-			if (!pr_reg->pr_reg_deve) {
+			if (!pr_reg->pr_reg_deve ||
+			    !kref_get_unless_zero(&pr_reg->pr_reg_deve->pr_kref)) {
 				pr_err("Unable to locate PR APTPL %s mapped_lun:"
 					" %llu\n", nacl->initiatorname, mapped_lun);
+				pr_reg->pr_reg_deve = NULL;
 				rcu_read_unlock();
 				continue;
 			}
-			kref_get(&pr_reg->pr_reg_deve->pr_kref);
 			rcu_read_unlock();
 
 			pr_reg->pr_reg_nacl = nacl;
-- 
2.55.0

