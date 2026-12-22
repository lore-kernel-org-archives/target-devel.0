Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923252;
	b=ZGeAZdY0o455SAxnl0LAyurvn59Wmh2ThLPSbPhUtohLgZ7ttm0/lU3mWr39xJg4vkL4
	 AgY0Hl+rQQMOAkalB9Kq4cIcbtLeQpbwLerEPpcstgU8iTu+IWjzi3UQHUGCaMRl/vohr
	 myolxJsne98PLKgKzx/isr7C9PNQvj4kK5m4fy7nOx0y/0yf5e5583LAA9nqjNBh4/0BL
	 ypJsHibYO0RQNm+F2UyWZaKIKTLhn3ksG72V8rFYcr3nw1uWsMd8ciG51YGUUN4p1UIOa
	 cyiQ4JVAQ4XihBaMK8eaXZeCUE0QmLkY1lWaWS5R0rYnBl6hehpKAeltinmUwoOA3uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Z1GJSGpW55n1g57yLq4PbVuSVpcUQFrq/kM5lqemjBo=;
	b=ABipfG+PagI33kIQpYLealHYHAyKYMqPOzk21qYH60FtENzL9hIp7ETBUuvkqKwRsiXZ
	 X5OeZxd1WWdwzNow4hdmM/tu7NnWDbdYcG6kNwEKfSRxqqf7SS3UnRdPtR+6QFI2MRvEf
	 mcbRtH5Rkeo0JCAqkTR8UZ5WqeGNt1UTByVgvZK2EGl3UMAydZEKPDpm7gJNKaJKP3jwN
	 sniXkR35zCarM6hisBgH56+IjBwwv4nFEVS+asc9QmZ7E+Vh0DgMfqWYhWm5z64snmnU8
	 YeTRJrm65JRdD4T/SjM9powAkwsx7lp2lAUYbpHehXsh4s0mJ5K8cDZ3yS4Z6Ycjw7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HYDn0qDA;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 703D0606A336
	for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 07:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 703D0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HYDn0qDA
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8f2417f38baso385644b3a.0
        for <target-devel@vger.kernel.org>; Mon, 21 Dec 2026 23:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797923252; x=1798528052; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z1GJSGpW55n1g57yLq4PbVuSVpcUQFrq/kM5lqemjBo=;
        b=HYDn0qDAJ2P6ClxTZ/P3EA4RQklCZP+1Sh3yza7/wlqr98mS/4FxXAjUyc4EsDrSfg
         6O9sY7epyYXyMKc3T3hgoJnisC1uLXFcYFMxtieyD5QPcLwuNVS+kaZA+Qj9TfA0ieZu
         /MnhNQBlLv77FlGsVk1L9GYQERI8fohD4/bsrJiwVpLeUonqZxhI+xxv17EEB4uNhrT/
         Ca6PzSsEXM2xrdeZTsVlJua8LbgY8eZtpnRXXp3MaSCqPrlkluq8BR7g9t8XhqyMUVuv
         aVMkdaAot7+haHjzEPaZWkRbAoZAmDkJC8K4sJfEerPCWBjpBEikU9dbbtyU8FhumAJw
         vmqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797923252; x=1798528052;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z1GJSGpW55n1g57yLq4PbVuSVpcUQFrq/kM5lqemjBo=;
        b=ISWvUAwgBH5YXCzgsc3irNfQoHtErgQhgTKGb2+8IdmSpAmnhGa5FCKGTv4+TaTsJ6
         Evs/ssopxiq3EeJimg3B7XDQN0iCy6czBC3ThJ/dFobxg3khJUV8LQn7o28Yua9py63d
         5KbUCMsqApemfNUwDTs8fso69cIUeOeg3CH1nYc+xKygY6Skl1Gjddai4EhS0MrjR/km
         bY3djc1bDubg4xzeaGeUVdqaMcBf7LdIXJ01/GKdD1xHhwq+3zVwighHoCM8wcDObqbC
         nRtW03i31H9/D7toa+PSpaKjpdSuhuf2o3UCz2LnuR7FvYtj3ltKrr5ysPFT26jRCezZ
         VRXQ==
X-Gm-Message-State: AB4q+uHt87J4c6boMHSn1qw1KEicvkF9LdHl0LlkTU4QPIXoHtz/HS7G
	VX6OR7t4lax7yWJn0hiaW/3q6BHr7FxVTenJPBig/AMbAODEubuBlJP0CKpdjcv1yhI=
X-Gm-Gg: AZFdTZc9eumCr0mG5Hf04nyo0vaGXuqzrRAI4XPIyy5fiks855S5C3NWLzhteaeYGAb
	pUqtr8Fcig7CNq0qpjY26tzHH5d6j8D5QVPThubKTBS/8YxZq73iI2htm/jE28m357mTiHnk64H
	EHyGWW8mM1MZpAWILa8xP01TWuk84Gj1+6c8lJF934MLiDxq4pN32qJFOAxZYm3cHrpP2QKI5ma
	d46sC3NphibInRH9epbSzjC/6LTXvyAr67HBcWNkIoOY4EPY9PSUDDsZxdphxSu9MsVZjQ18m1u
	bH31CHeV3OQX4/7F7USHrv+K6OCNBhEEenQOeklvp+6Hbw0JXvzzFAnQyHmE151Sdj277aGMNYQ
	8o9v4sv1sOzCjibzVBFNUUAlfiZfq+TiQg4d3klj4YCPcE4ZVESID/Mqoy1QXF7mFJmkMlnYZt2
	WOm3TphgusPr2uyAZu9suaS6hWk1AnONka9cZqgR7hfTvlJZh+U4fEjUcTzalO9Ly3zNHkB9NOg
	7nC7urq6oZq1gyN6IWwzdRFAnwdKMPJTYeymrnTACvQJMtjprXvASQKxNKN5zyVdP2GjV2tq/Sc
	R1ftFNl01RDS7x3G6MDPmvjn3HDz56IbW+PpKhKtjAbcJy2dzLjJ3mLS75nU+0YEH27NvbPZx4k
	GN66DLmluMU1ZPY7rNQ==
X-Received: by 2002:a17:902:e5c3:b0:2ea:192a:13b8 with SMTP id d9443c01a7336-2f7722f96ecmr9362505ad.20.1797923251640;
        Mon, 21 Dec 2026 23:07:31 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f715e8eae9sm47747245ad.58.2026.12.21.23.07.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:07:31 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH 1/2] scsi: target: core: Fix no-data commands from Write Exclusive registrants
Date: Tue, 22 Dec 2026 04:06:41 -0300
Message-ID: <7f0c044e-0b69-46c6-ba39-a5b325a80806@gmail.com>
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

core_scsi3_pr_seq_non_holder() decides commands that are not listed in
its switch by data direction. Under a Write Exclusive reservation, a
non-holder I_T nexus that is not registered gets every such command
except DMA_TO_DEVICE ones, but a registered non-holder only gets the
DMA_FROM_DEVICE ones. A no-data command such as VERIFY with BYTCHK=0 or
START STOP UNIT with START=1 therefore completes with GOOD from an
unregistered nexus and with RESERVATION CONFLICT once that nexus
registers.

For the ordinary commands decided by this direction-based fallback,
Write Exclusive (type 1h) gives registrants no access that other
non-holders lack; there, registration only matters for the Registrants
Only and All Registrants types. Commit 1ecc75869226 ("target: Allow Write
Exclusive non-reservation holders to READ") added the registered case
for reads only. Refuse only DMA_TO_DEVICE commands from a registered
non-holder, as is already done for an unregistered one.

This also lets registrants issue SYNCHRONIZE CACHE and SEEK under Write
Exclusive, which unregistered non-holders can already do. Whether those
commands should pass a Write Exclusive reservation at all is a separate
question that applies to both.

Reproduced on an iSCSI ramdisk LUN, initiator A holding a Write
Exclusive reservation and initiator B issuing commands. VERIFY(10),
START STOP UNIT (START=1, IMMED=1), SYNCHRONIZE CACHE(10) and SEEK(10)
from B return RESERVATION CONFLICT once B is registered and GOOD while
it is not. With this patch they return GOOD in both cases. READ(10) is
allowed and WRITE(10) conflicts in both cases, before and after, and
the results for the other reservation types do not change.

Fixes: 1ecc75869226 ("target: Allow Write Exclusive non-reservation holders to READ")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_pr.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 7b0a328766..37562b903e 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -578,18 +578,18 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 
 			return 0;
 		}
-       } else if (we && registered_nexus) {
-               /*
-                * Reads are allowed for Write Exclusive locks
-                * from all registrants.
-                */
-               if (cmd->data_direction == DMA_FROM_DEVICE) {
-                       pr_debug("Allowing READ CDB: 0x%02x for %s"
-                               " reservation\n", cdb[0],
-                               core_scsi3_pr_dump_type(pr_reg_type));
-
-                       return 0;
-               }
+	} else if (we && registered_nexus) {
+		/*
+		 * Write Exclusive does not distinguish registered from
+		 * unregistered I_T nexuses: refuse only commands that
+		 * transfer data to the device, as for an unregistered one.
+		 */
+		if (cmd->data_direction != DMA_TO_DEVICE) {
+			pr_debug("Allowing implicit CDB: 0x%02x for %s reservation\n",
+				 cdb[0], core_scsi3_pr_dump_type(pr_reg_type));
+
+			return 0;
+		}
 	}
 	pr_debug("%s Conflict for %sregistered nexus %s CDB: 0x%2x"
 		" for %s reservation\n", transport_dump_cmd_direction(cmd),
-- 
2.55.0

