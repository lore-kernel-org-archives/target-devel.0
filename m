Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595425;
	b=y+nmTHOtfkIx4lhUxjbhicfTW/aT+JwEw16CP2OY/nlJLOlsKKn4085CGpzJTo6dLntN
	 B2tBJHBvIrPOUfR+j7vG907d3sSekLdsXioogOF1xT4GbyMb7ExiwkX6KD6PHeEA0K9tJ
	 sNd2ewB+ihv/Ga1mRnRRd9qv+nKNXUxJVQKucsPk4gMqe49XN1yV116KMT47OzMalN8q3
	 ZVfGIjyMB1cq0Z01EG0apVQoK1eBAusGFCE0U7Cu9KWqvho3L6zDTJtkd4Tm8UxyF22SL
	 yLQ6FtvJt9uOiVFgt3DFjhKJwsLQubGs6TVIFbmadYE/b6K0QJLfENB/jt9JZjnMw+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qtKRMTxpxh+jrHmDsrewyliunl7a7s72I3Jm0uanFBU=;
	b=vT1somaRwEXOE6OlShg5N1yYGUuaAYbVrSeHXKxS8ucFVbJ10T8BJKfxd42sfYh5j6po
	 LoE8hP8lmCBJQQ9VboPxtadukJQC+yT7/cUeCYpe6j8xaGS84lf0QHFsvgGcametiSeuD
	 YaKlJFpO1CLdfPkJSkgD3wZ8u/llZ4R+qdXd/dKZL+OdFdbXP5Lj8qUZKyTR15IHZ7zpD
	 YQGSK/wtTD2WsjzIW3IPvu3XRrYLMm/5HKi6t/Ugvl7ZKUadDl3hJY1bFp2kflZd+lqCn
	 DM7YwQRbBIztyHyrltlOHetdzy1C+1B/RgXJ/3OJjGfZbBLiqjjzPjkgwd83Ede5KNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zV0s+ThO;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1315B606A32F
	for <target-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:03:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1315B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zV0s+ThO
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso1305615b3a.0
        for <target-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:03:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797595424; x=1798200224; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qtKRMTxpxh+jrHmDsrewyliunl7a7s72I3Jm0uanFBU=;
        b=zV0s+ThOjGagiqSXNToQPQEC0W4kd2QENCXH8ukvvHFyRqjor2m5rBbLFPE1WiCRrO
         T+lBWz5Hq+lMBcFEn0TdnP7eRFmQclnmZwKsxdyNYKKFRxK6bv9CqCRb+GROSifTtSk0
         FG7+zb9bHrmnU49ozHEYWbQcbfjKtFCNYk2KoD89F3+itxWDiPs38PRS9S4hVKjlmQ8J
         l9YP3h6u5eldN27w11lhrhsOuYwjXZUwXELRShPoeoGECb9TTrPPBUZ6R4T6DUbKLI8H
         S0OuwQGpH+AYj8VPKdgOIhwKA54qaWyqJYP/ZbGgIo+Etw8JD07cqhB/JwQPgia4XPkx
         Giig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595424; x=1798200224;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qtKRMTxpxh+jrHmDsrewyliunl7a7s72I3Jm0uanFBU=;
        b=avDJFxdTYrVsHMrZZMzBmvnMeTEC9FIQZNM7/N60CimEv7M2GjIZKZoZhCvPSTBB3o
         jxaw8ni2vD7LedaevnGLuH6N3LVKmpZz7a/lGDIQT8zoiIjmOBcO6MTNk5AChPa+n27e
         zFBvVs/AmXl3MhCznoYDgPCRSrhTIsC2XPKF4Xebro+gJE6+n2U/MkDpl7Dj0UI6H0bb
         /Odd9VAhZJTp1CXkisgf2XFE2Emah4JZ+sUo9NNkAGM+4/8tMOFPVIe32/N/LRDC7JsR
         954bsTneRo0SzMo8UQOtkMEOjEyGE71E0E2teG/z0Z3Ov4cJDZFFMW9SitXCffpL4bnw
         3syw==
X-Forwarded-Encrypted: i=1; AL+hErGUCrLgZCtMHpGjUsgSGw7C3FMxGQ3wARF6a2yU0tUVk6WEws7o5GfjLf2nRxwMLxXmjLsyVg44VsmE0f8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkyU1Fpf9Gmf+pS1Jku6SgLsiNy9uhmQ02FGO4bSyWEagvJWWo
	AMgc7CK1aSr8qZCgg61sruqxMTA1yQKVpnVyRDFj9LXBdgHQLBbFs8mP
X-Gm-Gg: AZFdTZeFp+gNKUJo/PB6VOScabBU2aQ+Zou5HR7aSE0dVzre4RHcRVQQwFrrMXUZbC1
	L+CkAaxzpXX3bDLZ2syPqmiNQTgY1jph/QSdqQOf5r5F3Dw/CPRZTpk+U+ZU+2rLnDHJV/y53Ea
	mDaY5+YkYN7eVofi4dAJo4WV6lgvdp+ruOvGWwGUU5puzDAYOR6suB0369r2hBfVIYYJYsgKFDO
	awAR9vpjp/K0R0wP+U4VY38blhnYSa35aTGMr1Hvyd0iGCsrnYxrlqVGeerc+8dequ2MW8reEdj
	n6F/mKaebewnWOQYai/3eLOQ26xKhf+7pXtO4l16Lz6Gd02rxwFfi7Zhn77i80ycCvGKGwTeRa7
	JA+1qjeA2jCYOXVE9AzZX/zYG+6uF/HCKzWGxUc1ygLGSGzmso8v0RnsSywqBjKc957GVF9nJMu
	86CS422fIJoWgsLYyMzOGF7LlwI3+uPHJJ72pop3/dyN4JmopZqyNdugYOxSfQfph8SNxmunjgW
	Ry8d122xsVKTewsHHYZYChAXbevMRnUHhsyZ8B+q1UUxmpslEleeeNaPJaiTZrhzaJebxU9HUYe
	1HxI5Mu1Js41ETqS/DeQZETsmdXpaqFoi8wWUkM3QlTX4Kk4efhUeILluDHAgus4qfYNNIWysRJ
	+SS76uLX+qXbMZ663qyX/Nav8VZKx1RKI9o7azQMbdxzyM+A75HXg9WPaKa3d2rGKa79T7BfG+k
	2aji4t8+l2MGjSU5qvjMt9ghZEFCsj7app3IunW8+tArZsHatos7DJ+pOvzhzpSRgE
X-Received: by 2002:a05:6a00:94e2:b0:8df:a2ac:69d1 with SMTP id d2e1a72fcca58-8f211bdda91mr4113578b3a.33.1797595424291;
        Fri, 18 Dec 2026 04:03:44 -0800 (PST)
Received: from end ([113.199.229.162])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f235d4015csm1376791b3a.36.2026.12.18.04.03.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 04:03:44 -0800 (PST)
From: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH v3 2/3] scsi: target: sbc: Reject WRITE SAME without a data-out buffer
Date: Fri, 18 Dec 2026 23:03:33 +1100
Message-ID: <20261218120334.45074-2-sujaltuladhar1231@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218120334.45074-1-sujaltuladhar1231@gmail.com>
References: <20261218120334.45074-1-sujaltuladhar1231@gmail.com>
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

A LUN that is mapped read-only (write_protect in the ACL, or
demo_mode_write_protect, which is the default for demo mode) is
protected only by the check in transport_lookup_cmd_lun(). That check
looks at the data direction the fabric gives the command, not at the
CDB, and only fails commands that carry a data-out buffer.

An initiator can send WRITE SAME with the iSCSI READ bit set instead of
the WRITE bit. The command then gets a zeroed data-in buffer of one
block, passes the check, and sbc_setup_write_same() and the backends
write that block over the whole range. With the UNMAP bit set the
command needs no buffer at all, so a WRITE SAME with no data transfer
discards the range on devices with emulate_tpws enabled. In both cases
a read-only initiator changes data on the LUN. On a fileio LUN mapped
with write_protect=1, WRITE(16) fails with DATA PROTECT / WRITE
PROTECTED as expected, while WRITE SAME(16) with the READ bit set
returns GOOD and zeroes the blocks.

NDOB is not supported, so WRITE SAME always transfers one logical block.
After the existing NDOB check, fail it unless it comes with a data-out
buffer.

The problem was found with Claude, an AI coding assistant, while
testing commands sent with an unexpected data direction. It also helped
write the fix and this changelog.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
---
v3: No changes.

v2: Check the data direction after the NDOB check, so WRITE SAME with
NDOB=1 still fails with INVALID FIELD IN CDB (Sashiko review of v1).

Tested on v7.4-rc7 with fileio and iblock backstores, both for an ACL
with write_protect=1 and for demo mode. WRITE SAME with the READ bit,
without data, and with UNMAP and no data (emulate_tpws=1) now fails and
the data is unchanged. WRITE SAME(10), (16) and (32) with a data-out
buffer, with and without UNMAP, still work, and NDOB and ANCHOR still
fail with INVALID FIELD IN CDB. I can send the reproducer off-list.

v2: https://lore.kernel.org/r/20261217013904.30066-2-sujaltuladhar1231@gmail.com
v1: https://lore.kernel.org/r/20261216155009.93582-2-sujaltuladhar1231@gmail.com

 drivers/target/target_core_sbc.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/target/target_core_sbc.c b/drivers/target/target_core_sbc.c
index d50be66d32b9..48a9d98ab710 100644
--- a/drivers/target/target_core_sbc.c
+++ b/drivers/target/target_core_sbc.c
@@ -319,6 +319,14 @@ sbc_setup_write_same(struct se_cmd *cmd, unsigned char flags,
 		return TCM_INVALID_CDB_FIELD;
 	}
 
+	/*
+	 * Without NDOB, WRITE SAME always transfers one logical block. If it
+	 * comes without a data-out buffer, the write protection check in
+	 * transport_lookup_cmd_lun() did not apply to it.
+	 */
+	if (cmd->data_direction != DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	/*
 	 * Special case for WRITE_SAME w/ UNMAP=1 that ends up getting
 	 * translated into block discard requests within backend code.
-- 
2.54.0 (Apple Git-157)

