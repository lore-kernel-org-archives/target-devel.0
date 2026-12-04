Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363272;
	b=VF/GvQtcyBCHhBz8+rkEg19HxVFQ/DEb8Yh6MOkmXuuL1eKp3ONrYPlFYuPwu35forWV
	 2MPShS42gxWGFO1YzkkyjPAgKjrGK5co75m4wynFMeX2g1IPKlQdr3s/pnMvQCP5oKZ/d
	 ADi/qP31+nvJTsMAeL1ehRSVlox5H22Hb3LX7uAgqCO2FAwqZWGeEUFN02KiqrHTqI9il
	 bApb5qqNvGDEc8Lpi3QlHbMXMlgSZU2/eVEsBYsU//Wx7UQF0Gl8ntdiL5FPwt2j3ALtl
	 BII/0tno5NE5EJFeJAK1akOFac2WKicHKnqypeFCzqI+oQghX4saWIyl7XgUNuXUBWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nMw1uXozxSAm5OS9e/KUHt4/wLtKV4RCzRFDJi9d1+g=;
	b=jM+VK+nKNVQ89jdBP0VhwJD39P5GXn8Tf1QuiUnDgczk510WBiQzvar80NSv33eVj6r0
	 s7GOCeGvg4g1vOy0iju9oJgMhYUY7Ni7Sh7AJcf7xP03u0FHG6Ktm85nZJXt7kN5xWTty
	 ZYgBaqpO1MGu/9FjDsAv4jkIVQn7aayOPK8oKuAASLw24OXIRq2akZogtmRhebqPaoXYg
	 gGxAtFtMAS6epmt3lvY9emK3zbvXdud0SU7QGLr6aAWtmt/gkEtjlfpIPn/ODq99GXMZS
	 ITV0OhTJgMfoEOjknE7hjhTSA/UcsFkdHR0B/02GATRZOtlpIsK4NoAt9PkeHOI5ARA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NCdlODZz;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D21606A334
	for <target-devel@vger.kernel.org>; Fri,  4 Dec 2026 05:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0D21606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NCdlODZz
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-921d97dcfddso4320976d6.2
        for <target-devel@vger.kernel.org>; Thu, 03 Dec 2026 21:47:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796363271; x=1796968071; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nMw1uXozxSAm5OS9e/KUHt4/wLtKV4RCzRFDJi9d1+g=;
        b=NCdlODZzoKeQoZSHBI+YEWT5HX1L+6pcd6wh8i4wIhDna3d0cFVBQ73slAdt3424E5
         YghoQeKFDT2Gocda0VE0zrKFXas1WUE2+E6qm+5kwMTEwZdH9swYoNylCeKDDCpLz+VV
         wVvDwrbmY0AH6How6B+NZnCK0UcHcFbPHqkSaJCBpPnqk2M4tbTvuJSekv7M7382DsyA
         WfAIPqMWKv0rR+xTXOsNcr7BNcVKqCCPqPQkPiXo20MHVzeb+SKEUndNWucwjXzPJBHq
         2xNYZQLD95OvsIG9i4fndc1SzUBU712h6X8puAQ6pCXgesB2fiPWy7HTAj2VOxGw7ZSx
         fHHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363271; x=1796968071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nMw1uXozxSAm5OS9e/KUHt4/wLtKV4RCzRFDJi9d1+g=;
        b=DgLo9sAcOHtumNSYsxytHXrHWr4OOItbIMPOEGGoN1PxUWap1A2i0UiCU2WvCqyZfK
         GA5MhXVuVUQ2MAsKDAyWXX5NT5qt9rQsoS4zp1gUR0CPMvl9MbvfE4C/mD8cWmeJpTeC
         CEd9k79gcyXm7g2CLQYniy/sIXPd8o9RXpOnMc+fINsEEg1gqx5kdzkAhL9uaTZYIgn/
         qW8nr5f2CtVGLQEFXXMvOs27Fz+6CxTkb+EbeMKg11VrfQ2Q7NEXSnlcSrcjjYVoSLOc
         9N+M7O6qO4qKSFpJrt5EQT9rYtjiWA0V/XzgV9BdOF6yRPMqGA1f5YybXRjve0O+b75c
         i3cA==
X-Forwarded-Encrypted: i=1; AL+hErEC+/LDT/gaWZnNMmm97wKf2Nin3nOVpf7TrAk+LJQnLNn4E7GxijfWhui+ip7AOozZQ8k3oqn3nEFqeJ4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PUtjrccUMTnns901GZIExawWY0ZLE1iHrCQ15a9399ATVg78z
	Ekt2ANK2nZ+nrMhzNAeK2T5ZdeOtqkrV5M92pvKgxIgbED0nre3nyCdQ0rg1BOq0C9E=
X-Gm-Gg: AZFdTZcdowqHO2vf9JbuauWyi0WRtcf2jvNuEapu09OESVHrJphWJXFp6GI6DX0UsnU
	R1wkDzFNWj10vofCgG9kH5WPLjFVIgSIm7N0Dp6pj5hZ4P60/AEZG39J9KqRb+Athgw5zhnJIX8
	7NFSvSOqd7vAkHbh+Xrwb7bajxOl4tMmHwi1xuSv1jelAj/NkehdXqlFYpFjnKet65+9zCE2wuP
	Jql3mk2OO2GJY8Qv+Qu7O/66XM0/k8XlCr268O6xQzwyJkcQ/DjtgFpba0mD4i35MGhLlk3iL83
	JDJuW3RdHa7KnUBDfr8vH3vRsNcVn8YUVZLXvpJBK7Z9M4sMUXCJ8b2eF5csFiZBy3T9wZJfXBl
	WxJ9N17q5+E5MHI42ep0sMOUcAOIwGe4l8pymwbH1UlrM4WrbffcafiVB4IaAJcPDJ8ZqU075kE
	3KbbqyO+T6T0HpHduX7M+RRUTWdd89xFUvqM6VuO0ySKyyPbwmj3iBHPZ6lvLjIN/nXVLdT/6Vj
	CNQ4dGPTH56/k+QoCDS48qh9XneWS3CUMxJYuqT8weXRhrhAZw6MsTPJIdeoAiFP/C2lCV6BD8b
	Gl4bDOXnTHAmz+JsJ79ypMCDRkGiS2/ms6Yc8UUg3apunpeYfSIN8vphjvd01NKCA437oI6aWHP
	8
X-Received: by 2002:ac8:59cc:0:b0:542:d089:7b11 with SMTP id d75a77b69052e-55e38fa7ba3mr12918091cf.77.1796363270943;
        Thu, 03 Dec 2026 21:47:50 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:62:766c:1c4a:276e])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05627a5sm14788926d6.10.2026.12.03.21.47.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 21:47:50 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Ziheng Wei <zihengw03@163.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v3 scsi-fixes 2/3] scsi: target: iscsi: Check Data and R2T SNACK ranges without wrap
Date: Fri,  4 Dec 2026 00:47:47 -0500
Message-ID: <20261204054748.45560-3-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204054748.45560-1-bugs@stellman-greene.com>
References: <20261204054748.45560-1-bugs@stellman-greene.com>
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

The issue was found by Claude Opus 5.5, Claude Sonnet 5.5 and Claude
Haiku 5.5 running Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix and this changelog were drafted with OpenAI GPT-6 (Codex) and
reviewed by me.

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v3: no code change.
v2: https://lore.kernel.org/r/20261202165734.51018-3-bugs@stellman-greene.com
v1: https://lore.kernel.org/r/20261130062812.56660-3-bugs@stellman-greene.com

Tested on 7.4-rc5 with this series (arm64 QEMU/HVF, KASAN, ERL=1, no
CHAP): wrapping Data and R2T SNACKs got a Reject (reason 0x09) and a
following NOP-Out was answered; valid ones were retransmitted.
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

