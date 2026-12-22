Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983211;
	b=wxs5MmBl8z3HmjNpmJT2HJDEk3kKMOWorzM8O6KXXtHFdoe600KrZsVm2LPb6GG5gZNa
	 6c3XQSim9EO8NgR+sRm4iRPSg500yeBRERlyuJFTxFEX+xUlhCV5I2DKwifgEsO8Z336U
	 bIRRULNbCa8Zx29PkC+jSr6s6A+Xrrr5KcRIuBx+ZLItMcmZq9g4es4KD9hbWnpg2JhLo
	 qu/H4tSzwd2CMjh5AETjyrjXfxhSRJIsgPKh08xkocw+nU6t1m1KHynUDQnyywMxJmQF7
	 SgwFuP3zPlbiqouka7Ea4reE+/Ok9e8Zs+zdUjNNHqv1wB4RLOrpnawxbH+HqQuOddg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=zXwCtMDKk8C7suLP1l1PqeKJcBQPXGHbzmt4exhbW5c=;
	b=3ZwXaxJ8wI4jR7sDLGoog4+UwUWfCZ/JLhpFEjeaSuhQKo13QiDqcwKKJio9xiyK+ieE
	 0OA6vsOHb1K1uDr3hixjFTUFtg5BpGtCzrS+aRAsbCVwpMUz/rJZty6K7py0DDIuauXI9
	 owPMvjnMtoFhsFBYGOLJgGJovdxl0ittDImWnQ2xZCd4IufEfSn4qpQjomTSpWZRD4vU5
	 5D4a+QTRV2qP/S3fNVrFdSQjEV1k4ryhn4xqejhwIHVMRuqtaHaEtE9cdnKE1iOc91L1f
	 NPT8R6lcu1cRwcu+BETTOzHv4avKa6Djhr0bhvCQjxUH8HR+HAwLv0U6z4IOWoWRHkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBuqGJRm;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D235606A31A
	for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 23:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D235606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBuqGJRm
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a2a394335so1732790eec.1
        for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 15:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983210; x=1798588010; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zXwCtMDKk8C7suLP1l1PqeKJcBQPXGHbzmt4exhbW5c=;
        b=sBuqGJRmaLBQG4huGNfYU50C+reJcfMjA5z9scxs9iSDkUsN03Gw7+lUMlBzNqo7Lm
         MV0d/f3ip9FNTRymZI3Uggr+sX8OAP4v9mwiO0mv13NI1c75TfRBEb6KgdL6RW2ZIR1r
         Pur6VjFKCyjFT3fIf+YXhYP3/n7uvz8cIx6fUgU5IV5FRRxL6Ate/wbgRz2sH2uep+jH
         8IMUx8KH14HYC/gjP4DbDVb+LzmS1QNOzM/MGrMsvVcgIAAhXu71W/F0kW4omJsOyHL6
         KgCrvW+1OC/36J/S2WwTaunxFEyiT+X1eKSjlFYpwFTGv0jZle5sDaKiSMTKMmZlC6zH
         ru8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983210; x=1798588010;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zXwCtMDKk8C7suLP1l1PqeKJcBQPXGHbzmt4exhbW5c=;
        b=DZZUyLvVLe5QxRPRLa4Bcgbk/Z8V5mmT2puUpEmPoHs4zb2AOXKqJZeij7KpQ8Qyqp
         idqR/DdT9AoBBso0zpd5VMgllQQMKrR+23uMmNrKA3ke/prj5ppSWnQ8stCMuZvCJB3u
         jIzByF0BQYcILqPHoPKhdMPjWn8iijZ/vqRmfxIUGC8kqSw6dTUqQlcPCwfIkhHFb3EI
         ffDSBjl61DRGcCUuMJn/Riorhf45Yil0OOaiteT0pq4iHIh8GGTBgT5IQu5GKCwGuSd8
         Ky1fSnnnz6LP1XX5d859838AgBHm8rss8zhUISOmakOamal3nA/MDXJlIHfaPqW/ela9
         gO3g==
X-Gm-Message-State: AB4q+uHD5fWmkPiAv+lBJ7uLd8SncEWYO9YJH+rjWBcTHx0X642uK1WE
	Lj0U2wVDjs3+M+FpUdmr5pxMt+f/cOBVATe3/lIp9fu1lNuIzL12Go8m
X-Gm-Gg: AZFdTZe8XZt3F8bqKG9KoguPdqCxtRAgwBpZ3nyeQH8Orfk8opB++Tmqv0rvQqRrCDs
	VpUlAnpTPQkNOsFBSRFzOmOJ5gPU5ymv4GYe4rWkPs8hAcvMj5rJEkmzB6wF8rJ8eAVQLmVcHGh
	h7dnIcjH7umgYPFFmZk5V/r7UnoP8BrpoxzvQWZmwJ4JrMbQxLX31LA3UP6Vyz/28zzGd/k9UuE
	zgNfWFjgybqaof/50QIYOQxEkucEPT7am5n7tRNzoBs20pJ3Zwa19nO+mrSbX1C8h6DfQl9KB+S
	U8odfP8bDJH9Z7NM+UQlNY1CplGZ2SFu0eVWMEM0/7wHobImwF9/iwGi2SNFGNBaEIJYOE0EEwm
	PsnxHwfJpO2MnK/fS3zASqEk2UpD8sn7g5LTWLm2IgVJSNFSK2CjULrLwh2DX2OrRHXZ0nevuTn
	YiAQq/icpN6wlUF0+60PjrMM5yyaL4buc5YA0Q+Y27OOFQSDSYsE70Q3O6nHR+jnx4FXs4NiKUH
	gcG727Unxxjvcdv+0W9j/r/7C7bV9pQGuqSDiztuCA8ePC21dScjRZVzjfszwUMo3S4PCszO1GF
	gvaZjUJpWIxklR9sEpPYieF0WME+768y8LUTDIpYmep5UsoqQd2MXfJL0L3fEKws1d705p8Rqqz
	LCqmFKfSevebCLY+Wfw==
X-Received: by 2002:a05:7300:434b:b0:383:1bfc:f1c0 with SMTP id 5a478bee46e88-38b277f529amr4942160eec.32.1797983210245;
        Tue, 22 Dec 2026 15:46:50 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm38428453eec.19.2026.12.22.15.46.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:46:49 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] scsi: target: core: Report INCORRECT AMOUNT OF DATA and SNACK REJECTED sense
Date: Tue, 22 Dec 2026 20:44:56 -0300
Message-ID: <d95fde30-51f1-495c-80ad-ccb1a13c63aa@gmail.com>
In-Reply-To: <4f331d3b-273a-4320-8b5f-6a9071298826@gmail.com>
References: <4f331d3b-273a-4320-8b5f-6a9071298826@gmail.com>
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

transport_generic_request_failure() sends a sense reason as is only if
it is listed in its switch statement. Any other reason takes the default
branch, which logs "Unknown transport error" and replaces it with
TCM_UNSUPPORTED_SCSI_OPCODE (ILLEGAL REQUEST, INVALID COMMAND OPERATION
CODE).

Two reasons that have an entry in sense_detail_table[] reach this
function without being in the switch:

- TCM_INCORRECT_AMOUNT_OF_DATA, returned by rd_execute_rw() when the
  data scatterlist is shorter than the transfer length (ABORTED COMMAND,
  ASC/ASCQ 0Ch/0Dh).
- TCM_SNACK_REJECTED, passed by tcm_qla2xxx when a Sequence
  Retransmission Request for a command waiting for data-out fails
  (ABORTED COMMAND, ASC/ASCQ 11h/13h).

In both cases the initiator is told that an opcode it has used before is
not supported, instead of an ABORTED COMMAND it can retry.

Add both reasons to the list of reasons that are sent as is.

Fixes: bbf344e54ed9 ("target_core_rd: break out unterminated loop during copy")
Fixes: c7bd85a7b9c5 ("scsi: qla2xxx: target: Add back SRR support")
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_transport.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/target/target_core_transport.c b/drivers/target/target_core_transport.c
index 1d83388953..aa3c1a330c 100644
--- a/drivers/target/target_core_transport.c
+++ b/drivers/target/target_core_transport.c
@@ -2130,6 +2130,8 @@ void transport_generic_request_failure(struct se_cmd *cmd,
 	case TCM_ALUA_STATE_TRANSITION:
 	case TCM_ALUA_OFFLINE:
 	case TCM_INSUFFICIENT_REGISTRATION_RESOURCES:
+	case TCM_INCORRECT_AMOUNT_OF_DATA:
+	case TCM_SNACK_REJECTED:
 		break;
 	case TCM_OUT_OF_RESOURCES:
 		cmd->scsi_status = SAM_STAT_TASK_SET_FULL;
-- 
2.55.0

