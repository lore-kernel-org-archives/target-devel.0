Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409793;
	b=tcrxvnpGqq4s8EYcxODtMMn6+zAnYWQDHHcxoambuYZm9E4IHkOPeS/L/TuxvI8JTSZq
	 iI7aik0x/K3Fi4L0SvpEl367g19MeRq4QiDnzE6vS8BFaeB9N5sHRxqdQvTo9QEV1f1Ji
	 vGno0rVBRae8EjaaQRQqiEWcdQD59T4V7Bl9tA/782V6TD6+TFFD0L1Rh/aw9MkkFjv0m
	 4NGxI+JOCG9Tgtb8ifiLhto1a6x3U55OoL7XbDureIJEnkT5SJG0PnH6lawUe9QO9YoXe
	 e3o8a692Sgxbt4b1fvbWNcHh264pFnpHkuOQoBZ5KZ/trd2W4ruP5NcmEbl0OlSifuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VZAQPfC7otWe1NnClGr6ajQxsKSy5ZWPLa6TtTM0/u8=;
	b=Lwq6yg1EY9MB+XF1N+4loAEVmDaGAOG94Oc6kcTnJ7U4Psfd/ufDdTjh70MwE7o0HicH
	 tWNBso9ZaJaAfC18ozHU5yYnXRM4Rx7ZCpbk4runSB1cpZxR1ohOtZoCEitpjTthlwJf4
	 8JzS0Agt7DRQBu9INwnRHXHoIOLKGfwB/4G0HigNqgDNCD0vAmnUm/lo4ItBQivOmkFG9
	 T80BOmQ+vAkEOjLFd3oNNVeD7ZHY8EFhFDtBItJP2+nF5Mu0IKKKA7ZqTr9EYBLs7NODY
	 Vygy3AwdheO9z9bFxG1RGlKqw4lr5gjNQjTlcTSwWkmnICz5SY+UD7MF71+Q1oy42/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Yauy8BlC;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12140606A6AD
	for <target-devel@vger.kernel.org>; Fri,  4 Dec 2026 18:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12140606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Yauy8BlC
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55d2dcbb905so12068231cf.3
        for <target-devel@vger.kernel.org>; Fri, 04 Dec 2026 10:43:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796409792; x=1797014592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VZAQPfC7otWe1NnClGr6ajQxsKSy5ZWPLa6TtTM0/u8=;
        b=Yauy8BlCHTfxt+z0YlUrW5r+Ynw/vK6BcjNpfQYHCtP7YxWCTVXb4N/EZjP2QeuDjl
         XEPKNDKNOq86LRrk3YSr3olrFtIm3B0HO/prLn0tnFA9fReDnoh0J8+pJgXRbBacwjEz
         2E0nR7iC7aQGJtu4BvKxh/gxsdFPQSdUbjxwQxn8xAQq1lu/tlXDp4/ckjDqlrWq+eCG
         GCwJDVJQQxpmKevE46GZRYSd6i4adiH0V6ppv1xo1YTgd9lEvgoDJ5Z6ddJEUJUpeCyH
         tBZDKN5WGcEyp8M7178B63xosgeMJ/qQ0q6ksYl9sCUbUedYO+MsL0V28k8PkK8fqUbP
         r2tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409792; x=1797014592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VZAQPfC7otWe1NnClGr6ajQxsKSy5ZWPLa6TtTM0/u8=;
        b=Qxwo7IDtmBJvTOnfLiVUeU+C9XwlYfIkL3y1NrnQCH9ql6o1UV77E6VT1vpmg0hvgn
         pG8w0vKGmVXUCfw2boHi6ZsQHDcCGCs2oBjSoFc5AtpoZh7+RvZa7Rtssk2/yqR0C+Qu
         MbaEkpkTjyQ35nXNPqDlCEdTkM5Tz9uqPydZO/Bj6Q6mAp5H9EIEXTSQrSOXfovV9JKg
         xjtbGKYJmihobAMfOQuVUCRG9sAzie1/2BRij4sD8JlEOmNLOFsHevdqav9pmTtE2hpn
         Be50CI7d4uw0vVtAAixhr+PqTQr5saHzgC8QbHpwON7liaYyZAxa88X2uAZM4GwNSU2v
         LqRQ==
X-Forwarded-Encrypted: i=1; AL+hErGy/cJOe2QRJ53BsleGwdDqvssfDYlM4llELV2lufo5NB1aIdSaKxjTl1+wEzgeL05FFnwWljgiZ4PdYRM=@vger.kernel.org
X-Gm-Message-State: APuU4Z94xmCvVtA5OmNb083Uk6ujr8c84PYPT2QC1hdms9LHJuz/PzsM
	2Ys5wKi1tKHvrtTLyFMUep0AgQoXFv2YGqvnO3i1XTxtALSBcwG1vbGKtAUJ08ZrH5Q=
X-Gm-Gg: AZFdTZcrO1bWX9Lm+hUN0qgUO+I5bn0Fyt4Eim0k5DvykcJ8EMV1MZ2ObYQWiDGdrjW
	MqgItcNmEkf9QXrCsfgsQ5nLXwFRjfsupeWaTQtgUiFPIz1cko5DgXok+LL5zrb5YYazHbGWZGV
	4BHvgZfMN0NIT7SB4Q4hCQb5S8QuH0oDlRPLOebtnTnza/ra7GjqniiUFt+A5NVueYsjhkmgQtE
	fylU2mhbkJlwBQ0ReKRIfUvFEboU+qa5cwA8y4cSO51eHviasDuvM2pRfoVqgu6vZSNfjzgCUFT
	2P70UmmgymoKnP/SddT8sjhJANEad3jPLEqeKkX+9rd4tSEqXT0Vc+JXlXmRGudRCs02TYb+m5N
	0DAc4K2UTw1rrxllnxVrfD8beMv/0p+dCZq3lcUsRLj3zKClUgb20kLhsz/yv/aguKaE9j+fBfe
	twErk0YBSFqji7ruixnMbTf75s9NYtksjVATi3b3kRaqK/MECpwr7o6HKL4UpdI9l41UJReYrKW
	Po+ad+UqAbwmEecQ9sW9V2WY0OHAgMV5AvJ38WLtD5XLFJgQtXbjIFFeDg+UBtEKuIseLbdw2NE
	Ls3eXG2hQz/iFG6i7UctbCh6mVqjz2XlzShOp8dxlHZZqljf5xYl/+bcuDgdOiavzNN7MWl7kR4
	=
X-Received: by 2002:a05:622a:4a8a:b0:538:10e7:da7f with SMTP id d75a77b69052e-55e38d7e877mr42454081cf.46.1796409791922;
        Fri, 04 Dec 2026 10:43:11 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:62:766c:1c4a:276e])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05628bfsm28591146d6.13.2026.12.04.10.43.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 10:43:11 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v3 2/2] scsi: target: iscsi: Reject SendTargets=All on Normal sessions
Date: Fri,  4 Dec 2026 13:43:09 -0500
Message-ID: <20261204184309.70952-3-bugs@stellman-greene.com>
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

RFC 7143 Appendix C disallows SendTargets=All on an operational
session, but iscsit_process_text_cmd() accepts it on a Normal session
and can return the target names that session's ACL can see. An empty
Text request that reuses a NOP-Out's ITT reaches the same response.

Reject SendTargets=All, and an empty Text request without a named
target, on Normal sessions. Such requests are now rejected and return
no target names.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The empty-Text path was found by the Sashiko review of v2:
https://sashiko.dev/#/patchset/20261204054735.45435-1-bugs@stellman-greene.com?part=2
The fix was drafted with OpenAI GPT-6 (Codex), this changelog with
OpenAI GPT-6 (Codex) and Claude Opus 5.5, and both were reviewed by me.

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Fixes: e4f4e8016e68 ("iscsi/iser-target: Support multi-sequence sendtargets text response")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v3: Also reject the empty-Text path on Normal sessions.
v2: https://lore.kernel.org/r/20261204054735.45435-3-bugs@stellman-greene.com/
v1: https://lore.kernel.org/r/20261130063456.58615-1-bugs@stellman-greene.com/

Tested on v7.4-rc5 (fe6ff8d5d675) in arm64 QEMU with KASAN: a NOP-Out
followed by an empty Text with the same ITT returned two target names
on v2 and closed the connection with no names on v3.
A reproducer is available on request.

 drivers/target/iscsi/iscsi_target.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 7bf4a3b0998f..133fc4f0d9bb 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -2186,6 +2186,9 @@ iscsit_process_text_cmd(struct iscsit_conn *conn, struct iscsit_cmd *cmd,
 			       " discovery\n");
 			goto reject;
 		}
+		if (!conn->sess->sess_ops->SessionType &&
+		    !(cmd->cmd_flags & ICF_SENDTARGETS_SINGLE))
+			goto reject;
 		goto empty_sendtargets;
 	}
 	if (strncmp("SendTargets=", text_in, 12) != 0) {
@@ -2197,6 +2200,8 @@ iscsit_process_text_cmd(struct iscsit_conn *conn, struct iscsit_cmd *cmd,
 	text_ptr = strchr(text_in, '=');
 	BUG_ON(!text_ptr);
 	if (!strncmp("=All", text_ptr, 5)) {
+		if (!conn->sess->sess_ops->SessionType)
+			goto reject;
 		cmd->cmd_flags |= ICF_SENDTARGETS_ALL;
 	} else if (!strncmp("=iqn.", text_ptr, 5) ||
 		   !strncmp("=eui.", text_ptr, 5)) {
-- 
2.53.0

