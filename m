Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934622;
	b=Cx+f0x6cTbTI8BJ73afmU5AhFXvV0q1Nwn1tLQN35lhoZHvgMji32CUn3iASCFZNIStk
	 jWzuC4TMqdrDDtsqB6d3DsSp3Efmi8hOzeK9ND6Ut+/Yl25ausBsANFLFsALNaMLzCvB4
	 Q7abrRGZVckmEoq6Mo0w1oMpPqaRavBifNdRPADgGQU39RKnLLi23LZkN/1SV1LGy+wer
	 d5hhSTnIOFymY5gpQUHfRV8+KxEfa15B0I79KNEIZ7uS/2UdqSotbZIhz/KIXhzA9EfjC
	 n6MZBmzQguY8kcQOlpfmp/Q4gIYmhfM1B091+cHiT0pIo30Zl/IM7s+N67NPUaoqliQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tOCuSEYL3iyqSBzDy0i8yb2zVps00mRC7Z6J2Ti7mVM=;
	b=W7cBffPfl1LCPk1IV62h9wC0WKIf2g58tkYM79YLlspQju0rHjlBP3oT6exmKpYrzQxQ
	 Mlpd0OgnT/ZW3j/54dGcbddfO+02Scr/oNh0SahB4iPYGIp9YiC3LfjSZJqdPrvHr7mDc
	 SHE9ninc/HchHsuoY6fVrIE+JxckZiyvZbETDAAMuaDMACJRf2zPTk3eRAheS67/sOkFg
	 3V6mfBLfWZUbmAuIJeE79VTs8AafUnLRN6ysQbEaOQr1y/0QZut3psRR9lc4xSqDBkErf
	 Q1qFZiCRWu3DTYXsCrn8uJqVRcSWajnaGncLDVrCISso3D0SMbJMEZV3JqRF8sfIswQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0MYfdw0;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E24606A31A
	for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 10:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39E24606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0MYfdw0
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so471701c88.0
        for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 02:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797934621; x=1798539421; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tOCuSEYL3iyqSBzDy0i8yb2zVps00mRC7Z6J2Ti7mVM=;
        b=e0MYfdw0cMGWqAgbC5HfAQqYRtTyZ3VEemr4vrU7m+ncMtgCSrr4ZHevNZ69ZB9+8R
         Abu6HWWdEMpT3BRTjbnEZ3eETVi5NOd8gODt3fxtNHdhwqJkIR1hG2hLWzQSFB5WPg3s
         1g0t7sfvsT3XsbLu7mERuiZSqRzJuvwN27B7hBDfyjHdiqkSt6XSN4IRsC0RicXhEz09
         S0hBlmQRJNZZXMiC3DC3amKKQeRy7QSgMFT3TQd4ayFumNCp4N2DhvfnT9+IppxfzYZJ
         DAh3DPm61fAk4x3ejFSb37WGQ787uP97e8b14LNZi3zOas/wMBylJxaHV2LsaKY24rje
         GE3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934621; x=1798539421;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tOCuSEYL3iyqSBzDy0i8yb2zVps00mRC7Z6J2Ti7mVM=;
        b=zlsaoo+4m8Z4IVecHeYjl2TifsMIrsvFn6um1XOFAGk1gy9XlVg/+7Dv9yNAEKifV4
         yjiT2lBC26CVuN6kpaw1zbjpNJtzpAzRPR/Tpp7rgypDQF2PFGStbfHbx3cnqR37KKoH
         6p5ViV4QlmR0cQVs54OZo06bxbSTLhiRZTmPlVncI4Iaxqw2sOEQIs1KTRf/6mK3Rj5W
         7yNbsbNSJNXqhBhGo5ZMLz8aNlFAw8I5v5Uq1D3cScHhNXJ0OuMMeVjKiX5EhUiLxLDi
         RJZipYxK4G4J85KW3EjsFCeorP68Z5EkUsMcH7ZIRSIdIjaUGfzUSCUHTx/inOJ5Zc3Q
         8g7Q==
X-Forwarded-Encrypted: i=1; AL+hErH/ooit9vQzPaI8p6P62TFWinQqVKIj72/ld/iJx2JQaLKTL93mHe1QNnwOpG1DCKwP7mbslSCPk+Y79+E=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4d5C3+GUegcyjkl+JQBZscupmvaPrlpAz7YjVSIxGAjM7YMwG
	uoEb4fnOM+RZFrWnVAB6Asebd3m8xPMpYl2APmWyTS9gPnnmVgnTOtuWpiO4ANqQ+wo=
X-Gm-Gg: AZFdTZdTD/tsTJzTI2A5GY8v2SRuyIxdyNvZ8pWjvqpla3BLIJvzpt+NDkVMuWNPi4V
	n0jc8aWCkA82LW0X9BxKgzDAUF3An7CTD/etVco23OMDTLbYl3o8q8CMFpjzlGC2D8tqnnX1KMF
	L2dA9JRi+dkiCEACtn34yz86erLg0CoFjdBXzX/P6X251SE65rREU/ZJFEzuRujEXA3TVvaaiC2
	JqgWQaArVOJFd72U0oUYmgoIGtcNIgRJhQmvZ7Y5zol/fQe0rgaghAnaU1bklpKpHUXGShQT6xv
	TyTeJL4fPU5f+TysiFH7xVW9jJi7GvNX6RIVdTxa0P/Bczu5uGMbKoitZt9mROftBJaxl/vRkn+
	uEJhIedp+maWt89ITYD63ynyXM1Mfa6d1rH57yua8cSPLyGDzALcj00SmpH1I8CQyS3cDlSEeGc
	hij+F+nXye7N+nAiXZEIUqVsE1sfVYqTC6akF4Ee/hDmhswtbk18yl+TmgS8LwtkpkYnK9HtBCk
	+2TkAtxS6YcNM1WblkD3eZE8KIsNbF+WUHLSQRcablOCoKo2s4p3NlZEku7pIANp6XcqJDh2YX5
	LO08z96n1SYZo+eQ54tXI1G/qG5boY/5ZCCwAQ1/DpN+gRRQp2sLHj7HCc0Klw6ab6q41/E7ZcW
	8CRb5cMFuJOyjUtzXX4UpnZil5Ht2HhPEhz+NVmAMrW/vwY3h5aMa8poj8+98pShahMfFMtI21U
	+LIv+KqZT9hHkrpvSEwMM6iw9YywGayg/y5ymApIulaTTAEDDJvC8q5VNVb8SsCM/a
X-Received: by 2002:a05:701b:4506:20b0:1b7:7c3d:5521 with SMTP id a92af1059eb24-1c9b7f9c489mr1489568c88.15.1797934621206;
        Tue, 22 Dec 2026 02:17:01 -0800 (PST)
Received: from end ([113.199.229.131])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm34218755c88.10.2026.12.22.02.16.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 02:17:00 -0800 (PST)
From: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH 0/2] scsi: target: Don't let the initiator's EDTL trigger allocation warnings
Date: Tue, 22 Dec 2026 16:01:50 +0545
Message-ID: <20261222101652.24000-1-sujaltuladhar1231@gmail.com>
X-Mailer: git-send-email 2.54.0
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

A logged-in iSCSI initiator chooses the Expected Data Transfer Length.
For CDBs with a 32-bit allocation length, such as REPORT LUNS and
RECEIVE COPY RESULTS, and for unsupported opcodes, nothing limits it
before the target allocates for the command. With an EDTL close to
4 GiB two allocations are larger than kmalloc() can provide, and both
warn: the iovec array in iscsit_allocate_iovecs() when the PDU arrives,
and the scatterlist array in target_alloc_sgl() when the command runs.
On a system with panic_on_warn, one PDU crashes the target.

Patch 1 passes __GFP_NOWARN in target_alloc_sgl(), as nvmet-tcp does;
the failed allocation is already handled. Patch 2 caps the iovec array
at what one PDU's data segment can use.

Tested on 7.4-rc7 in a KASAN VM with panic_on_warn=1:
- unpatched, one REPORT LUNS with an EDTL of 0xF0000000 warns in
  ___kmalloc_large_node() and panics the kernel;
- patched, REPORT LUNS, RECEIVE COPY RESULTS, an unsupported opcode and
  WRITE(10) with EDTLs of 0x40000000, 0xF0000000 and 0xFFFFFFFF complete
  with CHECK CONDITION, or normally with a residual, and nothing warns;
- 1 MiB writes with Data-Out segments of 511 to 262144 bytes, and
  48 MiB writes with segments of 7777 bytes, 1 MB and 16 MiB, read
  back unchanged.

The problem was found with Claude, an AI coding assistant, while fuzzing
the iSCSI target with a raw initiator. It also helped write the fixes.

Sujal Tuladhar (2):
  scsi: target: core: Don't warn on initiator-sized data buffer
    allocations
  scsi: target: iscsi: Don't size the iovec array from the EDTL

 drivers/target/iscsi/iscsi_target.c    | 9 +++++++++
 drivers/target/target_core_transport.c | 2 +-
 2 files changed, 10 insertions(+), 1 deletion(-)

-- 
2.54.0 (Apple Git-157)

