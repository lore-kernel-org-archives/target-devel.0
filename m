Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795967575;
	b=C8MUF99k9f9MGJeCjj5/5OeRzfwjlNwsUqdKciquGJwnCBfvwcY4ssZ71PiQMavQbeWu
	 NBDaVD+x/oS0rHh1EBTs/AeuDw9RKLfHByDT+cihN1gMwROT7kWb4tkT/3W71fXVEyHHm
	 88b4L4X0twgaWv85CXs3nyuwNvixOsO9ahHS2nfTyzpithHXXMTIGZwMCWjalIQJmBGYt
	 2+F+i5eC07pIYyzXVv/C7aR4qslbwbvwxH/JS9onOhrg5Vu0ahBpN05P+WAfaX+NMQg5z
	 zfhy8jE/4oRkXJT3C7Z6GBwCmfaqKnbnlS/D/9mo6NlaKc+rqKTZ1RlVncndFYKrEjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795967575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Of3azz+qgEKAHeyU5tOXSiiy/wXkZ0iUqzSQVGBjl4Y=;
	b=3rsqneQuLO//iQDGycFYIA1h9ZkV6vF6H7cn/qAM85tDGJsHUdi0WBwKhXTUmSetlzz6
	 e7UsGkYLeQ70PcO1/4HrYXgJLdpiPXLPIR5QfEDMhMc7iO3T9FUOG8JnO9N74cVctN2yT
	 JLejliE6ONA2uv/h1quacen6GzAyPhWjVv6pmB4HEJp9GjnlQ36NmV5OwKRJYAC7wDifm
	 sufYbZMMfBF+FH/f3PE46r2zdHFEC3X1bpRtVm1cqyCpCA1fiAfDrhxTuZrk48tTebWpy
	 TCxZlcNtgknI2tF8BIACFhe3Lvt3DUu3sAn8pl+QOWv1DwkyPb/eD9N1yNlkHzEbXKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CXSmsbTj;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F9C606A329
	for <target-devel@vger.kernel.org>; Sun, 29 Nov 2026 15:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22F9C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CXSmsbTj
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94961d90b79so979429885a.3
        for <target-devel@vger.kernel.org>; Sun, 29 Nov 2026 07:52:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1795967574; x=1796572374; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Of3azz+qgEKAHeyU5tOXSiiy/wXkZ0iUqzSQVGBjl4Y=;
        b=CXSmsbTjkaEKVcgLW/3+AOmFlR/35YrwvUPSMcQSGOgg5hfSHF+PiyzJWKg9sNiBdP
         7LgSfFAJmR8fAysO3jM/cWcF3T/TNNjOwfIbx/cI4XtkgMBBerzkZQkqyy8lHpjyz93X
         6geZ0+lgkNKQe4DPAHR3Kf8JmpsLKDE0hO3QbbvYOuR4lzTDyHzb1yUVvE5DLWaO3E+r
         72n3QMjnj8OpRCOVPvlFQnEe31GD9pvwUVLc5NFlHco9DI2lxm2706k6PB/kdURjVYuf
         6053vStt3g6NGHHNiikqRnUbP863K1pPHsSkWDy12lkleYpgQSxTqk0/O0INS7dGaxKB
         uBhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795967574; x=1796572374;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Of3azz+qgEKAHeyU5tOXSiiy/wXkZ0iUqzSQVGBjl4Y=;
        b=iqJ2RoM0EiLv+c0SGPKQ2O6y5zYLjmerXJkkffxkSJGcQhAzI6G/HVbdsozt3ySFdx
         q7oYUVNuZQkDitN4vgwlhz20rn7vzqZAZES4IbKlQoI6zMNrY6FwztErFn+8fbuTDehN
         bpwm3cpFwlHTXn3QsEdXJABl6LcNXCI11U6lDEcE/Qchtrx/f1Rj5xYGBnQ3LewgAIbE
         shsHgVWe/0KfvLVYCnNj7kyM+a2t1lZocXWXiZAkiwEYUlfukJPIMmDPAVlVuLUNcv0g
         Weo8YBK6q4aCMsIlfbtLEoO7v9uxYDz/LCVQPxK2ZrSwID9MIIIPeiqlG4i+ir4sSgGX
         fSFg==
X-Forwarded-Encrypted: i=1; AL+hErHDWxdyg4gVmjuZJICl+dIgV/9wY9kD3jXOzWj2OSW4wSVPjlL9HA0WmferDY2zmyWUpzyLqBxh2J0uAa4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Rt7s4ycdY5On25wLqWD5VQDBJAm4WwRjUDKdkKCdbMVbiuYRU
	EYyRRkcCyoc5kwbj3Jl8bPdJvbJKj1JsXmxOQL6qbV1guACXCU+RTImWEWCOjm8f7xE=
X-Gm-Gg: AZFdTZeKU+AKm2J+GBDPDEiMtRrPNopqUIkPWmtbkpL/fx7cIt8X/ohK2mMTCriZj9w
	gv/yO1bfXGpJ/Y7g2lZu4oPRixJoR6F8zbbf2zFTqUQPusPYQ/oM0uK6D3ZkSKRD+g0v3JDeriB
	hv0NUeYc6K2cNCl2aRTYYdtYuza0cnZvqkWtMBX0o3V8FwF5AwIF29XSm+Im7YO5VYtniW0aHCU
	GH4g1Jt72sEjFqKj0DpOF532ToKilacCO1zzqPeldw4TNhYln40XOVZF9liAkxuMegAt6V5EuMP
	sjuGmS79hQf0aBvz1j4zeNp7ngi8wa8kB1Ivehk/ilQoEnSiJ1xsgyOcrDasvlutZdWnRw2r7T2
	pYafye4vcBUqebKXemRgOs+qRABWgKXjrEQIWk0CQGGiCB57hqQArlKLU1n+nR3FvCVqr0zrLON
	PvL+RUwSKsMfy4+wqonoRyCfWWaQ8zRQPHUOvDlo1wqrNtDdpSQBdHhn4CQhAHmA9dH/mxsrNSa
	Fxt+ufVZyNFMVnHMpIB8jV/NpKwvSzERvbbAXI452nv6XAEDwW2ZO5ODCikY7HrMqGWt9NQL20m
	9dElqK5S9QFsBIfz86uFHOkbyLubf5CO8vKK+EEipgHpMqwoOxJ9sxjdSWLaA9eK9oUN07kR0op
	8aw==
X-Received: by 2002:a05:620a:6013:b0:93e:c12c:f137 with SMTP id af79cd13be357-949bab410ccmr5326617085a.82.1795967573953;
        Sun, 29 Nov 2026 07:52:53 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:3c29:a645:a023:b4a7])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb34a8d3sm2330569585a.10.2026.11.29.07.52.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 07:52:53 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v3 scsi-fixes 1/2] scsi: target: iscsi: Reserve tags on standalone Rejects
Date: Sun, 29 Nov 2026 10:52:51 -0500
Message-ID: <20261129155252.2217-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129001755.78909-1-bugs@stellman-greene.com>
References: <20261129001755.78909-1-bugs@stellman-greene.com>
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

iscsit_add_reject() allocates a zeroed command, so the Reject's ITT and
TTT are both 0, and the command stays on conn_cmd_list until the
initiator acknowledges its StatSN. When a Data-Out's DataSegmentLength
is greater than MaxXmitDataSegmentLength, iscsit_check_dataout_hdr()
queues such a Reject and iscsit_handle_data_out() returns 0, so the
connection stays up. A following Data-Out with ITT 0 then matches the
Reject and is dumped as a Data-Out for a non-WRITE command. A following
NOP-Out with ITT 0xffffffff and TTT 0 matches it in
iscsit_find_cmd_from_ttt(), and iscsit_process_nop_out() queues it as
ISTATE_REMOVE. The TX thread services the immediate queue first and
frees the Reject header before sending it:

  BUG: KASAN: slab-use-after-free in _copy_from_iter+0x770/0x10d0
  Read of size 48 at addr ffff0000e8094780 by task iscsi_ttx/381
   iscsit_xmit_pdu+0x62c/0xbb8
   iscsit_response_queue+0xa84/0x1340
  Allocated by task 382:
   kmemdup_noprof+0x34/0x60
   iscsit_add_reject+0x94/0x210
   iscsit_check_dataout_hdr+0x294/0x350
  Freed by task 381:
   iscsit_release_cmd+0xbc/0x2c8
   iscsit_free_cmd+0x100/0x14c
   iscsit_immediate_queue+0x104/0x8ac

Set the Reject's ITT to RESERVED_ITT and its TTT to 0xffffffff, as
iscsit_add_nopin() does for a NOP-In that wants no response. This
changes existing behaviour for every iscsit_add_reject() caller: while
the Reject is queued, a Data-Out with ITT 0 is dumped as an unknown ITT
and a NOP-Out with TTT 0 is an unknown TTT.

Tested on arm64 QEMU with KASAN, iSCSI over TCP on loopback, ERL=1,
DataDigest=CRC32C and InitialR2T=No, with a test-only 100 ms delay in
the TX thread before it services its queues. The initiator sent a
Data-Out with DataSegmentLength 16777215 and no payload, a Data-Out
with ITT 0 and a NOP-Out with ITT 0xffffffff and TTT 0. Without this
patch KASAN reported the above. With it the target logged both tags as
unknown and closed the connection, with no KASAN, refcount or WARNING
report. A valid WRITE completed in both cases.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex) and this changelog with
Claude Opus 5.5, and both were reviewed by me.

Fixes: 561bf1589237 ("iscsi-target: Fix iscsit_sequence_cmd reject handling for iser")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v3: New patch. Mainline already reaches the zero tags through the
oversized Data-Out Reject, so the tag fix is its own patch, ahead of
the v2 change (2/2).
v2: https://lore.kernel.org/target-devel/20261129001755.78909-1-bugs@stellman-greene.com/

A reproducer is available on request.

 drivers/target/iscsi/iscsi_target.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 2b4956f46c132..359c66d1051ab 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -797,6 +797,8 @@ int iscsit_add_reject(
 
 	cmd->iscsi_opcode = ISCSI_OP_REJECT;
 	cmd->reject_reason = reason;
+	cmd->init_task_tag = RESERVED_ITT;
+	cmd->targ_xfer_tag = 0xFFFFFFFF;
 
 	cmd->buf_ptr = kmemdup(buf, ISCSI_HDR_LEN, GFP_KERNEL);
 	if (!cmd->buf_ptr) {
