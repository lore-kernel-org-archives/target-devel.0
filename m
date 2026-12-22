Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983179;
	b=l0zV5goVH1f+VZu7g0tCZGT+OnR/Qz1DcMHfQ7kroDbDm2nhsHqmo6rlCyVLC87JRyF6
	 9JQMBeAez3FAkGxKpUJEDMNwahGnVim5RhqFXKcjYUjJzYi9yFHHvCAyw65AMGoIXXD0j
	 7vcoRaS9gK1/L6uTJWm2QeiPs+GjMdqiD061V0fjdRwrdkhycbol7i5XhW1b5X358/OGO
	 Kyuk5bc8kV1V7CNLv8Bj7U4PXRqtkF30y/BH0lmjlVD1rbdVr8RUR4HM5zQBpTjCfIfZ6
	 WX31lMeOm2uGOWh1yQC/BaSoOIHCw+dV8y5NGM0QoamM9OKVa8bSesPUD1uVG0Httgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=2Lrt6JpjWwaRGSmyyS8LhD7hbySWOcEwgxWE4AWV3hU=;
	b=vUQcGsRXJu5J1LhHvzbRr8Aciigtm9otjyYbj8wTWPZyJR1Y1AnGItdvUQ4R0bSg0tIX
	 5SppTd2PmbcdmGFOej2oi7sn3r4LDVmFlZ9uMP27W6JlVM+9hVJYmd7kiWuaUox3sG5gY
	 DJKe+nYxO+Sd3AbDk5J67bsmnPs6HOjlfF776l19DASL4SWYw+qdfV/6NCp5lGzZ+U04R
	 bEu5FKI1VJX2d2PCcbHsP9xuNHv+C8b04TAUXDuuK8UvbWl9xxSz8ny8Td+xvUw+ra3yi
	 IrKECyLVkHmTQe7nhMNJNY71uiCqFC7oynY1wVhBmv0BMnqIRVCtmMIZFv6AVKcmubw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F92Cy5LD;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6C50606A31A
	for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 23:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6C50606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F92Cy5LD
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38aa699ce1cso2357215eec.1
        for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 15:46:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983178; x=1798587978; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2Lrt6JpjWwaRGSmyyS8LhD7hbySWOcEwgxWE4AWV3hU=;
        b=F92Cy5LD8sEz39JRvL05ecXcCWJNDGsKgaMhkkp4WwytxJf5/PbsSw12Mwu1oJgcPE
         qOtKxb7+uuY2Fd4WRoHRqIX2utu9YXz4iGbBcLOldfK8xooPFkMrSNVebLoZvzZ9Ds9i
         5Wqjm+vLfUnvU7eEHItO8iDjbYu2PK5sGUAj3SbSsaSs2fdfRWofAn6tafw8VfQd0lfD
         8LUPHfjD2oUoUxuGuhZhVfjEdoENcz0rS6FkVY8zm19n8Nux5mYlQJ0x3cM6vzEvmDRI
         DVsPVpVDFUOipBAHzvoz4wdTnyTldYWMz7I/jFtbN1dRHzc1GSApERSyFcjyJ58SIhMp
         sOSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983178; x=1798587978;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2Lrt6JpjWwaRGSmyyS8LhD7hbySWOcEwgxWE4AWV3hU=;
        b=0fqnZEO3gAQkJaOC7SV7j+rUXLWNriALe1q2l59/gaoz7m0Jmk+E413qQLd0L/dtkg
         E16OnKs6/fXQNDJhPAEvcLVyIJvv8aBI5RkEpZ4f11YGOMAQMlZ6VPlORsbSkf1fA16N
         UdI8K4Dhaw0MRx1D1pm0lnF0sP/JQcXMtGVsX05BpGLT+kcA6Fozf+MCyP1no+0qg/9p
         q+BIUYARsHj+iJgeQhPVE9JvOpoNrjzu7trCa0fBqaHrx1kzdVEnUgVO7atVXg4t9del
         Q1YuaZe6kCGtEsHN50lAxkBYA0V72+I2JU1UhaPO3DuFCJAJPfPv/mgKg3itqn0kPaXu
         1Iow==
X-Gm-Message-State: AB4q+uGC7KLfZ5a6nR/3P0u4Ik99oTvoeGEyERcdVDNwKQja12plu1aL
	7GpBHJFf9qtIEYrIfU5LUOfoU+V10i1mTLD1G7pC3Rk9DH1Zro+GCA2Yi5DrDBcAnJA=
X-Gm-Gg: AZFdTZeKUlFW/ypddag4BTwi9Bd0/8oHOwoEWhLTPLx5qlf9GntfWwtxLF1ecY/KzBr
	KZMmtY2E0Ca//s/4kHlgs3Q4+E2+uGyLFkkAsv3UloNml9u4it32naO52lQADBWV0ixUdVWf4am
	Bxf2TXb8OgBUvhVJJ+Jk/AkWV4PRUGGbOJnAOo+JHtn7mOuQbjfAyJYY84ku1BnNdsF2g+b2SSr
	3cYyuCRLjC4l4vasOeLBj/PFBqZSj0D76UapgYCyjSFgvwC8Og3/LYM1lTCjarI1q3lCOrQmQJ9
	trCPtEqSD70S4JSGbz/Osu6WUw5s77GZkznPjzIZ7X9cI4hJWbuaL3EN0hMvSies9z9EJDdU3p1
	RXLOmneYCP5oCNIEz0NUapuUk+P1BVECN1Rzai6KTRH5a+sHFB6xrkcmCP7lq/FSZAUi1zhMoLp
	qktPVPIV14tpGOK14ic/AUEWLE4xAWAPdIqaHeFtd66mhYKVCUxalF5QfZMIheATRVkpoCHXB7f
	zdSHNCRpuDqo+5FPHYTteLWxlarp4DybT4eRFWQ0+W1PepufOh+lNCrAplqnboliQ0pvpcXRt1c
	/TvTQZbw0EyE21ip3rM2oUf6iCpZalidIUakFiozrvskrP0gq7AGsPTCPrlapdusBP6r3acrI2I
	HpLpT5w9Aq85JQ+4a/Q==
X-Received: by 2002:a05:7300:8c2c:b0:383:f646:9feb with SMTP id 5a478bee46e88-38b181e6c60mr4644783eec.2.1797983177848;
        Tue, 22 Dec 2026 15:46:17 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337b35sm39632249eec.12.2026.12.22.15.46.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:46:17 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/4] scsi: target: core: Write Exclusive and TransportID fixes
Date: Tue, 22 Dec 2026 20:44:20 -0300
Message-ID: <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com>
In-Reply-To: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com>
References: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com>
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

Under a Write Exclusive reservation, core_scsi3_pr_seq_non_holder()
lets a non-holder through for any command it does not list whose data
direction is not DMA_TO_DEVICE (unregistered) or is DMA_FROM_DEVICE
(registered). Review of v1 [1] pointed out that the direction comes from
the fabric. Tested on an iSCSI fileio LUN with emulate_tpws=1: from a
non-holder, WRITE SAME with UNMAP=1 and no data-out discards the holder's
blocks if the non-holder is not registered, and WRITE SAME sent with a
data-in buffer discards (UNMAP=1) or zeroes (UNMAP=0) them whether it is
registered or not. v1 patch 1 extended the first case to registrants.

Patch 1 lets only DMA_FROM_DEVICE commands that the switch leaves
undecided through, for both kinds of non-holder, and keeps the explicit
PR OUT conflicts. Patch 2 rejects WRITE SAME, and UNMAP with a
parameter list, without a data-out buffer. Patch 3 is the v1
compatibility fix, now an explicit list: VERIFY and START STOP UNIT
(START=1, POWER CONDITION 0h) for the SBC emulation. Patch 4 is v1
patch 2.

Changes since v1 [1]:
- New patches 1 and 2 (bypass reported by Sashiko on v1 1/2); patch 2
  also covers UNMAP, whose parameter list a data-in buffer could supply
  on fabrics that pass their own pages.
- Patch 3 replaces v1 1/2: no direction fallback for registrants, only
  VERIFY and START STOP UNIT, not for passthrough backends.
- Patch 4: ISID length from memchr(), no strlen(); the ISID is decoded
  once and returned as text in a buffer the caller provides, not as a
  pointer into the parameter list (Sashiko).

Tested on v6.12.113 with the series ported, iSCSI with two initiators
and tcm_loop with two targets: probes above, UNMAP with a data-in
buffer, the no-data matrix for types 1/3/5/6/7/8, the TransportID
cases from v1, and the PR suites from [2] unchanged. drivers/target
builds with W=1 and no new warnings after each patch.

Patch 1 conflicts with the nexus registration series [2] in
core_scsi3_pr_seq_non_holder(): with both applied, the lazy lookup of
registered_nexus stays before the "if (reg_only || all_reg)" check.

[1] https://lore.kernel.org/all/3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com/
[2] https://lore.kernel.org/all/362d9b46-7a57-41e6-baf8-d281479beced@gmail.com/

Ciro Iriarte (4):
  scsi: target: core: Only let reads pass a Write Exclusive reservation
  scsi: target: core: Reject WRITE SAME and UNMAP without a data-out
    buffer
  scsi: target: core: Allow VERIFY and START STOP UNIT from non-holders
  scsi: target: core: Reject malformed ISIDs in iSCSI TransportIDs

 drivers/target/target_core_fabric_lib.c | 56 ++++++---------
 drivers/target/target_core_internal.h   |  2 +-
 drivers/target/target_core_pr.c         | 93 +++++++++++--------------
 drivers/target/target_core_sbc.c        | 16 +++++
 4 files changed, 76 insertions(+), 91 deletions(-)

-- 
2.55.0

