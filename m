Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934628;
	b=J7GNAaElipsiC1/v8bxEwjwcOzPql76AWhevg+X1sT/t/GiPSz47ugC/mdIrMbs6UATc
	 WcBa/5EHBrMIzkWBpS3uTFOmn+ILFFwJmqOw38pAsOKF/iDeyXt444nm5nGiu7Uhf/JAz
	 SDmmrZ/EkEqcOrEDd94V6eFBrCUxELkKflRwq6qW719qEgKvOHPS0rDGgPFY/BNh3qOMt
	 20Tmayb/afh8obGHfvfXftQ/6vrDFnBXK5GGpLgbORbhZRT3DgG09Oyu9HLLY0KSxycCK
	 lKZmbqTvRT6Dno3C64gfNg0y4c3a5kaeFtgB6iTuHZfG6/A2jl1/pjJnRxfJSVV/OBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=boBwVZRnrtFLc9RIatFiqb93ma33tk7le9e+gN/rLeI=;
	b=Hgx4rEPTR0V3xCbQii/9NNjOUTGUwXTqukyiiklLNM12gCTKpFBV2MYy252O3umf6pUx
	 TrxEOXgs/GgsQQDGHqKd3Mhcr5HOaxE4uTRFFteMTdAp6bUiGicJgfZy7y7Yp1cQWLl2g
	 QqT+3FKSbYo5GVcHBqvT+06L2LHfnglQw1O9VrJeMDZL19y44M4TFECovrhOstNciKA2Q
	 xjxlHXdVjku4QHnEH2KChMOmzMEAktgqjcvgCHLkDfbQhEAjxxbFkpzjggSQGHug+dBAQ
	 oWVM2TQL5hSo4kMMnUT+ztBfvKEQ5QfwWCg+qafx2gMj8KeIOl9+SP8qX39UQxtp5Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ESFFcy0X;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49951606A31A
	for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 10:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49951606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ESFFcy0X
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33fb4680717so1577154eec.1
        for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 02:17:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797934627; x=1798539427; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=boBwVZRnrtFLc9RIatFiqb93ma33tk7le9e+gN/rLeI=;
        b=ESFFcy0Xnipyo6+Z85H3l7tqxz8/HB98owzAC6F0eDrdgBB3hd5/83WJLqjo9ZF2P0
         ATHtujDViULl3VodkR1Fj2b1t6vsG1ogxWtC0yfvI47mo1q5TbwPgyGK0duZ3XQ9LDFX
         KVJU2gnYn2EL/i5OU8NJXVrlbLUcZyqkpRC1pRNkTmQDoDUUL1A8RYK1o+0cPRwSv/kh
         VQVPp4n35mZTE9B8Q7Gym0q158DdZN5j9qvbKfzDuCvEUmV2rRQGzkesZ4FvdNJi7Az/
         HlvGnwKKLh+s5Pywg5eE3EWkD8K2ZvaiFsRvJIibVW9U4DFhTWyJilhVJrmrvBPp3N5J
         7d8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934627; x=1798539427;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=boBwVZRnrtFLc9RIatFiqb93ma33tk7le9e+gN/rLeI=;
        b=YvRdtROGM/t33pdetOUo/htuP+M9TQ6hoYEhy+vdEP9tcCd89amSgbj9RI2oF6CQ9D
         DfOISy+NGmrcApm4bIs1l0Ss5NVcR4zcl6qoziLjXDTe9pUyk2kGOUl0tE3CJfylzgce
         V/wYT6q5GJOyuUBHJwXjeAdRu/15MreFnEs5/Otnl+VTiakCDOUdWZAITf0PSEZqw9F5
         v1vyKXUcTR+Zs+g1cqNi70EsgFktUH93cOqHYUv05kjWxcfvplbqigQJ5avxu+qegzsE
         fPmJlWFik0RF1PHzVPhheaaOXPhNQl98fds2PPRSkxbAC8gviuW5NMyed8zqQKflJWco
         vyyg==
X-Forwarded-Encrypted: i=1; AL+hErHvUmLTCPtHCZtSzFJS7SlQqFZw8yspVfaYxJMHFrQv4/DWmhcgDv0YoCSo5WoquEzLmUKhXcBq6c45KB4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHYbhGL56gLT2GiXVFrymPyluHry9TMBGIqY1Lu4IZ4aBsMjyL
	KqUjder0ZP6rW+hy7PHArSo7IyBVCd2UfOfFzGL2OOLm7O9qrfPrOVgng0vpxT3HENA=
X-Gm-Gg: AZFdTZfVthQTbNlJnSPCcER7Ju1vzho/nOx3sc+sqAx8IHoIxf1Kyd/Vh4hleolTdNB
	0JEpBXWhOIOlgyKOCZ4Sad8BXNnDb6oPgZSc1xVMcCg0OhRc6s2nMGS6lRFfHjrgt/XspVqQ9q4
	z59mal//mhrJU9hY99xNiCOvkjjldeX8hdecJmaR7PWYVaBiJqkw5LQ2SmhCsf6U3aNXIDvsvHe
	iOLrg9lqkT19ZsYpHHG+rZ9SxR7M56jN8OvwiywcM/mByilnMXmCMMa5xmkdkMFbyGg5313iSin
	/MD3x18nnx8EafjiwRIaJ9/jZShhOEvF0kvVuVT/jKE0IZPQ53phBUwNlDC+R3CU2Yx7wTyzjOJ
	nYMa3hVw9L+P9Nxp6lQj2SHzWqdaXRo8o4/wEoH0AtT4F52or0PdzUVe6q1dfhf5E4IgqGDfVOD
	rIZSNhfRJy+0veeYlFI7ERG8JGQLG/IvEWgiBznK/u9En9ugm93hruWNAwy2m8oewy5QrO7gNPf
	dSNtw5rUgb7PEULk/SLP//s/vA5M7RDqmTTkfbDc9MR6D+ENqmUl7wXwk5swBVaw8RTd7S2EDf3
	wBu3vF0+yUTubhfto5i/UdmxgtNM8WlFH7uPrgZA95lnnpc3w+9759kXLaUy3kkdnPrhahzk+Ha
	Eq3BEKE8bSyItFgG90cO7KH0GWcYJBiostrw98WGom9PnIeaxaz8bAsdZ7nFOIX7hTvjpcTc0Kw
	maIpZOVl0lHr0ab3u4nYfByHFEc6DLoWmr8cUzqpCmg62a9QCysbdptfO3zI2MzM9U
X-Received: by 2002:a05:7300:6115:b0:38a:4c47:fecc with SMTP id 5a478bee46e88-38b2790c569mr2194468eec.14.1797934627024;
        Tue, 22 Dec 2026 02:17:07 -0800 (PST)
Received: from end ([113.199.229.131])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm34218755c88.10.2026.12.22.02.17.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 02:17:06 -0800 (PST)
From: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH 2/2] scsi: target: iscsi: Don't size the iovec array from the EDTL
Date: Tue, 22 Dec 2026 16:01:52 +0545
Message-ID: <20261222101652.24000-3-sujaltuladhar1231@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222101652.24000-1-sujaltuladhar1231@gmail.com>
References: <20261222101652.24000-1-sujaltuladhar1231@gmail.com>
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

iscsit_allocate_iovecs() allocates one kvec for every page of the
command's data_length when the SCSI Command PDU arrives. data_length is
the Expected Data Transfer Length from the initiator. If the CDB is not
supported, nothing compares it with the CDB, and CDBs with a 32-bit
allocation length such as REPORT LUNS accept it as it is. With an EDTL
close to 4 GiB the array needs about 16 MiB, kmalloc() refuses it and
warns:

  WARNING: mm/slub.c:5459 at ___kmalloc_large_node+0x120/0x140
  Call trace:
   ___kmalloc_large_node+0x120/0x140
   __kmalloc_noprof+0x338/0x448
   iscsit_get_rx_pdu+0xb60/0x299c
   iscsi_target_rx_thread+0x110/0x260

The target then rejects the PDU and drops the connection. On a system
with panic_on_warn a single PDU from a logged-in initiator crashes it.
The previous patch covers the data buffer that target core allocates
later for the same commands; this one covers the iovec array, which is
allocated first.

The array is only used to map the data segment of one PDU at a time, and
a data segment is never longer than ISCSI_MAX_MAX_RECV_SEG_LEN, the
largest value of the 24-bit DataSegmentLength field. Cap the array at
that many pages, plus one for a segment that starts in the middle of a
page. Commands smaller than that get the same array as
before.

The problem was found with Claude, an AI coding assistant, while fuzzing
the iSCSI target with a raw initiator. It also helped write the fix and
this changelog.

Fixes: f80e8ed39514 ("iscsi-target: Fix iov_count calculation bug in iscsit_allocate_iovecs")
Cc: stable@vger.kernel.org
Signed-off-by: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
---
 drivers/target/iscsi/iscsi_target.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 2b4956f46c13..b4a54e56ca68 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -980,6 +980,15 @@ static int iscsit_allocate_iovecs(struct iscsit_cmd *cmd)
 {
 	u32 iov_count = max(1UL, DIV_ROUND_UP(cmd->se_cmd.data_length, PAGE_SIZE));
 
+	/*
+	 * The iovecs map the data segment of one PDU at a time, and a data
+	 * segment is at most ISCSI_MAX_MAX_RECV_SEG_LEN bytes long. data_length
+	 * is the initiator's Expected Data Transfer Length and can be just under
+	 * 4 GiB, so don't size the array from it alone. The extra entry is for
+	 * a segment that does not start on a page boundary.
+	 */
+	iov_count = min_t(u32, iov_count,
+			  DIV_ROUND_UP(ISCSI_MAX_MAX_RECV_SEG_LEN, PAGE_SIZE) + 1);
 	iov_count += ISCSI_IOV_DATA_BUFFER;
 	cmd->iov_data = kzalloc_objs(*cmd->iov_data, iov_count);
 	if (!cmd->iov_data)
-- 
2.54.0 (Apple Git-157)

