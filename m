Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437157;
	b=E14VIetwzw8BhIZoqOV8tHBGK5YCsPdp5u94ejGH8+C4zESiBv5k04XQa3AR724qOjsm
	 7Dny6lFlNQfhgVdgeHse05CdFHvQcemRyfRxBF4NahFi7mBQQKFSxYJVTm56sTal0GzOO
	 /1KlcNvS2Sr4xLE2mwPGuyPP/8rH5qSvjfamOAfA8J6dmV8NVbybphJuK//jDVpPscUMn
	 gNekjnO3RU9tY3WANHh1JbpNJrBUCqjDxkQh8Dx6P78NOSronF0L5tj+Z+p3Sr3xiUnaR
	 2As0YfAB/mtwzzgMcoaIT+TFsal4ay8GYl4WmRTrW37/rsyU9SvOPMxtf3JWcw7y0gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RaTr3GIZzuR10Kx9bGDUzyoVWVM9g/y+Ys0iN//qhmM=;
	b=gHSiNQSrdrZllP0SoovLxCUYAyb05vnGkMFirIvwbcchVQ87awQdAccpcLByCsFl48vQ
	 fahs2IagJeCgvT4rSGfhxDaGkzSBJH5uC73Citkip/EyYQnyRWNxd3tqABYIAIHFB9m8W
	 ZfRRI2jYADBALHpJoGhwqXhI/mMMVEJmRyb9IWems2tujGEplKjNFiVPo6MGdg2DUpzG0
	 DQpCg5w71DMrjYZrHFN0O6cb8Xwx094kuI13smt3zxuaTXYqBADs35ZieO9VmYDbW9UKm
	 EeVEpDQMqHYMI82NSTktTGTQZbdgfU/y/zlOp4vBrLkLM3YUOqiDO3vXg2wgywqpc3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yk5N0IAG;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA036606A333
	for <target-devel@vger.kernel.org>; Wed, 16 Dec 2026 16:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA036606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yk5N0IAG
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d60183f9so2281697c88.1
        for <target-devel@vger.kernel.org>; Wed, 16 Dec 2026 08:05:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437156; x=1798041956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RaTr3GIZzuR10Kx9bGDUzyoVWVM9g/y+Ys0iN//qhmM=;
        b=yk5N0IAGPfe7lA+6cvyvzDWKMN9YGCZEMBXB6AcXGXEjjkcRYn04anbx87kJr9PhXh
         GeC1Zj14qfGrkXREtlNe7Pol0ElKcFYWwkHIV+Zq0UQWY1RP1e+kKICIyzyPicDrDMsK
         UVVkMZ06xjuo3O/dfbpFq0/P2XwQzD9NSahSsTAJaymIC+f1efzON5dm0sL30mdln8+D
         f4mdonJVAT8E9Cih91DQcmr4x27UrpKmZDzPmMf2syTgV7+/Ra5x3hPINYRA3VsbvOsc
         uwd6udqtUbwOP2PnGhFeIMGVZugZTu7rV2BIpYEuHo9Zx0vEwQMDRyeaeKL8ImeLGzrw
         4lwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437156; x=1798041956;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RaTr3GIZzuR10Kx9bGDUzyoVWVM9g/y+Ys0iN//qhmM=;
        b=q6LVDP0umHy32BEq9Ii8UxnurGUuZJ41OSlU0A7iTDgRJjWOMdWJ8uBWBZt6muBy1l
         bqqX7Sn/gKaHipMkiN+z4Ypu/NAQYZIgcbKxRX0FH8oj2TqXFYPDZLDyu/J1frgNS2dA
         PrXG9j55nxshxupseR+yqg3+KURHrr7dQ/82NLsyCKA9jpyqOFr+gdOyLB6nCvYfdKHx
         39sjCfMvpSZLWCcIUqT4CayiZHL5F81co/kfk5rG2ddTIZPYo7kmoJMMYUqymi4KNzb5
         rrpcrE9oBlm+TUlGbWfG/mZlM7C/elQCzpXFRCLakBBL5W9Uill4Wx94MaKjLYMD+RDk
         6cGQ==
X-Forwarded-Encrypted: i=1; AL+hErF/zJewF14i8iDmT1xBFO2tRLXYE76kYN9NsNIXN1H8CDBLWxz4PX9RgE63PQlI3lfWGRAGf72BBbOtlYA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFL8JQDVvTqcPMZzBg/cNB9lY2pfpFtOhfcumlHaAxm37/ZCUe0
	ieUKWuxQEzcNwcvFhFmK6/L/bi0G4cv4bA61gfoQPW6AmtlhuIwOnVkv
X-Gm-Gg: AZFdTZdN/J6lBaXaQDffW1Lvj/ODX7MusXx3qOlM4cZ/ouoHnsoWu4qyFvf4M79/h6s
	hoUwRqioGzHmDc9wEVd6fCG76Bfw0VgYsgLBFH22VxXAptWIHWG/0nSGE0FXiPnJu5rkWp9HhEh
	wEFnGPTNsSAzsQTjBaDVABA8rTjPq48yOnRsYpSHmx9mlCyo2jGq5LfQjfI5NwcB/WSQRn/GJwq
	qZH0Po60QOWmJZ/Zvjk9sieHBvzqhcKCCiEQMu35dm7TmphmjU0rdQbs126YUejdiWvY0TH22+f
	W0PNlLux/QsDt/oqppTiePbTMcmg4P7eEfio+mTe9cqini8IIwRc1obUq61CiJnTDQuoUbjQgxH
	qn8xH1fa9FB4rUkccl/cxeM+xfO4J1b9vLRf5qUZ+ZdeBIODxLfh+ZfZ+jZdLNIiHIjXRHGyCwU
	eWDUdvMVGqJh5mMpxAiR5tgPdQjOdTC3q6qldzL3A405rJ7+35CrfRHwS6+vqYct+4R6BRLczPW
	OwkwO9g03CzLHB6sKw8PJiQ2kwGeYZoorMktD2Vlaqwco693BQYg6VwPXdL3XGsdvSIzR1BwMEx
	gsWFGkXvyMA1B9Q7wwKiL7jlYMiPLm4bPGb8zn788WhSD2iC3WY7yNZOKOqYs1bi0v4yheEdFhf
	T8Ngtz8uKUbNnGSgcNpASc4Dru2OSj3hhAKg=
X-Received: by 2002:a05:7022:e88a:b0:1b5:709f:d57a with SMTP id a92af1059eb24-1b85aa4fb76mr3451680c88.31.1797437155818;
        Wed, 16 Dec 2026 08:05:55 -0800 (PST)
Received: from localhost.localdomain (host86.190-225-170.telecom.net.ar. [190.225.170.86])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm11572203c88.2.2026.12.16.08.05.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 08:05:55 -0800 (PST)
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
Subject: [PATCH v2 1/2] vhost-scsi: reject T10 PI segments that split a tuple
Date: Wed, 16 Dec 2026 13:05:32 -0300
Message-ID: <20261216160533.26497-2-paulnejaoff@gmail.com>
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

With VIRTIO_SCSI_F_T10_PI negotiated, the guest supplies the PI buffer
and vhost_scsi_map_to_sgl() maps it into the protection scatterlist as
is. The alignment check there only covers data segments.

sbc_dif_generate() and sbc_dif_verify() walk that scatterlist in tuples
of 8 bytes and assume each entry holds whole tuples, and the block layer
integrity code does not handle a PI payload that ends in the middle of a
tuple. A guest can pass a PI segment that splits a tuple, either through
its length or by crossing a page boundary, and make the host read or
write past the end of a scatterlist entry, or spin forever in the block
layer if the LUN sits on a disk with PI support.

Reject PI entries whose length is not a multiple of the tuple size. The
offset is not checked, so a guest that packs the PI right after the
request header with VIRTIO_F_ANY_LAYOUT keeps working as long as no
tuple crosses a page.

Unlike data, PI has no bounce buffer fallback, and returning -EINVAL
from vhost_scsi_mapal() makes vhost_scsi_handle_vq() drop the request
without completing the descriptor. Return -EIO instead, so the command
completes with VIRTIO_SCSI_S_BAD_TARGET.

Found with the help of an LLM. Reproduced, and the fix tested, under
QEMU/KVM with KASAN. Details are in the cover letter.

Fixes: 95e7c4341b8e ("vhost/scsi: Enable T10 PI IOV -> SGL memory mapping")
Cc: stable@vger.kernel.org
Signed-off-by: Paulneja <paulnejaoff@gmail.com>
---
v2: Check only the length of each PI entry, so layouts allowed by
VIRTIO_F_ANY_LAYOUT that keep every tuple whole still work, and return
-EIO so the guest gets a response. Both points came from Sashiko's
review of v1. New subject, since the check is no longer about alignment.

Note for stable: before 7.4, the error label in vhost_scsi_map_to_sgl()
is named revert_iter_get_pages, so a backport to 6.18.y and 7.3.y needs
only that rename. Build tested that way on 6.18.68 and 7.3.9. On 6.12.y
both hunks need their context adjusted by hand.

 drivers/vhost/scsi.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 8beeff06a7..fdf932389a 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -28,6 +28,7 @@
 #include <linux/blk_types.h>
 #include <linux/bio.h>
 #include <linux/unaligned.h>
+#include <linux/t10-pi.h>
 #include <scsi/scsi_common.h>
 #include <scsi/scsi_proto.h>
 #include <target/target_core_base.h>
@@ -876,6 +877,12 @@ vhost_scsi_map_to_sgl(struct vhost_scsi_cmd *cmd,
 
 	while (bytes) {
 		n = min_t(unsigned int, PAGE_SIZE - offset, bytes);
+		/*
+		 * sbc_dif_generate()/sbc_dif_verify() expect every PI entry to
+		 * hold whole 8-byte tuples, so reject entries that split one.
+		 */
+		if (is_prot && (n & (sizeof(struct t10_pi_tuple) - 1)))
+			goto revert_iter_extract_pages;
 		/*
 		 * The block layer requires bios/requests to be a multiple of
 		 * 512 bytes, but Windows can send us vecs that are misaligned.
@@ -1070,7 +1077,11 @@ vhost_scsi_mapal(struct vhost_scsi *vs, struct vhost_scsi_cmd *cmd,
 			sg_free_table_chained(&cmd->prot_table,
 					      vs->inline_sg_cnt);
 			cmd->tvc_prot_sgl_count = 0;
-			return ret;
+			/*
+			 * PI has no bounce buffer fallback, so fail the command
+			 * with a response instead of dropping it.
+			 */
+			return ret == -EINVAL ? -EIO : ret;
 		}
 	}
 	sgl_count = vhost_scsi_calc_sgls(data_iter, data_bytes,
