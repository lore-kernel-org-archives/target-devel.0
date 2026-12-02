Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230657;
	b=SJY+eAB2HPs8rTUCHvZ7984KRo0/skgb6RjV1mIkR9EizAY+K3TuNXUZ8ZT1d87FRSeZ
	 ReWHIi4zcNjXGRNO50ngkohHNWI2fnj2RIieAYlJd/2BD7n+HZJz3imU5F5tmb2jkQTmg
	 I+pPVjv+b69jYbXvMnmhGOvooM/hfh/Cvg4pgpfpzANsBZ8AmOtjQOt5dVFs/bvfrMS6E
	 degiRy7utjvvl2H1QlKwFeUeiZwIIbiZUBjz/OF0zHOYjM5KqLQnjWa4zJM4MVK2bcFhl
	 hxBAtZU2iR+a8OwIIvYPUIsuEKFAVZGM1bAWaxW7/LMrwYTYlmjkkNtGu1lOMQQhzmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fsNrO3b2uSZN+ZjYeOCx5Dwr6PfTi217KEjVpTTZep0=;
	b=O+GOiI9WCP6yluWCmCY9MjM/ldM6McjwO23YPFCTLNTApiYnzYyovL2tXaGLfuea69pO
	 g52hwCMR7ZtFd+JxXS8qskO/I4GbzkGygic5viAYRoANPyuzQhXwOGJPgVUE22qAYN/lV
	 3nz03+0szJplfwnXgl2hSrlMo79eiSZouhopR/DZtURjl9O0EXBJLbzeHUUvv5XmUXCgm
	 XbM12dRLsq2oacuY3M7kdvdnB0UKbIkstw1Hg0Sxm8+37sk+l9WdAz1rsdyj3UwDZ8+RI
	 YMlZbsWM/XRI8FHA4WWiDk7VixdsxuSf1zJYR/erBdOs3o/G5RkXsVm30sRq7H+4lJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WTumiZkJ;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C5D8606A68A
	for <target-devel@vger.kernel.org>; Wed,  2 Dec 2026 16:57:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C5D8606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WTumiZkJ
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-9495e8ae23aso1073370785a.2
        for <target-devel@vger.kernel.org>; Wed, 02 Dec 2026 08:57:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796230656; x=1796835456; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fsNrO3b2uSZN+ZjYeOCx5Dwr6PfTi217KEjVpTTZep0=;
        b=WTumiZkJAgkM5Cf9qk5FWo1jKl7PThThU/WHjsWBZRisouey8S3rLmD5SgkBRRlzC3
         gRrqR1Wrf3A5mFqUtJMpTgJHbVzYSh8zLRCcH2M8qRS42sFdsau45Xl9wvGJqqEWUSdA
         MaC1jNU9MCSgJSsRshYGbpABfQwYtQCjGtkEdG2pbtAqagZd2T1IpEHXmKFo2S5WefOZ
         tijxZ3WsShMT3sjiXlvggAh4sxnDOhlnfOj7Q9p0jkMFCBudSBfItskXOUTJQqw7GgKm
         Knu6G+++O2Lw6hNa9nb2KjYw2S0mi75V9AeJYu1nMOVoEPLKffRgS3OPf4DTut6wvKRI
         IAAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230656; x=1796835456;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fsNrO3b2uSZN+ZjYeOCx5Dwr6PfTi217KEjVpTTZep0=;
        b=xxYMHp+TDhHcDytplw8boLEWOhARaNosNkD0q2/SpHKwj3u6uCuyt4ShskLYzT/I4u
         Mdiq05TpJ+lqno7SQ/MqmYs6GI9Ar1SzNJQdPXiv7Ohm9VHTckVYGtlkGoY/Ibgcd+nv
         l+CW9UaVcg7Eemx7DQ8GRq0Bbz4YPGhHQwfDCxMdNtEGFq0L1rZOyzrxDpda+SA09UQ4
         yUAg7/ERkzk8bCgqyqfeUmqwBQtUpB69Q3e414KAL+eqA1zyUgFyyEIpyXOAHfDx8S1/
         aSqYMFykQZ0WICdQcSRSPMhgN0hi8azSa+wtPj7a25U/MvcDLc6R+sHGPntbEU78sSmj
         e+Jg==
X-Forwarded-Encrypted: i=1; AL+hErHzzBYg2RCwmmIwE6udqNC9XdYR88KclILM/A7VX2fZGnGo45OpDGPkVvSiOkZ45FF39jRJWoRlIiTLUIU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/fjKMEszQqp9sy+7J16o5IkFa44bm2hhkudTdUzx9NYahuM6nH
	M4kAYnQjluf67XnPUKsB6YFHkqiHMkIF/Uu3ZOHluXZDzywhZrmHUR8C1xbuffojs+HlQom2gM/
	RgCsLBqM=
X-Gm-Gg: AZFdTZe2EihVmfUvzZQzS0LW+F0RLmkOOilcr4DcaNa9nzFF6HiVd78fMLK8LK3jm6D
	C+r8nifBVzFC2s7XxanIxEjzF0CoBVP5Ckx3RGNdYbWNJvdW7IcD/+QcSfh2DeobyTE/xFUSxns
	jewen45JNVMwpUpwvrkYD5tgRP4ga+6DwrGWW9z+dTiW/frXtW8o9vvpuzubmwRuuqjfjaYVuee
	DzCoDY+U8K1ODm2ScrBrPrsZPwwLuu+gGKvaEulwkJHhYpEMODxeLKIaNLJnQ8Tg3+gKrv+PO40
	p17X59u/t63W6Iwd/clfRi5qc2GscJE0pmSptiIBCvGjzUpErnEkw86yTMRFqr0pvjn8UlnIOqO
	McFOAz5+h3JDTmcVzn0PP52DZeON3t2M3qzx3nZ/gzA6NnI5YcVwpDA9p8sqQAliOIaZ4zYCT6x
	PTFjWbvq+rBSQ6wrlPUZN3LY7X8Q19ZgVasn2uP8nxdLjm9sCD+cDtmT+NoEb8DxtRfnSdQapiE
	jQcz9VJfaFKhqUR2hm85IM90q+mDGdUJ73Gc5K70sL4O8ig+YExzCImeBIfR3j2ubVJTFWhN9Zb
	BW6TFRe+1R9dHTarQL+xGsJ/pEA9nnW6B36YksDZy64tnWuO2S2UJ58MyTPOY/cfXxlnIOTBeRH
	rfRM0ySYAEhBNcit/DuvgFg==
X-Received: by 2002:a05:620a:2681:b0:943:faab:aabd with SMTP id af79cd13be357-949bab3e45bmr6831978185a.52.1796230656321;
        Wed, 02 Dec 2026 08:57:36 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb40efc4sm3127063085a.36.2026.12.02.08.57.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 08:57:36 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Ziheng Wei <zihengw03@163.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v2 scsi-fixes 2/3] scsi: target: iscsi: Check Data and R2T SNACK ranges without wrap
Date: Wed,  2 Dec 2026 11:57:33 -0500
Message-ID: <20261202165734.51018-3-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202165734.51018-1-bugs@stellman-greene.com>
References: <20261202165734.51018-1-bugs@stellman-greene.com>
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
BegRun + RunLength is a u32 sum, so a huge RunLength wraps and passes
the check against the last DataSN or R2TSN sent.

Do the addition in u64. This changes existing behavior: a wrapping
request now gets a Bookmark Invalid Reject.

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v2: no code change.
v1: https://lore.kernel.org/r/20261130062812.56660-3-bugs@stellman-greene.com

Tested on 7.4-rc5 with this series (arm64 QEMU/HVF, KASAN, ERL=1, no
CHAP): wrapping Data and R2T SNACKs got a Reject (reason 0x09) and a
following NOP-Out was answered; valid ones were retransmitted.
Found with Quality Playbook
(https://github.com/andrewstellman/quality-playbook) running Claude Opus
5.5, Claude Sonnet 5.5 and Claude Haiku 5.5; the fix was drafted with
OpenAI GPT-6 (Codex).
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

