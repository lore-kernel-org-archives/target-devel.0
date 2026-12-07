Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662079;
	b=z/5/wa3TRgdnW3nBKcbGmmW5jb3zDbf1GM2e7J2i6eqpVVmSYrYmmh5IJEzCPn39Xc8J
	 ytmnpEC1yw8QqTc64TXQwIjhBAZuGfRsnCShbBQNeTLK6fuCGHmhRIgpoS4sw1SYdenHd
	 rPS3JdEznlsmumt/KWBxKoX6EbMk3q2mYyvqaGXND8SsWAmhB5d/MeGOQqJWM66ksSO5w
	 CU6x/i+xFimM/NXt+luFgg5qlINglMgnLTLg1lfMhKZMJcPEP+JOmI52f73P2Ao7pf5WY
	 Dou7v6Jny5JnnjhRuSCks2GubewcJV/VagQMNvkHUnemZDQbTlay3C1IOg/bTGgahHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:In-Reply-To:References:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=VsBavw0XWhhWwahwQ4/D25mXBQXgILIMU5aOcBmy9Qk=;
	b=JHliUNOMlyFfRbTxv9LSPRjf7j3j8wnNZz7OlBu/TLs1wjq6rAW0D+iyPDozNTLD/QzG
	 oU6x9iLX3YhA7yx9MzPm4ynM5M8uaTUYqCRTqD4u47jz7QLonXKHQ94U9N/svMVDbxOtW
	 GMPgY2LdpoknUb0XGQ9SJER8BmYPzcWRIC2kADgOSJEZKcx1sVSpqQqlEuYLLAdsJDUez
	 waE+JB9r+7FmD9y+Ci6/avbo/tFZ6CbI6wrGsc5CJ3M/aO1mcVrZM90DOO0KsA7YURFad
	 AAwQfxPHvVNNRDg6L9zCaoCXU2WzvWfViM6lhvFvg5o8i4uKbQf9ZX5erkdAf7JcJqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qNAtUuwq;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E816606A31F
	for <target-devel@vger.kernel.org>; Mon,  7 Dec 2026 16:47:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E816606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qNAtUuwq
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b83df6b9baso229894a91.3
        for <target-devel@vger.kernel.org>; Mon, 07 Dec 2026 08:47:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662078; x=1797266878; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:cc:to:from:sender:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VsBavw0XWhhWwahwQ4/D25mXBQXgILIMU5aOcBmy9Qk=;
        b=qNAtUuwqG+ozB3JBGALZMH9f1/HSQExkEE/keGOAXbqMAgq1LhgBlq3S16TGzL6cX2
         3H4NMJW7EzfbJNW6HIQM7jM4UJZWZq6jS00QMZd5hghSAwGEshs/8GPONq9zXtPlUwoL
         Ko/vq22HS4sv0gUlD1Ka1wHrS0gaVf95wx5GGFoJdT1UR/kLKXu62CugBfMch6KI7lEq
         09zwtMn7QfCDIppFj3L5s0dxz/rrGBOgUMzX05qZ7YW++NwIIoKS05ijVqQgV/7RmLJF
         Luy7hKhVbUcXpyqyCGqV9xqGh4cSa/yk33Lpm5ruysEnIZPxp7FtNQwh5RnLLMshbSRC
         cRPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662078; x=1797266878;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VsBavw0XWhhWwahwQ4/D25mXBQXgILIMU5aOcBmy9Qk=;
        b=oz9/seeZC+uAi2rbnuUKVsEdoG5YPC3dO8YVXKOBzFVwHLhxUPdaQ5CJh/SNWpumKR
         T0/hQoDI6gTGQTqZTcB9hDuDIeSkRIl8l+BfjL9/bniq60KoNYVexMRUVyL/UmmgHuGc
         ZZnfmzTrhaOizDvxUC2g5gvBxgmMJwL0kKVO56/6d1TO8JzA7YLmFX3ifv4gQ/9zKBVP
         WN11uAISKcCPKkffq2wlgc8/8HxiigSw3gpPeTbEkr2euUdAM7XQuR2Ka6SEwKbCpZno
         2DseABuWe5/RG5XjlWqR9pAwCHatz2CyfzY1tcz6oMZHlCmoOPjFzhw/f9GKSPEzxPhp
         W9oA==
X-Forwarded-Encrypted: i=1; AL+hErFXbeKmKacI9gNT2VzNuo1L+cTNcJiqwYameJbBsgb3mztFxClGrQXPurC4CVZhZTSqZQCdb1r4qvuAS+E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGT0abg48u3EFYYi6nyFuaY8B9uH92HTpgyUM/jMMyombQs6GpB
	tnz0KbjbUrOif+DpAvAj3rWGMFVbeKNNAIq4NYgSP43WWTW4CJ7Uh4/w99o59w==
X-Gm-Gg: AZFdTZcHmTmFgolkadcj1wvMVE4rgDb2y29Tjb3Sv9uQFFKBvxDVlQKhn+u80icy/2t
	wU31dQoz2iBjsCWLhTiYk20lhehN3YPJ5q4RWYpwSIhUM47u51c+gMbDGp+X0ocQProprrKsL1M
	CEfMNMOfjtaPnWCmdvw3ZOW8ImuSfXb+SHtiM70X0zxGZ8d0h6YihNZZmQwutGS//Fei5wLycrZ
	XA02c708+8aZUgRQZc0XeJL227pa7REn8LjWZX0ev1h8O0ikeA2KPwDTzMmnqUcfCzz4i1lPpEd
	On11/C+mFyUNK3ABDv9TsZ9q7BeThp9BUvtwINkewoiVF4wovNlSP8N9CPUAbiqmUhD7gM3ATpZ
	2cZsHKLMDY5DwwZuV1R/fIdFVOyrq/lfg9ekIf8OMPndfwUCWajNOG5/BD/EYfKnL+KSJQO179d
	91zff0yvyD4ykrzyw3Cqn5RV5BkzcyORgPEsRaNN8LEC5z1jGmNZib/MPEoeGJ5qrwfAl8fSg5M
	itXNzFbtxURxZVq+FD+pyHVUSTIcRnIi01Ap7SYwuicH1V939hAdKYO8xp/7/7XOTghDfurQk7w
	4c8ayKsXN52bz3GKWon8sE3PLXGdxSJWOUMgsJHhM80zyU9tGF69EuPZ0n4YUgmBKpIAzkhAEg=
	=
X-Received: by 2002:a17:90b:4d0b:b0:3b0:9e2c:9b5f with SMTP id 98e67ed59e1d1-3b5e054f0d0mr9639976a91.2.1796662078427;
        Mon, 07 Dec 2026 08:47:58 -0800 (PST)
Received: from nb-x1-03 ([181.120.144.175])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84ba82729sm53855a91.1.2026.12.07.08.47.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:47:57 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Ram Vegesna <ram.vegesna@broadcom.com>, "Martin K. Petersen" <mkp@kernel.org>
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
In-Reply-To: <b82e2805-2368-43c6-9686-927fcf8731d6@gmail.com>
References: <b82e2805-2368-43c6-9686-927fcf8731d6@gmail.com>
Subject: [PATCH v2 0/2] scsi: elx: efct: report residual for status-only Data-In responses
Date: Mon, 07 Dec 2026 13:47:44 -0300
Message-ID: <0de2a8a5-7f1d-4b9c-b3d8-5fc1c8c05f4c@gmail.com>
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

When a Data-In command ends with CHECK CONDITION before any data is
sent, efct's FCP_RSP has no FCP_RESID_UNDER, and a qla2xxx initiator
completes the command with DID_ERROR ("Dropped frame(s) detected").
Patch 2 fixes that; it is v1 with the comment corrected.

Sashiko's review of v1 pointed out that the residual is an int while
FCP_DL is a u32, so an FCP_DL of 2 GiB or more wraps and goes out as an
overrun. The same wrap was already in efct_scsi_send_resp() and in the
two places that negate LIO's u32 residual_count. Patch 1 widens the
residual to s64 first.

Changes in v2:
- New patch 1: widen the response residual to s64 (Sashiko, Medium).
- Patch 2: replace the old comment, which had the sign backwards,
  with one that states the convention (Sashiko, Low).

v1: https://lore.kernel.org/r/b82e2805-2368-43c6-9686-927fcf8731d6@gmail.com/

Tested on an LPe31004 (efct) exporting TCMU tape devices to a QLE2662
initiator: 30 reads into a filemark and 10 INQUIRYs after a LUN reset
logged no "Dropped frame(s)", and a 64 MiB write/read compared equal.
The 2 GiB case was not reproduced on hardware.

Ciro Iriarte (2):
  scsi: elx: efct: widen the response residual to s64
  scsi: elx: efct: report residual for status-only Data-In responses

 drivers/scsi/elx/efct/efct_lio.c  | 17 ++++++++++++-----
 drivers/scsi/elx/efct/efct_scsi.c |  4 ++--
 drivers/scsi/elx/efct/efct_scsi.h |  2 +-
 3 files changed, 15 insertions(+), 8 deletions(-)

-- 
2.55.0

