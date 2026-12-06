Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796574763;
	b=ROdKt+9qqOAO1lt+LgBlQEFuzqnXUAeFXQpkgOOu6uthIqAyFSUMZapX4AHrGi3F2whq
	 61X4GxvM21JSp2Fl4Hn3hUzzvFXBUvJgbuqxkXh/X17YgRYK7VlhJ+s743TXoYPIgX8eH
	 6HS8C6ha54gIG4Co1eFpXGh7LX7IsoL7pa4rh1mzCRedb/CT7gBMPJwBRRsDiVhukGtNW
	 8WcORwFBTnC7ItvggpSPsCgZ1VgMrnZI/fcLPeMWLhSJAQz9Hq3nt1iMSnGkQeoTu2G3r
	 waGKLwAGjS/jDBSRaCS5fKQERWJ7/1ksjovdFXX3X4A8oEh/9wV8JJbJRQ+sXNVwb3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p0WpNUBeyXp17qKYL4BrXKc7bW2ZUUsZAOuH6Ws5Q/8=;
	b=wPYG4g/+n2b4tfs7IsxVPSd01Ave+Yha+Ff+yuLZhElElejSADjOsG8dOMfqHD/HCjS/
	 Z7ZsJOZWVQq8hYTKI+mrwIg/pRQEnQl/E8F1NvdN4PFXjehD6irsAvB5oYeyxeIULPqps
	 y8ptWGMHM7p1q74lTz5UV2bCIKYR2xZ/0B/0bQq7CJjqtxqKCdD/aUNGc79cI0ARbjdww
	 hiqQr4MvnYD7vw35XcQheCenLekQEW6EogjGRmuIQLTAXcF0grZ6VGF7COpHEhlF3Hw9Q
	 NmwAneHfJZGoq/Zwg0dZ9J4lviCVgJal2bhvksGAfh31ND7onJzIi5ovqYzYnDyz3HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="QSLNT/h4";
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B1AD606A337
	for <target-devel@vger.kernel.org>; Sun,  6 Dec 2026 16:32:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B1AD606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QSLNT/h4
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-9217fbf97fbso29039336d6.2
        for <target-devel@vger.kernel.org>; Sun, 06 Dec 2026 08:32:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796574762; x=1797179562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0WpNUBeyXp17qKYL4BrXKc7bW2ZUUsZAOuH6Ws5Q/8=;
        b=QSLNT/h4H1Yiz/YE3ilbNnm4M8k8HVQ1XXoFWIJVHAK+AWFGDrqvQXQaFZObLd6Sl7
         k7PDwyIl0gNm+dbXkSI6Ns1Wfb64+oeGWAYBwWq3YUOnH7e0P9ISNvGs0vny1oW+Nh4L
         Op3Zcmx9BnjkYoNbX4S9OajMUGgtTyRCvjf+XwUUQbtCfSzGAu6oPK+YZuwRK0bA7XnU
         GYnzRWIec+4WKiAPuMjnGBWtxZ02kc4arzvgusPZjyWgM8E1oxxAitCldrm5AzLmkvL2
         JhZpiyrWgjhW7JsLEmKrYewMT3ktVAJiQ2Byl6+nWTpQQ6cXiY9vUFJhpo5TZW1nafA5
         xTvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796574762; x=1797179562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p0WpNUBeyXp17qKYL4BrXKc7bW2ZUUsZAOuH6Ws5Q/8=;
        b=ApLGcOnNssrcDjZp3fD/B9KC4k6iVw7ocjqOG7JEiZ+3W5mxtz1uJRJTd9YVnh5Cjt
         mwxldBEvmR66wV/L5vcRgHGh2RTXqowq9FcNsqk/v++vU/+T3opu8kQ2SrzpTvQI8Jhj
         5VoK5KNz10dxFLQ73/gr49zLBozYZSEjO0nJfLwPVKGh5pJumsEDrn103WEFd3UIISUU
         gHZ/PsGx1I/W80HQTwQ2bTZK7DBQtWiz0Da2CHtY5k5NjOkiEzIkFfGSpWXND5dj4CX+
         HcH1usScMJDQqwS5imO25On+2+e20IjSFoOZ4DKmmjqIXXNQxMC5x2dNFSgpnmDt8R6R
         Kamw==
X-Forwarded-Encrypted: i=1; AL+hErEvcLhFlnd2Ld614pWuLAb+BimWhWv/GvKMxT8FLgF1MyAkt/ixyNOoH4ICoqsCAk3447e+AKGXP/yMVdk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNraA78X1w1+7s9nbiv6A2EOuoTtQGZI8+Y/28URYTUCLF8hPA
	v8Nx/ZpDC8ebWIhPAIRF6eqLXyeerQvvClKOS1eARImv99p2Il2Taa+5dHYPBb84fLI=
X-Gm-Gg: AZFdTZcE03rlpYrq5/4fLwZiY7VTtghqyN2eP3KBHOm1OAWFJiNJ/UjwAY/SGmVYLXu
	OEJpa23kgih2E9+29kZEMBsz8wGfp+PlqKopYuupH5kPkVGnpb2O+POdrbVJdCpeA5c0pVooIVz
	c8k+M9A3GyiBWkM/ilFmwGv0r3dkbKgz4muiLec550G1asHgQlFZtog37m0oPKd4rBYqyfQ9LkY
	oJ/Gf48rAmsLyldIHphozBvd4zai7L8NlemW6M3YhhI/yNwvoy+4Yq4BxmGCCOGY2y13Rzxwxwm
	rdPllmtbqzvilmVfp707iWSOWkm4ZyB5HCYZIBV+SpQIltit2NWrRpf/VX4FGluEzh7RauTRlnA
	PepuSguVaKqFsuKpovjfLyNnFv0Cq/TYAHCiCYrA/rfko2L2CdW3fi9tyq+GGqaaYT96H0aKAIT
	lfTlmRlYMGF8uf2zKxqQ9h0Vgk7ZpSrsSRAT6JVr0lUXAzEmSXscPu+n0V/dYkPFavGTTqjmUcj
	nPBr9/lEfn/QKnQ9aRi3baOX541bpKIEadBbeNeLI1aoYFC/cktCkBrtltY/26IR2zwHYh9iuWx
	wK4mBxFXThUH8laKyDSH6xXYCGBEIWvpWBEarMwRVcmNFuD4yn1F2zFojm4TI2dMSXhTP/seA0S
	hxQ==
X-Received: by 2002:a05:6214:29c6:b0:921:db61:ffc4 with SMTP id 6a1803df08f44-921e24643abmr128713106d6.22.1796574762261;
        Sun, 06 Dec 2026 08:32:42 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:a0a9:e75f:a076:a29c])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e057db21sm70843306d6.18.2026.12.06.08.32.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 08:32:42 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Ziheng Wei <zihengw03@163.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v5 scsi-fixes 2/3] scsi: target: iscsi: Check Data and R2T SNACK ranges without wrap
Date: Sun,  6 Dec 2026 11:32:38 -0500
Message-ID: <20261206163240.88044-3-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206163240.88044-1-bugs@stellman-greene.com>
References: <20261206163240.88044-1-bugs@stellman-greene.com>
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

In iscsit_handle_recovery_datain() and iscsit_handle_r2t_snack(),
BegRun + RunLength wraps in u32, letting a huge range pass the check
against the last DataSN or R2TSN sent. Check the sum in u64 and close
the connection on an invalid range.

The issue was found by Claude Opus 5.5, Claude Sonnet 5.5 and Claude
Haiku 5.5 running Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix and this changelog were drafted with OpenAI GPT-6 (Codex) and
reviewed by me.

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v4: https://lore.kernel.org/r/20261204184320.71059-3-bugs@stellman-greene.com
v3: https://lore.kernel.org/r/20261204054748.45560-3-bugs@stellman-greene.com
v2: https://lore.kernel.org/r/20261202165734.51018-3-bugs@stellman-greene.com
v1: https://lore.kernel.org/r/20261130062812.56660-3-bugs@stellman-greene.com

Tested on Linux 7.4-rc5 plus the two prerequisites in arm64 QEMU with
KASAN and ERL=1: before this change a wrapping Data SNACK got Data-In
and a wrapping R2T SNACK got no reply; with it, both closed the
connection, the R2T case after a Reject with reason 0x09.
A reproducer is available on request.

 drivers/target/iscsi/iscsi_target_erl1.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/target/iscsi/iscsi_target_erl1.c b/drivers/target/iscsi/iscsi_target_erl1.c
index 20eef05400e6..5d59f409b225 100644
--- a/drivers/target/iscsi/iscsi_target_erl1.c
+++ b/drivers/target/iscsi/iscsi_target_erl1.c
@@ -134,7 +134,7 @@ static int iscsit_handle_r2t_snack(
 	}
 
 	if (runlength) {
-		if ((begrun + runlength) > cmd->r2t_sn) {
+		if ((u64)begrun + runlength > cmd->r2t_sn) {
 			pr_err("Command ITT: 0x%08x received R2T SNACK"
 			" with BegRun: 0x%08x, RunLength: 0x%08x, exceeds"
 			" current R2TSN: 0x%08x, protocol error.\n",
@@ -407,7 +407,7 @@ static int iscsit_handle_recovery_datain(
 	 * Make sure BegRun and RunLength in the Data SNACK are sane.
 	 * Note: (cmd->data_sn - 1) will carry the maximum DataSN sent.
 	 */
-	if ((begrun + runlength) > (cmd->data_sn - 1)) {
+	if ((u64)begrun + runlength > (cmd->data_sn - 1)) {
 		pr_err("Initiator requesting BegRun: 0x%08x, RunLength"
 			": 0x%08x greater than maximum DataSN: 0x%08x.\n",
 				begrun, runlength, (cmd->data_sn - 1));
