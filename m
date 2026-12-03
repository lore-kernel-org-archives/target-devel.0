Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316557;
	b=W2ovxzAowbe7prwvwJydNHsAdRiWW6nuC9OAna+izTQ6923kpjGWhv0tOUfjQ7fwKdOB
	 Efk09kQwHCF/+Xw0eHXiCr+htmGXoFAha5wpKz8jH181CrsLMMdIAOr8KCYr4JY0xBekX
	 gVeeBdRWSLlHBscBlDi7Cx/HTKKK+74WfiFM5DtKPIGxtL0T2HouRxYTDt4nFsrC5pFl2
	 6tXp9M3mZ7EV/qh157DHXxocNW2mQGje+S5/UuMhlw0seV8q6/4704UsEDsYn9A294pwE
	 TIwNGSofo+EMBsmLy3IYzh97t4vMq1UcHy1WY2f2NmzDqagWbX7MoxZphQWXBbIuNcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=71MfyBiOWh9TLou/gYzmqRe+pJLwKKMKIT7qT1argm0=;
	b=tgMq3Kltii3Q19rV/G4tkMwhQ2YkXRMAl+Uru6DMf0I5Ax/aI+9gXveECDekXwHQLfiC
	 Hwt+RP6+OxcrNHb0LFCj2xhewOlZbUiy2sr3Av+R9sx2h/GinWxDwXU9KWX9EYI6LXhFu
	 bfXMA2VrkNWvc+aM4vPItvUiuDS2VG2WMF4P1oOD0b0zsltWKZZDTTpTZ9I4gUdcloIsB
	 JBYAGjdkG5xMea2NjB0/fHo5CLFrV2UAbS+XmYuk2dZL2yVAkNal+b9EPKl35NMjmbuPR
	 lDNtjbMY3SMt+LLc7rSf3VaUE0V+2Ho0jA/GYJXHRWa3lW39Ib+1UWkf1A8gI7aHowg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KEkD7DjB;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30CDE606A32D
	for <target-devel@vger.kernel.org>; Thu,  3 Dec 2026 16:49:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30CDE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KEkD7DjB
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-921df8ee95bso233576d6.3
        for <target-devel@vger.kernel.org>; Thu, 03 Dec 2026 08:49:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796316556; x=1796921356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=71MfyBiOWh9TLou/gYzmqRe+pJLwKKMKIT7qT1argm0=;
        b=KEkD7DjBnLP8+wwMMZwBax/tB7OGd0NjMzaZalgsmZ85Wxz97ScQ5kiqZAD5kQmfxp
         JSvEztFlrNpAVde9oJX7J3lb572zH9N+Ki82fO+gL31zIZY/yIjmwvKs/JuoO65fecIF
         3C1cfRY9cOH5He5cbvTDx7luqTkS0sgSgYoDljpJ1WJwrP3dfGXrjIllclHZ5x5+QJRi
         maeef3MCcgITF6zdeAEdsWeWyW9NkVQEDWmNNvAHXAaT+wYUuG2DfbyUe2m1LLf4oqRu
         SUXKctOW39IKB4UwxRj1ayGsNrPlTcToXTG/RJNr358pNNGZkhHZdmk0kYeuyPRlDn5S
         4GCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316556; x=1796921356;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=71MfyBiOWh9TLou/gYzmqRe+pJLwKKMKIT7qT1argm0=;
        b=oom8HmglVh7xWuUFjf7G3Bcze8bZ4HSYSSdaK+Tr9awGrBcBzEHe7pQeMPxBaFXXWi
         TrhGLojD0+JGY0pOymgcm3ndZyU1pxxHWmuww4k8UFHlCrWQu68b4xlNBTMya8CWnXLw
         haykV93B18hxzN7NWEgNTaZbWq8fMlETWjmgihT3QDhmyDHU+bWXUR6d/kJlbn+Y6KS5
         8VvdcWBYVxqHp5WXqDjlmrVM8gk8Cqc+SAPMV6IbF5JlkPtgN8ZuMi2zjp36xL+3tvaZ
         eEvYciTc+URrkVpt4LA7XpV2hVdopVZ89csOgG67W7C5/n+pwPa/qjTCXNA/NDqy7B/Y
         2nmg==
X-Forwarded-Encrypted: i=1; AL+hErFtTDfVmXq6H9Y4wuEEt7KPc0Fkj/rXnRNaIR8SKDxdMzuCei8hYHrrMhFmpSR2IP2kyP7MxEENuKYIfjc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8M31w5+qIoOtjXnBDfdbskYxVIRNVYxHOAMo/R0NB+0J1DU1Q1
	Z0G44siUxis+Sv7eKtuoqwv/WBfMnMW6w1scQBmJgasXYEwa1MTfcv4DqscFJ/1HKKCIwznbpR/
	kyBWZewU=
X-Gm-Gg: AZFdTZc7hljVhiWTikyKaHqCpaIUhboN7k4xAd7o1pB0PnbouNcdzR7sF+A39LdBwDd
	kJ8j5UvaeBkHop94HFSN9Bt2Pmt8zcjErpK9IV5IzfKCHIdx4uhxSf/XIi7bTuoD7HAi0Mg5HaO
	/UKsGq7RzgDZ9nwT5PtuvCJVNHEVf0kD7VgFY6gj+Dtr+0Wx6SkeCiTKYKmCc7gQkqePF4ENxxF
	oyEhouGtuo6hwjaKuNRpFsjS5Xu77m0K0SdZxYgy7f5aU71C33jWLhuu2aP9IcoOksF7AZcqn+9
	Dc3CrODNH2S6EQO53wIkeMBk0gBQRwpKP2J2HrpwRuI0kai9f4cfAbUV1lns2gKabTanbbN+YRo
	IOdWrzu2fQaTG5o4ihPwzIz0PoiIfabsJ0qn1lj8GqojSjjO791WZAoW33Xxb7YmPLWTmuvjFs5
	J3uwf4Tjdf3vYaUrPiIekkaawcqHuia+VdL8qN9xpQ1byAWwN29kGQtcuCPSn4gFMPbkVdnJwuT
	OaFqUMxP9h7Wnz2hoVz20cPQkC2AaUxBoKjeJqTXRTWoRUPa143RQS1Trd8OM8cfdNEl/YgBdRG
	nk5u5e3RANL7NSr7/TwhkbscSoNTaLkCnAcM5HWYArgn5qHH/TxjSbVD5WbKVVhPPsyzRDpQkII
	CLg==
X-Received: by 2002:ad4:5d67:0:b0:91f:10c3:1bfc with SMTP id 6a1803df08f44-92134ac6dbemr857810176d6.48.1796316555909;
        Thu, 03 Dec 2026 08:49:15 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:c810:be07:df67:ac94])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b50besm376898666d6.9.2026.12.03.08.49.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 08:49:14 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH] scsi: target: iscsi: Fix Data SNACK PDU sequence lookup
Date: Thu,  3 Dec 2026 11:49:13 -0500
Message-ID: <20261203164913.83242-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

With DataSequenceInOrder=Yes and DataPDUInOrder=No,
iscsit_create_recovery_datain_values_datasequenceinorder_yes() sets
cmd->seq_no to the sequence that contains BegRun, but
iscsit_get_pdu_holder_for_seq() treats cmd->seq_no as the sequence after
the one it scans. In a 32-PDU read sent as four bursts, Data SNACKs for
DataSN 7, 15 and 23 got Data-In with the next burst's offset and the
wrong payload, and a Data SNACK with BegRun 31 and RunLength 0 caused a
KASAN slab-out-of-bounds read in iscsit_get_pdu_holder_for_seq(). Set
cmd->seq_no to the following sequence so the retransmitted PDUs are the
ones requested.

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested with this patch alone on Linux 7.4-rc5 in an arm64 QEMU guest
with KASAN, ERL=1, DataSequenceInOrder=Yes, DataPDUInOrder=No and
MaxBurstLength=4096: Data SNACKs with RunLength 1 and BegRun 0, 7, 8,
15, 16, 23, 24 and 30, and with RunLength 0 and BegRun 7 and 31,
returned the requested PDUs at the requested offsets with the expected
payload and no KASAN report.

Found with Quality Playbook (https://github.com/andrewstellman/quality-playbook) running Claude Opus 5.5; the fix was drafted with OpenAI GPT-6 (Codex).

A reproducer is available on request.

 drivers/target/iscsi/iscsi_target_erl1.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/target/iscsi/iscsi_target_erl1.c b/drivers/target/iscsi/iscsi_target_erl1.c
index 44b851e4a602..b3b6ec1c28f0 100644
--- a/drivers/target/iscsi/iscsi_target_erl1.c
+++ b/drivers/target/iscsi/iscsi_target_erl1.c
@@ -196,7 +196,7 @@ int iscsit_create_recovery_datain_values_datasequenceinorder_yes(
 	}
 
 	if (!conn->sess->sess_ops->DataPDUInOrder) {
-		cmd->seq_no = seq_no;
+		cmd->seq_no = seq_no + 1;
 		cmd->pdu_start = pdu_start;
 		cmd->pdu_send_order = data_sn_count;
 	}
-- 
2.53.0

