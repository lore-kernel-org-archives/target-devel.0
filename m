Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798692140;
	b=jbn9hdOWdqO9mXjatwmrZZAR/FB20BLpe3/xSwhmyqvJB57KWCsVGqumo20wOMJEAojV
	 ZBduSiYPekE6ZdqjRpmvCcRFk4brqXoumvpAMuYWxGWa5ZjdL5UNQhVJUoQcee2jweSAH
	 JqdLd3D5JphvXiIp4aLzOoQUa2itReraaMvTAgC9CLYS+iNfpLCfNysE0aAau8Y9X52b+
	 xHyKf37n26RA/30gaShiyaMn6BFhKLoMMvUgwaqs3Al/a6LQJHNutA0tIHQloppVC1QdE
	 3wB29ju1sb/K0Bo15TmkYVlVTVMt0PWTonJWb/B8odkbjQNzsDSxtNCsQIys7nW14Og==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798692140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=M3f2fRgg5FPsRcTdMY1Kohq/m+g6FWyMzVMnmjg07BA=;
	b=q0tR/ry/8F4bgZD81NXmeVXhJIa5QRH+kY0R5uiDULCb2Ps1KQADWPMs+U89FkGuES88
	 K6fNSlQuQydbPmRpgrsaNivWogcNqae7BhKjqTNm+R2zLKt07P8LXA6yLFQzM7qpLRIL5
	 s9fgcwpvP521ZfrSl0MRQ8ENOcd1oH+qM9Z0N/asUXlDRV+f06tdN2A51Um+Uvoh3LG9o
	 MnqzzVxURatNq1y7W1HZN1qyYqeJ6+lIDNGRgXWfImQhiPN9g1dNTVa0P9UfsSKGWnolJ
	 6nueowxsCCv25CRD9kmXKx9nwPxbehIOH3mnyxhpm8LTiqXRDzjBmeQzWYV+ipUXYgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GEdaq2QO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BE9E606A685
	for <target-devel@vger.kernel.org>; Thu, 31 Dec 2026 04:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BE9E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GEdaq2QO
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-681fb6eadedso4855328d50.2
        for <target-devel@vger.kernel.org>; Wed, 30 Dec 2026 20:42:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798692138; cv=none;
        d=google.com; s=arc-20260327;
        b=O4emCVHzX/hrnHn0Yt69+7RcWfP2SlJnj/4O8bB30HHEFnh0a2smW5iHnsSc+03ecD
         DSuDQHb5FNPaBAJwMs/NtezUmUSaSaGodQ9mzTzY6/Os3ldp7QHzFEfYzGK5fLQ/SvbT
         AaX4sZY0vs/dftjO/b1yCwxH+otwm7vfu8TgXSnrqV65FNuGBEFSf/aRBjl0V6BssSfl
         k1vHwLvI59fBtEFz4uIipdMx+psJR/XnahWIXt8DkiEAHtOcJF01K3l6qTneq6A4+CjF
         t1oXZCW6LccPUhVEqLZa4zTTW94WXkv51Je2gXX17V3hqOv2zJLxFrUKzwweauHzGRyC
         Oyww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=M3f2fRgg5FPsRcTdMY1Kohq/m+g6FWyMzVMnmjg07BA=;
        fh=X+8Hb5NOUi1uPcY7H1EARIjWx3S3oArAtAVlJIi1+Mo=;
        b=EN1nuwkqfdDILArhPdNcTlnYuyrcIt8biDJDSZCVAePS8jU3XROPqzgTZPHvNk1Czq
         /dt0TIz8O2aKTKahLd66tA0LUHen2a2Up6s3KwWKm1G5S6Th7/fgXhd6pxa+y0K/sZmK
         hmVTnXXzzPJqdEDr3uZ6z2pf6OXGYl5u+9m5MGFA3OF0JF/wHvSQH47M+z9bbddiwqUo
         NlDDnLE8G7biLvRyTbwH5DN0pJ+7iL3fZVdfVKlH1YObJDQNN+kUabEKQsnHAKBxtM0Z
         0Ysx/9Rc3LdsGvijzwCfxlVCI6JXX809HtaNDkaYSzs3X7LYHdtx8jVmx++XhNki8jjG
         ttxg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798692138; x=1799296938; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M3f2fRgg5FPsRcTdMY1Kohq/m+g6FWyMzVMnmjg07BA=;
        b=GEdaq2QO5boQo6EBwxP4dnjqDsbT1RQa75rDP8Qo7WIC+EuNJVUe+6Hggf4VDhGue3
         vJzug0Nhkv1dUmdiayDJrXGJAKN3/CX2px6VetUlU8o6xeSQ8UUK3HIyYZFhOU4bmamc
         KBiBA/EZwafR9YnX34/dGiv0J5rwb+3Etne2g8vN/b4f6T7tVmL/S2W0ov9K4tBCjU1p
         4ZZuSyNN3iwOWg3c1FC4bXw9474+Tj6kuk/kU5+qcL2/TlXnWfgQCJlAodWjOsVHk0uT
         bYbjxdFZxNLWXKTSG3KrsY2fUlzXh5tKOCmV74l10Em7FzZMkBUZVQxxRb8r50FprtnZ
         T2ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798692138; x=1799296938;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M3f2fRgg5FPsRcTdMY1Kohq/m+g6FWyMzVMnmjg07BA=;
        b=t7AcTvquzZd2gNmaSuvSUy4wMoHTq7ShnlDpTZ1oFqx1ysG/166vRiuk8OrRktyYaL
         Re8ohFsKbSSQzg3OJT47zMcvFL4TM+bR2RkzKQyq26EAfidb+tGz7BmlLCYuW0fLD4qc
         rety2KThvvw8WYFTxZ6DNSgYou5NsmZ76uDey6nTc0T9KC15U+39DMoz30WzPQZHBTIn
         WSwh0vHMb97HfKsOg18cMk0gc/Fw3OR9SytHTwP1iM3j778ZkoZBCv/fNhaiEvB+O72k
         grX98ZKYKfNNTfYgJSo4Wf7wL5tYrVXJX0faBp/KHMVC5wAdmD0ByPLywZ2OXgvfmYwb
         9E0g==
X-Forwarded-Encrypted: i=1; AL+hErFVqg8vciV/bbhouYkvp6HrSJtEC/vXVNnqtcG9R2aQNfeNRSd5y9yi1ob81+2qTIu8K9wgV6UOj7lPBXg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlDAGUaAJ/kWv4+c+yQiJg/LRm32sQb4d6WcHPoLKdjI8he2OT
	c6eyGKosUMku8y4+MZAG6xMhlykQ14GQT0LoPEVP97LKRgB8Xrva+M270M8qM+fwbgdgFHvANWT
	o3gSNBUrRyBA4vl5tuQnpXYnImhvyD0o=
X-Gm-Gg: AZFdTZcWpgNr6jJHwbqoMW0ZEcBy2SWfEZqCKrV5M8WGZTbGzXv6BA9iCSsJsyQoVDy
	AK/cnJGstcSsNG8Iy4y1FL5yYUoxS9PgaXy5zG7T2iG9YbOKLtpcslaE90i51ERvoRF6AxEQueK
	5xB3j58yto0AqBUIExqh6IGTWSvQcJCfgAwqkIpOwZIj0f5uOeKjUKNOFvxtuLDfKgkv0z7nPqg
	Xw7abR3v9q7dd13GGaVIDgU8rBFy7r/d2Inh2s23D+KBK2cq+J+HqFm4RXRiRUv/1JuJAbRRYoa
	vImKnTz5AELLMzOV48BiQQKU5KdLAluqpRxWsmpgLkw6nruzMC7TK+ZdKJc9cNjVxd/1Nskeei4
	IdUiuMKsSjB1y5PceGEQdt/3grUPGKrd45MTdUmhKezZP1+1M3Y3xK5fZQsJz6qyBqnEScOsJb8
	mR0q3SsKFXKZr9V2rRw2z88gJvImwX6XZxRC3rpb+bFzTtVCXeYXm5rQJr9mM14tq6QPecdVkWf
	2ZgB/Bdt64iR5i2GFvQgTPhWg7BqzX/dU1rv6dKc62bsQ==
X-Received: by 2002:a05:690e:1349:b0:680:b7b0:1ae9 with SMTP id
 956f58d0204a3-6820ebb9c38mr10495121d50.101.1798692138536; Wed, 30 Dec 2026
 20:42:18 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 22:42:18 -0600
In-Reply-To: <440ea5b1-c68f-4361-9ea9-90623da8f703@gmail.com>
References: <20261224040801.486-1-luob87709@gmail.com> <440ea5b1-c68f-4361-9ea9-90623da8f703@gmail.com>
X-Mailing-List: target-devel@vger.kernel.org
List-Id: <target-devel.vger.kernel.org>
List-Post: <mailto:target-devel@vger.kernel.org>
List-Help: <mailto:target-devel+help@vger.kernel.org>
List-Subscribe: <mailto:target-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:target-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:target-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Wed, 30 Dec 2026 22:42:18 -0600
X-Gm-Features: Aa3M54omYJURNqKAGmjyzoPSivTlhElpGtVvvaNs7WBcsVSxy9rfCdGJX1po6W0
Message-ID: <CALa7h7HNj2skz745wWnxTZanDhPpQr3Nf1u2kkTQ6jcaZLyYGA@mail.gmail.com>
Subject: Re: [PATCH v2] scsi: target: tcmu: defer ring free on configure failure
To: =?UTF-8?B?Qm9kbyBTdHLDtsOfZXI=?= <bostroesser@gmail.com>, 
	luob87709@gmail.com, "Martin K. Petersen" <mkp@kernel.org>, linux-scsi@vger.kernel.org, 
	target-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Bodo,

Thank you for the careful review and the suggestion.

I checked tcmu-runner's device-add path in libtcmu.c to see whether
holding udev->cmdr_lock across uio_register_device() and
tcmu_send_dev_add_event() (while acquiring udev->cmdr_lock in
tcmu_open()) would be safe, and it turns out that it would deadlock
normal tcmu-runner device addition:

- In kernel, tcmu_configure_device() -> tcmu_send_dev_add_event() ->
  tcmu_netlink_event_send() waits synchronously in
  tcmu_wait_genl_cmd_reply() for TCMU_CMD_ADDED_DEVICE_DONE.
- In tcmu-runner (libtcmu.c: handle_netlink()), TCMU_CMD_ADDED_DEVICE
  calls device_add() synchronously before calling
  send_netlink_reply(..., TCMU_CMD_ADDED_DEVICE_DONE, ...).
- Inside device_add(), device_open_shm() opens the UIO device
  (triggering tcmu_open()), mmaps the ring, and reads dev->map->version
  and dev->map->cmd_tail (faulting the ring pages) before returning to
  send the netlink reply.

So if tcmu_configure_device() holds udev->cmdr_lock while waiting for
TCMU_CMD_ADDED_DEVICE_DONE, tcmu_open() from tcmu-runner will block on
udev->cmdr_lock until tcmu_nl_cmd_timeout expires.

Regarding the reconfigure case after a configure failure: for normal
tcmu-runner handler failures (dev->handler->added() != 0),
device_add() jumps to err_closeshm and calls device_close_shm()
(munmap + close) before sending TCMU_CMD_ADDED_DEVICE_DONE, so no
stale VMA remains and a subsequent configure succeeds immediately.

Only an uncooperative userspace process that intentionally keeps the
VMA mapped after UIO unregister can keep udev->kref > 1 and cause a
subsequent configure to return -EBUSY until that mapping is closed.
If you would prefer reconfigure to succeed even while a stale VMA is
still held open by such a process, we could decouple the ring memory
into a small refcounted object attached to vma->vm_private_data in v3
so each configure allocates a fresh ring independently of any old VMA.

Would you prefer keeping the minimal v2 approach for -stable, or would
you like me to prepare a v3 with a separate refcounted ring object?

Best regards,
Bin Luo
