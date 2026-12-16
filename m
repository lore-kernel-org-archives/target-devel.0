Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401482;
	b=CMuDcLIzV4HnGPIF9vDIXGCCSa6ossQpfysi8HUrNtSNSZOrM3O7BI0pUmo6kRI3+Xqx
	 mcSvKHPrBw+yRy6CJJwANL5CxPJgW838xgGXmhVXPHUZCspK+PlkD8It0L91Wy3m/kCE0
	 5+g8FGrpzadSFNFObRAm7Kf5apCGVoUbCH6f/CAQiQ/81fINClJN91aE+iQsg9+siDoSn
	 uqB+ECfFiWNernH5nB5d9pONh2w73k4HAr5pi6lyRRWAJjA0vaRBi6lyavv7a/gSIm0Ah
	 g+NYSV53tWqtFiJ52/e0XCqiYr4V3gD0re+AIpiS9hSU2JST4pFLSU9QkhXv7+hghDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lL0mP8EeV8M48/X5MdxCl6fsLvy3JpI3Uh+NFtPF0fk=;
	b=Fd98K9WrWs03VjTyuuPG38C5E5ijooEi3OGh8Nfsvn9VmROXNw8KKnOBe1LBW6BXMNLt
	 440Tq8Da99eCk+DUTkPp5OdFTkIi2ntHriy54XNa400R2ZaQDPJ5jeJDayyVhIlq53r3l
	 uor97dALVabXiUQaYOlP/vnEn7a0SoMk1u87P+AzXsWO8uCGYDQl5K+7YwCkSktvR4KiK
	 rfJfEkQF7r9gIdY3A3MHJ0aTWGyXSyfAKaf+bVjmikNim0SHAujOi1U6g07uVu3oP9EEP
	 qZPCTlPM7+IFLObBXCyp+MV5GthFkOsKBMFj/pjiDRvyY1KFkiQ3Ezdu3+KLmT1ExaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gUySMYcY;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ECAC606A324
	for <target-devel@vger.kernel.org>; Wed, 16 Dec 2026 06:11:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ECAC606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gUySMYcY
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5df1f13so1323030c88.0
        for <target-devel@vger.kernel.org>; Tue, 15 Dec 2026 22:11:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797401480; x=1798006280; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lL0mP8EeV8M48/X5MdxCl6fsLvy3JpI3Uh+NFtPF0fk=;
        b=gUySMYcYyjj04qIBwds24TRrVdSV+3zJfNukZLZW1qchlOJzkekz+s7TdV++dOutPB
         0eIqTVLfzIjM2LCnA48a1dd0eJ0Mfi43DM2r3D15vc6+ftScs3evMZxmYj9gAI1tG/sg
         R104NO+ho2Sf3fBRbZC6jgayPHnsv59dMsz408JYHMrhrdrE/nYjRj9kFba/Qwp+RCmW
         Obdr+tG6sMISJwH4aek4y+R1sdIIIM9IAfnKFM5uJ4QgjquDhEKrJiZgbDyN6s+dAeHg
         h7y7hL5JtV/YP3iyniEyFDOM3umN1m3XKuQ5enIJTSl3TMqEBMd/koyIpFq0+fBV3QLp
         sMWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401480; x=1798006280;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lL0mP8EeV8M48/X5MdxCl6fsLvy3JpI3Uh+NFtPF0fk=;
        b=oMb/iZXUsetirwhmrkhERJAXZmfflhQuSJMrWy4dmR4mz7UoXtUT9i60rRscVhQv8W
         HKe1xXtfl7QASocTqrTcB1AZUTu3EOQs1BIWbu5m7xfeuS/9d4LBu72beLgnRvL2eThs
         LHSd4jLlyHSGgT6n28AFsJSqjtj/NE2AJwGVeKgLN2KREd01LVFZkHpHbAmTrGHuR7G5
         PurFT7towyJvkw3dHhchG1CYDQsMEQdhClgcByua/RaDmPdwnofWVVQR1aSgpw5Bau5z
         AmKQIXfO9r1kfhw+8MG/BVdBxS+QeDIc9BCJ4YoiIJljoX8gIiYegCsZ7kJyU11V5UCE
         SUFw==
X-Forwarded-Encrypted: i=1; AL+hErFAxjdrxlPDjLw5g2wn+skJlGdirAH5jrh0WcX1qpRCdXgiSxsAay9wXPNoKMDehmCZG3ygw/z5kl7uTR4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFccRgugkYQoaLtzRxP/BB8DQ3nszcnm7INE9rKJylfXvNWESWE
	6ZTHHiDv5b+e4XGR9gY9jkWR8BwkQSGjhgEs12RcatatGs3NnHe+vme/
X-Gm-Gg: AZFdTZeDH4DXbB0PvKZwFQQsgGi58rSl2snT84keHeifREgDngpUUAoxev+XfW+uHar
	+XSPfjySSWhsgJFa6r5FV1CiYEHf4w0Ey3guL/gJrNlJ15oQsBlxwj1ydV0vBxeULoo09Lm8prp
	kHj6CWL5H4Mcgt7cirixiNLdzNGC2Mza6wIeCSOp7Jycrs/8M3ykSioC+U/XuNPziVHXTAshtVe
	tEeSVaiy3DFxFGXTPFSfwMHKVU7F04zunHklb/csEpcbzRwJ6tXzmYuEAkg7auSMvqu+OfqHOhf
	T+aUtHkqoD4lCfxBJelG0F2qqA6pXl4oEJkzCgwiJUk6rqZwoNjSP1DV6Ach8UHQQ44Yz/WNRee
	+Yzzz0zXvp7/B12wYQBJ5U0p2UpEmC/5TvzeK7z18gBWC+/v3ZNvx4r+KuLBw/MJ8LnYfP5UwZ7
	JhquYAfzGiy43V+wj25EzZVn0MiNHTZbvIotDSWDgIkC1aY/zRKIo3tCCUnP4ADq3BiUtGhXptc
	4NHLoQWhGdMbNmVQWcR3r/mvF2qVpAgsbivIZt1/k9tdHqX541ajSr3NxkdleOu+1uvpmwpwI7Z
	LVFFAl1ygHxvUkJCguayutw1l5ZB/W8FKrGhkh0d4cRY1PByIDsanUbsrr6cBuQoEy04Ad3b+mO
	1ZrSzEdepRQI8xtGsqmQgC5r2KBo=
X-Received: by 2002:a05:701b:2401:b0:1b3:a89c:c456 with SMTP id a92af1059eb24-1b85744c72emr1684055c88.6.1797401480063;
        Tue, 15 Dec 2026 22:11:20 -0800 (PST)
Received: from Nidara (host86.190-225-170.telecom.net.ar. [190.225.170.86])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841bdb5csm8669802c88.9.2026.12.15.22.11.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:11:19 -0800 (PST)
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
	Paulneja <paulnejaoff@gmail.com>
Subject: [PATCH 0/2] vhost-scsi, target: validate T10 PI scatterlists supplied by the guest
Date: Wed, 16 Dec 2026 03:11:01 -0300
Message-ID: <20261216061103.2950294-1-paulnejaoff@gmail.com>
X-Mailer: git-send-email 2.56.1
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

With VIRTIO_SCSI_F_T10_PI negotiated, a vhost-scsi guest hands over a PI
buffer with each command, and vhost-scsi maps it into the protection
scatterlist without looking at its layout. The DIF code in the target
core walks that list in tuples of 8 bytes and assumes each entry holds
whole tuples, and the block layer integrity code does not expect a PI
payload that ends in the middle of a tuple.

So a guest can send a PI segment whose size or offset is not a multiple
of 8 and make the host kernel access memory past the end of a
scatterlist entry. What happens depends on the LUN setup:

 1. An out-of-bounds write in sbc_dif_generate(), for a READ with
    fabric_prot_type set or a WRITE to a LUN with PI.
 2. An out-of-bounds read in sbc_dif_verify().
 3. With an iblock LUN on a disk formatted with PI, where LIO turns PI
    on by itself, a KASAN slab-out-of-bounds read in
    blk_integrity_copy_to_tuple() followed by an endless loop in a
    target_submission kworker on 7.3 and later. On 6.12 and 6.18 it is a
    conditional write past the PI buffer from
    t10_pi_type1_prepare()/_complete() instead.

Patch 1 rejects misaligned PI segments in vhost-scsi, where the
untrusted buffer comes in. That alone stops every malformed request in
the tests below. Patch 2 adds a similar check in target_submit_prep()
for any fabric that passes a protection scatterlist: every entry must
hold whole tuples, and the list must not be shorter than
cmd->prot_length. It is the counterpart, for the protection scatterlist,
of Jia Jia's "scsi: target: reject undersized passthrough data
scatterlists" and does not depend on it.

Affected versions:

The PI mapping goes back to v3.16 (95e7c4341b8e), the READ path to v4.1.
Reproduced under QEMU/KVM on v6.6, v6.12, v6.18, v7.3, 6.12.122,
6.18.68, 7.3.9, v7.4-rc7 and next-20261215.

WRITE with WRPROTECT=0 to a LUN with PI only became affected with
1f5bc40e33d ("vhost-scsi: do not count PI bytes in the data length"),
which is in 7.4-rc2 and in the stable releases above. Before that, such
commands failed the transfer length check, and reverting it on 7.4-rc7
brings that failure back while READ stays affected. WRITE with WRPROTECT
set goes through sbc_dif_verify() and is affected either way.

The code is unchanged in mainline as of d74658b96e25 and in
next-20261215, and the series applies cleanly to d74658b96e25.

Exposure is limited to hosts running vhost-scsi with T10 PI offered to
the guest. QEMU's vhost-scsi "t10_pi" property is off by default.

Backporting:

Patch 2 applies cleanly to 6.12.y, 6.18.y and 7.3.y. Patch 1 uses an
error label that is called revert_iter_get_pages before 7.4. On 6.18.y
and 7.3.y that rename is the only change needed. On 6.12.y the context
differs too. See the note in patch 1.

Testing:

x86_64 under QEMU/KVM, no network, 7.4-rc7 with KASAN, lockdep and
UBSAN. The reproducer is a small userspace vhost-scsi frontend: it opens
/dev/vhost-scsi, negotiates T10 PI and sends READ(10)/WRITE(10) with
malformed and valid PI. A configfs script sets up the fileio and iblock
backends (scsi_debug dif=1 dix=1 for the latter).

Without the series the out-of-bounds write hits 1000 times out of 1000,
and the test fails 4 of 11 cases on the fabric setup, 1 of 4 on fileio
with PI, and 1 of 5 on iblock, the last one with KASAN and an RCU stall.
With it, all 20 cases pass, with no KASAN report and no stall. Malformed
PI is rejected without touching memory outside the PI buffer, and valid
PI still works: 1 and 4 blocks, a buffer crossing a page boundary at an
aligned offset, PI split over two descriptors, WRPROTECT checks with a
good and a bad guard tag, and reading stored PI back.

I also ran it on bare metal: an x86_64 box with a distribution 7.3.8
build whose drivers/vhost and drivers/target match v7.3.8. Only the
cases whose out-of-bounds accesses stay inside the test's own hugepage
ran there, so no iblock. Three module sets: stock vhost_scsi and
target_core_mod, both rebuilt from v7.3.8 without the series, and both
rebuilt with it (patch 1 with the label renamed). Stock and rebuilt
unpatched behave the same, failing 4 of 11 on fabric and 1 of 4 on
fileio with PI, so WRITE with WRPROTECT=0 is affected on that stable
kernel as shipped. With the series everything passes and dmesg stays
clean.

With both patches, malformed requests are dropped by patch 1 like any
other vhost-scsi mapping failure and never reach the target core. Patch
2 alone, with vhost-scsi unpatched, also passes all 20 cases, and
malformed requests then fail with CHECK CONDITION.

Not tested: architectures other than x86_64, a real guest driver with
QEMU t10_pi=on (the frontend stands in for it), and real PI hardware.

I'm not posting the reproducer here. I'll send it to the maintainers
privately.

Tool disclosure:

This work was assisted by an LLM. I reviewed the series and the test
results, reproduced the problem under QEMU/KVM and ran the test on bare
metal myself, and take responsibility for the changes.

Paulneja (2):
  vhost-scsi: reject misaligned T10 PI segments
  scsi: target: reject malformed passthrough protection scatterlists

 drivers/target/target_core_transport.c | 33 ++++++++++++++++++++++++++
 drivers/vhost/scsi.c                   |  8 +++++++
 2 files changed, 41 insertions(+)


base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
