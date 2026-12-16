Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401489;
	b=mdDPipqanGaUqyCW8edRsXsnVHQnfjzTocKWHZ4IZrMPkTKe5Y0Xz1o9mHNS5i5e5rnc
	 6cmXLhXg+b29I2HjTHAdoU9MHCEXtY4iGCM9lslHljDPjMIHHwwzm5pM6JM0GVaL0kdh4
	 qUKWP4l/3pOBx3pP8buUxTK2vK6B7Y5A306R5Mow2aDikMwmEzoU42bTMrLPO40aUUeh0
	 9vR9R11YN9vzC+p3Q0Aa6VIwBM3CvSK1YCLZ1fsyzUoQ7yAd5kIRvCs7mBCOfsMx9+My1
	 RlleLQBCyYpwG6IHLfDKZ+TwQn9XPSWa1pjMQi+x+ATikIsHaaEh5sr20S48edKbktQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8cl/eZZipiZgBo3rEZmWiwa5FrYodwcLmXwW83Az+KA=;
	b=kJkYdpZCBIKVTGHFyF+qbb6odzxmPrIv4QmbHIpPr6Rrmr68MQ5JSLaXponBSKYglOQA
	 mNJ9Dq/57XjQG/kVoo2g4qyyjhNLrdk0Nh8grIolnD5NfPL2yqpyaMua2LoPqJ6gxxtS1
	 BlpWbwVAd//t+cxt2hNmStD96soH22yzGeDZnG4cK5kTjkqb0VyBem7DrSCgHHOFKkS9B
	 tsyQAQHfpryy50NkdJLRmb6PuRe0Y6U9MTrNMIN4ndIRpJwPmLwerg/3ukdE6Xu8UkFxZ
	 2JPzhR9VBPL6J9GPq7vW38qUWhVV1nMS8IH7G3VLT+SgwhIe58SGGFRswO+DuqB2CWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PRWDqmki;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC6A606A31D
	for <target-devel@vger.kernel.org>; Wed, 16 Dec 2026 06:11:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AC6A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PRWDqmki
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1555640c88.1
        for <target-devel@vger.kernel.org>; Tue, 15 Dec 2026 22:11:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797401488; x=1798006288; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8cl/eZZipiZgBo3rEZmWiwa5FrYodwcLmXwW83Az+KA=;
        b=PRWDqmkiMXYeUjdG8SPMfgQrtjwDFDeLZNpEoKSVPLlwtJZxejX+5aWG636F0WzJUs
         H9jVRo0kvV9HjOhRRrqbUua6SmYvsZSwZnzIpOkm1q1QGdOXvFSfD03+CR4LDYxbjMWB
         0rIKRS9K/3m/Vl+6lC+MULFOw/JCZ5yWeibQwUN7ix7Ybl8LzKVOnEFcaotfwUbgjonf
         7yaboQvi2lzYwdrDUWKyaPpbG0GRGTgfvcC4IeN4FaSDbUEw0uNh7hwLYT+tb4z6tZfo
         tGzsx3cWljvFBrGTBiQeP3LLV8dRgD4gCySbbqxiKKnqAa7gzyRIC4iMsydjLYKGiaHj
         kCiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401488; x=1798006288;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8cl/eZZipiZgBo3rEZmWiwa5FrYodwcLmXwW83Az+KA=;
        b=uYy/BjcHaL2DWvtG8adg/ntDf5bLZwSBanxzl7D+mqPiIcv+aj+uC14AL0qIm25Vq7
         cItfybAaB+QZS/KVh2cTlRUbizPS5mM5oh5rvMJCyQMjKQm2UHGlNiefz36RrVccRx2+
         hfPT18dNk2AhBgXZ+/aIdsi3madghEhzGoEWUWLPVBElAgsE/dah2cOEvuQg0HB3UwzB
         /n8bNi1i+0D5SbdqUNe3Wr2XbYsL/zGtg8APqfrUl0V066GcpB7yC79JdtyGq0SRWx/t
         oevoIBzzzVtGNysb0QQ9MvbjhgpWrpnr1Z2dvaKynNKWffJYnH2eSg1FQG6Y3fw1aUM+
         0w1g==
X-Forwarded-Encrypted: i=1; AL+hErFyK+CMu65XVvdUopt7JOal6aPTc2nw+HzKmWuQt0bbwynzitH3ZmeRVi2CiU63dJefKDol0cQuKgAimms=@vger.kernel.org
X-Gm-Message-State: AB4q+uGt7GSDqwMZo9ELyT2T1pxcWlP52y+QEgUVfP4L8R6MnAYo8Ivn
	Jto7lSV7+JGi96VNJ5Wgvko62FJvhrZu1ddAupcflhNj0ycSi/eJQJ49
X-Gm-Gg: AZFdTZdPX+z8Xd8tCNB+n34W0c457QV8tiBUuCZ6jD1yWaWaczaFqjOqqJHTEbiHVoB
	O699KPsiXFPDEYtZNQPJkjSDqoqQ7M7KSiyv2tAkYgZ22JynEkrVB+lM77KhLAq7kyoc6FVgv+A
	S39+B5bgiOK7xRhaSQ9zDiz+LUy3Leh1vVt8H/q19tH0/AVWsfQJrDXMDsBbPETtpBgICMY/CQz
	IsQ2X//k7hfwkGDmyhQdnmsbi0QqkE2314t6Yet04WURC2S3d6xeTMjuSd4AUWsgBWJwS4C6nO8
	aPai2hSPnP3kA/ON2vsCXwZvbpYMe4r+XGGTZx/FrWiQBhtFEmegauGIn6SMXBadpvoTFd8pJMF
	FZ3yU/Aye0+gczvmQo7It1d6R41nCSejKBPNfjW+AuUZdhBL17PrCZdHg1+yfTgu9JdqOpwpcJH
	BIqmmZ6rEUkBHapEWql0uod+Sje+lOMex2k2fFPmj7jfNhEC+ImAZ0LAGYBZQxUAKQXNRYvUyAc
	Apzjy3PtiZCRONs0vzL/0ZwbsX1eRK6c+kLHlknlvGJPINpPEOnPUM+6W1Rx0yRp3ghfxvDyKFl
	By2XqyQZGghqN3x6os09v2/afpSjuU5EZdW9M9GJasXuYWqLlMpCug8tqNkpPq/vJBuo3nN4PE3
	Q/SLF1w==
X-Received: by 2002:a05:7022:295:10b0:1b2:366a:e7d1 with SMTP id a92af1059eb24-1b8eee7be5emr1107636c88.32.1797401487735;
        Tue, 15 Dec 2026 22:11:27 -0800 (PST)
Received: from Nidara (host86.190-225-170.telecom.net.ar. [190.225.170.86])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841bdb5csm8669802c88.9.2026.12.15.22.11.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:11:27 -0800 (PST)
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
Subject: [PATCH 1/2] vhost-scsi: reject misaligned T10 PI segments
Date: Wed, 16 Dec 2026 03:11:02 -0300
Message-ID: <20261216061103.2950294-2-paulnejaoff@gmail.com>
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

With VIRTIO_SCSI_F_T10_PI negotiated, the guest supplies the PI buffer
and vhost_scsi_map_to_sgl() maps it into the protection scatterlist as
is. The alignment check there only covers data segments.

sbc_dif_generate() and sbc_dif_verify() walk that scatterlist in tuples
of 8 bytes and assume each entry holds whole tuples, and the block layer
integrity code does not handle a PI payload that ends in the middle of a
tuple. A guest can pass a PI segment whose offset or length is not a
multiple of 8 and make the host read or write past the end of a
scatterlist entry, or spin forever in the block layer if the LUN sits on
a disk with PI support.

Reject PI segments whose offset or length is not a multiple of the tuple
size. Valid PI, made of whole tuples at aligned addresses, is not
affected.

Found with the help of an LLM. Reproduced, and the fix tested, under
QEMU/KVM with KASAN. Details are in the cover letter.

Fixes: 95e7c4341b8e ("vhost/scsi: Enable T10 PI IOV -> SGL memory mapping")
Cc: stable@vger.kernel.org
Signed-off-by: Paulneja <paulnejaoff@gmail.com>
---
Note for stable: before 7.4, the error label in vhost_scsi_map_to_sgl()
is named revert_iter_get_pages, so a backport needs only that rename.
Tested that way on 7.3.8. On 6.12.y the hunk also needs its context
adjusted by hand.

 drivers/vhost/scsi.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 8beeff06a..9c756a6ea 100644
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
@@ -876,6 +877,13 @@ vhost_scsi_map_to_sgl(struct vhost_scsi_cmd *cmd,
 
 	while (bytes) {
 		n = min_t(unsigned int, PAGE_SIZE - offset, bytes);
+		/*
+		 * sbc_dif_generate()/sbc_dif_verify() expect every PI entry to
+		 * hold whole 8-byte tuples, so reject segments that split one.
+		 */
+		if (is_prot &&
+		    ((offset | n) & (sizeof(struct t10_pi_tuple) - 1)))
+			goto revert_iter_extract_pages;
 		/*
 		 * The block layer requires bios/requests to be a multiple of
 		 * 512 bytes, but Windows can send us vecs that are misaligned.
