Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454478;
	b=TYFp3q0fsiWYx3UpvZFJR+cI/vQsvEuG6mbZI/6b95YCjQk/eZiaszmwqCnjZo+K3iMq
	 sbo51J5WR87ci1N3WoSoj6i+v/RlFCXVvUXNnlreX2RUK3RXRrUL8epa8Y8i7zzKRjeyF
	 EjJYOG/MppsUD8LtA0E7rZvvaKK6pD6YoHV2wJOuXwA7AsiZ0oKJT131hXLvWn1lG5h5H
	 vLA2NNmIYWOmPfCBO5CkQDjB5ezU8iy0HvG/Op/EV5q3EPljXZnYsn4r2dVrw7T3uZ4ph
	 SbKJ/aNt6syVWbkHnCJwVmAfAvoduhfqBRK9z+qcILDX4xQYb1sNf2CBsAmzUWWYB+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ligAomHXnAZQ3ZAFC5J5yPCVIxP87VNdO170CxVIng0=;
	b=KfFL9dJ1t2Ghm+rXfA4G244/b06Ry5mDFx2cpZCt3obkcBh+FejcU0HLdRD8YMwx7NiK
	 OcjHAbAeTuukpLlQq32lhIsy4bT6eO0AdR8SUm7rRYjJ8pv0G9w1sNyeYB59IpVhX3sWx
	 BN2OkmRjdBHO957t6H3LsA0MlBo++v7r7CzOO7WeroZLllVsSSEQVoSAgXM9dDD+rFGMu
	 flPOqcligb4LxOc4vb8UL8mKJM0gEkDb7rCYCXqNbKfxDfGOI136GJCgrL593aGe7hkNo
	 P9W5528aODG+g+bY5N1TgpsqQLwewnIJjwP9MFnq0lsK+/U8MqgV07/0IWnScYlqRGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=unHwvqF+;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D475D606A684
	for <target-devel@vger.kernel.org>; Mon, 28 Dec 2026 10:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D475D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=unHwvqF+
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso4770215f8f.1
        for <target-devel@vger.kernel.org>; Mon, 28 Dec 2026 02:41:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798454476; x=1799059276; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ligAomHXnAZQ3ZAFC5J5yPCVIxP87VNdO170CxVIng0=;
        b=unHwvqF+f532bz1QB7L4xoHJE9UHyoTGyMYgeOEtE4D2PAjw0WyhwC1/0qTsiGIhpy
         612Snu3cq564/h3pFnOTh7IY5LMi2SQzAqafQS6QGK6xE3eSXxY4mVij2CRqzbhgkI/X
         keoewsA0YRf7sIdNlSuvNn7xBfQ53z+9GrXADCeoUmW1USd71l7AEH75FQcoD6A5T6z/
         e+fl/KzEuzwez0yXllU7vA8RytIuIKfhaICWtwu46a14OdgKVjmpiBOrrgHu8OE5As3v
         B/iKBsydT4L4/5eNPNgyVC5cz2jf6uqxuf5/RwhlxR5CtEYLc/YAJuYqR0EUdwZ4jVCi
         Nc6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798454476; x=1799059276;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ligAomHXnAZQ3ZAFC5J5yPCVIxP87VNdO170CxVIng0=;
        b=RH1TZnFMF7zaYF1nrNcRE41sYvQBeGdJCHJYC/0zAGBy7BegCL7nIoZhfvIKOIAjmr
         Uq8yU5m3V5WK+WRvxpldWo3pm17y7urPWV/Olvxx8I9kSX01BxFqqXKLXP38fXCECplV
         6C9BJO66Tx6qyWAutS11ff1vzcaXU8HtqG5af5XHYHOIus8kD4/MQynz0fnzCQGP7pt/
         UBG4khUR10QuD2jrez7EWAF0VUPLHJZ/z67GQjYXT41biQ726NJGZ3+fQxYw8zCmcBpY
         2tP7803sZacjLSmMyTQb/ZZeYCSBBWd2LiJbPok3ZHFUVB+0/kV/xqYaHHe7PlQ/KcFw
         1H2w==
X-Forwarded-Encrypted: i=1; AL+hErFdHOIfuZkVBvFFOxe60rDu817FOjVy/ZK6wMxCU45aMHBUu1Okd1e676dXgjQMhnj+UHQbxwXnGY/EjKg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE57P6cb/yMIAHy/jS4Li82W40nL1dXQOs7RLIef0mpqpactX+Y
	I4yXOOKmKPJmwSbJAQnIXEIf47hfh7/C1rjejIKS92RymSjB/6+CbGN7
X-Gm-Gg: AZFdTZeIIWk5evKljMI3Meyp7WISOYGlmAVZJlHW9pI7c/+Zh2+ZYWtgV6u2tb1O3cd
	nJLgKJ9cKSV83lwA7FOqOVP8D685uwDLj5COck/vysCS70VDhUGz5aqMrfGh5moWt2uo8jKym1o
	ZmOCg5x0ROFBuBI/ZM9IJy4/eaUU4yIS3HsXjo5Lofzv6kqp+MhwPkR0pT3bjVJAWL+zcVwv/JM
	kckoKn6JzTjvGMvRIyc5s5cjQnX32jRiiTrOXe71XphAVKIPxMh1Tv2srvjgYmhbZCruVyHiWlW
	LgEM3zQoDoTSkvjoz1EvmdwKVKvo5rgNcqQnF1YR4ONC60foBE+HR1c66Pi0ItlnN0U+4YzNboZ
	b7GNznXNYJ04N4Vdqxi8ucqat9i0+ebu+GuotUBdeiyaBajYqI/VtXCYjyN01GkUvhslKW1HWiN
	2IsOwsNyouymQYODWPTpC/P7ASBLUVf0lEJdvEZT++PP0oQws42IStNoyw6He7+OGO7Y68U3TOW
	1/zWk8aOUwYCyfqCplazxuzFYdKkPgxNmbhGtUNrqOpctwNXgnzXiltf9s28wGfqlcyz1hBuKTW
	b73ezwV358pPM1NTLuYMf6kcAwFuwZ/gKq7ZPfQHT3Q5P1rv9A68IN8MfhW0xRfGS/BJTGsPtzr
	5wZvdIGWYBVcFPKk8g10bEAaDcg==
X-Received: by 2002:a05:600c:4f4e:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bdcf8bd431mr291764705e9.9.1798454476029;
        Mon, 28 Dec 2026 02:41:16 -0800 (PST)
Received: from ?IPV6:2a02:810d:7e06:8500:c8f7:37c1:fae4:4013? ([2a02:810d:7e06:8500:c8f7:37c1:fae4:4013])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm710771985e9.6.2026.12.28.02.41.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 02:41:15 -0800 (PST)
Message-ID: <59657f1a-af27-46ed-8f15-c4e7ea849b9a@gmail.com>
Date: Mon, 28 Dec 2026 11:41:14 +0100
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
Subject: Re: [PATCH] scsi: target: tcmu: Fix kernel address leak via UIO sysfs
To: Zhengchuan Liang <zcliangcn@gmail.com>,
 "Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org,
 Andy Grover <agrover@redhat.com>, Nicholas Bellinger <nab@linux-iscsi.org>,
 stable@vger.kernel.org
References: <20261213231519.1506827-1-zcliangcn@gmail.com>
Content-Language: en-US, de-DE
From: =?UTF-8?B?Qm9kbyBTdHLDtsOfZXI=?= <bostroesser@gmail.com>
In-Reply-To: <20261213231519.1506827-1-zcliangcn@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 14/12/2026 00:15, Zhengchuan Liang wrote:

> TCMU copies the mailbox pointer returned by vzalloc() to
> uio_info.mem[0].addr. UIO exposes this value through the world-readable
> maps/map0/addr sysfs attribute, leaking a live kernel virtual address
> after a TCMU device is configured.
>
> This copy is unnecessary. TCMU handles mmap faults itself and already
> keeps the pointer in udev->mb_addr. Use that pointer in tcmu_vma_fault()
> and remove the assignment to mem[0].addr, which remains zero-initialized.
>
> UIO uses only the address's page offset bits for its mmap length check.
> Since vzalloc() returns a page-aligned address, zero preserves the mapping
> behavior.
>
> Fixes: 7c9e7a6fe11c ("target: Add a user-passthrough backstore")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhengchuan Liang <zcliangcn@gmail.com>
> ---
>   drivers/target/target_core_user.c | 4 +---
>   1 file changed, 1 insertion(+), 3 deletions(-)
>
> diff --git a/drivers/target/target_core_user.c b/drivers/target/target_core_user.c
> index 481b16f3e61e..6348a5ef0457 100644
> --- a/drivers/target/target_core_user.c
> +++ b/drivers/target/target_core_user.c
> @@ -1892,7 +1892,6 @@ static void tcmu_vma_close(struct vm_area_struct *vma)
>   static vm_fault_t tcmu_vma_fault(struct vm_fault *vmf)
>   {
>   	struct tcmu_dev *udev = vmf->vma->vm_private_data;
> -	struct uio_info *info = &udev->uio_info;
>   	struct page *page;
>   	unsigned long offset;
>   	void *addr;
> @@ -1910,7 +1909,7 @@ static vm_fault_t tcmu_vma_fault(struct vm_fault *vmf)
>   
>   	if (offset < udev->data_off) {
>   		/* For the vmalloc()ed cmd area pages */
> -		addr = (void *)(unsigned long)info->mem[mi].addr + offset;
> +		addr = (void *)udev->mb_addr + offset;
>   		page = vmalloc_to_page(addr);
>   		get_page(page);
>   	} else {
> @@ -2258,7 +2257,6 @@ static int tcmu_configure_device(struct se_device *dev)
>   	info->version = __stringify(TCMU_MAILBOX_VERSION);
>   
>   	info->mem[0].name = "tcm-user command & data buffer";
> -	info->mem[0].addr = (phys_addr_t)(uintptr_t)udev->mb_addr;
>   	info->mem[0].size = data_size + udev->cmdr_size + CMDR_OFF;
>   	info->mem[0].memtype = UIO_MEM_NONE;
>   

Reviewed-by: Bodo Stroesser <bostroesser@gmail.com>

Thank you.

Regards,
Bodo Stroesser

