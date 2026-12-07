Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639839;
	b=aBoowatgDE3I7B4/mEcVgNXKVO8v4V6U1kUlOetRTOs9hAZiWRpziQ6L/VH7m5tVEPrM
	 T+FXjHyZmUhCfqjCyNml/L2dcJdsVoEMRSupBlWF4m5EvfvS01XA7MMQ8F0ZMHqhyicse
	 lJLVvxJkw6UAeHmP9yZBw0Fzgdl9LrbiGnEASIC6lhvOgCLGfz36dPvtUqszc61dvrEPk
	 YLqHt91sH3DEkTDYKYrH7i1KjAMkEI9ELrSwK81Ptp7IUr1BsfRsuTFf9li5OeDhqeHuZ
	 zdsHbD4GoLd+bdfOeRALHhklQTvVCD0yijCeBYdIgMRhEqEth13EKjgm5WBGl1ZjZYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fAuqI4lT8KbeqTyNQTwcNPYgjC6amr4iPt0jh0jXAK8=;
	b=px/tkXj5oiVeHiJQxqrgFudFS1mQIRbOaHIFRnVXBDrIyeqq/gyhmBcbskM391Ap3xF3
	 bX2CkYGWMIJlwvYwJZAXAE2FFXojK8A/xtB5ZfYfPcYYm5qaDGGnRT1xOjeGa0Jh3l8Ym
	 8tTTZzThe0HOJUkwvArG6FOPcTcOBcFi541AdiwV1Nx+GLiGAL6r2aKJPGBfnkgn63MfU
	 7B4/2ggwGX3yuMWWPlZ3wTfz+BDThUUDeCGmI8oKBPzfGHmfnYw4qA7APpFQBsLfBI5U+
	 /4ZZZUDHLjKubnHLIEka5LlEBBi5+we2GHLGCaqKNy/xzsVq6K6d58Y/CPslLT88mNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TeYWpwmB;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6332606A31F
	for <target-devel@vger.kernel.org>; Mon,  7 Dec 2026 10:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6332606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TeYWpwmB
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso1440978a91.1
        for <target-devel@vger.kernel.org>; Mon, 07 Dec 2026 02:37:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639838; x=1797244638; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fAuqI4lT8KbeqTyNQTwcNPYgjC6amr4iPt0jh0jXAK8=;
        b=TeYWpwmBDial2lzvrUomyfFWZAF5O3O/uSTkgSQho1+F0ae6ozL5sVoIkEeX0rjVfd
         GiT+dMSDzWQkol4ZDu8JEXTY8LgemwPQFKyDhybCdRkWzR/K6wT+kSBfzYYytFcXFpeV
         au2ba1vI5AJNy5+o6OOUX9cEW3794YG3TsfVigLLT3zN3xuWEEJseL3rBwOqlgmcpdHG
         YTuohxZS1z/gy+WcIsZN1fuOiIBugcf9Oj+pDdkU2AytreTWoYyAKcjAbX3waOxhuSZF
         fcstEsZwedH3Hl+R5TONi7W4NK8FkQgUT3OqwlpZDQSAeo5mwFm33VuIuv3Lp/5AvPEV
         U0OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639838; x=1797244638;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fAuqI4lT8KbeqTyNQTwcNPYgjC6amr4iPt0jh0jXAK8=;
        b=wYdL73AWAU582kejb2B51qL/LehhK/5MZ0AEX+Tw41T69neH7NnxQpztQUZxpEcsqR
         VJ95dLDX8oU7ko3V4lTdfmxKDTVyS+toz+KydbO5VbyTrM3rRagO1wddJZL+kw5NjRYM
         YppdVUvyxNfrHYfnAQSYKvzhgM4iz1bHA1idRQUhCYu5dOPwJJY0OvECC9JxNkIUYMFn
         vOUEazr9VbnsaJWO+hK74gCjhUR1vNi8/9zHopbnrmYOTJ/qIDHZNar+Mrt4iB5uCgph
         Rf6f6J+uFK11wVNskO4PWWr2fRnL5UYH4oMZCnWAJ/Jpn4JPyzbQ24HcCiHqCjvHvEDw
         xLcw==
X-Forwarded-Encrypted: i=1; AL+hErFhIc7aTX1ZktSoeOND8LkU4up8B3IJeLW8TodfHq+H99YtfvLssJ8K5xyO3sXhhCeed+F+Vn+cpz1o4qk=@vger.kernel.org
X-Gm-Message-State: AB4q+uET8pz3NA5kk270A6sSSB91yMNyVESXLkOlfrigABwU/4Jyvbr4
	5mspv8qLgTWQOZhdy+nENxzN8UZNxnWzsUpO1MMtSfpoUDa3ScEbQaGWr4pkePHmk+I=
X-Gm-Gg: AZFdTZfjK/0y5CtRO6xsGiL1tpVG+ybSRX/pKsoL3EUvR6T+lHvhXSD7ZcTKRpJvS2h
	sTpG5L1QS+27gWs2SznkmTH1a5ZVTJyyhfdJncvr/yAk6EiqzbHZqsoa7j3GxaTNXH7OzIJzGPp
	ICl/SWj6QE6Q+WcRL9Tn3jaKatR1nU618kOzeU9PHow+kB9FtlHQ2XGtYTyk83riJUD5gBTG3kr
	tp+p9+PwLudriKrkymVfqds9yEPrZ1vLYDfwKlQIjmtg+VxU9YrQRr+ewr1+BKbA2rSTE1aie42
	HATn9nC4g6Hkqwe0aWNPUSVFBRMkGNc1G9xfgjen4X2f3fkKjyj6MmDOGXtTkyvjPbEgy/NQWAS
	+2vDJjn9MQvnElvim/LtIMOqohR482MivPOiXdmfECa1UCDPN57J2MJ7lVb5A603ztBYLJumlNd
	G05y/vUFlzIJlFGT4ixS68cV/xzs6WmWPV0pe0drBibbt8wiFUw78XV+T/S92QRNfKKKgBLfk41
	yRwvWobZ/Z0TpMLWjSqxgHfxgjd3vmeF+mwpptIoU5u5lK+admFh0g1Zd/wZMnvfg5viErGX/vL
	bnaCHY6vGpF7Ej5XPA/ogwlW1oflhpXmhopGYXTZV+ggPv/elIbpxms3UEXae8rxaIzmlVjJlA=
	=
X-Received: by 2002:a17:90b:384e:b0:3ae:a531:4e73 with SMTP id 98e67ed59e1d1-3b5e054f0c4mr9655048a91.7.1796639837909;
        Mon, 07 Dec 2026 02:37:17 -0800 (PST)
Received: from nb-x1-03 ([181.120.144.175])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddabfda4sm16858467a91.0.2026.12.07.02.37.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:37:17 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Ram Vegesna <ram.vegesna@broadcom.com>
Cc: "Martin K. Petersen" <mkp@kernel.org>, "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
Subject: [PATCH] scsi: elx: efct: Remove the unused debugfs directories
Date: Mon, 07 Dec 2026 07:37:12 -0300
Message-ID: <4837b1fe-932d-4def-9576-927b1c576b54@gmail.com>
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

Each efct instance creates a "sessions" directory under a shared
"efct" debugfs root, and counts the instances to know when to remove
the root. Nothing is ever created inside those directories.

The counting is also wrong. Every instance uses the same name, so on
a host with two efct ports the second debugfs_create_dir() fails with
-EEXIST:

  debugfs: 'sessions' already exists in 'efct'
  efct 0000:02:00.3: failed to create debugfs entry for sessions

The error is ignored, so the port stays bound, and the count is not
incremented, but efct_xport_delete_debugfs() decrements it
unconditionally. Unbinding that second port drops the count to zero
and removes the root recursively, which removes the first port's
"sessions" directory and leaves the first port's pointer to it stale.
Detaching the first port later passes that pointer to
debugfs_remove():

  BUG: kernel NULL pointer dereference, address: 0000000000000098
  RIP: 0010:down_write+0x21/0x80
  Call Trace:
   __simple_recursive_removal+0x55/0x240
   simple_recursive_removal+0x10/0x20
   debugfs_remove+0x44/0x80
   efct_xport_detach+0x4e/0xa0 [efct]
   efct_device_detach.isra.0+0x7c/0xd0 [efct]
   efct_pci_remove+0x2b/0x110 [efct]
   ...
   efct_exit+0x10/0xc70 [efct]

Seen on an LPe31004 with two functions bound to efct through
driver_override: unbind the second function, then rmmod efct.

The directories have been empty since the driver was added, and the
shared root is also created without locking. Remove the code instead
of fixing the reference counting.

Tested on the same card: binding and unbinding the second function
twice, then rmmod efct, no longer oopses.

Fixes: ae3272ec5e97 ("scsi: elx: efct: Fix pointer error checking in debugfs init")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/scsi/elx/efct/efct_driver.h |  2 --
 drivers/scsi/elx/efct/efct_xport.c  | 48 -----------------------------
 2 files changed, 50 deletions(-)

diff --git a/drivers/scsi/elx/efct/efct_driver.h b/drivers/scsi/elx/efct/efct_driver.h
index 0e3c931db..09706e780 100644
--- a/drivers/scsi/elx/efct/efct_driver.h
+++ b/drivers/scsi/elx/efct/efct_driver.h
@@ -11,7 +11,6 @@
  * OS specific includes
  */
 #include <linux/module.h>
-#include <linux/debugfs.h>
 #include <linux/firmware.h>
 #include "../include/efc_common.h"
 #include "../libefc/efclib.h"
@@ -91,7 +90,6 @@ struct efct {
 	u32				target_io_timer_sec;
 
 	int				speed;
-	struct dentry			*sess_debugfs_dir;
 };
 
 #define FW_WRITE_BUFSIZE		(64 * 1024)
diff --git a/drivers/scsi/elx/efct/efct_xport.c b/drivers/scsi/elx/efct/efct_xport.c
index 9dcaef6fc..815466b33 100644
--- a/drivers/scsi/elx/efct/efct_xport.c
+++ b/drivers/scsi/elx/efct/efct_xport.c
@@ -7,9 +7,6 @@
 #include "efct_driver.h"
 #include "efct_unsol.h"
 
-static struct dentry *efct_debugfs_root;
-static atomic_t efct_debugfs_count;
-
 static const struct scsi_host_template efct_template = {
 	.module			= THIS_MODULE,
 	.name			= EFCT_DRIVER_NAME,
@@ -36,47 +33,6 @@ efct_xport_alloc(struct efct *efct)
 	return xport;
 }
 
-static int
-efct_xport_init_debugfs(struct efct *efct)
-{
-	/* Setup efct debugfs root directory */
-	if (!efct_debugfs_root) {
-		efct_debugfs_root = debugfs_create_dir("efct", NULL);
-		atomic_set(&efct_debugfs_count, 0);
-	}
-
-	/* Create a directory for sessions in root */
-	if (!efct->sess_debugfs_dir) {
-		efct->sess_debugfs_dir = debugfs_create_dir("sessions",
-							efct_debugfs_root);
-		if (IS_ERR(efct->sess_debugfs_dir)) {
-			efc_log_err(efct,
-				    "failed to create debugfs entry for sessions\n");
-			goto debugfs_fail;
-		}
-		atomic_inc(&efct_debugfs_count);
-	}
-
-	return 0;
-
-debugfs_fail:
-	return -EIO;
-}
-
-static void efct_xport_delete_debugfs(struct efct *efct)
-{
-	/* Remove session debugfs directory */
-	debugfs_remove(efct->sess_debugfs_dir);
-	efct->sess_debugfs_dir = NULL;
-	atomic_dec(&efct_debugfs_count);
-
-	if (atomic_read(&efct_debugfs_count) == 0) {
-		/* remove root debugfs directory */
-		debugfs_remove(efct_debugfs_root);
-		efct_debugfs_root = NULL;
-	}
-}
-
 int
 efct_xport_attach(struct efct_xport *xport)
 {
@@ -247,8 +203,6 @@ efct_xport_initialize(struct efct_xport *xport)
 	/* Get FC link and host statistics perodically*/
 	efct_xport_config_stats_timer(efct);
 
-	efct_xport_init_debugfs(efct);
-
 	return rc;
 
 tgt_dev_out:
@@ -511,8 +465,6 @@ efct_xport_detach(struct efct_xport *xport)
 		timer_delete(&xport->stats_timer);
 
 	efct_hw_teardown(&efct->hw);
-
-	efct_xport_delete_debugfs(efct);
 }
 
 static void
-- 
2.55.0

