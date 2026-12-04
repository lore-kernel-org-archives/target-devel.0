Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409792;
	b=TzGDlWJQTdzq5bYY3bUJD4uL7MERQoxDl7bEfeJHN2biXhL/fP+2fIEbpkvVkyI2eUlx
	 v1j+elYPgsd8I8kCEyf6eKda7dRROZK3n5/1utXZIqL8zDSYfM3QbXsAJTCJz9Wb1tFZp
	 5+mit/rfKEZ64YEm28HqYUZmcVvG1L4fqyS3QO69r0xN/qoi6JMNnFEwfup1ygLatE5ew
	 15Rh542N7N5P+8v3f3sAh0IsPpUibhsXzG8mJbvhIjBx1ltuKz6GZBp5z1cROPUKMz+4K
	 Ux4GmP+nXo7bMuSMs+O/c0DKeyCMC3AUK2ffo5y6y/xQjvHRVGJ8XvKtmcnOHvo6Kjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Nn14PrdU7G6qNYtmw3SGBAzH1I1ggbjUrwIwiG9Bkz4=;
	b=HxUtZCgADxeeKF3Ll7f6hfAiUueC3ugsmLNr/ynwWlt3sTEa8x0BiYCnlxD7okmMoKJa
	 qAa6FL8NCD3r6ryuRi1p1cwRZsQhNZ25Wy+MLBSTU9b25bgH8aUiB+w5wXGeAOuJdPRjd
	 6Rz0TFZFKDhl++B+6l+4hir4a72K/Gv06igrr8orJ2TbviDYftCeIbEvmPhOHdCxXhNK1
	 T/FYemKZl3L39oz7X9YPfVtssgwrHyJoWCj49GM7DZg9sIesm1PQEso1PdJK4Q2TMrojW
	 OSOSl4zbZXL0raZkbH9eObgivuLbvxbey6R/dmTVmjtbpgU2tTQ3E+5ISuYMikItsxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=j9nQ85TO;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4687606A332
	for <target-devel@vger.kernel.org>; Fri,  4 Dec 2026 18:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4687606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=j9nQ85TO
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-921df8ee95bso12828436d6.3
        for <target-devel@vger.kernel.org>; Fri, 04 Dec 2026 10:43:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796409791; x=1797014591; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nn14PrdU7G6qNYtmw3SGBAzH1I1ggbjUrwIwiG9Bkz4=;
        b=j9nQ85TOUGaWJNb0wIlKnzd1Mq5SM0jVIK3NvXgSR4oJWzxBgywH2w+mOsvvVKtVfQ
         gmZpJIT1sWBP6pF/P5M7lT4EspVtt6T2Ew51FdzwZ7lctJ2k+mm1BKvZiZD7Rl4YEIKf
         CH78/2afuNO+iXC3T14D5AmRuAZ8R26EqPY5U9tOgzs1A0owbWrEgcLOJH8Z3EFJiw26
         nVFEM98iBAwlH44SUNUqJi03by3OKYBUZnlh4s2pm46ZGG6O3JPCIOlEbjY4CpddRjwl
         BjJsVfamhlGJf1xg0jWnqjUKs3vb8ufQdhqJag8+cZFQrDu5Dqn3jjdm9qre7Yd9FijZ
         Rn2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409791; x=1797014591;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nn14PrdU7G6qNYtmw3SGBAzH1I1ggbjUrwIwiG9Bkz4=;
        b=eO+Yg8XYmvStultseJSp4apLD4Vv7p4qpLSxORi07I5G3gmXZDUcFWIoOUZSchxFPS
         eYwz1jA/eleWrkH4k3VtIHrcIXV6rhpXqClrfglIWVwpnJzhSCqqgaYrAVnOkztymkVn
         PHlZjVLG0ryIltp34tSuAMcWYV78apHbKBGvbelmuRIFI3xaXCGA1t8A9rNGcn1TgNwp
         Rxs0ItWoEPvITArEWw+zqA25taCuxoxXlDElvUyZRpdltOB2h+/UrJDgT89VefeentF6
         FZNZ3/MG5pRZD30poW20aqeHxLLRIxMpvcCMZ5+kR8/Le2gljeCfQMdWFyIANytAZMXz
         mttw==
X-Forwarded-Encrypted: i=1; AL+hErGNWoXEqby+mDsWatUaUFy7OspbMgrs1Ty9oEdRaLcFF7za/cZUjzdombs9tV53z0YjYSqd2Xu+YYt3sWQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uESIjxiZSm6/+OIg4BBclVTRpngtGC85Pr6MBlWvjw56NHqJ7E8
	Kez8h060rs+JHEobg2iJ8p3ZrK8e10GPJqtPhUuTE4+exrFyZ2djHhcf0vwYYUnp/EVPyhRlWB1
	PVLqcsUY=
X-Gm-Gg: AZFdTZdlB2x+QMC+H6RlVtlqeqY3l9YRsnJB+3jfepHJgfLQbDIsMhhfodeYUEyDkfA
	ND3bMDvab/y8KTxUJhKBAglQVYKOpNahZZLg8zSIl01DijMtQr0OmOxF1m/RggpDQ/NXqyMCWjZ
	LEH0FCWpn6k14XwfMZ3OP16zzwE4tw41kicfNAA6vArqHivjKrXGz9JIhJ44jqntR3w0Exaxc61
	04Qp/x+082aqTj8QU46G3qD4Wj8t5G2o8Io+xIlP1/+Yp8JZuPXdozGfBbtCWyZAZ9vzRI5zGSJ
	ml64qjNtkYrrIQ5ta96akQWzF9L0RY4emYIiiGZietEIo+0VOgag/m7yl+t7lZ2bxNigqvuGMsx
	WUXIsAG5FoCE6OyaMSY4CYKyyEuljLuI5HF5FEqdTPKUzqBaLRcDyV7CGDXSbg60hdEQ7zXU6g4
	nQdwNCRy24HLWRlPNcYvxIXsEDaF+xxeQgjN8u0LxAXUoRMmPhx/Mq+ZhH7p1JqhHGSivoSCefj
	t6GUJVK6FyL6yoiZ0SyR3JGUlXUEPmjMjiChf885jz/UXpUHa+IVKaaBu58rAFJF527qIP63XNJ
	+ObTwYif9Iirn9zOzYD/tlXAoC+2dIwQq4miX/+HPqpxpb784y2v1ycwbCg0LXxdsFtFF4Uc0Y2
	qgmyQwbelsxx1J4RgXOHk
X-Received: by 2002:a05:6214:260d:b0:921:4c11:f6ef with SMTP id 6a1803df08f44-921e23b8591mr50701806d6.1.1796409790780;
        Fri, 04 Dec 2026 10:43:10 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:62:766c:1c4a:276e])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05628bfsm28591146d6.13.2026.12.04.10.43.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 10:43:10 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v3 0/2] scsi: target: iscsi: SendTargets reject fixes
Date: Fri,  4 Dec 2026 13:43:07 -0500
Message-ID: <20261204184309.70952-1-bugs@stellman-greene.com>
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

Patch 1 fixes the leak that the Sashiko review of v1 found, without
changing when the connection closes. Patch 2 rejects SendTargets=All
on Normal sessions, including an empty Text request that reuses a NOP-Out's
ITT, which the Sashiko review of v2 found.

Andrew Stellman (2):
  scsi: target: iscsi: Fix leak of a Text command rejected for invalid
    SendTargets
  scsi: target: iscsi: Reject SendTargets=All on Normal sessions

---
v2: https://lore.kernel.org/r/20261204054735.45435-1-bugs@stellman-greene.com/
v1: https://lore.kernel.org/r/20261130063456.58615-1-bugs@stellman-greene.com/
Applies to v7.4-rc5.

 drivers/target/iscsi/iscsi_target.c | 8 ++++++++
 1 file changed, 8 insertions(+)

-- 
2.53.0
