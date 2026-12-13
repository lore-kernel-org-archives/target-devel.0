Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181654;
	b=Kvf552uesXo1k5G1zySOOFGsSiiXUc0C7mbCMDolylTl7m1bbI+mEO+DNduCfFzNtkAb
	 XvRPuOinHSV/ClP2lbBXz5SHGA/1k9ZQrK38cvNBxNurqsy+kiOV1Mg0svCzGTwKLgZV+
	 R4JXp0KIAIk2hNt+rI3YZDFMKWYmkdjCPrZ4ESy08cutTq9FKbcLf170fx0KSquqS1yg2
	 Y+MxqcApx0B6ASSdApkTqPUZKLq5BxDbHEtWgy4uf4bv3Rsu/OV7uujuU243vT7mduEkM
	 W5jw+frP9iOz339IX8wdrKDDdaNo37MVxAM2bSp25sD6z6K3X+v9MZEINO9R4ddquqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:In-Reply-To:References:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=brsgZ2JztdjNEjuAA269CfeI/sh+cl5E+SGgBWhMXzE=;
	b=wr94b6q+C/oi+5MBAiY2lZ8rT4zDSWBBmIW/hmRhftVU5FsH2aM93Ty9gqteig6akyy3
	 FCNZuixMH2r5lP8T5Twk3ruPLxNRx+svdoGh8SH6VwwihROmi++CfeUHB/FVV1+8PNU34
	 2sstk8IcQ9lEbAANMRLPPlGKUgyo7BEoLxKZUOQqdMN4eS6elT1RPSCYx1IJrKp+kn3vL
	 qAqfwVFOkMYWNCHpxqgrgClDr+wfNfhTyzF3ASh3P7UlHI7in/s720ZJW0xi93VrEZXq6
	 gdyHAkAApoGyok5obEQB6zh5A9NmPyWpw9GkF98JV2K3alj2up17Wij7OZdkl08pxoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHbtQDnn;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D045606A31D
	for <target-devel@vger.kernel.org>; Sun, 13 Dec 2026 17:07:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D045606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHbtQDnn
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386d1859e1cso2075444eec.0
        for <target-devel@vger.kernel.org>; Sun, 13 Dec 2026 09:07:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797181653; x=1797786453; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:cc:to:from:sender:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=brsgZ2JztdjNEjuAA269CfeI/sh+cl5E+SGgBWhMXzE=;
        b=xHbtQDnnEQ1QYyTrLzwZIco7mBj3/0juiO01AB3jgKX0zJf7F///k8ocgTq9s5Cd95
         Gdq+BpjvBITsk2vYtmjkB/5mVKgXwlTgHKg1BVwbzsd8ohP7DhkkMQoFIvvTCvou1dft
         BiRTuIZ+YeIVWpH+4OQEe5CeY1Q6n/rW8KObGXmDJ9pqLeQlwzSGUnTHWZuYhV9XZC6R
         tRhKdCau/tn6PfJFd78GNWp8LDIMIVk4T+grCTtty3MUg+GEMxc5+fZZFeiR3s4mZDo3
         c+xH5k7APliwPPQR779+8Tz86gWs3IwM/o08YYX5DmpyE9teU30fs/DmM+nyl5tSv3Bf
         krig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797181653; x=1797786453;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=brsgZ2JztdjNEjuAA269CfeI/sh+cl5E+SGgBWhMXzE=;
        b=eQ8AFaoGnVk4PIGDe/DBzk/cHblv5o3y1v54OBI5rWIqcmVJziRyTswqagXLZO4rkT
         ImxDDMZQgMVqstC/ESdPdo8WAJiyAnhlNC+zsRlaB8y8YIbVBFkUMnP405EU91tn73/f
         oSfhPnD1aq5mODWuatXujLm9MSIYPQUnO3BcH6a3l8OUF27oR2KxYawfMefN4suvT3zz
         PnbPloSsgw/M6xjuOqxxzZzyhyT3bC3D2P5q2YWwUaL1/AXT5z3khYErB66ZilIPQJ94
         DeqzOZsLJCLsMfEGJZNKe4xCzzSn5bNva5sK4MAUAgKRdAnDVwqbbaQRft+dXBf9YdW8
         Qbyw==
X-Forwarded-Encrypted: i=1; AL+hErG3NBmSGwQl6ECbUZsJgoeQeeouaFXz+b0sYVe0UMz/7m4wI5iepst7Zsqs0ZxVgy/muvTox/jsOaLvWkg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyDOxltht+5jRxTur6hGt52NvKRVmYpoYFHAN2Z2tJ/3sR22hn
	Y6FrYqjDVnewKZ2zVCpcJyPrXbarfSl/yOkN3alOY1mSeXje5VBeHb48r2agGcCl
X-Gm-Gg: AZFdTZdb3xyy+x6gDCMgHP9fsN6uG2Yla4bGKNqwjanO1J7eGgV5rr4rBr+MndVdGJP
	jw2X4B6Xh1ScY6AmlYlRjuB0AVnIYwDCbAaPSyX5QOzuU1a4laS+/M/F99uFWcz4gJuLzijObcB
	asyIy6fFhIUFmdza9EtagMVlrKu4D7qPO3aovsnFLo4p/DlWCB+jKYmjCR2EBdR1gbW8ATxlh73
	GWsxCQesgRtah5v1PLK/T4MI62aup+eCUZI8qeJoqS+CDPbxf3vphwbA8y/fUiAkGe6emUPvcKY
	IUmE06rcLbzGlFjFWfMPv2FHZT9gJBz9Hwyy4EDfvUfIkvT4zOQ/pgriyraGdRwTM5d8Dh/u8wy
	knATFV7MTqjp0jc8FjcGbV+uGgbe2TSF0ijda4QEa9fyUI4AEbVctWhN2ggEAKvrpNQDT3RKzkR
	quqom7PHiaM9gba1VFTEU+XSc28NOGA2JONCwqy5vRWvlzgrWEcrWYbHDedAua+1vedETg631S8
	Znwo8HvSHixCcSinp+wG5QdLWaLCMgkMlgzuGQzlDYM9icajYgM0hggguXGtJQJDus6lgvQyjTF
	iXouWIZbGvt0vOVjVX20cfb7/CYfr5+P6TzxlY04Npn2Maxs74toyl1M5lCTo9PbWrJiiWzS
X-Received: by 2002:a05:7301:192c:b0:382:75b5:e77 with SMTP id 5a478bee46e88-389f496166amr4397807eec.25.1797181653094;
        Sun, 13 Dec 2026 09:07:33 -0800 (PST)
Received: from nb-x1-03 ([181.94.226.15])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d76efsm21822260eec.17.2026.12.13.09.07.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 09:07:32 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Ram Vegesna <ram.vegesna@broadcom.com>
Cc: "Martin K. Petersen" <mkp@kernel.org>, "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
In-Reply-To: <2e2c18bf-6600-487c-a96e-f592340d3af1@gmail.com>
References: <2e2c18bf-6600-487c-a96e-f592340d3af1@gmail.com>
Subject: [PATCH 2/2] scsi: elx: efct: Pass the filled SGE count for Data-In
Date: Sun, 13 Dec 2026 14:07:22 -0300
Message-ID: <9bb686be-d2cb-4dd4-95d4-20d641635091@gmail.com>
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

efct_lio_queue_data_in() stops filling sgl[] once transferred_len
reaches cmd->data_length, but then passes curcnt, the number of mapped
segments in the current batch, to efct_scsi_send_rd_data() instead of
cnt, the number of entries it filled.

Target core can reduce data_length on underflow
(target_complete_cmd_with_length() -> target_set_cmd_data_length())
without shrinking the original scatterlist, and
efct_lio_queue_data_in() then DMA-maps that scatterlist in full. The
counts differ when the shortened transfer ends before the last mapped
segment in the batch. The unused sgl[] entries can hold zero or stale
values. In the failures seen here, efct_hw_io_add_sge() rejected zero
entries ("bad parameter ... addr=0 length=0", "add sge failed cnt=2
rc=-5") and the initiator got CHECK CONDITION, 08/00 LOGICAL UNIT
COMMUNICATION FAILURE.

Seen with an mhVTL tape library (TCMU backstores) exported through
efct: READ ELEMENT STATUS with a 64 KiB allocation length failed 40
times out of 40, and PERSISTENT RESERVE IN with an 8 KiB allocation
length failed as well. With this change both succeed (40/40 and
120/120), a variable-block tape read into a larger buffer returns the
expected residual, and 64 MiB writes and reads still verify. The same
commands through tcm_qla2xxx were never affected.

For a read sent in several phases, cnt equals curcnt on every phase
but the last, so only the final phase changes.

Fixes: 692e5d73a811 ("scsi: elx: efct: LIO backend interface routines")
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/scsi/elx/efct/efct_lio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/elx/efct/efct_lio.c b/drivers/scsi/elx/efct/efct_lio.c
index 67d686dd6f..64197d0559 100644
--- a/drivers/scsi/elx/efct/efct_lio.c
+++ b/drivers/scsi/elx/efct/efct_lio.c
@@ -523,7 +523,7 @@ efct_lio_queue_data_in(struct se_cmd *cmd)
 
 	efct_set_lio_io_state(io, EFCT_LIO_STATE_SCSI_SEND_RD_DATA);
 
-	return efct_scsi_send_rd_data(io, flags, sgl, curcnt, length,
+	return efct_scsi_send_rd_data(io, flags, sgl, cnt, length,
 				    efct_lio_datamove_done, NULL);
 }
 
-- 
2.55.0

