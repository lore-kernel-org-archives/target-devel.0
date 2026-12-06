Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796574763;
	b=jTy6uA6geLyMgwIvFciu4/V+dunGroWyYsLLVHYupAsOJOs1ZHmgnLay9+0ZfWf74zzB
	 C2pfOaobZYmj1pRFFwB5otg48uq0rfQDURfku9q7UOkJVtijQrc2VOTy0pEex4GRLUm49
	 5pGY4uuU1neOtr/2iv1lmPLA3bnHtpShFVmo/XgA1eMFOLWvZCh1YXGCZitfTSQ0YKZ2j
	 Jln9uCm7QVd4jVPGzNeB+d7/J2O3mjToYmQSpMQro1oQrPuH1Wfe3NwIh74rpb53EXVeG
	 xggX7Sf+5XpB/LkDfmHE2URwtAKW6Cryjg5m5RmF2ZlCln/jLEJIUS71yPOc3da48eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T/nevU1NN4HkvxL0Gfqwu4uWLEPPJMV6drfUZfCqFww=;
	b=S4WrSpL2iQL8LnnvlV95ssldA9mMlDCN3qJXuabHaQc+kqMc6uQxzjCGvNMXeAWvgaxZ
	 DtcNbmuYXGDUCcTae66Q3zc+I6n0azY+bRKnmhkT+D2I0j5XgP2ONaiUn1EoRRqdgG5Mr
	 1VmQaPQXseqGNwcHtQJaz4VS7op6hRWP2WPzzZoET+wmiH1pd2Hg2EDUd0ciFI3X/Av/N
	 5hczlsaOvjm/VLH5WuBEohs8nNtYwNCDr/zyd8GUDeds6rh3cpkMqUEzCA7NwTjzaxY+L
	 IR3gK9fX6I7PDLvAkpTfMgoSFu1NVymD3yMwGs7A3xqtdCwV5R1QusExMzbhhmyMQIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mNaMQiwE;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8870606A322
	for <target-devel@vger.kernel.org>; Sun,  6 Dec 2026 16:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8870606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mNaMQiwE
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-91f0274f88cso38918346d6.0
        for <target-devel@vger.kernel.org>; Sun, 06 Dec 2026 08:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796574762; x=1797179562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T/nevU1NN4HkvxL0Gfqwu4uWLEPPJMV6drfUZfCqFww=;
        b=mNaMQiwEtABxyiphVwJzcxqtkznjPhIHB9yvMKqPGNhBoLYcR5BBUy8HYb3gM5NJz3
         kd/zWYa1JCD8+Saf5EJsACghlPysHG3JX+SDspSC6ArpCkYARljv2OaSpI1zhFZ33I2P
         p4hCyVKdi/j5RUnKAUG8sPduGgUNdnY0Vd8P+0pl7AxqAarcVRoEeCD3FrtkrWgtUotW
         ul1RNycHuJEwfh+t62BB/WgD/rmKLADsLapq0wP/u0Hmol6CPgmAEMJEkNVmdZCjOmbW
         Diukd/4rh0uqYWgyvyMwC5TmPICWMTydeKQa0macCQpzjB4TcPdMcSqXauGI9BF7O01v
         SvoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796574762; x=1797179562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T/nevU1NN4HkvxL0Gfqwu4uWLEPPJMV6drfUZfCqFww=;
        b=0EyVMApgE4ljAFLRjow55Dp/6hSm5QOmq1I9E7Irwdo0QixKpT2xp/AxbWc+vvfCWC
         iDjWBI1DVDqRhMEAhdHSRrTow8j91uZI/TjQjYwXCV7XaqfExnnuG3boNVEei+4tlLSj
         MOxl6Mlut/LdIHmF0yCliFpikkNU84rYsVrNwDMmWqK6psaZ+iS7O7dheDBfeMynV8cW
         gxE1ZA0DPKNY2KKamsSEMLn05ycJK0trVu3FWTNC4OfA2Q/HEMsxh+yHPwfGLcBzIqkq
         LL8kUteCv+Ow0XG12JOu52sw5Jb05MkuTVo1Q3WQDn5/3mxwR9N6XJPSEdMpfVa+7UFO
         KMew==
X-Forwarded-Encrypted: i=1; AL+hErGLBwYw4oie6ZPwfB8BHjgDlLZTfHzdoSENwLFNStaaYFLaNTqIXCwggw2NzSR39ktXZdHwv7d6D0A5wTQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpIV7+yVOKCl14554AzOyPcVnJQqpNQFbVZeUaSGDqCcn7DJnL
	60nIrweh2pbg6xuPg7ahdIFlsaVALUx9F0SLu7rQDk7fUGTJKFy4Ex+v7HYFshDceIo=
X-Gm-Gg: AZFdTZcwUijLkgpsK7b6D+tw2VQndV/xx6YjKo9eo/3cOSa9JIMCem6f7euvS+Ni0tN
	XQZJXm24v3nlk1vXyAwMgM/sP1EBZQ1VvHbDGLkofEZa+Zmxw+xkjgVlbCgY8EQCRJHZyr0a8Gu
	mdusAbK+UD0Ozcz7yEa030Gfv79y4CJDKXbrpOvfQodOSM6H4V5zYlVY04NwuZ+y47s1/Ibu4Jr
	QmbWJ+JeKfMGKdt/2xR7usHzfk+uc14lDlcf4y+yZwoP5nT8qW9f32aM9QdKxdwzagQI10l57Y5
	YYcXB7BdOg/N+dADJcDLHpDUgJ0eDz6GtfFrlw+NPGbZPoowANWffZe4Aj70aa70NsXbr8yKwWI
	bEXTwOPPR4gpH8ZdpPfgbjdf6B+nNPzHaqCOMLXJp8GQ5HRI7jUNqgvg9equjeJ5np9AISjONdy
	0RmX+PxEfeDXbcxF7GKGeWL7b/ykR5pjAaJzdcm9eIzvS31M5dbOZ4GxvJ2ZDUtcyFr9Mo+aPQi
	ZXjd+pyu0OE4PEjFhgUG3XVbjakC60G4AwU8Vu3t4WoLJ/3iONzeDzq7aVl9L66WRe/c/eVE/l4
	dk9xgHg7slJ6bBaytpCOz2eIk3Lnr/wKkWWOWMkwg/KX/ZpKnNWMO0qVOjvS1kLF5yPPPo7eGie
	FYQ==
X-Received: by 2002:a05:6214:3288:b0:921:dc2e:f9dd with SMTP id 6a1803df08f44-921e267e9fbmr112299536d6.19.1796574761735;
        Sun, 06 Dec 2026 08:32:41 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:a0a9:e75f:a076:a29c])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e057db21sm70843306d6.18.2026.12.06.08.32.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 08:32:41 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Ziheng Wei <zihengw03@163.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v5 scsi-fixes 1/3] scsi: target: iscsi: Don't drop live command refs on SNACK Reject
Date: Sun,  6 Dec 2026 11:32:37 -0500
Message-ID: <20261206163240.88044-2-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206163240.88044-1-bugs@stellman-greene.com>
References: <20261206163240.88044-1-bugs@stellman-greene.com>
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

Out-of-range Data or R2T SNACKs make iscsit_handle_recovery_datain()
and iscsit_handle_r2t_snack() reject a live SCSI command, dropping its
reference during connection teardown. Queue the Reject on a separate
command and close the connection as before.

The issue was found by OpenAI GPT-6 (Codex) running Quality Playbook,
an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), this changelog with
OpenAI GPT-6 (Codex) and Claude Opus 5.5, and both were reviewed by me.

Fixes: 3e1c81a95f0d ("iscsi-target: Refactor RX PDU logic + export request PDU handling")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v4: https://lore.kernel.org/r/20261204184320.71059-2-bugs@stellman-greene.com
v3: https://lore.kernel.org/r/20261204054748.45560-2-bugs@stellman-greene.com
v2: https://lore.kernel.org/r/20261202165734.51018-2-bugs@stellman-greene.com
v1: https://lore.kernel.org/r/20261130062812.56660-2-bugs@stellman-greene.com

Tested on Linux 7.4-rc5 plus the two prerequisites in arm64 QEMU with
KASAN, ERL=1 and default_cmdsn_depth=1: a bad Data SNACK got a Reject
and then a refcount underflow before this change; with it, the
connection closed with no Reject and no warning.
A reproducer is available on request.

 drivers/target/iscsi/iscsi_target_erl1.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/target/iscsi/iscsi_target_erl1.c b/drivers/target/iscsi/iscsi_target_erl1.c
index 44b851e4a602..20eef05400e6 100644
--- a/drivers/target/iscsi/iscsi_target_erl1.c
+++ b/drivers/target/iscsi/iscsi_target_erl1.c
@@ -129,7 +129,8 @@ static int iscsit_handle_r2t_snack(
 			" protocol error.\n", cmd->init_task_tag, begrun,
 			(begrun + runlength), cmd->acked_data_sn);
 
-		return iscsit_reject_cmd(cmd, ISCSI_REASON_PROTOCOL_ERROR, buf);
+		return iscsit_add_reject(cmd->conn,
+				ISCSI_REASON_PROTOCOL_ERROR, buf);
 	}
 
 	if (runlength) {
@@ -138,7 +139,7 @@ static int iscsit_handle_r2t_snack(
 			" with BegRun: 0x%08x, RunLength: 0x%08x, exceeds"
 			" current R2TSN: 0x%08x, protocol error.\n",
 			cmd->init_task_tag, begrun, runlength, cmd->r2t_sn);
-			return iscsit_reject_cmd(cmd,
+			return iscsit_add_reject(cmd->conn,
 					ISCSI_REASON_BOOKMARK_INVALID, buf);
 		}
 		last_r2tsn = (begrun + runlength);
@@ -398,7 +399,8 @@ static int iscsit_handle_recovery_datain(
 			" protocol error.\n", cmd->init_task_tag, begrun,
 			(begrun + runlength), cmd->acked_data_sn);
 
-		return iscsit_reject_cmd(cmd, ISCSI_REASON_PROTOCOL_ERROR, buf);
+		return iscsit_add_reject(conn,
+				ISCSI_REASON_PROTOCOL_ERROR, buf);
 	}
 
 	/*
@@ -409,14 +411,14 @@ static int iscsit_handle_recovery_datain(
 		pr_err("Initiator requesting BegRun: 0x%08x, RunLength"
 			": 0x%08x greater than maximum DataSN: 0x%08x.\n",
 				begrun, runlength, (cmd->data_sn - 1));
-		return iscsit_reject_cmd(cmd, ISCSI_REASON_BOOKMARK_INVALID,
-					 buf);
+		return iscsit_add_reject(conn,
+				ISCSI_REASON_BOOKMARK_INVALID, buf);
 	}
 
 	dr = iscsit_allocate_datain_req();
 	if (!dr)
-		return iscsit_reject_cmd(cmd, ISCSI_REASON_BOOKMARK_NO_RESOURCES,
-					 buf);
+		return iscsit_add_reject(conn,
+				ISCSI_REASON_BOOKMARK_NO_RESOURCES, buf);
 
 	dr->data_sn = dr->begrun = begrun;
 	dr->runlength = runlength;
