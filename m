Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798245594;
	b=atVnt7m+jMA2dC8255Skz9bxOBBcMINUC+snb19jGFuifTXHvJvtPTkaed4BOuSLLyHK
	 2W/PqjYM0vssgHkTHOsPUgurag92930rOJZaSyzHpwoGflggrfXj5iA/VE4WVMHEM+y4b
	 WIIPwget3yjuYDZ2P0pCQGvIVYddzUAaDBoxaaj6HF6mEVX26eVlb0wyBKDZw1NlKA4v6
	 W+eIRWvEoCioQbun4F0bPYmkNFZaAKHMCZXO1zPEIKwEiDtTzvI6yR6lQoper7owaI4Ym
	 sooJJBs4/Lbp/BUHxT4Mc4dCQPAehr3dHkRMwuSgG6tEJh10cnSZ920f11c8tZxddYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798245594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=fe7x0yCwJBTldIyFevy5+IGBIHKm40NZs3Ha3RoagTY=;
	b=jJzAL+mGo6QeoYVHzg6hNi6eRK70J2Qw7t1inZyQcBxaoTPpCWDPrtqEvU1/k2E9b21H
	 yQ3bFy+ob2AHNMXk5OuZNegRaXhQe9HQ23dmmM3qDalXm0O540Dy4AffX60uE0yUAbR7C
	 mRlfwdO1iw1/hs5Gn9NcD/TWprC+MUbR0b0Fl9C72uno4WojQfj7z7sXjVEm5nyqyITL3
	 ZogPi1ZRMaQv97gOlUHQVae0tVNAj+/RKDCXW5Wb+UTqOKz5jlXFCL2G+BSLAqvQNMd4q
	 635B+U+9SkJwXsOijXql+7f7XGb3JVx4pXiSTy9mec9Z2A6+13861+sruUNzK3FZBPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H2mYXzfa;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 737A8606A322
	for <target-devel@vger.kernel.org>; Sat, 26 Dec 2026 00:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 737A8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H2mYXzfa
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38af265f23cso7959155eec.1
        for <target-devel@vger.kernel.org>; Fri, 25 Dec 2026 16:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798245594; x=1798850394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fe7x0yCwJBTldIyFevy5+IGBIHKm40NZs3Ha3RoagTY=;
        b=H2mYXzfaQSueieczhP4UrgQmaaaCDr8P0eqZbTWJJsuYL57Myd+KZFZh7zQXRypIBu
         KvwDEgOqNP+BtQb6vbb1g+JHiPz9kAGdFU3Hwb7FdshbYVgaZLtxwvP8J9bfaNfo31Ks
         /VC1Dmy5CvA9uvodL00nvogfwYt0MvrOsIgBqOpDfykB41K8F0iave0wKEsRQcWADPT3
         LQZpkfPZepqvMStMvEk8w/R/b5KkYAhFcUcXPE+saFBOw/TkKTupU7JL+JwVUJ5H/rXN
         Zaz94dofAiGMVupztayxCP4l9r8uRsWpnopD+n1aLH7zjfCToKER64nLw0sFz4NlRI+Q
         iGFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798245594; x=1798850394;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fe7x0yCwJBTldIyFevy5+IGBIHKm40NZs3Ha3RoagTY=;
        b=k4CbkNdJ1fm3RwKdw7VHaCmJNI6jNq5kxInb4qaOL7xR/enuxxYyTR+/Ys6zI214su
         QwcPYgo2inFPf8Y8AKzg7T3Y9wvGcTwJ41kkfYLhjywqn7fLyBWezXbYuqUFylwzMtqo
         8BEIMEvhl9+OL6tOXhGpS+Mx6Wx7YtDMPrFi+3jioi8wKb1N2+G3NKjFwCLGMTWXQStS
         +dYyC9zYMtC0hSQ8EDVMt7Wh9MqG0RS4O5aUJH6rPrnvZqPmv3A4cK6ahfJmRZQityQK
         ufFRtPxLCS2axm4kg8HcnXhNQC+vaMm9V4bw98NoXHpXNUeqOxTkvvLB+J5tU96igJLb
         GyNg==
X-Gm-Message-State: AB4q+uEurmUnrgnJGghZS6XMRod0vYFHQlgSDVE/z/MWxjE7eZCHSoub
	1XHU/jd9gznvWXgcKHm5oQMgMIMG7/16aYcbrkXD08rcr/bLy3HmOco8YfTfBUSW
X-Gm-Gg: AZFdTZcAbPWOPdEz9aBxAODuBTwOLozBPwvwuD/pszyANqfTbGP/5DyRBADCqSX/wJJ
	iDDB48GFjezdMW1psrwUDqPdc9p08yp5FuCo5/n28+vC8xJ1ht0lQQzAGSGjvXyEEQ4Nst1exUD
	CsXd4TNXYm8zZx7oTJ1S1E3Hstk1BfOJ7oiUCpy8c30UZBh7j80SWoAn6wTfKJuTmC3Cj5Cts2B
	zGG9qnnVoBg9LNJwWks5y41ZkVqaYmesSfFvmZpJ3Q1+aF2R7y37RQO4vLcqyxFnnST+U+D9DEc
	MfaMAAI63iEwaN4/wew1ggI1okj2Mrb9rGc58h7zBvdNbT37IcBJFDi9l6598n8+6b3+OdxivEm
	n+byiZgAOJeDNHXsfB0xclaD0HIvDwrSluaL43BAGx2+LuiCfKpYjV+jKYrpVLiz0seBV4uB2uX
	ef9pzDrZCQN0k0A+rmDNaxc5kJVP35vjJyY93MDpItq5044FKDO/0FV4AF5IWj+avjr9jRCdqox
	SfoiSGI7nk1xBUYYL4bUe382Fj/ICNazrHc1YuRJLN7x/j2i5hKPkv607QY/BiFhpWgFnDRKtkB
	RSDv1P5ANUKX7rtmGvvtPV/hCfd5+NOvx00lnYSHvkbxF0d2WiJ+SZtKD8KPFI1m4GAMmUAtXrY
	GWB2L+vKbXwXpa6G8xSYCcJ9/SD6TsK4kLPakwRo=
X-Received: by 2002:a05:7300:1888:b0:389:c27a:e550 with SMTP id 5a478bee46e88-38b27835666mr18659223eec.25.1798245593604;
        Fri, 25 Dec 2026 16:39:53 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm42152627eec.15.2026.12.25.16.39.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:39:53 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v4 2/4] scsi: target: sbc: Reject UNMAP without a data-out buffer
Date: Fri, 25 Dec 2026 21:38:19 -0300
Message-ID: <495a9fc6-c06b-4c15-ad4c-05ba229126bf@gmail.com>
In-Reply-To: <7a36a63f-cdf0-4453-9243-0214b6a0b8fd@gmail.com>
References: <fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com> <7a36a63f-cdf0-4453-9243-0214b6a0b8fd@gmail.com>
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

UNMAP takes its parameter list from a data-out buffer, and
target_cmd_size_check() only rejects a wrong transfer length when the
fabric driver reports DMA_TO_DEVICE. An UNMAP with a non-zero PARAMETER
LIST LENGTH is accepted with any data direction:

- Sent with no buffer (DMA_NONE, e.g. iSCSI with an expected data
  transfer length of 0), it reaches sbc_execute_unmap() with a data
  length of zero and completes with GOOD without unmapping anything.
- Sent with a data-in buffer, the parameter list is parsed from that
  buffer. Core zeroes the data-in buffer of a non-data command before
  execution, and over tcm_loop such an UNMAP unmapped nothing, but pages
  that a fabric passes through (vhost-scsi) can be rewritten by their
  owner after that. The command also passes a Write Exclusive
  reservation as a read.

Reject such an UNMAP with INVALID FIELD IN COMMAND INFORMATION UNIT, as
commit 5024fac61bb1 ("scsi: target: core: Reject emulated data-in commands with a data-out buffer")
does for the opposite mismatch. Check while the CDB is parsed, before
core allocates or clears a data buffer for the command.

Sujal Tuladhar's "scsi: target: sbc: Reject WRITE SAME without a
data-out buffer" makes the same check for WRITE SAME:
https://lore.kernel.org/r/20261218120334.45074-2-sujaltuladhar1231@gmail.com

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_sbc.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/target/target_core_sbc.c b/drivers/target/target_core_sbc.c
index 48a9d98ab7..0cc04bc64a 100644
--- a/drivers/target/target_core_sbc.c
+++ b/drivers/target/target_core_sbc.c
@@ -1049,6 +1049,14 @@ sbc_parse_cdb(struct se_cmd *cmd, struct exec_cmd_ops *ops)
 			return TCM_UNSUPPORTED_SCSI_OPCODE;
 		}
 		size = get_unaligned_be16(&cdb[7]);
+		/*
+		 * A parameter list must come from the initiator.  Check before
+		 * core sets up or clears a data buffer for the command.
+		 */
+		if (size && cmd->data_direction != DMA_TO_DEVICE) {
+			pr_warn_ratelimited("UNMAP without a data-out buffer\n");
+			return TCM_INVALID_FIELD_IN_COMMAND_IU;
+		}
 		cmd->execute_cmd = sbc_execute_unmap;
 		break;
 	case WRITE_SAME_16:
-- 
2.55.0

