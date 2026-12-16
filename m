Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401492;
	b=GoQCSIstShn/gz+JrRMBka5TvRNbHtRT8b0bAR/kQXrX8mQM2JFA5kDf3/xIvNkgmxc7
	 KdQLEbjpu8hbA/UWU5+DHsZ0R1+GUONgzg3bqw9SeTcoXTdN6TqXOPRuKVluE248741S8
	 uDURTd6DtbRgGEh94O7lB252E9dBuh2snX2TPqusPHOczZe2LU6bwtYOip8aGgCxUVC2a
	 f7IpbI7eeEnHT9OLwguJW8A7bj4fpouS+B/A8ZGzRl4AyyHlYvPGEK20pkelKVcw5dErT
	 6/AqgybJFYM3vyReV5FwmK5LudOtmcoI97qBuoYr2uiq6ppCg0dx50EZ83qkiFjnvHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vixI6UXnYlLQIloIdzV+HZy/jlMLlyv5a2ybSUtRjWE=;
	b=ecSUImn++X/7sJbwcwmO1GUWguwbgl85YSyKOwnPuPPqKjFimtxiigpHIe3H5oaeIlG2
	 pOLN88Dpoq9yP6XCRHGdsGyMLhF5bMiwGoklMDQDECf6vEU7NJ59DJ1hV95b2LSxavRFA
	 fEelI85Fq62QnLdzaCRRtiUbCYrbEFh4/75jdT9WVV7zDvnJY9png6mQZUhviTMVQK3rC
	 tVZsNLTO/529wbBiVa7cg5TUc5eETkz7h+kuyy/STx09mlvPpaKnVDLbd2Cx1btnGxu63
	 RPq8PV8ryIxT0gmGMOaC9Zam4r/SiweHftKdvVYy26WmWE473Xb+oPSXsx/1qkFkZBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OFuOo/Mn";
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D275606A33D
	for <target-devel@vger.kernel.org>; Wed, 16 Dec 2026 06:11:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D275606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OFuOo/Mn
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1555677c88.1
        for <target-devel@vger.kernel.org>; Tue, 15 Dec 2026 22:11:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797401492; x=1798006292; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vixI6UXnYlLQIloIdzV+HZy/jlMLlyv5a2ybSUtRjWE=;
        b=OFuOo/MnU7p96MZnvsFlHspgBnF393e/Oopm2t04/BVaQuVv3+npcOkA7mht/Jz1yC
         M/x7v11U7b0kgztAoRRO4xIGx94wn3m5ic8QHEmxKSnCH2HZHsuRKsxGeIGsUyjkxKvQ
         QTSXIYLGC285wQ7GV6LiljIMCx2o/93maQSCA0f3LcBij7a8U2QUwt1TbhFlN6z2XXgh
         UeWtTI3ImUKMK/KtXw9tgzjOkU06PpoNe3JeXEPZ4hcl5J8UNjVq8rW2x3RnffRXE4Nl
         /8TJC7KEfgwJ9euax145Gc4y+3VYsIH5ZZxXC47ctaZsItbG+mgn/M8sn06GMrtMHN8z
         to6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401492; x=1798006292;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vixI6UXnYlLQIloIdzV+HZy/jlMLlyv5a2ybSUtRjWE=;
        b=V/ppbsqKJfWAKaxEmmP748g1WE6789WJGv4qG/N1Lqg6Ikwq0965x2AFdzrs8FpaPW
         XhBKudD3C4kOoD2kdm8WzOMHUWFIKtyX2WOJkt1EBZo8N1tmJprsiZ4FYNzfPuVQiO2D
         uR6wOJEghQe3uOvBLr6POYx9tOXw8uDxzbfnFyfKfQFUI+jjTKdDfiylCNxAbd8n+Fb0
         ZWrmBJ3f20lycuJBwgqY8ubqQ2/pEppG5H3nd2cDpbvcfjJsJvAWJ7uuNDSqXmaaPSeg
         c78c29oREy+ruvCPbj8JiiX/jwdyEZwZKKcUd7cx8M2975nje0CTbeWgYqLXx4qQeqic
         HM9g==
X-Forwarded-Encrypted: i=1; AL+hErF3Mx+lW7RCGoVYQk73TXUT4ocOD0D/XvozQwpar7UE7xCh+KEKu7ot30FZN/3pi1T82CIhCKCGd/8JAuY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJ4fDpqXmDhXXuVEeO3v6uN90yxlnbUYvrqP6t6mTSwh6yZp8M
	jAIK2Hpg6Yvrj8nOH5flbAi3+PIRDz2fQt3yVnSO6XNuK8msdcRdqhuu
X-Gm-Gg: AZFdTZfOI2N++mYMjM5SsZhXWITXxuH+WpN8Y/jgevrHktOrD9cfXq9b4XHJxbsyH44
	0+uC9clMDd+ElzZhLormdK0Gn/KJkartmV/j3VXq6CA8sfzGrjQrTPukm9NKONoI0W9OvmOTNRA
	U6uPyqKZAlD/aal62PvGNajdo18UkovA6NQ1TPksmNUoyeRt4LdRNpGezyD9afESvVT3cVCR2yd
	LJxwrSIJX3WdYx2T+D31trGOByhRuH8y9MUgeOzZ7TY7Hlr3G+mQ3jrVFvVojEsjDUaSXCLhALb
	HBKuMV+eUA3cOTvYlf5E6IZ+Sv5TBfYpbCfbv1tWKz+otyYLNOe1CfVcy+OhHwSVSPsbtppIxDS
	hfJcbg1cgmxpMFmwWO3ReQ2StEoCA7y/ljoJ4JUSQucE6JuNxeaXZ28tMrVr91/c0XvQ4YyqTWA
	2fSQlNKsfWnQNuvT/2Ke84G4bECH3iMqa8qQpeaLAWWtxzFoYx8mw07R+rJAip3nJQyHO44AyoF
	Pa5Q1XlpMSuJfiy2MaRFk7nYTDhS9D+ukJPnlEV8X0p7XDO9jOiNPvxmCgnHUgWwxOgXvZYiOQN
	k4itvgJNwNI0mamcFK3bQbCKt3cPxTZe0w5fRxTZERyugLl+0L1woxifo0J4jQu2wvD2V/utjUn
	iyXEBOw==
X-Received: by 2002:a05:701a:6948:10b0:1b5:f62f:962c with SMTP id a92af1059eb24-1b8ebfe48fdmr1199667c88.5.1797401491597;
        Tue, 15 Dec 2026 22:11:31 -0800 (PST)
Received: from Nidara (host86.190-225-170.telecom.net.ar. [190.225.170.86])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841bdb5csm8669802c88.9.2026.12.15.22.11.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:11:31 -0800 (PST)
From: Paulneja <paulnejaoff@gmail.com>
To: mst@redhat.com,
	Jason Wang <jasowangio@gmail.com>,
	Mike Christie <michael.christie@oracle.com>,
	mkp@kernel.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	Paulneja <paulnejaoff@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] scsi: target: reject malformed passthrough protection scatterlists
Date: Wed, 16 Dec 2026 03:11:03 -0300
Message-ID: <20261216061103.2950294-3-paulnejaoff@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216061103.2950294-1-paulnejaoff@gmail.com>
References: <20261216061103.2950294-1-paulnejaoff@gmail.com>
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

target_submit_prep() takes the protection scatterlist from the fabric
without checking it. sbc_dif_generate() and sbc_dif_verify() walk it in
tuples of 8 bytes and assume each entry holds whole tuples, and iblock
expects one tuple per protected block and silently builds a short
integrity payload otherwise. A fabric that forwards untrusted PI
buffers, like vhost-scsi, can make the target core touch memory past the
end of a scatterlist entry.

Once the CDB is parsed and cmd->prot_length is known, reject protection
scatterlists that split a tuple across entries or are shorter than
cmd->prot_length.

Found with the help of an LLM. Reproduced, and the fix tested, under
QEMU/KVM with KASAN. Details are in the cover letter.

Fixes: def2b339b422 ("target: Add protection SGLs to target_submit_cmd_map_sgls")
Cc: stable@vger.kernel.org
Signed-off-by: Paulneja <paulnejaoff@gmail.com>
---
 drivers/target/target_core_transport.c | 33 ++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/drivers/target/target_core_transport.c b/drivers/target/target_core_transport.c
index 4629c9343..42c9a79c2 100644
--- a/drivers/target/target_core_transport.c
+++ b/drivers/target/target_core_transport.c
@@ -1772,6 +1772,35 @@ int target_init_cmd(struct se_cmd *se_cmd, struct se_session *se_sess,
 }
 EXPORT_SYMBOL_GPL(target_init_cmd);
 
+/*
+ * sbc_dif_*() and the backends handle PI one tuple at a time. Check that a
+ * protection scatterlist from the fabric holds whole tuples and covers
+ * every protected block.
+ */
+static sense_reason_t
+target_check_prot_sgl(struct se_cmd *cmd, struct scatterlist *sgl,
+		      u32 sgl_count)
+{
+	u32 tuple_size = cmd->se_dev->prot_length;
+	struct scatterlist *sg;
+	u64 len = 0;
+	unsigned int i;
+
+	if (cmd->prot_type == TARGET_DIF_TYPE0_PROT || !tuple_size)
+		return 0;
+
+	for_each_sg(sgl, sg, sgl_count, i) {
+		if (sg->length % tuple_size)
+			return TCM_INVALID_CDB_FIELD;
+		len += sg->length;
+	}
+
+	if (len < cmd->prot_length)
+		return TCM_INVALID_CDB_FIELD;
+
+	return 0;
+}
+
 /**
  * target_submit_prep - prepare cmd for submission
  * @se_cmd: command descriptor to prep
@@ -1819,6 +1848,10 @@ int target_submit_prep(struct se_cmd *se_cmd, unsigned char *cdb,
 	 * if present.
 	 */
 	if (sgl_prot_count) {
+		rc = target_check_prot_sgl(se_cmd, sgl_prot, sgl_prot_count);
+		if (rc)
+			goto generic_fail;
+
 		se_cmd->t_prot_sg = sgl_prot;
 		se_cmd->t_prot_nents = sgl_prot_count;
 		se_cmd->se_cmd_flags |= SCF_PASSTHROUGH_PROT_SG_TO_MEM_NOALLOC;
