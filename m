Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020096;
	b=1QXFpXCDCD3w7u/T4RVP79uEHUYmiEb2NGa74T+H9XSdTbQlNgsbCQmzYn+tiC6079a3
	 Ok/VA8pvbryO/4jNlNSoi7rNEDxAd7NgXIjxb4ERPdM5M9ubc0I4e7LrwfCpMJgdj7fo7
	 8p9puieNV/NiZC4FmKYiT/Bjmn5jHPivQdLxGBTeyZfzxZFuQiNr8kXow0/u05Intqxyx
	 MoNbf/6z8ABdeK4EnO7OhaBjqLbtD5Xe33+svAC38JSwjzo6jOuqT4g+7E0+dzOoMWn7/
	 5wjbVV5pvoXNYCXAAJul7/wP/fR3U5+cz7xHvFnWytHbPx58LGmvhglEP+OIRGKvFWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ark+IOBxFvymK29Ss/qnQgxgfTrMhgqucF6KopFrEPQ=;
	b=pEKvVcwPfb+qJfHq9bC99VPbFIfA3vT4zc8pt0v0LNVilkY4TPVP9w0UbaBffmmdQujG
	 n09u5og6IRbjV8XPp2S0UM6DSt/cQHNdSq+vPN7kYQwzfbqP+3G6QTLQjuu/envMID8jw
	 dhez8kpKNrlVBVyN1qPLFAeC87AtqhcaUIEAPxzi3jI7JgQIaSELYCWLzYBObEr8syo+f
	 Xhj3BphPrpGMvpw37GU4e36Sfj9MSHVERpCfBOxcRbh/fWz856jA08N56rCId0zaUjN7k
	 JSz3+hoQatDzZtB75Ep9MDbCwZzPgUzf+597/cMHCxdnpfAKNBretA7nhGt03GlgAcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=C6r+si2z;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3864A606A335
	for <target-devel@vger.kernel.org>; Mon, 30 Nov 2026 06:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3864A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=C6r+si2z
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-53644ab1f7bso89597611cf.3
        for <target-devel@vger.kernel.org>; Sun, 29 Nov 2026 22:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796020095; x=1796624895; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ark+IOBxFvymK29Ss/qnQgxgfTrMhgqucF6KopFrEPQ=;
        b=C6r+si2zdgNPH3cpDfkOF8/6aML/JYa65K2rGshLXEhgZsHtw27dZXj6Q/snydEF3c
         Q6Ava9oSe5BcfOq01fSscWXlG1ha7S2tfvgICcE+Ch5SxU0PC4ylOIR8/BYgp6G+wRSY
         wddr315FalD7G6FmjyR5Zlc1JpTgj2cjiQ0XiA8kWeVhvp2X41WrXwp8+ZZNgBUwUWOm
         fGbJaN5j9GaFW43Wl3qGza2h2wHerPwbNKv2MpemF7yAXcW/xvmL0RJ1UgvPvDnecudQ
         ph63nwJNiVmtcYFJ/zKlx/nmyFj31n+vRurGhDKOuDyI7eYXSjc/WU2P7JgGwpw4ps3B
         InzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020095; x=1796624895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ark+IOBxFvymK29Ss/qnQgxgfTrMhgqucF6KopFrEPQ=;
        b=eNI6UaNUeBN9bCIp4hC0WZTrx7Cec7qdW59HntPQ8BlGOBOXknW8ruMEuLqC4jOxU1
         6YdIL+FZIyxrj6EoG1BHRJfsXUaI2833a4Y16Ld1A/x8ozApEaTPlKxrcmtxjS78zlVw
         Vv/hiWisgmLqFZ2ekNt8ccJl1GuYupy/TMP3LW2UnfQU4p2n3Z+7ETkbQSklbg6R86Py
         dMSUMPjXf3gfc3l1My1JcyQFu00zsI+SeGCfvWpZN1QEfFyTNQk5imc0kkzJ//+rw+4G
         OwsweGzStbAXLDNUnkpbyzdUIW1BsC0wkt9rZ8PdWxWZM+mwdzWecizdl9Pm18Dq788x
         0BGA==
X-Forwarded-Encrypted: i=1; AL+hErHms16cjLmri9tgZGll4L8B7AVdZHiwSek0OTvepRElNxiPpVUIrTBsp1TVXGltZkvnWNG69ytrRdMqlTQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+mjCBoKdsZO6VrF7Gv1u0cu0SM8/ABMWSw7KjiKFWH/eKOOFKf
	J0/p+VMmR7Llr+pI+xAYuEYU55Dq2TPoorN3yXOXqqOqq50Wu8qctK83K6tfQmgPMFo=
X-Gm-Gg: AZFdTZc8CJ5kf9WFQaTwGhUXWeu1Y9VZ9ShaO7gvmwGFmM9opzV9hFAZ1Xf4NXjMOMi
	u6jxV3bwue/5cGsQeOcwneYfXXpTWqwHf6nA5bNExGKXBkH2yrsnLlUJ3T94rvyT575/2JYAkua
	tMg9QFf45/lCR6k4Pu1yus2pIUFenN8dF4h53fY24MPVa4TuWTTruYcaxDu/Mj4djA+ftaZCjlT
	/r01NlC6Ww/wIn5qzujRC9MDMjfTqTEJ8Lzt7sthDaGSEGC+xEenGk5z23jo84SjpNyR9ASt433
	optvpE/rFwQV+5jVuTxEsuVzS2I8gRhaIdrRjDHb03d/+A/2GMto1aFNppbVCC7K2oSOnm+oeQj
	i5o5jdp//LKx97BMzlBJ61DZHkq7Yc0YI7pHCEM6pFI2o7yhGjQSww1ghsIvVv31nUDLKHgdmWF
	YElyPGp1N+/b8Bh3lH3rqkBWrpWP4cdK8NPXvFjadrzW3zIPT4pxbCcLoH/FWmBlRFvkqck8JwN
	+JEC6zZAxtBvI+soIy1EDgikOGZCzwYGxA3O/VSTtDMeMFfrPYQE/iUynsUfLu3v/s9mKZzAzRh
	E7vPHFLFaLpJekYYqHwkuhnwhAXdHzp32bJcy9f2eYcrZCK7bI1HVRUsYbaiM41DoaCL3YxApvn
	Zaw==
X-Received: by 2002:a05:622a:2507:b0:55d:3795:f941 with SMTP id d75a77b69052e-55d76a38791mr623836621cf.29.1796020095067;
        Sun, 29 Nov 2026 22:28:15 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:c430:30ff:570a:a90e])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349d2322sm291336806d6.19.2026.11.29.22.28.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 22:28:14 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH scsi-fixes 2/3] scsi: target: iscsi: Check Data and R2T SNACK ranges without wrap
Date: Mon, 30 Nov 2026 01:28:11 -0500
Message-ID: <20261130062812.56660-3-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130062812.56660-1-bugs@stellman-greene.com>
References: <20261130062812.56660-1-bugs@stellman-greene.com>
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

iscsit_handle_r2t_snack() and iscsit_handle_recovery_datain() compare
BegRun + RunLength with the last R2TSN or DataSN sent using u32
arithmetic. A sum that wraps passes the check even though the request
runs past the last PDU sent.

Do the addition in u64. This changes behaviour for wrapping requests
only: they now get a Bookmark Invalid Reject.

Tested with the whole series on arm64 QEMU/HVF with generic KASAN,
loopback iSCSI, no CHAP and ERL=1: Data and R2T SNACKs with BegRun 2 and
RunLength 0xffffffff each got a reason 0x09 Reject and then a NOP-In for
a following NOP-Out in 5/5 runs, with no warning, refcount or KASAN
message.

The issue was found by Claude Opus 5.5, Claude Sonnet 5.5 and Claude
Haiku 5.5 running Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex) and this changelog with
Claude Sonnet 5.5, and both were reviewed by me.

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
A reproducer is available on request.

 drivers/target/iscsi/iscsi_target_erl1.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/target/iscsi/iscsi_target_erl1.c b/drivers/target/iscsi/iscsi_target_erl1.c
index 312e0502b9f0e..3562e9ad5e4c8 100644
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
-- 
2.53.0

