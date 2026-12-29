Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519483;
	b=yIElXzM7rvoif6lN89tHy0EuSljcC7g6NaseGK2uuAaYA4/gor8jwSU+7ooJrbO8kSRk
	 dMSY0qjcDK3K4Q/uh8H5qMKP1czTPiNiuMbhpvYPLJbwESBSwG8PTZmUeG6TgeqUChCll
	 a5Lo28R3ZPsZyzJqi5G305mAgRH/MhPSSttXk2D9otYr/yo3ZLFNvfpFwrGQX425uLy61
	 y2D/5vXhyAVRpO9wjcAWenGIsdwz26V2z3XFqXUpT7xE+5cgm3rG0rtc3Q+KTkuFQp/yq
	 M7kq9XBVMWGGC/EG0hqqsiiHPSi0UgL5OcnAv9a25FOWa6jOG5/DQyv8/voNZn2tnZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Pu7AFyJYMPYeC73IFzNqL9h7qSX46Mm7+PdvWkoDUxE=;
	b=T8QbpV0hYbMbWP2FtvmCR1CfgyLvf8fWGgDZ5HGLOtdEAcYE4DpcXxQeyeTYv09Q5eEJ
	 norg9u11qKNGSboS8Es9kzYsHF/x5D/6lRhkPUEzkODXr2zf4sLpQ73fix+697YWV14vM
	 IKAeF0C9TXtnd5epC69U2FAvW+fLhUBQxTMrmjK43YlFlmcFnOCgRuBu4arKs8LP5Pjp4
	 7WEei6ufA5XYFwZLrzQk0lCrOLyUubzAuFJcyo3NStASWPwwqC3+tmvROPcaEXHweBZxK
	 DE43yQygglzt5hCqd62ADuNlZKucEG2Dyr6QCoyMB3gQfQie171yD8ar6IviRvJ32mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0dE4mVRG;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E389C606A330
	for <target-devel@vger.kernel.org>; Tue, 29 Dec 2026 04:44:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E389C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0dE4mVRG
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8f27d31fc4cso3896860b3a.0
        for <target-devel@vger.kernel.org>; Mon, 28 Dec 2026 20:44:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519481; x=1799124281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pu7AFyJYMPYeC73IFzNqL9h7qSX46Mm7+PdvWkoDUxE=;
        b=0dE4mVRG7UFH/RNABN+l0ZX2XByb/rW6LMsWzXbCRqIBS4XNkmOEl++GYRILNy6Pz1
         7et9Ide2MSPXDKx9NdOwa+Pxb/eVu6jagK63wZv3pZmViB4gBYxcIcgHJJnAkaTUzLT9
         LZTpCe5tgVuCL2JhG/nklCcHpSFzBRELXXqfh+K56wBp7QcpC8CfktI8L4qVBp8DCR/2
         RD6Q8hVC1ghr4p2MEOm0d9c2iqA2/Wr333sXMQ+tA+/5ThYnhlvntCiev1odmlBkMymH
         +QGdsjNY0BDu3Np/eofRllT2I8i0xesFnU18L9KA290PqiRWWD747k1gZvRkBfZ+4BBh
         l4rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519481; x=1799124281;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pu7AFyJYMPYeC73IFzNqL9h7qSX46Mm7+PdvWkoDUxE=;
        b=dPYl5zuXbcZvleCzjd07yAIOkzYegirX//Ps2gG8GCVnRgeiTKU4pExF/GcK5duqNS
         zRtklJiZ0lD20Y37G4nfK5RG3Kybxeb+21i5bEvJdIPsoVZZEtE8b8St/skXDJpwGgyq
         lHMjOVlzvGA1+UDAH8vW7w3rVZQ1aAmWm3clyCYuYR3sCG9QZL5R02X83IsFKg2mjFqk
         UqP97eyECQ1GSyUSFQnzVtr4X8Z0kZr4fqE/zKGQnzwjszpsKdqNJdJlocGNc0MHojSZ
         nHpONTODeFDyEHtL1irLJ2qfATtJUZ4KAczxLAv+M9izO0WIjbHbWmL4QQ2ZvAaVZ1BV
         oO4g==
X-Forwarded-Encrypted: i=1; AL+hErFZowTtvAhI1ILfCUSPAaUfurmf08PUckNTALmK41cdKSmVOHUNA6+XGSm/LdohIXOVlJwokyRrMC6bAbk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvYcyoipW5hkXttW7I/WKNsiriO5l4mbST8x7EB3rEtDdrH49l
	Xkfk4nIw+UY1EfCPDVJ4riOHlD1AQmgvgIJ0NYXgtI/t+I4WuwKXg7UR
X-Gm-Gg: AZFdTZe/Fu7dlZQT6XfdljbZyWqf8y0/DnCFWTujvYcG1PagRDOsFzauAqEzuYZ8Lx/
	6v/8BC/93mY/hOJlCesc7rQfMyTobc2iebP4T0QdSm/GApZxMeRNEZQsAOmUH1j6yjv7RF25mGN
	waurxNVzToVfZ6aTa/ueywnV9fA63/Q0gFoLozlsKfh9oKfuJIOpFDMa5fRLdNvoE4697cIP1I6
	fRC05/NZ2hex5Fk3kvqx1ujrZBqg2hs7YMUW+K0nvp+XzJx9rsJmuGk3G7l7S7EwRD2C9wqggmZ
	5PlSBAnmcRkoBR62/aEug1mi8w+X4FVF8Gu1JoqAgOKFeG6pCH3HwB0HUogr4WhQkEZGPovxA9P
	yPh3k3dHip2nU+hA8daEkZ1PB01Woek3Q/IvIXU5dt2uGpTPFNDYNhm/u9fbcAWn5cOdl7Ia5gv
	kcAgyIzv6TyGFKicSWy98Q8zXkGuI0KpP0t/CXJo5r+z2ny7OVb5NlcXng48MG4+KmQv25kFIaY
	CLLCvKyPIrbdvb5dC3aoz3isvV43g+8kmdY5Nel4+uKrllZ39xQChggjmFiJ1QuqjhYW8Bl9cWz
	7k+Ev54LdJqyLcDFuqLrUGrYvF6IiuRA0amDxtPyolFWeU0BNsCSLt9v+0s=
X-Received: by 2002:a17:90b:3f8f:b0:3b9:9252:b42f with SMTP id 98e67ed59e1d1-3bbbaeb8431mr18318386a91.1.1798519480789;
        Mon, 28 Dec 2026 20:44:40 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd176597dsm33934425a91.11.2026.12.28.20.44.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:44:40 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] scsi: target: pscsi: Avoid use-after-free in pscsi_detach_hba()
Date: Tue, 29 Dec 2026 12:44:35 +0800
Message-Id: <20261229044435.197331-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

In pscsi_detach_hba(), scsi_host_put(scsi_host) is called before
pr_debug() dereferences scsi_host->hostt->name. If the underlying
Scsi_Host was already removed while the passthrough HBA held the last
reference, scsi_host_put() frees scsi_host and the subsequent pr_debug()
triggers a slab-use-after-free when debug logging is enabled:

  BUG: KASAN: slab-use-after-free in pscsi_detach_hba+0x73/0x100 [target_core_pscsi]
  Read of size 8 at addr ffff88800a35c178 by task rmdir/99
  Call Trace:
   pscsi_detach_hba+0x73/0x100 [target_core_pscsi]
   core_delete_hba+0x62/0x160 [target_core_mod]
   config_item_cleanup+0x8f/0xf0
   configfs_rmdir+0x35f/0x580

Moreover, scsi_host_lookup() only holds a device reference on the
Scsi_Host and does not pin the low-level driver module, so dereferencing
scsi_host->hostt->name is unsafe if the driver module was unloaded.

Log scsi_host->host_no before calling scsi_host_put(scsi_host) instead
of dereferencing scsi_host->hostt->name.

Reproduced under KASAN by detaching a pSCSI passthrough HBA after
removing the underlying Scsi_Host, and verified clean with this fix
applied.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 drivers/target/target_core_pscsi.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/target/target_core_pscsi.c b/drivers/target/target_core_pscsi.c
index 399dedd..ecae1fc 100644
--- a/drivers/target/target_core_pscsi.c
+++ b/drivers/target/target_core_pscsi.c
@@ -76,12 +76,10 @@ static void pscsi_detach_hba(struct se_hba *hba)
 	struct Scsi_Host *scsi_host = phv->phv_lld_host;
 
 	if (scsi_host) {
-		scsi_host_put(scsi_host);
+		pr_debug("CORE_HBA[%d] - Detached SCSI HBA %u from Generic Target Core\n",
+			 hba->hba_id, scsi_host->host_no);
 
-		pr_debug("CORE_HBA[%d] - Detached SCSI HBA: %s from"
-			" Generic Target Core\n", hba->hba_id,
-			(scsi_host->hostt->name) ? (scsi_host->hostt->name) :
-			"Unknown");
+		scsi_host_put(scsi_host);
 	} else
 		pr_debug("CORE_HBA[%d] - Detached Virtual SCSI HBA"
 			" from Generic Target Core\n", hba->hba_id);
-- 
2.34.1


