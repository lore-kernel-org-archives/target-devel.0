Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409804;
	b=Ew23vhjfV2tv/+RF+vsI12yEsSEts+H/8ttOgJU8GREeHvvzGxhlClbyv27FLjNyF/sO
	 EZao1YQV7eqsnwW+aTiZ1MaPPJyJE1W2WZ72qtqJqXqIsKEM7aHCz3OFUhYJMtM/ZQBUw
	 L6md+ql7rMm3qGAgUQnPV4lLWYFCam9WxfMJHPK5wLZJ1XMO6/NASEfhC6dBJenTic4OA
	 dtzi1XY7ZzEUy2q+ZJtOqlz6037YYKZNATgiTiC1jDZbx0lhqXxyDRww/QSS5z5JGTyIj
	 NmjHpMIbxrtp9++BA8FLPGcDRzRruKE+/rL5lYu6R3O+u9KSNVaVvZl+5lU0LDMttIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UcQOv6d+Up+Hwa2saAkIME1pzQmGGAaPyN86wamSFMQ=;
	b=bgWniHcpYxDil+lbSKi1LuZmeXIaGuR/TFdek/Ubpbjexk51tj2AKPiU99gtboCZpqdI
	 Ba/dG7rHtU9gZMSBc+Adhg0Vddg2S9vFJ66FUC07JZULPykSx6Pr6nqhhxMeFKoFeHXNW
	 Qd8pdwgbxAMwEdnxk6Yx11zJLR0WMXE5zIuW7lWd3Hg9GP3PONJ2duAK9a8MnPsWVH4OI
	 pu6QLL3E6YlH8Ll1GyLMhxL6LiYyNoxvCAVwfqwI9EZZoNTiRiBEWzHzMv4s6cgNZai61
	 ATMrb9qBr+8DRO5ZEoDZMRzdDNFNYvZuhlDvaJMBqs55Ayq/qJW1SH0+gXH3vcqFQ4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Gcb+wgXj;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37D94606A33A
	for <target-devel@vger.kernel.org>; Fri,  4 Dec 2026 18:43:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37D94606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Gcb+wgXj
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5430f70c827so15001751cf.2
        for <target-devel@vger.kernel.org>; Fri, 04 Dec 2026 10:43:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796409802; x=1797014602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UcQOv6d+Up+Hwa2saAkIME1pzQmGGAaPyN86wamSFMQ=;
        b=Gcb+wgXjaJWbyMFnLzKb7VYS7UTldHz1DiJ7A8tGuFeNct599C0mrmtKA+FnPC2owo
         yKiddP/b04Cq2vbyFnUw/fA5q2Q3CRufS48CyyMNk/TOsqHI/lJnlUJegBWVHGaXWrpr
         RHZKg78P8xlAEpCMKcedJhyHJlDL/5ZGoczGvNglujKfvIcYdIGpAFJlx4EET6mCoiP2
         iJB+yhxRaYKxE8xpsuiUCocQkf5ZKNAIcw01uByBad3GYuefo/XY++tjoIghUbTb9nFY
         TeXCKoAYcTKf6J5o9hVY9svn2dD22WduNztM2u+jNN2Us84K/O3h1SNlz+ElHPgSdMiQ
         fruw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409802; x=1797014602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UcQOv6d+Up+Hwa2saAkIME1pzQmGGAaPyN86wamSFMQ=;
        b=FBDp9IrkoDjae7zvKBhuMF2SbREROGNCynQ820RfYN82+esXfhXcXBZ5b8i3F3ooJg
         OOF8pDoAsLWN3l6PE+VuPkbmyyqQ098klrMYE213TJldi1GiNpo9BcUklMVTHB/62ctK
         tEeqdP6dW0xiAuaLLxP1kua6FIsTaPgKrmosDNreJl0AovkDHxf9zclSSZi2vse2nszN
         4P6pCU3Nkzqc5abQzkyurCTUXcsJIsaOuX+k82oT3V6Eg1egNPl9AKhgMuCFeSSB4hps
         vvU8JQGV3XFrBd1GO+vgE3HfyKUp4qHknlAJVCSWImCiBFR6TMjlwfcuaqgFqxBvV9QK
         djtw==
X-Forwarded-Encrypted: i=1; AL+hErGJCCUzup4Q5YJVmEOS+7wmRajycfay3n18k9GOm53HmkUgq55AjM0o6QMebuOCjC1IS3nzk4xf6Tng5aw=@vger.kernel.org
X-Gm-Message-State: APuU4Z820ZEjl8ydcsXBeSc8m5r/8oc6pSvOqPHGLcEMJ4ldMrgV5gcC
	CY9iBnvC76ZgVd0W/qDVxJaIFr7fjyFz82Cpu6O793nK5XeGd+Uf/TNtfr2k7UlBzDI=
X-Gm-Gg: AZFdTZdPa5qYNM9Kq27y6lXKyoy7cz8vgI+jCyjHupibltG8bdz3OehZus+q3R9MYQj
	2Vfjo1fJcJFGXQg5f2weJSPW+QHDiiBx/VlTMTCxUbtBvoJuDphlWiuToQaFgrs/AR6Z7i5jjiE
	IsCrFlRAFXzslyF3QrRArEceCqpzD7ZO+drGlvJVUvJYHvYeZ0SYvgb69qaVliuxHxudawDHvaG
	geLJQuunFjKJJM/9eBDMxnT2QKXb/+09Ho3w+Qfkb7GVN73epX7IUGV183IFuvxBa2b+NU3yRW7
	lBMWa42ap661yi+ohXPosrJirZfdxT4D6R3C7QeEQdaJAvQhxiD1zvYAEubmiTCFTwkrpsxxuxv
	DjUxd6EUziTI+bTvPyCcnYMxR14iQCCtKfIdZVW2FJLR6grqPGBAnVxSw0DIf/Wg2dJ9YMVrKvL
	sEQtUBAK7jQJ6NGkWNUxsyys2Vi1szhk3h4hlh6TINzlM0YX7I8+AgEd0Fax1ejvgATi+07ds3n
	1Yj9g3wkKXzuNxMG8WpzaDA8XradfyM7gQK+Xn7b+LuV0N8eT8wkD5XQE4avo4w4hBlVE9HQy4C
	jx7dDdqvuSZqF4Ph7cvz74Z2StMBs/0/7I3eyrhTjqzVDS0TEM+JxvZZ0H4GW62ade58eMr4X4C
	gY9sRQvILBIeDmedtKIL/
X-Received: by 2002:ac8:5f0f:0:b0:55d:3122:d2d2 with SMTP id d75a77b69052e-55e38598769mr61630351cf.2.1796409802200;
        Fri, 04 Dec 2026 10:43:22 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:62:766c:1c4a:276e])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e3662391dsm26838331cf.4.2026.12.04.10.43.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 10:43:21 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Ziheng Wei <zihengw03@163.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v4 scsi-fixes 1/3] scsi: target: iscsi: Don't drop live command refs on SNACK Reject
Date: Fri,  4 Dec 2026 13:43:18 -0500
Message-ID: <20261204184320.71059-2-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204184320.71059-1-bugs@stellman-greene.com>
References: <20261204184320.71059-1-bugs@stellman-greene.com>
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

From: Andrew Stellman <astellman@stellman-greene.com>

Out-of-range Data or R2T SNACKs make iscsit_handle_recovery_datain()
and iscsit_handle_r2t_snack() reject a live SCSI command, dropping its
reference during connection teardown. Queue the Reject on a separate
command and close the connection as before.

The issue was found by OpenAI GPT-6 (Codex) running Quality Playbook,
an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), this changelog with
OpenAI GPT-6 (Codex) and Claude Opus 5.5, and both were reviewed by me.

Fixes: 3e1c81a95f0d ("iscsi-target: Refactor RX PDU logic + export request PDU handling")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v4: Drop the keep-connection path after Sashiko's v3 review.
v3: https://lore.kernel.org/r/20261204054748.45560-2-bugs@stellman-greene.com
v2: https://lore.kernel.org/r/20261202165734.51018-2-bugs@stellman-greene.com
v1: https://lore.kernel.org/r/20261130062812.56660-2-bugs@stellman-greene.com

Tested on Linux 7.4-rc5 plus the two prerequisites in arm64 QEMU with
KASAN, ERL=1 and default_cmdsn_depth=1: a bad Data SNACK got a Reject
and then a refcount underflow before this change; with it, the
connection closed with no Reject and no warning.
A reproducer is available on request.

 drivers/target/iscsi/iscsi_target_erl1.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/target/iscsi/iscsi_target_erl1.c b/drivers/target/iscsi/iscsi_target_erl1.c
index 44b851e4a602..20eef05400e6 100644
--- a/drivers/target/iscsi/iscsi_target_erl1.c
+++ b/drivers/target/iscsi/iscsi_target_erl1.c
@@ -129,7 +129,8 @@ static int iscsit_handle_r2t_snack(
 			" protocol error.\n", cmd->init_task_tag, begrun,
 			(begrun + runlength), cmd->acked_data_sn);
 
-		return iscsit_reject_cmd(cmd, ISCSI_REASON_PROTOCOL_ERROR, buf);
+		return iscsit_add_reject(cmd->conn,
+				ISCSI_REASON_PROTOCOL_ERROR, buf);
 	}
 
 	if (runlength) {
@@ -138,7 +139,7 @@ static int iscsit_handle_r2t_snack(
 			" with BegRun: 0x%08x, RunLength: 0x%08x, exceeds"
 			" current R2TSN: 0x%08x, protocol error.\n",
 			cmd->init_task_tag, begrun, runlength, cmd->r2t_sn);
-			return iscsit_reject_cmd(cmd,
+			return iscsit_add_reject(cmd->conn,
 					ISCSI_REASON_BOOKMARK_INVALID, buf);
 		}
 		last_r2tsn = (begrun + runlength);
@@ -398,7 +399,8 @@ static int iscsit_handle_recovery_datain(
 			" protocol error.\n", cmd->init_task_tag, begrun,
 			(begrun + runlength), cmd->acked_data_sn);
 
-		return iscsit_reject_cmd(cmd, ISCSI_REASON_PROTOCOL_ERROR, buf);
+		return iscsit_add_reject(conn,
+				ISCSI_REASON_PROTOCOL_ERROR, buf);
 	}
 
 	/*
@@ -409,14 +411,14 @@ static int iscsit_handle_recovery_datain(
 		pr_err("Initiator requesting BegRun: 0x%08x, RunLength"
 			": 0x%08x greater than maximum DataSN: 0x%08x.\n",
 				begrun, runlength, (cmd->data_sn - 1));
-		return iscsit_reject_cmd(cmd, ISCSI_REASON_BOOKMARK_INVALID,
-					 buf);
+		return iscsit_add_reject(conn,
+				ISCSI_REASON_BOOKMARK_INVALID, buf);
 	}
 
 	dr = iscsit_allocate_datain_req();
 	if (!dr)
-		return iscsit_reject_cmd(cmd, ISCSI_REASON_BOOKMARK_NO_RESOURCES,
-					 buf);
+		return iscsit_add_reject(conn,
+				ISCSI_REASON_BOOKMARK_NO_RESOURCES, buf);
 
 	dr->data_sn = dr->begrun = begrun;
 	dr->runlength = runlength;
