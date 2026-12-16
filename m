Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437161;
	b=5kbd2JDvwQ1ASsM6+3Sfn2+sJmozgDh1qfxsFMxiyPQnf+4M9B6XPjGU6hx/op/d+++C
	 iS5xm7iXE8Kr7ifOPPH4I+3JHiPDmL54RoUtL4Cql/qmZmkBB9CCnrVN6xPVo1BtG8LFG
	 a1nGKEzp2TAo/vyuNQFh63gO/9ZzsFimvFjjgelTwK0FaYTbn/G3D0ZuusLLJPqQt3ql0
	 kv3vMWnbZF7hHQmekyTnm3CPHJNWzobUo4wHuJgonQD0tnoquPuXSFEA4o4kqrh0R+3NJ
	 5WmNDSd2U8xI07QjgOWX64ic2CHEXdr4lenC+5ZSH8jyXvh0tuz/C2/UU6Rd47shS+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Dj8kcccyAyrC3jmQPBRVH/b6MxyG6yvdt2SAzVRN/8A=;
	b=dg2xSXFzBBunLRkr8ZFFSarz1tKjC8uliNm/rZx8WI6ciE9+N9nuyMKRh6FbCheF7YxN
	 e/t5C9E6moSYpep6ivf5N4A5yfGYY0WT8VsVJ43JGu7nAVIJtXxLscS1Bk7wkDbFGg8dW
	 8EemdGbRrr6Eo+XjSs/wCG16BfCkMTOzHlDA6LNbS0MCtqWguzpoHFfk9wHAMfwJQa0xS
	 W/ajAjU0jOzwVwPdXIYne5F74aK/MpRvfZk9MV2F6Ocad9zAZECowR/S58EwAAmBELRtF
	 MNY7jXcgS9zYJ7Y2LCuQUYE9wYM7+98GGpegMQsKsM6+N4/BcWZjSFD1K3jPeOubOfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ufo6gFbF;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E52C606A321
	for <target-devel@vger.kernel.org>; Wed, 16 Dec 2026 16:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E52C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ufo6gFbF
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d60183f9so2281799c88.1
        for <target-devel@vger.kernel.org>; Wed, 16 Dec 2026 08:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437160; x=1798041960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dj8kcccyAyrC3jmQPBRVH/b6MxyG6yvdt2SAzVRN/8A=;
        b=ufo6gFbFb3qV68Amidju1v3LSHGJrgv57zaTN9ssiUegvAnleFDj3UROFosLvfWoEA
         jMj05b7wq3Fa8oUy7/fL0sVARaEVxwS0YlyxvYu8GrEeP/IrcTE+IGHeHEZpdQr4yYfv
         cHWJGu35xwdbModO/EWT8iDUJ6qDLJj2Q4QzdpPvX+cnKKR7wt0VzRyxEeMGwr7gD6Uz
         RZeQ615rKxU/Lzhnow1++meCyqr562g6jbOu2FLtnj1H/zrsfnkRSr+JmBDhWFZjoD19
         LHuNAESUOYegR5JlI3BoU9edp2ZFoju4dVe/aFW/PeoIpRAgGvdTYn4vWIMBIL8EdezD
         WxOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437160; x=1798041960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dj8kcccyAyrC3jmQPBRVH/b6MxyG6yvdt2SAzVRN/8A=;
        b=Fx+g8K8idjvbIwM3XBn2Z5EwSMbA0rF2HT5XJqAzjMj34N+0PMhux7t1j8Oe3gETVq
         PWJ5/GdfqApbVd2zSLTW8d8W1WbBkbsLLt12XyNDxCcLsrz3a8pWswvuD3x9NL92dEmN
         O9pZC0G3A67rwV5V90VEv1lZVqjPA7ieEAnwJ/klQt9cNIw2TnOAR69X5WrY7rvXKaIQ
         41ktff0bKQhp0URxQXdWeq4DTmw/NfuWVY0buoAyJ7/y+rzBLz2He/xa1xoOWVRrTtE1
         7kqspczASmfHKHeFCAOTBWazguIE8W4rjHRkL7pBQnNNszJuDn2KIdSBUq2WqkQO5VlM
         gkdw==
X-Forwarded-Encrypted: i=1; AL+hErGO+qMhnWlOp6/QxPFvwddn71I8qWVHHFbnpCPuRBJ/6s29nuFo0+dYLOLmLLsa1dIrGP21rUacUJl2V+o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHthv59iigD4PybgBOUwnEoAEuPPd8mejXz1aCtTCTKkamnXX/8
	GVyzumTNxm+xYjcLqt+E8kTY/sxqTgy4a/dv6T7n3yg6xkJtL6uH6b44
X-Gm-Gg: AZFdTZdRP5JQs2Q4/dIzGT2SGdtLMEZsoEXosQ2t75Y92VOZzX82i4QUTV9sSQpiJxf
	Q1awCo5ZhP1gq56cVQCr69aQe7cblZrn9o5qKsbZJmyZBZ+BIboorSnK/tKT4jzQXWtubYGUZ/z
	W6OVswkLg24KSNiQHUMsHmlm0PAskCULvLEbt7M1HUdrAOg0j8Mc+0RZ4vTvhtIc5+aGyPp5FCm
	FW5kgCAH4YewjfbpcKHwJdPA/L/tjbtcdUsKoUVy4ycM+/haEb5zNZkyj9z3fTQGWZidPtnvMzt
	Cq1QgvF1jI9YfGGb5VuCIqA9b8qK4hO6gft/CeOAWX4hJuYDPSQyx2+yS/D3n7Lafkaqu7KNTz2
	jYciB+jQMNCE61uzfWbOTOPf+HqV2lrKw4g1iTaLUAL4VR+P35NRwdbSvFmHpQ6dthObfBOpWO2
	X4KMiXD7uA4dZph8eqGbUJZKIOe0pEuL0vY+ECgVCmZ4yUbjUTvai6t6EMCpkQfOStDzBolasZB
	7Ou2ml4p876oT1eByG16tVQaoTK+Xwk93L/9h/tCtYjo23xv8KsUgNQ4pD1SgdfmPfE8ZM4PpOO
	C+3s2IrUwhCOTumMAbhpPiAteWEV+BdumOQNE639trFNMc0lY3E7ZlXZ+EAZq0SaeLu+0H1WzJO
	pXTnIA7xs0s4EjYg0LV5OMKKicGzJKJ+m9oU=
X-Received: by 2002:a05:7022:b14b:20b0:1b6:2c3a:ad13 with SMTP id a92af1059eb24-1b858f4cedfmr3142152c88.12.1797437159590;
        Wed, 16 Dec 2026 08:05:59 -0800 (PST)
Received: from localhost.localdomain (host86.190-225-170.telecom.net.ar. [190.225.170.86])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm11572203c88.2.2026.12.16.08.05.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 08:05:59 -0800 (PST)
From: Paulneja <paulnejaoff@gmail.com>
To: mst@redhat.com,
	jasowangio@gmail.com,
	michael.christie@oracle.com,
	mkp@kernel.org
Cc: pbonzini@redhat.com,
	stefanha@redhat.com,
	eperezma@redhat.com,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	Paulneja <paulnejaoff@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] scsi: target: reject malformed passthrough protection scatterlists
Date: Wed, 16 Dec 2026 13:05:33 -0300
Message-ID: <20261216160533.26497-3-paulnejaoff@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216160533.26497-1-paulnejaoff@gmail.com>
References: <20261216160533.26497-1-paulnejaoff@gmail.com>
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
v2: No changes.

 drivers/target/target_core_transport.c | 33 ++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/drivers/target/target_core_transport.c b/drivers/target/target_core_transport.c
index 4629c9343b..42c9a79c2f 100644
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
