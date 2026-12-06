Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796574763;
	b=ShGCB9laWsUQMr0G0rAg0qvMjuewf/Vq42xGcd/zJ+uBWS6y/jiX1DJJX/tbczELnYZw
	 SgxpiIBCXGOjJMUTTvWURAifjtQLVF8dgwSfZb2VY+7bwIbd/VMSONmJEUGo96x9j8b18
	 52SnEW65nNardkNChFD7pJHV4spMl7hAYJ4/xHOGUpAwI/9Mk0vzUHWSmsmELA8xMI7bj
	 mnUpmy/UzjPuzEjie71g/KarqQ62ZqHXacE4wOR8goX/GxycdYP/fakOGQdeBdCVooarE
	 OPlotK3SQbg47fptcxdnFW6uo3tERRugKYyBLsvlmDNPMKW+gGOtKi0hFHx8GJTSjuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wUqudgRzq9082Vu49QorBqb0FjVXGiynRDA7Y8LZDjU=;
	b=rIraV5T9r5h+W9BMCqY9h6Ctyisx+RBKsqfDMbwHXbiCefAXWVkkW1C/XTY7j5aPx+rH
	 riGLgk8AQrP3NNGnObhPjygeV8i+HHnxrhc+g/90wKVDX6KkBnUCinIDYBPAz+YDsuhTv
	 MS3iYsZR3XLeprnj3z8mTGhF6MLDxgM3aCA2RgI1utBKAzE9iBOX62yT+r7ZqfMSAMk1T
	 Vs5OY40Uf5mKR9k/yWfXVzWhD2P9I5tLKIDU01A7bX07SGT9SKGv5Yt2Uj3/rHZsuWsc4
	 dYZHHAlrLna8q3c4XHTd0qmDZKXum4QjeetK4nxO5nQNZwAjjdpXxD1y8z21A/HB7YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CNs6BR+A;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 517BE606A31F
	for <target-devel@vger.kernel.org>; Sun,  6 Dec 2026 16:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 517BE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CNs6BR+A
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-921e822b7f1so28335626d6.3
        for <target-devel@vger.kernel.org>; Sun, 06 Dec 2026 08:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796574761; x=1797179561; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wUqudgRzq9082Vu49QorBqb0FjVXGiynRDA7Y8LZDjU=;
        b=CNs6BR+Aoo1R0BX3SEC1+bsm/uXLr3Quf1AaHXLRGbQ0qe8E2URVHJtdLXmB1amEuP
         oinMH8PWq0Zk36xBPsCWdpEmzeuqmHKlATSKbko6Xtw4vMuuGmaWKgKusAjaiHWnS53C
         S3MJroVWcUNNGUrkYJF9KCZT6ZT9TZFfl9wvbUC89LVzVSkXcLZj+CTPkwY06vinPX6t
         C7L+KY5BT7t8tt99uywfDZyu/Kn0Gb1sVejqNE6XhHlXyuTXR4uHQ+j+GIFFyR0GTKvt
         PHo24CUtkBtb8movuVA4tLvpSxizYD5OPl8qeCz8FJK6tsunlMkKZs46Dkhr+5W+05JU
         Z+ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796574761; x=1797179561;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wUqudgRzq9082Vu49QorBqb0FjVXGiynRDA7Y8LZDjU=;
        b=Uxc+DM8rBggdhiouOTUEkRDR/9rKcZ/dUUvGXrd/pUnDjHYi0iOGBwe1Ui2C7G2dwa
         qRZUhQXjMHJvb1I7T/+5r1z1OX+dIdsKychuKWbfUxximP2b5y9YZCaAX75zXGlQnS/H
         QAXVPm/zhEKkV/gglsStGR7HiOZQVApdDJz9CzBJOkDp1/hzxniMkKwiNZ+ZY/EgCcRE
         /EWe08M6JX8F8lGkq5b26klGzMFAqrZDTaIi4VYaZoPGsk8D2NjIntY7AidZ3fZgEFSK
         gTBqCSOmIHwnWdAdraavqO7wTba745mGrIBDBRDYM5RrZLUHpRisHuCK9V0LI4MtnmsH
         cFfg==
X-Forwarded-Encrypted: i=1; AL+hErG8UvYG9AilkhsQTdYJRvBBeQsItwR44fjxpTE+hmde71aNV1GJTyj7rH8moh3I/f84y4y9efUkC3XHUO4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCe8dcR3P7xsBgnQKXRKja8AcafgOkrqRh8B5bE9LOLkjLvko8
	UwU5D+ajIwvGXbKL56ijuBi+lm6KG0HwVL8AQNrl2zmSBIP2L27IwqTkido66r1QPUA=
X-Gm-Gg: AZFdTZc5Yoe0lneihNqZv6hGcL6wl+4sryyS7S227n01g5ujeTmSPcRsnE6cBLJ3faL
	ap6URIY/wSLuYxBjzLpspufxUZf4LaEiW3ATaui11+WuYKR6tJ+IwT4+OrGaej7oxtGrDpm3089
	Pj7rS48GL467HEM1gSCb5mhgep8r+EZWfbmhm/yBVeccbp0iLvDJWTMo9H8o27LGQXViJTa3u8b
	dhfRq+wIiDfO1UXMPGdJFr73vtq4eZIGmTxIOBNrOcaiip28/NGpp80+lG6gGX/+qERiH9k4DgW
	PRNFalzAuvPEtvDgRdQ8LF/A8kySTJrQX7VzZHczMaTV1e8rFhdKizkUqbUviRH45TXoBHI0Sjv
	QPLL9fxr2aq8GA+F/NTJbQ7DrhgxZH6IrT8GxgtseR357gcoBkGpvpGox497fUtGo8znfkKimPz
	Nso6SZP8mn6kKVBh+42Q23JCdvMSIeDhXBysOiBB3z6ABv0SO7tQqugcx9NxGpu8Kpn0u64Sw2l
	m1th9hF394jjjOeswKh5CBOdlmj7ImGhhIXQTH4YExgsJnW37weEcJPGoZVXOe95sFQD7rl6a1N
	bimVai3E58v+RDH2k/7maKQD+vBweQPPOgkhxoduh0vXtq9XFwcdvN9VTR5lXQhwYHI9bETc3E+
	+kg==
X-Received: by 2002:ad4:5dc6:0:b0:91f:1b5:c9ab with SMTP id 6a1803df08f44-921e2467841mr126086766d6.23.1796574761135;
        Sun, 06 Dec 2026 08:32:41 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:a0a9:e75f:a076:a29c])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e057db21sm70843306d6.18.2026.12.06.08.32.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 08:32:40 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Ziheng Wei <zihengw03@163.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v5 scsi-fixes 0/3] scsi: target: iscsi: SNACK Reject and range fixes
Date: Sun,  6 Dec 2026 11:32:36 -0500
Message-ID: <20261206163240.88044-1-bugs@stellman-greene.com>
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

Patch 1 queues invalid Data and R2T SNACK Rejects on a separate command
and closes the connection as before. Patch 2 checks their ranges
without u32 wrap. Patch 3 bounds Status SNACKs to sent, unacknowledged
StatSNs and closes on invalid ranges.

The series applies to Linux 7.4-rc5 after this two-patch prerequisite:
https://lore.kernel.org/r/20261202164950.49838-1-bugs@stellman-greene.com

Ziheng Wei's patch also holds cmd_lock while queueing in
iscsit_handle_status_snack(), so it overlaps with 3/3:
https://lore.kernel.org/all/20261130103511.1384218-1-zihengw03@163.com/

---
v5: changes 3/3 only.
v4: https://lore.kernel.org/r/20261204184320.71059-1-bugs@stellman-greene.com
v3: https://lore.kernel.org/r/20261204054748.45560-1-bugs@stellman-greene.com
v2: https://lore.kernel.org/r/20261202165734.51018-1-bugs@stellman-greene.com
v1: https://lore.kernel.org/r/20261130062812.56660-1-bugs@stellman-greene.com

Andrew Stellman (3):
  scsi: target: iscsi: Don't drop live command refs on SNACK Reject
  scsi: target: iscsi: Check Data and R2T SNACK ranges without wrap
  scsi: target: iscsi: Bound Status SNACKs to unacknowledged StatSNs

 drivers/target/iscsi/iscsi_target.c      |  5 +-
 drivers/target/iscsi/iscsi_target_erl1.c | 74 +++++++++++++-----------
 drivers/target/iscsi/iscsi_target_erl1.h |  5 +-
 drivers/target/iscsi/iscsi_target_nego.c |  2 +
 4 files changed, 50 insertions(+), 36 deletions(-)

