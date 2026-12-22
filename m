Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923246;
	b=shon6qiWk8qf0niWZX71bu0XS+0VerOkQrKwEe26I66khjdbra+NtPT/yWvXD+ljliDS
	 OQiQaLTQ8W23bQzV1y8JpcH/7XhizjZuJVPpcxfN7wqqLRAdrhzMZugDI+1FnHD4Qm36k
	 ZYyXlvRAPu44N4orEr74h/MViaSzF/2mQRAMI9kvybil4eikZ1XxKF/raUIghYBqJyk3C
	 2af1FgeWXF4ZGDyairPGaFLOn+VPa5h/4CP1gjlrhtPkXp6F855RU3jokJmVUy5dgqKgf
	 dpTwWLrSdqO1yeM4IU0Tpm1AaJHPfp7+jvzNHfOmBSEQ1KWEJQjpnmquXUeLCtUvTlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PrpJ0gH3K2ffGCTwv73z6P3DzXoqyCKILcof0/RBAUY=;
	b=AC133Ci1fffkxY+wSKlyrynMFlTX71NBQbfpZ+gmvBjwD4h8RoCNm8WJp2cx6wiVuG+/
	 f9Z41ej3LrvJUTnwK4hbeoKfU/Uqhh6ELF4OfOg2PgXmJvVUNQf0lxZzEIsparrJ1DSVa
	 vAo71zviyj273/ABWaMw+0abIh1dZ0we6R91FW9yR7flZ2YPbkRloZv7TgAF1lK9PSJFz
	 ww1w4vk9W2L9BfLAWu1jWF7/Z4gPI6yJpW7Db8isMmGPyDamPwd1ERAjhq2kwl7bZ5G2H
	 VccH1uqGGvqtrxe2M+WAfU76zkNsuIKsr/RaDOV2BR1u3WN7rlyaKuLdP4VNrKCvC5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TJRc4XZ5;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D5D5606A336
	for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 07:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D5D5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TJRc4XZ5
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso220077a91.3
        for <target-devel@vger.kernel.org>; Mon, 21 Dec 2026 23:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797923246; x=1798528046; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PrpJ0gH3K2ffGCTwv73z6P3DzXoqyCKILcof0/RBAUY=;
        b=TJRc4XZ5VT+6l5E09JCYlaLv2gJGZrTdujE39G16qjFBt4PO1ePxgJsLmvXr2d1kk0
         zlhtqOOgxA9FAzfpPxYhozlqbLtBtDjKiKbtVOiKQZXvxN2VTy5ZX43YqpcrgH46AfrR
         MkQdHoeztrMjsw20N4Zk9NbBWx6hSyPH+vSfL9/jyIfRp7Zhm++GVeGZKs0OTAO2zCnY
         iY28DDA3Bqfr1tN9K9VBTgFzcXQLTKchYejp89QmsPW7f1y8TrU3OHfGmKrfrtk0ArPK
         9wIVYOsLNRB4wqhN3tY6cDaS3sa3z8LuUp+9qEWgtcBbFzsFTJK8kz1nykOxqX/Ax+Wj
         k9Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797923246; x=1798528046;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PrpJ0gH3K2ffGCTwv73z6P3DzXoqyCKILcof0/RBAUY=;
        b=LvdHlNx7wfZVELcaP+1JqEwBBpEctw/toLOjy4MXdnalCAfKaKIDQjxSLQ0Nu3pWIl
         wyLiEnDstxRQ99LKuzWb4GKJrkAkhOZpT74TK+rrZ7p6PQL39Aa/UGT/fjVylrRDYKzz
         1V0VkVERoRALXwy+JYt+GxDfTeMX6X+6GowcNJLnL47HR/D2y7TKGzZixZAoyLwntX2f
         4HEXIwHtgGEGCzy04A+l8B5SgDYXctlhIae0WngNQILRkLhj7ODD50BaXIuY8BBtCZ0L
         5STwS9hRCcL1sFGsHxRfqW1Qpz89BmbYqLKzij0stgR4grZddb3FngpToRH6YF6dCNSo
         bEbw==
X-Gm-Message-State: AB4q+uEpcyeBfO1QZWuMEmPPYflqGhXiLhwb9rcEpG6RfgJ4kw3SSfB6
	WJH8yEqhSfsC/KWsK6hHHDKqt/DeBcvNeMLSoUgl4qeldhKzngpCntpjJ2fV0A==
X-Gm-Gg: AZFdTZe4x62lCG98/fKMYz5LCIUq03NwUQsGbCmERNMwxZkg8pYEChJ70ThUd0/QZDA
	2T1EWrBxtXndhFAgpUfSXJk7mm5MYs4aj8Zvy1qvpXkCzc0b2SfMdb23nR++/bUW9/sEXAt50to
	tg614Dqz9AlY7Hs3+zfR3d1bK6ahWH7S6OipCg+8qrgQ13GYGnilETVVwxEEsm3hW3VGLTbhNr1
	K2JBxkvJsg1lEFSLJAPXpe3oXCg69boVa11lPQcz8t8lgbytJwkB8Yr5EjXQGr4+FDidF3hu5LE
	0Sb0oADAaVKcBXgWCj9+HjQct6f/L4dQAJPdxwuo8NDJ+VvuRx8oTT1us8tpWA4WODvsd4wng8B
	hYYb9d3Ml4tD2sStE1LT3cqI/EDkBtB1z0DvSuJjZPJhhREAIubC94zjfos1ZIboUGTPFuiFExa
	2d/xHOtCNuRE29HQoIo5HksqjP6cMafUxXfIKFlr6gjheEyDVP1bCorvLJJ80Fesx0m8R8l9VQt
	KZl1xHmZzFrcyKH2ObRZUtLkVJcaAXgh7caEewQ6zdWMadkOQfBrIwjwQ83PcxZO4nuYD4mQl97
	q9XKXXivleZXjhLi034kMi+ozSHdd4SpxbtuaUNOD9PB26CVzoKwhuXfRmQ3uDyqYjPQmAWMZux
	HgfLdzpzkBT4D6D8MKA==
X-Received: by 2002:a17:90b:4b89:b0:3bb:aac9:f8ad with SMTP id 98e67ed59e1d1-3bbbaf8e6admr1038046a91.7.1797923245571;
        Mon, 21 Dec 2026 23:07:25 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm15569305a91.0.2026.12.21.23.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:07:25 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] scsi: target: core: Two persistent reservation fixes
Date: Tue, 22 Dec 2026 04:06:40 -0300
Message-ID: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com>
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

Two independent fixes found while testing the I_T nexus series [1] on an
iSCSI ramdisk LUN with two initiators.

Patch 1: under a Write Exclusive reservation, a registered non-holder
gets RESERVATION CONFLICT for no-data commands (VERIFY, START STOP UNIT,
SYNCHRONIZE CACHE, SEEK) that an unregistered non-holder may issue.
Tagged for stable.

Patch 2: a format 01b iSCSI TransportID is accepted with an empty ISID or
one that is not twelve hex digits. SPEC_I_PT and REGISTER AND MOVE then
create registrations that no session can match; REGISTER AND MOVE even
moves the reservation to such an I_T nexus.

Both were reproduced on v6.12.113 and tested there with the fixes ported,
with the different- and same-initiator PR suites from [1] unchanged.
drivers/target compiles with W=1 and no new warnings after each patch.

The same testing found a reference count underflow in REGISTER AND MOVE
to a destination that is not yet registered; a fix for it will follow
separately.

[1] https://lore.kernel.org/all/362d9b46-7a57-41e6-baf8-d281479beced@gmail.com/

Ciro Iriarte (2):
  scsi: target: core: Fix no-data commands from Write Exclusive
    registrants
  scsi: target: core: Reject malformed ISIDs in iSCSI TransportIDs

 drivers/target/target_core_fabric_lib.c | 17 +++++++++++------
 drivers/target/target_core_pr.c         | 24 ++++++++++++------------
 2 files changed, 23 insertions(+), 18 deletions(-)

-- 
2.55.0

