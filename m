Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409792;
	b=brBP3EpVZ7T4md6we0reuKbhH4m8AoVd1+uB5mCd1ZsKVWeKohwUszp8HGnJhfRO6EL3
	 2s5MZXeK4jbWGGdHfku6P+LJtys2YXHUNA+8CcB4tQLG+Yf4eWidxJVpJEOnSDwNXR3eL
	 rl2Uu0m+lNlO38BOqAEb4DRCRl4ZtymbQWFsqIyh8ku8b8ZcCPE48DC6F6QJ/rFCW3EQv
	 zu5q3w6UeZx97Wo6tLmvCL5vv4G+Y4g4RKMDriyQrTklEGN83zwDLUNcxnsmkl948Tnw8
	 fNqHslSwtIqy/jiC/pLx70K1UbF0MZoILHyVBd7nn53Y0h7Bk5GA++Ampa6vZfNaNIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MgdVMH5lB1nhFJO8saXvveepj4XKeeRLLqYjGvquBKQ=;
	b=d5wN0BV8kg5p6uqOGD6Fk4H6HnR6VB4j3NvexqHA4WRh0V999v5ctbtjsM3wvsalbdAE
	 cAOfkH215TzF96aY+WY19aMGI20a143S7onyj1xCMkcigyn5II7lCfPbcWeqL6b+JaJJT
	 31/5KfUvotrM8qoM0/9IJECglLXXJOVcyb29KnN47PeRL/RidqjSYDMQ0E/ojoyI/H3C5
	 Sh7THNPWysrSjTenP0LXv39g2kthZMCrtO9CY2wUpL/jk2pFHKb7TrZ7hMxwKb93llqUY
	 cetIk3MhRAwBtNpoz534b4Q177IYuQAIfVqdbgUHkN2dN0oAbYGY1dX6GIHH0GY4sLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=stQZce8T;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E899606A338
	for <target-devel@vger.kernel.org>; Fri,  4 Dec 2026 18:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E899606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=stQZce8T
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-921d2f3d65dso13773626d6.2
        for <target-devel@vger.kernel.org>; Fri, 04 Dec 2026 10:43:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796409791; x=1797014591; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MgdVMH5lB1nhFJO8saXvveepj4XKeeRLLqYjGvquBKQ=;
        b=stQZce8T7OU8RSOpQtTDGHnjpxfG1f8DkMZ/wCTtKtlZnx9th+Tim8/7h5Z20+W3jx
         3mPqBI7tU7uxDtV8gc2O9XyHwKq2r2r0qk0tAwOuInowbRmqlV7rFMXd1JEBcSFByw6o
         CFg0nn8TmHawdS/XyvQaC6MQXR8Mrewr5AG4r0kRQGMlRKmTYvtv0N8J1PV821SNOIfK
         w98L2vFK9A5+GnHiwiMImEGefjsPEXQzWqLuSdw7t0uQHKaQBP3We2UMjQH4ofiCTEca
         /yEnNvCZWUKK71JUO6/K0atA+VFOaYb6zxWsu2xy2N7Hlf5HB9LRJYsWszHbnO24jzjz
         JEFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409791; x=1797014591;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MgdVMH5lB1nhFJO8saXvveepj4XKeeRLLqYjGvquBKQ=;
        b=d5OI4grATeh9u6IBoBoEZ54CoQg5c9Od2Pf6XFdS0ms/DfYdHUISiiaT4AYM0GibOK
         8U5gY2DCxL5t1CEiI290WfeefzpUlCUTQn1IydGFCnza8o2+q5CdKqYctQD76RNJlxnz
         WDMYxrMtvHdwqlNHXw7BNnC2gOHkmahJmjtlL0SgpALaZDhF72nyPnrak0VzIs6K0pQV
         7JQrjF2+kjRh4baNgLda+iGJ95OjcjZAKPVE7bDNf8c+ee+f4ysHplKDWHaLBmnlgJhA
         YcKl8IAnXMdBohQptQz375J42miZZU7pFboylBZtwVjC6GvkNq7LKgKBAAiniOnstNzc
         CnYQ==
X-Forwarded-Encrypted: i=1; AL+hErGVtlXB4rLcox9/pdVWV3kDzyLjkpWmz4xtd3pyhUK/sVqn9uTVdrwvpwve27/kKyUz9xbA2x+R8wt/8o4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHFKgkWtiqSaf10QjCKOFYoke7rMQMd2drVVENLbyPAWnjIzW2
	+avmvmvQq54/UFIRGY6FyBQjfNDLaotQ/lmsq/3+85CfYixrI0r2HzzWjduQ+j4Wn7Q9CqC4hKI
	obV98CYY=
X-Gm-Gg: AZFdTZcW2yrC3NIaiasvS/uqSeMvR959nnE3V1fLJHzDiHGzI6IV3/UwVMuUyR+HcPC
	qvSblou28AxAyaMurtBTEGBRJvDpnCswpFblrsqHCbbDxyCm4I3bxxJrYm+oKiFImnIMNd/P2b6
	zEOvsXDQO0KH5D5v1lP7cBj6l1oyZmBaNKzIM7xjFtDKUHVi6/SwhD1vtZQ4aqrC5Ym92IA+4iI
	a/5LOJQCbXGWkH5aElM1LeI96k/jdWLziVuvmukK5upY35RblyKxLr1ysNea4pFGHGa9dbCFqUf
	xYIF30ofaiktm9RX37IqNRzJXzFTWJvKhgHmJTSZoJkyYMFuDM7xER4c0ZW4juYpHtGynTXCd0/
	wLCU/l9WCTmlDTScEfi2nEL9+DYKe7X8q6fZyMbXkS3dGLTGL0v+AanHQLXKPOuI3pIY+n3ZiEf
	gslDc/akK5GubnM5En+LQx/pWWIYUip2NRWRH1ke1EhARjyRzwHY2AuL0R/p/nPZPq69jgre/9F
	vuImiY+2K6S0Iga7Z0jS5UQ/b6RKirtd2G6tF4uTiB19sCHSae1zcIdYfraXv8TUNdSbM+g7rwL
	M+oVVV8P2kKL2co7R5oZCwXzDumnhBBcBM1MDaMOl/oflAm8yb7zlLln+ytKwj1xItzkgyKu140
	=
X-Received: by 2002:a05:6214:d02:b0:91f:19ef:9ac3 with SMTP id 6a1803df08f44-921e247ca0bmr48309896d6.43.1796409791385;
        Fri, 04 Dec 2026 10:43:11 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:62:766c:1c4a:276e])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05628bfsm28591146d6.13.2026.12.04.10.43.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 10:43:11 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v3 1/2] scsi: target: iscsi: Fix leak of a Text command rejected for invalid SendTargets
Date: Fri,  4 Dec 2026 13:43:08 -0500
Message-ID: <20261204184309.70952-2-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204184309.70952-1-bugs@stellman-greene.com>
References: <20261204184309.70952-1-bugs@stellman-greene.com>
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

iscsit_process_text_cmd() rejects an invalid SendTargets value with
iscsit_reject_cmd(), which doesn't add the new Text command to the
connection's command list, so the command and its Reject header leak:
ten immediate SendTargets=Bogus requests left 20 unreferenced objects
in kmemleak.

Use iscsit_add_reject_cmd() for a new command (TTT 0xffffffff), so it's
listed and freed.

The leak was found by the Sashiko review of v1:
https://sashiko.dev/#/patchset/20261130063456.58615-1-bugs@stellman-greene.com?part=1
The fix and this changelog were drafted with OpenAI GPT-6 (Codex),
Claude Opus 5.5 and Claude Sonnet 5.5 and reviewed by me.

Fixes: 9864ca9d27f7 ("iscsi-target: Move sendtargets parsing into iscsit_process_text_cmd")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v3: no change.
v2: https://lore.kernel.org/r/20261204054735.45435-2-bugs@stellman-greene.com/
v1: https://lore.kernel.org/r/20261130063456.58615-1-bugs@stellman-greene.com/

Tested on v7.4-rc5 (fe6ff8d5d675) in arm64 QEMU with KASAN and
kmemleak: after ten immediate SendTargets=Bogus requests, the second
scan found 20 objects without this patch and none with it.
A reproducer is available on request.

 drivers/target/iscsi/iscsi_target.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 2b4956f46c13..7bf4a3b0998f 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -2226,6 +2226,9 @@ iscsit_process_text_cmd(struct iscsit_conn *conn, struct iscsit_cmd *cmd,
 	return iscsit_execute_cmd(cmd, 0);
 
 reject:
+	if (hdr->ttt == cpu_to_be32(0xffffffff))
+		return iscsit_add_reject_cmd(cmd, ISCSI_REASON_PROTOCOL_ERROR,
+					     (unsigned char *)hdr);
 	return iscsit_reject_cmd(cmd, ISCSI_REASON_PROTOCOL_ERROR,
 				 (unsigned char *)hdr);
 }
-- 
2.53.0

