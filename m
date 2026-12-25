Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235809;
	b=U22VxjXoZQlj2MrYWSWcxogj6Uvp+sWik/kA0GJxbfRC3URLOJACnUa+WOcTSNVL5vSE
	 +Gx6e9OU7fgnTU5YpCAUgHAVquRLGQY+ZnGlvnehmseZd4EbtYgERMq6RQwmwrVVRm51Q
	 jpISp+2CEKXnp/IzbqFxf2O79xNR7E8cfFifdfBIFstB32mDuS4Cd6XWyflzScD4hIMXd
	 M21UFwHvgUEqNtM99U8xMVJK+Ql374ygQ0QL9xQlZqI0JRgo1xUcfgswyBqZDjFJsTXAi
	 FUBu36F0mrpqMaQkpUa20aCUL+p7/0SpVXtNAg341ISxO9m1E0baFMjRyaSVSTxp2tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=m07jeUKUS+WBWrpAKVVy9iRYDy48ifQhCwELq8Aplwk=;
	b=s9B7z3BZh6WsfgH1LBkyFG8fmrfxPrs6OZ1qUZG2zsFJlK/cDnmqwaAiO7cIy/iNG2v1
	 hysIY5Z8jOEqik82lKrreO0fsGzUP3r96J54M+snfT0nfmaEzzud6vzI5hgy+PMEewOTQ
	 Hk8MXmhyTR0v/ixFtgLEbOrYS75+YMj5bzA6W5psD6E2DKbG4CjMnozrzMggVLKNI2nq/
	 9t/ImQL2UTYegKnb0cOvMzVTulU6BeAFbiAxAcLgS+0g4hxiY4BFuDtcBOTtW9ZRw/Igt
	 /MYnzUQukNqIka4paTcm1p1sJoLJTS1HePRSIx5AZzoQ9xcvUMnuyfiUz4bJfIp305Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o3EJ9j4l;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD268606A32C
	for <target-devel@vger.kernel.org>; Fri, 25 Dec 2026 21:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD268606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o3EJ9j4l
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a3a7cb097so7237345eec.0
        for <target-devel@vger.kernel.org>; Fri, 25 Dec 2026 13:56:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798235808; x=1798840608; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m07jeUKUS+WBWrpAKVVy9iRYDy48ifQhCwELq8Aplwk=;
        b=o3EJ9j4lq+5tRQfib/Ad6G6ORNdd3lW+C0r9KKTupzCHxp3Ggqwt1BL/uRmjx8Vl8Y
         MmeuXs6/C6U43gmvBWtGDswu1x/We7pK7IUT94EdBtc91kA4PSESnXgHEM+fNNDEniZd
         0niS3mJ2o0qNdfviT+n2QKTo2R0TpiPrIF/tT1GM8UrpaCg3SCsqUUB5VJQhphQsYDnU
         n24OJ6lYsooU65znCfNJLir8efD3/5bLUdCvT2M9aqtKPG5uW5WQAHicB2G7qxImhlPI
         66d+/+G36PA6po2fSas4/ghMrW311So8GC8nVR8ly+7omdwEKPEe1njVDZVWn3nOqNMC
         Doqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798235808; x=1798840608;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m07jeUKUS+WBWrpAKVVy9iRYDy48ifQhCwELq8Aplwk=;
        b=n5jKIIJswHMKv+p7WDRcZ1kwD1Hn87VMbeHyh5CRQqC6vNZMa9We+I8ChxvBCzBp7y
         Gb991Jp+It71LzdRe3fTJgC7MSuK694zBsfJbZKP3fBkuYflnNe2gl0RQI7qG1pmcyrJ
         5fbhMoy9/5XLF1de9Xy8fCwzgzXRgqHk6p9lHqcJaVi0tapfEy55VVSc9R3wG+xs3x5W
         Ohdu7lzKAFQHfhVUUQWMfp6QJ8LdUuH0d1XyZSKhhSlMYB3rOIg9hh5vFLDjIGHfjRlB
         uAbkGWgAZvRlODCjB399GhcZSlCcqdbzv2WewADs8ToG0v/ZjU0WJDOX4h2lqlgvdJIU
         rpXQ==
X-Gm-Message-State: AB4q+uHS2qg+nbpxt51Wvm39LWa766o3L1ex6uMTgejq0RJuHR75aIKz
	vTvA5KOC6eyGYlJmXF1ELOJ+HjF2xl7phPbD1MzOQ/6NR8YDHGZmK0Fz
X-Gm-Gg: AZFdTZfakhQ6EikVFzL4H+uumQ8x2DvKTPxefJbcGaiaspEsr5jzXwcL9E6BN1hCGCl
	Hmeg6BYIRKPexQ4TEVngAaOfbP0obDdSXsMyWXTHJfez6uiOEIL7UT5UpAVmiIsfoaj6QWhPrJJ
	AZc5LCYd9NYeq1gwvlnJSbM64NjLaTYcN2PWTGJOxYwMscJcCLqNpihQ+horu/lerqM4tL+w6uc
	QHduHnmX2KkMN14nQe80GzuLI8L8Vo+oLbk6KAes0pXkRSNetrrDF0UqAbR5w88VtEWKB+TFKaL
	w/uVnJgmxsfMEn4PxrxufALOOYh+G1t1ivwghGhuyc2zn4C/xqyCm20kQ0nZzWmL6v0gInr3LAT
	BpHzRWyUWd1yujH3XBe27R5Q+xFlABrbJq6PFLeLUCnP0480B5ETGALMlXILDw4Rw1Sg6xYl3Rj
	E8yPw1iIXsHWqk7eivyRFdJswAC1qkB1hxRsYR8siZfmwqER6kv9d8nieHtJFTkW1PJlrvratUN
	MpzkqEYNKVkbWfIk+YmnR2EXQL7zs7QVLqUjNU9S5Wtjbvpif/sQOtuF75Mc5g14EMJpzOyxjL1
	5qDmjYfPR0ZT0XZTobX+iVeOfErNuNlFf8JnKASHE+yormRizNZTUIW6+f3KuNI15O3qih/3B44
	S0ge1LcJG1hmoQnUI
X-Received: by 2002:a05:693c:a8cb:10b0:38d:2baa:fd58 with SMTP id 5a478bee46e88-38d2baaff7emr3610588eec.26.1798235807885;
        Fri, 25 Dec 2026 13:56:47 -0800 (PST)
Received: from nb-x1-03 ([181.94.226.15])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm31670989eec.1.2026.12.25.13.56.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:56:47 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v3 3/4] scsi: target: core: Allow VERIFY and START STOP UNIT from non-holders
Date: Fri, 25 Dec 2026 18:55:38 -0300
Message-ID: <c03d8043-c7b0-4001-be1b-d5540628c567@gmail.com>
In-Reply-To: <fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com>
References: <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com> <fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com>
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

core_scsi3_pr_seq_non_holder() leaves VERIFY and START STOP UNIT to its
data direction fallback, which lets Write Exclusive non-holders issue
only DMA_FROM_DEVICE commands. Both are normally sent without data, so a
registered non-holder gets RESERVATION CONFLICT for them under Write
Exclusive, and now that the fallback treats unregistered non-holders the
same way, so does an unregistered one.

The table of SBC commands allowed in the presence of reservations
(T10/98-164r1, Table 3) allows VERIFY under Write Exclusive like READ,
and START STOP UNIT with START=1 and POWER CONDITION 0h under every
reservation type. Linux sd, for instance, sends the latter when it spins
up a disk. Commit 1ecc75869226 ("target: Allow Write Exclusive
non-reservation holders to READ") let registrants read under Write
Exclusive, but by data direction, which does not cover these.

List the commands explicitly, for the backends that use the SBC
emulation: it completes VERIFY without reading the medium and accepts
START STOP UNIT only with START=1, IMMED=1 and no load or eject. A
passthrough backend (TCMU) may use the opcodes for something else, such
as LOAD UNLOAD on a tape drive, so its commands keep going through the
fallback. Other no-data commands stay refused: the same table lets
non-holders issue SYNCHRONIZE CACHE and SEEK only under the Registrants
Only types.

Reproduced on an iSCSI fileio LUN, initiator A holding a Write Exclusive
reservation: VERIFY(10) and START STOP UNIT (START=1, IMMED=1) from
initiator B return RESERVATION CONFLICT whether B is registered or not.
With this patch they return GOOD in both cases, and START STOP UNIT with
START=0 still conflicts.

Fixes: 1ecc75869226 ("target: Allow Write Exclusive non-reservation holders to READ")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_pr.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 0d8452a2f8..27885d0a2b 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -470,6 +470,25 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 	case TEST_UNIT_READY:
 		ret = (legacy) ? 1 : 0; /* Conflict for legacy */
 		break;
+	case START_STOP:
+	case VERIFY:
+	case VERIFY_16:
+		/*
+		 * Decide these only for the SBC emulation, which completes
+		 * VERIFY without touching the medium and START STOP UNIT only
+		 * with START=1 and POWER CONDITION 0h.  A passthrough backend
+		 * may give the opcodes another meaning (LOAD UNLOAD on a tape
+		 * drive), so leave them to the checks below there.
+		 */
+		if (cmd->se_dev->transport_flags & TRANSPORT_FLAG_PASSTHROUGH) {
+			other_cdb = 1;
+			break;
+		}
+		if (cdb[0] == START_STOP)
+			ret = ((cdb[4] & 0xf1) == 0x01) ? 0 : 1;
+		else
+			ret = (we) ? 0 : 1; /* Allowed Write Exclusive */
+		break;
 	case MAINTENANCE_IN:
 		switch (cdb[1] & 0x1f) {
 		case MI_MANAGEMENT_PROTOCOL_IN:
-- 
2.55.0

