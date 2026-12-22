Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972376;
	b=xhycK7H31bcE2S9Kd0BTNwo4/lA/tE4SpfMz+LRRHafQqIr131RN//XQSIVSyeRdRXIF
	 h2uHRBUV83Jrvbgf1U6OGM8iMFEWBnq76LSxExOu50EcQnxGNPUqmuaBAQlR01+98fzaV
	 C2xoKiu3DEfCFZp6Ut8yyXjjQdkjJK3R1MV/g1bRPgRPgPoSqk2ZVrVJZUZhTcaCkFF9Z
	 inGPqQy9TsqMClYvVkY9MfjMgtRiwzyrXNVAf0sVIAxctVd+VO8hDoHTEgbzyfapGGAhC
	 a3UNdhaE+1ESTOhq64X4Q/CDbNi+de1KwSw16OGJFtWHDrjtUSPHSQAxdQN2Xt5uTAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=rigNxjDin9Si3ZVlyPshaAuXcNP0ArUFOY9sorNOynw=;
	b=sItIvIBsUSXQ9b+LTjasYTXyvjOalEQ8o81gkks/ZXlk1P5l0Vvk2D2dzdgehijDWToL
	 dpP56ePu/QmRYqD4K+sQ4lT6HzwfwQbP4sRZ7eWCqtdPEutcIihXoBSzYFhQUS7vGU59o
	 aqmMy3TP1WbBNLKtK9RDjphyfu+QsMBaEnvQe9T1/sdo0vdgsOA4y+7xWIgPJFXH1aoMn
	 0YIrlTjNYSaGZXA7rmHJkP9QfNknYkxiI4CMjEa+B4zbt2D2sRfcZfwoGd+DoPnyD8qny
	 97sB2F4jhnXpMT5RbusbrSCCFe041Jx5mVoDDP3dEY8TWFoK+u/qOuwCDdhd9qs+AMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LAgLjch3;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F05C606A683
	for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 20:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F05C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LAgLjch3
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a2a394335so1564436eec.1
        for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 12:46:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797972375; x=1798577175; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rigNxjDin9Si3ZVlyPshaAuXcNP0ArUFOY9sorNOynw=;
        b=LAgLjch3PAyI+Bq69ugUDH1s4Jr6z3PWsuGcsi3nWy5LeLxO2Y0pf2lqStFal7afoO
         KjokWIt2mD7nZNI8bM+RKwUKCGEyyO9ffdlwpXRhr8aIMzuuofkw9CgYqyNyzl+sGuT3
         bfwfgD5Iq60txfSNQF3bgWr02Twg/DvohQDjoNFrLwLPhjXCfs6NH9X1fQVQ2c3hNDd1
         LSoaMV5pxB9/bii94Q3vAEsBGNcXm/THjTNk8Atn0kNHjLkRhPsruvMJGmpu0FLj9nb5
         NSNE3eM7/WL38xfueeE9oY5e7guXltcHx/xKTx0L5kviqSYBSy/38RnjZCcztZeJnj/6
         XbeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972375; x=1798577175;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rigNxjDin9Si3ZVlyPshaAuXcNP0ArUFOY9sorNOynw=;
        b=NbmLjsmZlsxDUFaj2pyRdfeE2z709lR5Jg+wtsS7NgRTc7N+yLkW9PvVKKSyCC5Kwn
         oOmyndLKmPjw9AW/VISPz/Hg/Pav9GGgwz18Y+J0X3+bQBgUi3qpuccxW0KsVr+oQwET
         BV+Yin6xrPElcI5HfyFj1GkYmhQkTmRL6DE5TA2ErX+3tgz4xLDBvvdU5wz+mhlywHrA
         irp67AatoIS9XrOvtM5FVQfS+GgHs2F1gPfDAjc5QIzUmQB6vEqA/134FWdxLX6aYxK1
         AQ6x8Uu3ZW5azEjlepPCnSN4gmEjIxDRmv6WVkpTz9SjSIAtCGVBiHaS4pbRtEBGAqKo
         UvLg==
X-Gm-Message-State: AB4q+uE0IL7wVI2f24NElY9Amc+nksbYPbukUAuRhNH8fcIcxgl4ytxa
	6l3bWU0aolRgnrFPHoywiMiyCNwbzHES9/1Nq6iupI5u7ma6Wpgdybl6yDCwoGbYvoPJuA==
X-Gm-Gg: AZFdTZdihyIE0TXJbB06qZ7JknYu6FcivP0vqJ9mZNXgPcJPNLUVrkmkrtQawki/mxD
	OkmcHHNWSVJZTi7EHES9+O+WD+SojdotQY3OKtIoX20nAWABi5Xaor6/E5ZaTo0Z0my1ZhmzwH7
	fuHhA8c3vGv5oAzUJUNeZdG35r4jmrCMNo2890JRcG+FruadvLrkqP2SrsaTwvOyo0IXk2LWOb6
	hy7WDtkPjf3KUOdG0mCY/EohCu/RcLLCmuhXAcGgsKTnNMFikyj3qITJy5qjzAFycU4QY7lwuSS
	KbpJcMOHMpaDgdeaXfLyu1OAPWrQVZP2Ni2HVUyf3ZLB2RQejnySWchMv1wad1HXBmdIxALMwuG
	N+0KWDWQfP6LzirYHt5bq9Tis8Mjz1Gw1DRtXplY8xCoQqh6mVQqLdJ7u4LBS8EZDOeAXQO78oM
	jwH9NJPO9dWTkC8heC7EViv4S0tzmVgdraScyBqU5GW3cwc03ZtrfaYBkm7vFHL7t6S89+vfl8o
	5UyPv+VJeGF8tFZjSEeJ7ary0CEhDR6/qQZ0YRElgFUnsBvZIpdSsqzqfjC5jo3xGSHiMYL33vt
	AOtLD8FCRXvgQufR99vYMG8WqSivnZtfGjkpppbCtq4qoGni7cSSYXWEmNaG00dZaRucSY52z1A
	/KbmDO3mzD97mrewueyIrw0NYaGE5UVVspGVEgCh3
X-Received: by 2002:a05:7300:434b:b0:383:1bfc:f1c0 with SMTP id 5a478bee46e88-38b277f529amr4274293eec.32.1797972375169;
        Tue, 22 Dec 2026 12:46:15 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366864sm35317899eec.21.2026.12.22.12.46.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:46:14 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH 2/3] scsi: target: core: Fix LUN ACL dependency leak in SPEC_I_PT REGISTER
Date: Tue, 22 Dec 2026 17:45:07 -0300
Message-ID: <599c6297-f852-4ba5-b2ba-b32a82fff68a@gmail.com>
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

core_scsi3_decode_spec_i_port() takes a se_dev_entry pr_kref and, for an
explicit mapped LUN, a configfs dependency on its se_lun_acl for the I_T
nexus that received the command and for every TransportID in the
parameter list. On success it calls __core_scsi3_add_registration() for
each registration, which drops the pr_kref of the main registration but
not the configfs dependency. The loop then releases only the node ACL
and TPG dependencies of the TransportID entries, so the se_lun_acl
dependencies are never released.

Once an initiator has used SPEC_I_PT, the mapped LUNs of the receiving
initiator and of every initiator named in the list can no longer be
removed: rmdir of the lun_acl fails with -EBUSY even after the
registrations are cleared and the sessions are gone, and target_core_mod
cannot be unloaded until reboot.

The failure path has the opposite problem for the receiving I_T nexus.
Its holder has a NULL dest_se_deve, so the cleanup loop skips it and
leaks both the pr_kref taken by __core_scsi3_alloc_registration() and
the configfs dependency. Removing that mapping then blocks forever in
core_disable_device_list_for_node() waiting for pr_comp.

Before commit f32ba612ef0f ("scsi: target: Fix crash during SPEC_I_PT
handling") the success loop called core_scsi3_lunacl_undepend_item() for
each TransportID entry, which dropped the dependency but put the pr_kref
a second time; that commit removed the call and with it the undepend.
The NULL check added to the failure path by commit d8ab68bdb294 ("scsi:
target: Fix NULL pointer dereference in core_scsi3_decode_spec_i_port()")
turned the crash on the local holder into the leak.

Record the se_dev_entry of the receiving I_T nexus in its holder like
the others. On success, release the configfs dependency after
__core_scsi3_add_registration() has dropped the pr_kref. On failure,
release both for every holder. Mappings created by demo mode have no
se_lun_acl and take no configfs dependency.

Fixes: f32ba612ef0f ("scsi: target: Fix crash during SPEC_I_PT handling")
Fixes: d8ab68bdb294 ("scsi: target: Fix NULL pointer dereference in core_scsi3_decode_spec_i_port()")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_pr.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 7b0a328766..74b201511c 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -1555,6 +1555,7 @@ core_scsi3_decode_spec_i_port(
 		return TCM_INSUFFICIENT_REGISTRATION_RESOURCES;
 	}
 
+	tidh_new->dest_se_deve = local_pr_reg->pr_reg_deve;
 	tidh_new->dest_pr_reg = local_pr_reg;
 	list_add_tail(&tidh_new->dest_list, &tid_dest_list);
 
@@ -1820,10 +1821,15 @@ core_scsi3_decode_spec_i_port(
 	 * was received.
 	 */
 	list_for_each_entry_safe(tidh, tidh_tmp, &tid_dest_list, dest_list) {
+		struct se_lun_acl *dest_lacl;
+		u64 mapped_lun;
+
 		dest_tpg = tidh->dest_tpg;
 		dest_node_acl = tidh->dest_node_acl;
 		dest_se_deve = tidh->dest_se_deve;
 		dest_pr_reg = tidh->dest_pr_reg;
+		dest_lacl = dest_se_deve->se_lun_acl;
+		mapped_lun = dest_se_deve->mapped_lun;
 
 		list_del(&tidh->dest_list);
 		kfree(tidh);
@@ -1831,14 +1837,20 @@ core_scsi3_decode_spec_i_port(
 		memset(i_buf, 0, PR_REG_ISID_ID_LEN);
 		core_pr_dump_initiator_port(dest_pr_reg, i_buf, PR_REG_ISID_ID_LEN);
 
+		/*
+		 * __core_scsi3_add_registration() drops the dest_se_deve
+		 * pr_kref, but not the configfs dependency taken by
+		 * core_scsi3_lunacl_depend_item(); drop that one here.
+		 */
 		__core_scsi3_add_registration(cmd->se_dev, dest_node_acl,
 					dest_pr_reg, 0, 0);
+		if (dest_lacl)
+			target_undepend_item(&dest_lacl->se_lun_group.cg_item);
 
 		pr_debug("SPC-3 PR [%s] SPEC_I_PT: Successfully"
 			" registered Transport ID for Node: %s%s Mapped LUN:"
 			" %llu\n", dest_tpg->se_tpg_tfo->fabric_name,
-			dest_node_acl->initiatorname, i_buf, (dest_se_deve) ?
-			dest_se_deve->mapped_lun : 0);
+			dest_node_acl->initiatorname, i_buf, mapped_lun);
 
 		if (dest_pr_reg == local_pr_reg)
 			continue;
@@ -1881,9 +1893,7 @@ core_scsi3_decode_spec_i_port(
 		}
 
 		kmem_cache_free(t10_pr_reg_cache, dest_pr_reg);
-
-		if (dest_se_deve)
-			core_scsi3_lunacl_undepend_item(dest_se_deve);
+		core_scsi3_lunacl_undepend_item(dest_se_deve);
 
 		if (is_local)
 			continue;
-- 
2.55.0

