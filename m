Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798725384;
	b=IrYWogt6/nrjfwz6JKaTnmTV37ax8B9GPrUtcozPH6PeoqtsH7BQADf5REKaIvwGRzBS
	 O0GguyoEbbNvTbiiz7cV1FaPdmo51KgV//ttaSd/zxjiq/NKv1APu3qEozGCpDtCDc6H+
	 X3ALmdBrfiTEr4IarGhrcB4wrKehX0S4ODsSX6HW1QAkhOzck4mmxAX2DEuKKRM5c6RvQ
	 ihtz1V7iVq3LSlfejQVaxpKxBxGF5c47HpZUFlW7qpGRdI+829vft1sIZAiMTJonc7x3W
	 Kn8v6Wn6ylml5U7HsjQRCUDq0GFQyNN6RcT0zAmI1/c5aPpVafUcbDGuqAwfoULkaqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798725384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uwMEjG/JMmZ92vkL1nmjHTI7yf9fK2mxuHQyDDEy5As=;
	b=XX95ElS1xK2iGHrtn9vrPU3DZ2kJcFJ/Fsvwni6RX7chpg3xRvlGTsLnjKRPuAvhHBhU
	 dn199zuVtZsr88TgzQ//+MvNxM9tPS/u8lt0XpYBvQgK8scub34slfUVfYYn4UKCJw/mD
	 1GJ3Ds3tX6jNG4OldHR+8Imr2iKO8x9mQg43V6cyXSUCD+cptWpOrJjoLX7D3xbct583I
	 8kpxsBZ5/viXcXScnxRz27NmX5nQNAPTSxMVTbuIzdtYQnSZ/XgaZGlO9N+ArtUFOYKo3
	 +DzCiIOXnC2GDuLtbG1q/JHZlZ1tj67Wei1pIy5AESgWybPqcXYxdzEduoqTp0PAh6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="g9SZZi/r";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6412606A683
	for <target-devel@vger.kernel.org>; Thu, 31 Dec 2026 13:56:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6412606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g9SZZi/r
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so50574205e9.2
        for <target-devel@vger.kernel.org>; Thu, 31 Dec 2026 05:56:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798725382; x=1799330182; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uwMEjG/JMmZ92vkL1nmjHTI7yf9fK2mxuHQyDDEy5As=;
        b=g9SZZi/rmNLyETxi8SewLiZmRuCHoInqdmupULDc4nycEtCHkAke9GnOxOx790lI6o
         o2MQ4L7Djj+B/aDwQwD/q9LeqTolmq5EbYLx/DUi3GILpJWcu7ziBViY/Xz7KLu8Yl4F
         1yl/KAu0KNUWmQMFtZ+w2FR2xCSrkMti9LNh86fSO6Vv6HATnbZBHM7faFZ4UGqdNMV0
         KxrV7WgOR8BHvDQTmPQh63B6iloB0Sxj3ozByHRl3Iesm2yHnMLTSx1ktEYget/y5xp5
         8ZR/UEjK1nrDRKtUzS4NrFPMWjUd9XpyCy842kBHpvYYl3XwIE4Ul5OheppDLlsfYM/P
         gsHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798725382; x=1799330182;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uwMEjG/JMmZ92vkL1nmjHTI7yf9fK2mxuHQyDDEy5As=;
        b=17IsJTestGhJexIPw26VIxkr+oCkEKN960/GMFgITBvwqmKStqvXQYlSxlbFNt+xV2
         b0FvbtMaE/rGOJ4FIrr9R2UChNu4NVjHrBEyqsCk8a8KaBNL+TUHwG277sjNcIOQZb1W
         1tPOg936DnxzsuFMtqK3/58f+5eOFjeKgbp46x7+ujIMpPWGlHPZNn/fx0HKXh55FxKa
         eBGMlE3j/CyckJgpSrTb1vKr3Nw0vVeNDCK8Y7y4V5C0Hn5ONwFpYsEO86YTDKN2DOFi
         sXXs7IzylR8fJtu0nyoGyHmF9ANCCF73vXH31xsZO5zuz1pn/BDmWwp+YxnIKZ5Rr4mH
         7sIw==
X-Forwarded-Encrypted: i=1; AL+hErEIk2/OqmJb1zVyzEtx5QdNVrxgzKJOirwyNpAEPPRcjRDyQG4Q4mtscFF/KYrXnoZq8iY0n/AR+dQY53c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNGNph4Q+ysQx+PcfwIur3Wsz9tSlt6V6YtVoYn+babHKGnjRW
	k6kZUv1zCbdIzoTEzeCTZTtWzW3GhipnZfyyOEkGtQLBoG0o8hef6Voe
X-Gm-Gg: AZFdTZcPm7fC/1Y0XbrQ5mpmzeba1AlsYtQsEiT3IO47Tnxl0Fqw1GCykO9FzGpvF8q
	GQrlSuB6AWZttKGYhMebk+iu6RtgNA7SXjdpF9zH2dbPH42lyy5pd4NOZpETuOOD8jpbW1Yzy4M
	TC0cC9ii82gStHhSfwdocgJsh0wDb9Ny7grgKRBW4ob3Cj9mlMn5dVhzKcgIrfifEwgvz7y5Yc5
	UYKbntQag8lk/o1Y1OuW5SM22IDc6aD9CG/jAgWbt7pyZEvVbfz2/oaTZde2u+avdliQwxKL2tw
	UrtUKqGk+kbKI+FKkaMdl3tMVr48yeAyZQ5QitcHdVSXtEK1JlaysBNQvSyxzqUn2nv8Nqine5A
	SnImqEnmgFit522K7AIVtaYnydOlU6ryohoUkAO6YVhhyJftgK0UKn4X/4CkQPNGFz16XDRYFY8
	IwB7LENi4XlWdo9oNMmcEB1NXNCBUa0bPOM7gzv6P6pFZ6sy/8b0ywlpr8DKFxhMsfxQ0ieKnKz
	Hz1zgJU0uUQahQphCv2aXR3RPBWa3+kk3V+Gq6Nsn102Wzga8LmpuLDr2mLwz7qDQHlrt3NsVTG
	dWbymrvuAWc0wupX6RXrTC4WSsOyXlX5DTMB3WSVbnZfaD30sDaR39qDpvfnlnaF1SJ2QKnBcP4
	wOicmVBM4PWotCFJTWQW8HrTPRA==
X-Received: by 2002:a05:600d:82e4:b0:4bd:a1a5:ec5e with SMTP id 5b1f17b1804b1-4bdcf8de21cmr473081655e9.29.1798725382009;
        Thu, 31 Dec 2026 05:56:22 -0800 (PST)
Received: from ?IPV6:2a02:810d:7e08:8800:e7d2:7dee:80d0:68c6? ([2a02:810d:7e08:8800:e7d2:7dee:80d0:68c6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf4456d0c0sm119345295e9.13.2026.12.31.05.56.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 05:56:21 -0800 (PST)
Message-ID: <0961a74a-2011-4c10-810a-050ef7037c00@gmail.com>
Date: Thu, 31 Dec 2026 14:56:20 +0100
X-Mailing-List: target-devel@vger.kernel.org
List-Id: <target-devel.vger.kernel.org>
List-Post: <mailto:target-devel@vger.kernel.org>
List-Help: <mailto:target-devel+help@vger.kernel.org>
List-Subscribe: <mailto:target-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:target-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:target-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] scsi: target: tcmu: defer ring free on configure
 failure
To: bin luo <luob87709@gmail.com>, "Martin K. Petersen" <mkp@kernel.org>,
 linux-scsi@vger.kernel.org, target-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261224040801.486-1-luob87709@gmail.com>
 <440ea5b1-c68f-4361-9ea9-90623da8f703@gmail.com>
 <CALa7h7HNj2skz745wWnxTZanDhPpQr3Nf1u2kkTQ6jcaZLyYGA@mail.gmail.com>
Content-Language: en-US, de-DE
From: =?UTF-8?B?Qm9kbyBTdHLDtsOfZXI=?= <bostroesser@gmail.com>
In-Reply-To: <CALa7h7HNj2skz745wWnxTZanDhPpQr3Nf1u2kkTQ6jcaZLyYGA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Bin,

please find my inline comments below.

Best regards,
Bodo

On 31/12/2026 05:42, bin luo wrote:
> Hi Bodo,
>
> Thank you for the careful review and the suggestion.
>
> I checked tcmu-runner's device-add path in libtcmu.c to see whether
> holding udev->cmdr_lock across uio_register_device() and
> tcmu_send_dev_add_event() (while acquiring udev->cmdr_lock in
> tcmu_open()) would be safe, and it turns out that it would deadlock
> normal tcmu-runner device addition:
True, I missed that. Sorry.
>
> - In kernel, tcmu_configure_device() -> tcmu_send_dev_add_event() ->
>    tcmu_netlink_event_send() waits synchronously in
>    tcmu_wait_genl_cmd_reply() for TCMU_CMD_ADDED_DEVICE_DONE.
> - In tcmu-runner (libtcmu.c: handle_netlink()), TCMU_CMD_ADDED_DEVICE
>    calls device_add() synchronously before calling
>    send_netlink_reply(..., TCMU_CMD_ADDED_DEVICE_DONE, ...).
> - Inside device_add(), device_open_shm() opens the UIO device
>    (triggering tcmu_open()), mmaps the ring, and reads dev->map->version
>    and dev->map->cmd_tail (faulting the ring pages) before returning to
>    send the netlink reply.
>
> So if tcmu_configure_device() holds udev->cmdr_lock while waiting for
> TCMU_CMD_ADDED_DEVICE_DONE, tcmu_open() from tcmu-runner will block on
> udev->cmdr_lock until tcmu_nl_cmd_timeout expires.
I don't see any tcmu_nl_cmd_timeout. What am I missing?
AFAIK, the only way to solve this hang is via reset_netlink module 
parameter.
>
> Regarding the reconfigure case after a configure failure: for normal
> tcmu-runner handler failures (dev->handler->added() != 0),
> device_add() jumps to err_closeshm and calls device_close_shm()
> (munmap + close) before sending TCMU_CMD_ADDED_DEVICE_DONE, so no
> stale VMA remains and a subsequent configure succeeds immediately.
>
> Only an uncooperative userspace process that intentionally keeps the
> VMA mapped after UIO unregister can keep udev->kref > 1 and cause a
> subsequent configure to return -EBUSY until that mapping is closed.
> If you would prefer reconfigure to succeed even while a stale VMA is
> still held open by such a process, we could decouple the ring memory
> into a small refcounted object attached to vma->vm_private_data in v3
> so each configure allocates a fresh ring independently of any old VMA.
>
> Would you prefer keeping the minimal v2 approach for -stable, or would
> you like me to prepare a v3 with a separate refcounted ring object?

Maybe I have yet another idea how to fix.
Unfortunately my HW for testing isn't available at the moment. I hope to
make it run again soon. So I'm sorry, but the following idea again is just
theoretical:

Assuming nicely behaving user space does not access the mapped cmd_ring
after having rejected ADDED_DEVICE, on configure failure we could use
unmap_mapping_range before we free mb memory.
Then, we have to make sure, that further accesses from a bad behaving
"old" userspace do not fault in the pages again. To do so, we need a way to
distinguish page faults coming from a "new" userspace (during or after a
further configure) from attempts coming from an "old", still running
userspace.

During tcmu_open current code saves the struct inode pointer in
udev->inode. After unmap_mapping_range() on configure failure, we should
set udev->inode to NULL.
So udev->inode is either the latest pointer from a further open after new
configure. or NULL.
In tcmu_vma_fault I think we can retrieve the inode related to the faulting
processes open via vmf->vma->f_file->f_inode.
After uio_unregister_device and new uio_register_device I hope we'll have
different inode pointers for the "old" and the "new" userspace, making 
it easy
in tcmu_vma_fault to reject accesses from "old" user space.

Does that make sense?

> Best regards,
> Bin Luo
