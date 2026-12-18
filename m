Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598320;
	b=uN5JoeLErSVw6EQcBX6CIOjJ6jfipzFSOGHcLZL5G6izGqfYhGbAAtyFI2gO9RcSUaZ6
	 pjVbGy0Go6XQtFdxmztvwXftAI4OkeeUPNOq5gz1t+RtZlV/Cgfn8E4BiAkphhBoDESY0
	 wb8vU555XQIhQeGgU1YDzTPtuByS3lc6qGXIc8+Ga8QuyUpMQbZbyt2WaCDggd8FOlHwg
	 tYyKTTjeD7qhvTBY2433OaK93L9+o+79/pGp96g9KIaEf7CY16O3AWYipBorHqDmz94e+
	 /x+jqtSo1k29uFakRMOB4ykY4k7C7KiEXPaLqoXn7oSLpFn9JN4odu8PMy6OFOIYIuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=82/VDDS/cWPKtDO1D5QW3xYHmXG+FTXRtUfFN5pQ4sw=;
	b=Or29vjvRiGWXljqljnSL/rb5Xdg3TmqJoXz54b7fRucpSTVyJx86q4S6CFTRzH0zjjGq
	 8VGpQ27/cpp5qhj6tH6KA08WI+KrT3DcUbRpg4X3gSCTQ+eoCphM43RsPDu2gfgf1yvel
	 w8/gK8u5tEK7nFnT2BIbvuvssswHSxWS07dou1Dw33AUi3BRCIlGyRlQo48pPzxxZ5900
	 wPz5YXXD7MPUwmDV0K3cFijzguM4CUfTvCg1hbtqmO35hPYvqBLxjNKPYLhBh0p8VF1xD
	 gko9JGM7yp5sLc6uMzwHb/wA5n7gNsqxAcHDl6fXFVvQZblkG47QQ57omniiWoalaCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pCseVHPD;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00088606A6AB
	for <target-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00088606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pCseVHPD
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so1108369a91.3
        for <target-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:51:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797598315; x=1798203115; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=82/VDDS/cWPKtDO1D5QW3xYHmXG+FTXRtUfFN5pQ4sw=;
        b=pCseVHPDcMuZIrbysqqlZHeHacinm2XTLw99l+r1r443U8lW26TAsZu9sdE8K+6a6u
         mwcE8O5VrgeMjr0PqM2SRp/fMQ8rTSKqDw7K0Oc4FvGOdwp5nIt4/7sr0eSV49nX2iSA
         HxlwbAJEHzJ10p8pHvBvUOGiZNrGunts9JwhA3SGXm8mUGxMOjcxRoRmqd8l4xwLk9Ts
         OTBX3vFADdEbix2z0lgTtCb36P0WlCUnpjZxJ/0kLyOJzjDSHVzGNBeVWowUcirroVgJ
         kwyHLd0r7R+9rbJC5ex2GrYS4Zi/ivlp9QjekCZna3uL19Xks3AWcmMc7P9iHeqx50Bg
         8dNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598315; x=1798203115;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=82/VDDS/cWPKtDO1D5QW3xYHmXG+FTXRtUfFN5pQ4sw=;
        b=DgcXLCpv4jg+zTsJQzX1HJZwpcf53c+sAV0IS2uiSMJmNY8iDdQi6Igx5V3DOf6LJk
         yFpFuP4KALiiH1o5x1/BzhTGkeNoXadBE6rKlUv+UGIEy07ZSfZmRJ3hdkoGf2Ci1uNe
         WA4aYmlE6IumHgKrtxbu/DkjLXDawzjQaGCI6yKDbvYcwHjKNZZ+N/HftlzcNa53eqg0
         NRL/t81+lIng6n82/5mjL1XB24E/+A/G0bN5OtnxKwiuoo3XIH6BXd3+YQENvCypJyxr
         SlaPbWZudTj5QQsEOi+WEEVQGiVZUhy/V1d5Ln1yx3ux0iqXAMKeH4qJaCwi1W8KdAic
         xqMQ==
X-Forwarded-Encrypted: i=1; AL+hErE0TGyhGyX1BoPWpyzDwMe5VEZ6vts6OoioTIM19OJ51Go+ZPrE6woT9ib23yEJoshNoI/xJPJwynDjWkM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFg/PcolTVITpFyX3ulIiUwyEwq76qin55tcY1J2g0v1HJnSc+a
	YW3L1ynWV/u2lrRx8aB2AW8G89iigpSbYgDD2nNNJjejrtKvDhbtL/YZCHFJnuVTmmU=
X-Gm-Gg: AZFdTZdqISEoIbDB0cCcYTwzbuQZJ32CmX3CQtrRdU+qfwDEWPeJDHm+dvqxLmVcnHL
	WMn7/JhLWL178KIrLoyaMFQuZqSCyvwrJIrFcznn5SP4C8hJRYcb3y7zPcN4lzKD17KnujD/mnm
	pT0SYWJH3n8wBUdhC8BmZYAAaW4ccUMwfxZT9WedsQEDvvkuGe4l0QkoAf/Mzex0EqZwnkGDsqN
	i9wDiD4EqHtgBP+wQjvQ2kiGtfF37bTuRJck+pBzqOC4FBKUPeApwAIL1G840Mgr5H6yjIaYoS2
	le+2Z61OBzUgieByrPEAGZ5i4b1WH8guOkUXWCPmgME+HFivKkQ7xQzugJYNXXNJ0+VDgJWuMBB
	OG0UFLL/5Bi/bRGR2USBsTdnvRihns0RLXnozYwK5twESwoPBrvOnqhN5g9Rgg0vcSvnHO0kKP7
	ysO1sV1Hzk8sTv5CPO3aiOe1yvq4KmWwDOuBI3O+dfqctEYNqltnbTB032IDtdtx+s4boLpO7Od
	oiRb4OVJguh+C6svoDNqsj7oa8DmOnbIG6uYQet11dqOfbl0MOoLHs3VG0u5L51jS7sWSutNvh9
	ECCZ7vM7myDbkALs1BlZwIdK5volX3lXydwX9SK5N5iK89sT6BhRHMoWvKQbgAkq/cjUq855bnJ
	FCFtGIJFAH1XEGbs2EVAP8bKvCYwl2uCFN7zmgQYQO7TprCMDe1kclMIwXHy4Q86ccoOf+j3AdY
	TEZ3CygO+wQxdKtwcBm1b8+SYAuUJLdY0fje+TxS6SxbzHh12vtoFWiuD+Mt+e9oJ72CAyf9JwZ
	CnHGGfadiBGOQ==
X-Received: by 2002:a17:90a:c10e:b0:3b5:aa21:c5e2 with SMTP id 98e67ed59e1d1-3b96ffee5c6mr4138719a91.49.1797598315146;
        Fri, 18 Dec 2026 04:51:55 -0800 (PST)
Received: from end ([113.199.229.162])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b950d5bc7csm15901279a91.10.2026.12.18.04.51.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 04:51:54 -0800 (PST)
From: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH] scsi: target: core: Don't clear lun_access_ro before the RCU grace period
Date: Fri, 18 Dec 2026 23:51:47 +1100
Message-ID: <20261218125147.16848-1-sujaltuladhar1231@gmail.com>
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

core_disable_device_list_for_node() unlinks a se_dev_entry with
hlist_del_rcu() and frees it with call_rcu(), but clears its
lun_access_ro in between. A command that looked the entry up under
rcu_read_lock() just before the unlink can then read lun_access_ro as
false. The LUN's lun_ref stays live while a MappedLUN ACL is removed,
so transport_lookup_cmd_lun() lets the command through as a write to a
LUN the initiator was mapped read-only. Nothing reads the entry after
the grace period, so clearing the field has no other effect.

Stop clearing it. Also mark the lun_access_ro accesses made without
nacl->lun_entry_mutex with READ_ONCE() and WRITE_ONCE(): the RCU readers,
and core_update_device_list_access(), which changes write_protect on a
live entry.

The window needs the MappedLUN to be removed while the initiator's
write is being looked up, so it is narrow. It was pointed out by the
Sashiko AI review of the XCOPY write protection patch, which adds
another such reader in target_xcopy_locate_se_dev_e4(); that one should
use READ_ONCE() as well once both are applied. Claude, an AI coding
assistant, helped write this patch and changelog.

Fixes: 29a05deebf6c ("target: Convert se_node_acl->device_list[] to RCU hlist")
Signed-off-by: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
---
Sashiko's review of the XCOPY write protection patch flagged this race for
the reader that patch adds:
https://sashiko.dev/#/patchset/20261218120334.45074-1-sujaltuladhar1231@gmail.com?part=3
The same race applies to transport_lookup_cmd_lun() for every WRITE, so
this fixes it in the core rather than in that patch. It applies on its own.

Tested on 7.4-rc7 in a VM: write_protect changes through configfs on a
logged-in session take effect at once in both directions, and a MappedLUN
that is removed and re-added with write_protect=1 rejects writes again.
No KASAN reports (KASAN kernel).

 drivers/target/target_core_device.c          | 11 +++++++----
 drivers/target/target_core_fabric_configfs.c |  4 ++--
 2 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/target/target_core_device.c b/drivers/target/target_core_device.c
index c5d5d6a91fee..d87e0f446127 100644
--- a/drivers/target/target_core_device.c
+++ b/drivers/target/target_core_device.c
@@ -65,7 +65,7 @@ transport_lookup_cmd_lun(struct se_cmd *se_cmd)
 				     se_cmd->data_length);
 
 		if ((se_cmd->data_direction == DMA_TO_DEVICE) &&
-		    deve->lun_access_ro) {
+		    READ_ONCE(deve->lun_access_ro)) {
 			pr_err("TARGET_CORE[%s]: Detected WRITE_PROTECTED LUN"
 				" Access for 0x%08llx\n",
 				se_cmd->se_tfo->fabric_name,
@@ -188,7 +188,7 @@ bool target_lun_is_rdonly(struct se_cmd *cmd)
 
 	rcu_read_lock();
 	deve = target_nacl_find_deve(se_sess->se_node_acl, cmd->orig_fe_lun);
-	ret = deve && deve->lun_access_ro;
+	ret = deve && READ_ONCE(deve->lun_access_ro);
 	rcu_read_unlock();
 
 	return ret;
@@ -252,7 +252,7 @@ void core_update_device_list_access(
 	mutex_lock(&nacl->lun_entry_mutex);
 	deve = target_nacl_find_deve(nacl, mapped_lun);
 	if (deve)
-		deve->lun_access_ro = lun_access_ro;
+		WRITE_ONCE(deve->lun_access_ro, lun_access_ro);
 	mutex_unlock(&nacl->lun_entry_mutex);
 }
 
@@ -466,7 +466,10 @@ void core_disable_device_list_for_node(
 
 	hlist_del_rcu(&orig->link);
 	clear_bit(DEF_PR_REG_ACTIVE, &orig->deve_flags);
-	orig->lun_access_ro = false;
+	/*
+	 * Leave lun_access_ro alone: RCU readers can still find orig until the
+	 * grace period ends, and must keep honouring its write protection.
+	 */
 	orig->creation_time = 0;
 	orig->attach_count--;
 	/*
diff --git a/drivers/target/target_core_fabric_configfs.c b/drivers/target/target_core_fabric_configfs.c
index ab8f81650710..3c563061b400 100644
--- a/drivers/target/target_core_fabric_configfs.c
+++ b/drivers/target/target_core_fabric_configfs.c
@@ -124,7 +124,7 @@ static int target_fabric_mappedlun_link(
 	rcu_read_lock();
 	deve = target_nacl_find_deve(lacl->se_lun_nacl, lacl->mapped_lun);
 	if (deve)
-		lun_access_ro = deve->lun_access_ro;
+		lun_access_ro = READ_ONCE(deve->lun_access_ro);
 	else
 		lun_access_ro =
 			(se_tpg->se_tpg_tfo->tpg_check_prod_mode_write_protect(
@@ -168,7 +168,7 @@ static ssize_t target_fabric_mappedlun_write_protect_show(
 	rcu_read_lock();
 	deve = target_nacl_find_deve(se_nacl, lacl->mapped_lun);
 	if (deve) {
-		len = sprintf(page, "%d\n", deve->lun_access_ro);
+		len = sprintf(page, "%d\n", READ_ONCE(deve->lun_access_ro));
 	}
 	rcu_read_unlock();
 
-- 
2.54.0 (Apple Git-157)

