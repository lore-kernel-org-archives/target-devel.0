Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230657;
	b=r7whtzwuz7y3jQDkS257lLDceT1MyqjYQ2qHFyZIPirFGfj8joNs3vLvAovYOuUNz5Fb
	 BnYdMieT0rLJ45CZgVA4r9V0if6s8TI+HLwQ0C0wlMwK35AoOSN3wk9NgHU+WkiU0tEzi
	 yuhn6i+MOu+jJ027nlULcCw+/2KqDRKtlsqwKIACUK+F8c1WCqbAReBim+qCsFZlT5VsX
	 oHrl9WRlZC4dEyKulN/MffL6LcTME/mh49DTeZjLBIhjJ0CIyc9upRUrHaAI93O2TcGBT
	 dJfkegQlcfYR8CWI/dCwSHFM4RqSmIr6PBDvnhbQHMx6xQQgsYFG8nNIB0BJcuOek+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JaH513XCfHIzh5PJPrI3DkBbcS/2X0Kb0aTb4fa4eLg=;
	b=RL5nRCHsBeO5Vu8S8oL7141h2U34O1Wgfl4zXhVNq8y1UOzgiCu6lRGZpW2REu/YnXHI
	 KaZ+25tHKc/jE4b7UNuoRwqpZMHVZ+h1jBGf+iozl9RAVyFEh/5J+VdDgHu4lxX0nSRp+
	 JbsInqozRnFGgIfPxqKuLoPfCsK0GNZwHbfexeAcl1zbsvYvchZa0q8H3vlPwi5mHhgv3
	 oBREDhRpPHxUKbgzuYnuDgwLb5BUiNWbVN5PoTsWZYwf8IINfH3SpbcwPldeaZgA88jqZ
	 FdeCCtjQntUxZiBvjtLhZQlsc93/lXU0W4vFbSV8lSHuzXkhA5iOIBKbznOj3cguWOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jpGAWqiY;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3018A606A32D
	for <target-devel@vger.kernel.org>; Wed,  2 Dec 2026 16:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3018A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jpGAWqiY
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-949664ee41cso1360788885a.3
        for <target-devel@vger.kernel.org>; Wed, 02 Dec 2026 08:57:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796230655; x=1796835455; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JaH513XCfHIzh5PJPrI3DkBbcS/2X0Kb0aTb4fa4eLg=;
        b=jpGAWqiYqUw7L6ZpEjk5Sa2GtBECw7dcw7YhNVPuzwKB3NntzB3miSkPF4tDC9/nWf
         9hByEBznHDQP+QlUsEV1hiY4U2K6xDNXMtJdPFX+Kr1j77rLtTVkLZKMkZ9IxR6RG3Yj
         lL1s+lVT5A17p36+bbKKRwyNpqbBsV+WhKtx/eOTP15Aw7vIrtZ5N2WqYu+FYYGRQp48
         vJqbEmpuOoj+j0fE9ghp8lB0kiB7sopuiinsrM7V+K1n2n02jgGpr1pnqqYJSbJ0B46p
         mJxoVSEPWPtdxOil4bNi5hB1ACoe6PgwDV84+Y2HkhA4nffQdP9xvYrZetEgI7gLdS1F
         3j/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230655; x=1796835455;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JaH513XCfHIzh5PJPrI3DkBbcS/2X0Kb0aTb4fa4eLg=;
        b=aCi0ReKpZqqKx5rv/0e6I/jkhsP73+1xFthcdsQTLn0TVeeepvY4+OAjTCrChmF2C4
         dKDab4uSfg1MI1qrpdIBAntUNiw8vJWfQ6okDYzUGUoc0F16GoX1LhEghAAKjIg0bez9
         Sr9NXoly+Sjbvnle6ejrymoWi0Fr2YSIQ3RiujiyC3UVFdTyvWUIqBoiB07jM0ww2ch0
         mMsf0NZArYkitg5G6x5eB59lpNm1kBcS1JZyk6XMFAYoaGDpOxLJiw7FO3ENknO1LjU/
         xxNYUrazbe52uprij/kHiRin/VUwT/fD7oVGiK79xHhZqGXiXhjflhtv0XQQ7+jF1pu2
         0w+A==
X-Forwarded-Encrypted: i=1; AL+hErHef38bt/lurHUFKXGMTKizwy0dGfcDA6HZl6aNU4cDphCo2vQ/psw1kyaNi/AYqjRDpAC6raK2sJnrJTY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/liyqOp+af3p3UcUce6rX5UZH98QcsdK9DDCsLzT0u9x1Vx1l2
	hLvACtxAop9wqk1VNFSuWeK2wL+dy/PVBqOoIangFc+cY81blhAgj/auA/OYNaj5alE=
X-Gm-Gg: AZFdTZcPROms2Lhd0cB1cgZ1usxqrYqQCSUi1ohApjYNg00iQSGghR4GQYj5qvvfcSn
	in9vDt+uueoOq+yPnCB+RYUqFHznnmTbNXLT1pyWlhxWRocRTiMB2l0eXiRUwfd4tiAZH7KR+aW
	vaU6NFJMHa63/neVVXFcJJaKM8cCu6HH7ueFt+GSBpZKw18AEgDkYc6/UpYbrsKFlLtrq7qArQF
	cyqm6sJpOBXI0+EtMyJPnD14pkqdBCWH8Wu94S17udeZBULCVhMg2A0jDnUfotUWbNGPTj4T6gi
	QqmItKQF+CHwNFIVyhU0e3IbBz0tcrRODEXKyMksa182wevwXk59j7HkWb94X0ChPyj4B/DMKD3
	OvJXCP4eGsJPuIwdEogL9WQNhvHxFTIw6HakUACafGbLngCVQIv7/kjFTN5W1ADSGyyNjY20i2Q
	3mIFsX83K3MtvBzpQsrtpz/UsJNV6mnPEJqgvc9aX3jzAfkjikkYKtaIOMI+c79aBcL+15+5i0j
	OwXjkyr04AbzMJHC/v07VeikCy4rRxYlZu4y7el8IVGc0VNYDxwt9y6AL1JvGuGPOU+Okdsd1RM
	3fy7qE7H6YYqspyVYPeWFimsmA9TksR71nTbZhXZEukysJpI0NlKMIz0U94bng1sWqMXzVc0Bru
	1
X-Received: by 2002:a05:620a:2687:b0:93f:34c9:9248 with SMTP id af79cd13be357-949ba9b6de4mr7900910085a.22.1796230655208;
        Wed, 02 Dec 2026 08:57:35 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb40efc4sm3127063085a.36.2026.12.02.08.57.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 08:57:34 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Ziheng Wei <zihengw03@163.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v2 scsi-fixes 0/3] scsi: target: iscsi: SNACK Reject and range fixes
Date: Wed,  2 Dec 2026 11:57:31 -0500
Message-ID: <20261202165734.51018-1-bugs@stellman-greene.com>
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

Patch 1 stops the Data and R2T SNACK handlers from rejecting the live
SCSI command and keeps the connection up. Patch 2 checks those ranges
without u32 wrap. Patch 3 limits Status SNACKs to StatSNs that were
sent and not yet acknowledged.

The series applies to Linux 7.4-rc5 after this two-patch series:
https://lore.kernel.org/r/20261202164950.49838-1-bugs@stellman-greene.com

Ziheng Wei's patch also holds cmd_lock while queueing in
iscsit_handle_status_snack(), so it overlaps with 3/3:
https://lore.kernel.org/all/20261130103511.1384218-1-zihengw03@163.com/

v2: 3/3 is rewritten after the Sashiko review of v1 3/3.
v1: https://lore.kernel.org/r/20261130062812.56660-1-bugs@stellman-greene.com

Andrew Stellman (3):
  scsi: target: iscsi: Don't drop live command refs on SNACK Reject
  scsi: target: iscsi: Check Data and R2T SNACK ranges without wrap
  scsi: target: iscsi: Bound Status SNACKs to unacknowledged StatSNs

 drivers/target/iscsi/iscsi_target.c      | 24 ++++++--
 drivers/target/iscsi/iscsi_target.h      |  2 +
 drivers/target/iscsi/iscsi_target_erl1.c | 74 +++++++++++++-----------
 drivers/target/iscsi/iscsi_target_erl1.h |  5 +-
 drivers/target/iscsi/iscsi_target_nego.c |  2 +
 5 files changed, 66 insertions(+), 41 deletions(-)

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.53.0

