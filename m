Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235798;
	b=S0ZH5OrZJmX1yNvVgvZUY/S2BjnKzoJd4t92jnST4gd/MJTsOu1AMK+Bs9B3bCt4U/AG
	 mToqh7sPjYxsUFvfNqtsykZ4jYgWUC0m6Kmolz2mf9uuxrTLXe6pVdekpj1V/uGUu5gCy
	 g1TAy7MYQt663V8PHVev/fH7JabfpxLLxqLMpc4HzZ0E7IguM92NI/b0tL8mkzI0UIg1C
	 0l2Il3SFE7smwKkATy5IZX8wTJ8ZZAlNAqZDJi9JIs/jDFsDobZcg1ivhvBy0c8q41LB8
	 CtmfcFhI0SznFvqiTi9CJWNns5tOY3yyD4RlDlCXUeAijy4fqXXnX7IYWSvONMU3RUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=3zkc8tYKATp8UtFNKVxFokMEYKviTOfrXuRrBrxyB88=;
	b=dQKb1JiYEma1h978wdyJ2dM9pNB4hAhybqZ9biu7u3jvqZyw38SAEuv8LzfKqHRazUWU
	 6Y7HOpVrnatunq66hp5eup0An0WEQCXH8jG4v+0dWxWCoWmEGzZvvhepqOfdDuZ8r7yED
	 sXD19dO133J4YYoQEFVzCOzfgP9NF1z7xM3m/ttXK1vHzKNILKrhzLSCE//1wOnx7gL3S
	 UBoJ54sDiDXeUrL7+iRtRCDF6FChZtBWWXg2BhqdTTBkexvF3zUFphb1GtRZ+s/vjoLec
	 nsOtlucJ7xywcOkUPKortn8wN+vcEvFKjAMrD8jkFU7mdjTLPy3FTMJLCdnyppVBTHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WQmdl0Mk;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDF6606A31A
	for <target-devel@vger.kernel.org>; Fri, 25 Dec 2026 21:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEDF6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WQmdl0Mk
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38ab58f2d41so8594275eec.0
        for <target-devel@vger.kernel.org>; Fri, 25 Dec 2026 13:56:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798235797; x=1798840597; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3zkc8tYKATp8UtFNKVxFokMEYKviTOfrXuRrBrxyB88=;
        b=WQmdl0MkTJWnd4m2xKPMhc//dGctl1EiZzjbiY2Mo1oqOmpl6ExfHySZ+R2yvhlY1t
         LjFYvhCS5q8DTK2LRP7yJNsfwxPB/9tBYudErWNggSl/TxxC+6HrniHrmq0CemEDER8J
         Q2QxcQeUwNkLdpe7VRckp3S5M2HqmVFqGTrCoKS8uDEZ8Q1tjAVGeM6Qvj4kcs7TjdY9
         hXvzgl6Thme9PiuKKkTI8d/N6BS3gKHAa2yt1kbGmE1gNWVuytDSEI+oKu5arwzUxVNK
         QNQ2BX9+bOohzd3FntZcWqIu2i86qJ8jDxPrjJzpq0JCT9WXfY6RFlVDNkiV3DgCgbnj
         GDfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798235797; x=1798840597;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3zkc8tYKATp8UtFNKVxFokMEYKviTOfrXuRrBrxyB88=;
        b=claunAkkb2O5h6BOxtFJNlLVTsiwzpXywhM5TyOEXMqWeNlNj2AARVStZ7O2I/SQo+
         Np3jaP5zR84F/hZ+0hFZ41NsKeDg7xMFWC5CWM3A9uVFep1i1+ubcTLyk1bBmUq00Qhk
         loIJvuVK6al8Chpz9ZWOOQxck6w+ptraHtxKkOMruCKzOV5WiQXYZEJ1Lhodky1p+TVA
         TxywP9VzuzqH6yjQyZaimDwHOcxusU6IklxGD6EfAttpFzVmqt1vqGF0pQ+iGW/mGCCv
         Mp4COMMJaxLGONmMq4rxxqUzgFMtKW4lTYE0BBW1BGq8cuF49YFFiIv+0ee9ht6PJJuD
         sOlA==
X-Gm-Message-State: AB4q+uGgVFz3Rf3Uu2+/YRMe0r32jkhoCRua9G0koxX7vNQeQ6HYXICl
	Ntr2wnknPFB/JYVAVtwujXMOwwfRl3PQOEM7MxKOGg1B3bvrY+e6Yt9rfW6k9Acj
X-Gm-Gg: AZFdTZclMzGGk3gY53lu3GIDIx33QN/Ggi2+yA3U5JDVkGCyEnxFwF5hd3NBpdxInMm
	gEau8A0YG6VQip8d4FG86UCEPIgxsXAJJpleTxl5YBV4hBLB4bYf89/Lh7UGC1HDe55AUsQ6JKZ
	sIIpQ649h3PH1wdVys8QyopHb46I9mRW2txWYVtNGFFs0uqCpat37ufGbHPNO9UFFw0YUd/Ucbw
	6SGWKgiQC3CXb9aKkNJNy2Z17vmjk+5816KARXv/m5iys6P42zl0mFhZux+wtOTppufjl6XpVqU
	uYoVwLuSF3CXYunFUzw3IQxq05BYaQQkTObwE6A0byU2pShe0S0E9Gp5KKVYmcxwvGCsb0jI/tj
	rHtTn+NIotSy+bZnUjujuF5w2HnOG4y+giYaZ5Bv53QVZyU0BIBX8GLDLSOGh12YMEPed3un6p/
	5OyizpoqP8GVguOfjODkDzfv8q77pdguR7O6huPnly1tHnr821DtimuJVX0Rg60QPJVOFNv/T38
	Qb93YffDd7VaZl2aCFxGTqUa6VCh2S5P/RKL83YfZb/O3uwC1E1JFUwgMArFD4IpXNQe6hSBzKw
	Dj69byuAa2Cp0X1Mh45ztpiFdHpgqWN3VEIZ1pTc+pS7qJtKPfukuqnss1JPtXEddUORXcWLSPh
	H0ZLDNrJ4sqmggwFc8XTL8R1bX+CWmJAert213Q==
X-Received: by 2002:a05:701a:cb89:10b0:190:da74:2c89 with SMTP id a92af1059eb24-1c9b7132fa4mr11747844c88.21.1798235796854;
        Fri, 25 Dec 2026 13:56:36 -0800 (PST)
Received: from nb-x1-03 ([181.94.226.15])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm59581821c88.12.2026.12.25.13.56.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:56:36 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/4] scsi: target: core: Write Exclusive and TransportID fixes
Date: Fri, 25 Dec 2026 18:55:35 -0300
Message-ID: <fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com>
In-Reply-To: <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com>
References: <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com>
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
(registered). The direction comes from the fabric. Tested on an iSCSI
fileio LUN with emulate_tpws=1: from a non-holder, WRITE SAME with
UNMAP=1 and no data-out discards the holder's blocks if the non-holder
is not registered, and WRITE SAME sent with a data-in buffer discards
(UNMAP=1) or zeroes (UNMAP=0) them whether it is registered or not.

Patch 1 lets only DMA_FROM_DEVICE commands that the switch leaves
undecided through, for both kinds of non-holder, plus READ and the
read-only SERVICE ACTION IN(16) actions when they transfer nothing,
and keeps the explicit PR OUT conflicts. Patch 2 rejects WRITE SAME,
and UNMAP with a parameter list, without a data-out buffer. Patch 3
allows VERIFY and START STOP UNIT (START=1, POWER CONDITION 0h) for the
SBC emulation. Patch 4 validates the ISID in iSCSI TransportIDs.

Changes since v2 [1] (all from Sashiko's review of v2):
- Patch 1: iSCSI clears the R bit when the expected data transfer
  length is 0, so a zero-length READ or READ CAPACITY(16) arrives as
  DMA_NONE; v2 gave it RESERVATION CONFLICT from unregistered
  non-holders, which stock lets through. It is accepted again, from
  registered non-holders too, but only for those opcodes and only with
  no data transferred, since fileio and ramdisk execute a READ in any
  other direction as a write.
- Patch 2: the UNMAP check moves from sbc_execute_unmap() to
  sbc_parse_cdb(). In v2 it came after the data_length == 0 early
  return, so UNMAP with a non-zero PARAMETER LIST LENGTH and no data-out
  still completed with GOOD without unmapping; at parse time it also
  runs before core allocates or clears the buffer. The changelog no
  longer says that core clears only the first scatterlist entry, which
  1ecb732b4524 ("scsi: target: Clear all control read scatterlist
  entries") changed.
- Patch 4: Fixes: c66ac9db8d4a; <linux/ctype.h> is no longer needed.

Related: Sujal Tuladhar's "scsi: target: core: Reject a data buffer
with no data direction" [3] rejects, for every command, a data buffer
whose direction is neither DMA_TO_DEVICE nor DMA_FROM_DEVICE, unless
core sizes the command itself (TARGET_SCF_UNKNOWN_SIZE, as the USB
gadget does). This series covers what that leaves: no data buffer at
all (DMA_NONE with length 0, which is what iSCSI sends with no R/W
bit), and a data-in buffer on WRITE SAME and UNMAP. The two are
independent and apply in either order; a WRITE SAME with a DMA_NONE
or bidirectional buffer is rejected by both with the same sense. Neither
direction check rejects the USB gadget's DMA_NONE, unknown-size VERIFY
and SYNCHRONIZE CACHE (checked with tcm_loop changed to submit them that
way); reservation checks still apply to them as to any no-data command.

Tested on v6.12.113 with the series ported, with and without [3]:
iSCSI with two initiators and tcm_loop with two targets, the probes
above and the zero-length reads, UNMAP with a data-in buffer and with
no data-out, the no-data matrix for types 1/3/5/6/7/8, the TransportID
cases, and the PR suites from [2] unchanged. drivers/target builds with
W=1 and no new warnings after each patch.

Patch 1 conflicts with the nexus registration series [2] in
core_scsi3_pr_seq_non_holder(): with both applied, keep [2]'s
registered_nexus declaration (adding read_cdb next to other_cdb) and
its lazy lookup before the "if (reg_only || all_reg)" check.

[1] v2: https://lore.kernel.org/all/5813530f-317e-4164-b85d-9e03d36290b3@gmail.com/
    v1: https://lore.kernel.org/all/3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com/
[2] https://lore.kernel.org/all/362d9b46-7a57-41e6-baf8-d281479beced@gmail.com/
[3] https://lore.kernel.org/all/20261218123026.88326-1-sujaltuladhar1231@gmail.com/

Ciro Iriarte (4):
  scsi: target: core: Only let reads pass a Write Exclusive reservation
  scsi: target: core: Reject WRITE SAME and UNMAP without a data-out
    buffer
  scsi: target: core: Allow VERIFY and START STOP UNIT from non-holders
  scsi: target: core: Reject malformed ISIDs in iSCSI TransportIDs

 drivers/target/target_core_fabric_lib.c |  57 ++++-------
 drivers/target/target_core_internal.h   |   2 +-
 drivers/target/target_core_pr.c         | 121 +++++++++++++-----------
 drivers/target/target_core_sbc.c        |  20 ++++
 4 files changed, 107 insertions(+), 93 deletions(-)

-- 
2.55.0

