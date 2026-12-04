Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409803;
	b=ucGEw/+0eHJWQ4xjEKg72kTFe3+9wy0W9zF2skHP9sZ3dYduTG/tug7yPF5bf/JdO+WZ
	 xkpaof3ZlYViJI9r4jnkfcf2qMzkGQ3h7Bi2D+GvsFq0f+W9B5sOYQ1yaGtsaOtW9WmNz
	 uiH4Qey+HA6DWA7h8kQEtBDmILmkPr0zu2HFJThJWYqIS9DnbP++wAIGv4iXcTS+XZzvJ
	 pTj3RkUDZPFC8qlmgPcr5wwvSMZnerd/M/f+3qM9uk/168qZTLohRm9uJqhjlZlt3Pkyd
	 QkslQ1BBmxutziky5liGoTzudE5LDoSC1pdhmRp+cC3X8CskcpYAWFhstSqsH1lMrHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+1enUhwk5Jl8rRfKboqH6TjlC5cO6RPjthaPv/g8SIE=;
	b=Vc4uc1vTjcVn7Asi3RTK4Bov610xy5Ol1280Xkwt6eRuK453u6aJzaFDAN76G1O5CKTF
	 kyAorh0foLb9wy0FwtJ/JchWz62ST9GWLtciBb8Wk7xbG0LwSCSl3xGhuXLw8p4f0zyjR
	 wlm27yWmXke/1wtsbQh1zyrBidSqwgELe0P2frI5s1OCbm9/NgT6wof7iMhWrgCkRqUPR
	 0i9i0RbN+tOwBUMP6YzZQEuV/p6Opi5Ny4UssmfX1Z2PvlZ38yUca3sofHj69lvduOsHU
	 DCsrxmBTqRaHYFila72ugNBDK3xRyaxZ7GEgRpziASQlyLgmgHAVlsUESMz5abdrznA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tm9D2Hwr;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DC9E606A32F
	for <target-devel@vger.kernel.org>; Fri,  4 Dec 2026 18:43:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DC9E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tm9D2Hwr
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55bd96affd2so29834941cf.1
        for <target-devel@vger.kernel.org>; Fri, 04 Dec 2026 10:43:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796409802; x=1797014602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+1enUhwk5Jl8rRfKboqH6TjlC5cO6RPjthaPv/g8SIE=;
        b=tm9D2HwrfWbzTlTffj/aVJEyKtjitrk2G6m88S61rWOn9ERjMBUqIqXfrTJiJv53M3
         wUw1OM9rj9SejYwIsfwXMYDmTBRI1uGmdw6z7mROHsV5jwYRovePOy0pDX6bcvpi8bW8
         mA7cdhgWH9A0pPDCllWu6lLhiRtGlfXXBHQHxzDYEOCMmvXtUlOauEMsTVsC4QnxKeVZ
         xmI0oi+sQSd+8q1jtYvNzWtxRLuTmjC1hGJCPfZokP8JP1zfObadr310C7PDGTUTixa0
         mMUHkFJUIlzU+H85pBxSNQhmT7wVUV2OFz3DoNGD+FN+s0e3YuUDYZAtuTjIRcvibXs8
         dT5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409802; x=1797014602;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+1enUhwk5Jl8rRfKboqH6TjlC5cO6RPjthaPv/g8SIE=;
        b=vX+fOVhSmpMDfeMJ+JmP0pzIidiRUaQnJIwQvQ2DU1JhUYNxntQeOLPSRZPE2BeJlQ
         pOcGSTLMiYSpgnNEW4FYOObZ4Ect15LrBmyEKNBc9AXzjY8gIMadrk5Os6RnymDaC5f4
         9sP5kolkVzyLtIt0CMXtBSX6y+6CqFFWENETVaQgKdyzlL672bEtIlFjbJHcK+Wb2Hhh
         b5y1u6H+QUAL+Q2nOGaymsjVw3KMFdLz7G6eDUgJcE2loKmMsYedSksntHlFF8Bae7G1
         iWzSN9O7tIhioPSdn6mOq06+wVSqmPTox20hIlKEA+canFCLS5y4NmKh5Iiqa5aLP39n
         AWMQ==
X-Forwarded-Encrypted: i=1; AL+hErHzpLbddxmZQCEE20HJEjZbd5udv+NlaVgiw1GNCKIp+XZDsX2e3dtHoiiqHZzp5q2rsfcDgteOmsuRs3k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qqEV789ZdVy+DVurc6/twAcE7e6FQcs69KGNlY8Vsh48HQp8V
	pfdh5O/3u9fxTY9F3vHgMAXKpXXanxzuXb+Zwn1BOBTm1OozbcAM2iB/IzuIJx/qjr8=
X-Gm-Gg: AZFdTZcFymRKWI9+yswS1dn4U1FCGzoIk3Aw4B9KqOyJzBjmOGSnI+5C0OvOzUC2BTG
	s4EQk8xLFEkWu8VeL/EmkDw3T28tZp4Ls5lkBVcXbMyn3EOzQQ6fKdLfLzakcEcir1M8AO/ECaN
	159j+Ijza0wawA96spUfp9y2Qahv9vvB6QC0vK+Z7wEgvTDvIVNYyP0oa0t66ox058vfHj+UaRp
	ygI9B9opQEewgDEBZkTa0Qh350ZKz12wFfAVGaEAQ8dLWKnkHFDWrVRDhaA3vARnfppT3sqT+v3
	XVUCZwcSaFBO51r/oi9h7XYykMMe6lFauQmdG8l3DrHDGd4FWeViLkleCuVS8GeSTY+cbQukZBh
	X4QNfCEyL+RrpZj0z2jDwUZuN3shN7E9k9HvfAswEqNNrhFvSPw37iB6qK9OrZFuzWnzTSyTLVt
	OI5torJEE6WlaPmQfB7HEH2FEyJzuBlGhyZNJ0W82SrUCfetU3OrD75I47tMMUr2mJFe0yWHkt8
	pq2eCv42O69X54Rhv8wJ0NauqGAhpXtPfIdqKStzmIDj0SbOWE3ounqRhE+9z3B2Efyyi4nUvHp
	4Vjd0jHCXs3p67ZMW4RAqRylHA0CEPX1Im3qZOl6t0nxvw+3Yvs8TPiIXByowUmYhWFNENHU6+U
	23Cu53zytKU7UdbBS4pZB
X-Received: by 2002:a05:622a:2506:b0:536:54b3:157 with SMTP id d75a77b69052e-55e282d789fmr99447141cf.26.1796409801672;
        Fri, 04 Dec 2026 10:43:21 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:62:766c:1c4a:276e])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e3662391dsm26838331cf.4.2026.12.04.10.43.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 10:43:21 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Ziheng Wei <zihengw03@163.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v4 scsi-fixes 0/3] scsi: target: iscsi: SNACK Reject and range fixes
Date: Fri,  4 Dec 2026 13:43:17 -0500
Message-ID: <20261204184320.71059-1-bugs@stellman-greene.com>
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
v4: Drop the keep-connection path after Sashiko's v3 review.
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

