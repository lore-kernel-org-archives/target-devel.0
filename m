Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657937;
	b=RgskK6/bzAGQp5h/8VW0xsDGQcO6YXM1pcW5pdrbHcaFx89D9RA/FpafZZbyrjcvB+Zd
	 j5IEauJF9QyFbpXjeiMDOFqgu5z98cjLRcPwOOMiMyKiq1A9ATOiZh2zBWV8cjAWh5tPS
	 qv1UO84uVIwjHuNGPqFDA0Enm/ErjQTsNoiYXEL/H+0CgvqOLHeq2TzE5jo0Tdg+DOsSa
	 /w2pgrwyBwXlTDUm058GAfm9LDrB4cdLDEU3XNTfDiMIXEO+u3JCamT2wr0jQw6zlCa61
	 dI2ApOSmLSsL+9FBNkvbbIAcl4+boIbKHQ1/hgihqJ9X6r3UyH2HK9inYhzFTUml9fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1PfEuSKFSMGvyBXlIBv5gF/vMw33eNx5D86J6F9tJ/k=;
	b=LsIDDzWbk5PwpybFNjd7UDRVbLwWOkvp+czTJx10kixJwBkPqqYzIyCtn0/7t+IMHhF1
	 KXz1pMI/UlaXKlrKg/kQqdulb7SkmYF5QOiAFnw4Exi9ZZu00HyNCyYlbHuyeFwSLCedj
	 t6i6eVVn25rZMO4bnrdFxTSbZjJyYgrRbCfLUAArezyt4Q1/4p0pxubxc5AuEP/1YbXGv
	 sqCHcVm4mdxWMEnWGYmqS+hGRd9Ju2GO/gxMR/Wu4+Xd1XF4rioVSbvMse0EAYmSqhrk9
	 NxCbv1my9CGtHjoy+32CKeQfWQhdC2hLnt4/Wkt/nSxNbBGIgjTDxxeqjofC//1dJwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IH60zhtE;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E21C606A684
	for <target-devel@vger.kernel.org>; Wed, 30 Dec 2026 19:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E21C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IH60zhtE
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so69051655e9.1
        for <target-devel@vger.kernel.org>; Wed, 30 Dec 2026 11:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798657935; x=1799262735; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1PfEuSKFSMGvyBXlIBv5gF/vMw33eNx5D86J6F9tJ/k=;
        b=IH60zhtE+vJywn/Wh82KUowNGWGyi3VkHeLiJW2TQ9cC2pO9OaULhZHi7eqVy7cwcH
         JGEuTCU6lNaM9g9EbkpEkeL3hPb/wgPsVOA/MmCw6xn8SXpKL/BU9V9X3x5Q7Rb30A2j
         Vb/lJ/ghhtpgKEvdoIaO4rdfEdypokIP8hB/nAUZdKDd22dMFxkokkyWjYBE6EFzZIx9
         v+RGfEmO7dj7xUPOMyBFB5Bzat06/FyummqrwZwFAe+SSWhDbAhxmv6GPgaPZGvnbMqd
         wnPhp/99NfBj9b1DPBTW7wPss4QI50w3z0/8rQrrREsR6W2xpCBzrJRfkOsZtChA70if
         saWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798657935; x=1799262735;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1PfEuSKFSMGvyBXlIBv5gF/vMw33eNx5D86J6F9tJ/k=;
        b=eX1I4Drq5p6LSqK0XZqRm72HwBVHl9fDTAZnlVhVTstSwGHMKiiAKiGzgiDGZ5gWE1
         QKQP6HpEA5x9Qr9Sfb14wb4V/8QWtabbVdzQdYt20PVJxNIuyPoUyZjURcUq7Ea6kiWD
         hloydL/0aGntsUaTkBouATnK3ynX0rrJ82O5uQ2aCYd+c89W8mloJleEUlbSaFzjrH6F
         NBuK7LizsAsIjPncL2GKL2eT5tDN781agIUHBRlm+7xvU2KSIY8NMpsr0d/rZwqiUIPF
         YTaEul2izuVOxVYZggjboRYUwj7y4DtowCkTtYxbT/muQgRPHRIUZg361DJJeCJwih1M
         xq2w==
X-Forwarded-Encrypted: i=1; AL+hErEEPCgrnIalUu1AYA3A9cr3h71t2Ogs0ECWM/+Qs6CBXU3rQbxxj/zEN990fgj5RKQUS8KPVQvDMD05I6A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpcz/EBR6mqOjDSoTl3kakWvBKNbVRg57/4QukZPfGBxYfsGgC
	9se98vw3VwIm9k8dVee9dXRYLBToL00D3Oi5sOI7+koksoifNxZ3XAcXQkJ4Pg==
X-Gm-Gg: AZFdTZe/WhflOuE9G5uSIcFPLSC/SZGdyOpdBHruFheVl5PWtJZTZNM0I0+bbuxnAtK
	6dddvGaoptGL9N8hzkW2Tmi2mbPUWRkUqx2cwUIzgUZ8pb1xfHbKEUY9ScF5uSsmQKWVnigB3Pk
	phQS95bb+4hlsAW+i3m/9uKQFo0CpdtMB5IyrgIU4PvPH9MuhVfqtQDnmrb6kGAqZL+OMliXD4i
	jxBkZqjNYCZgBqOqh8koXMQePrVuY+zzeXzKOChsoj+Dzzs6yyBTLDnoWbR+94e4y2QuydHnfjk
	E1BLi659UyTu3ZkKMdZhoUXbwUgItsNW7j0SWm1OtIVDhvrav21H6o0Mus9vUKX9INXeDeJBUsG
	MsFC6pvrs7Lb5MdvNMjdm7T9nCuS4T3Nlw1GNx8jsaTmgG4H4lqQHvFDDLYax28jd7hvRqKIRTp
	mghreO4t4dUdMcGOXM5AtAWwXaBHw7zQoGhOgpMkZSZ8YKl96V47se4acLXBSVS9sdx4mONkjWT
	WoVS7TfW3paJwZgTblmHgqcp0XbKWPW1wbT2e3OJMQaOQzg9d+/5OkjaGAsXnP4EU5WngSjBso0
	Q7THSZ8SmCX+tRt0MO+499ZOvnhhXzPq8M+loxjApz0pskPUX2/l4iU5hs3KKPplcUwM413wwh4
	ViCTU87wpGxbnXNq9McLSSegoRFBLQl30OOc2DgFDj7gwu7c=
X-Received: by 2002:a05:600c:3507:b0:4bd:93a4:5101 with SMTP id 5b1f17b1804b1-4bdcf8b9125mr436621395e9.28.1798657934847;
        Wed, 30 Dec 2026 11:12:14 -0800 (PST)
Received: from ?IPV6:2a02:810d:7e08:8800:e4c4:7fd4:ae00:4773? ([2a02:810d:7e08:8800:e4c4:7fd4:ae00:4773])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm1074220795e9.2.2026.12.30.11.12.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 11:12:14 -0800 (PST)
Message-ID: <440ea5b1-c68f-4361-9ea9-90623da8f703@gmail.com>
Date: Wed, 30 Dec 2026 20:12:12 +0100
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
To: luob87709@gmail.com, "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261224040801.486-1-luob87709@gmail.com>
Content-Language: en-US, de-DE
From: =?UTF-8?B?Qm9kbyBTdHLDtsOfZXI=?= <bostroesser@gmail.com>
In-Reply-To: <20261224040801.486-1-luob87709@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Bin Luo,

thank you for finding this issue.

While your patch AFAICS fixes the bug in tcmu, we still can end up with 
a userspace process holding fd and mapping to an already unregistered 
uio device, blocking further attempts to configure tcmu again.

I'm wondering whether we better should wait in tcmu_open while 
tcmu_configure_device has not succeeded yet and then check in tcmu_open, 
whether configure was successful?
Therefore in tcmu_configure_device we could acquire udev->cmdr_lock 
before calling uio_register_device and release it after having checked 
the result of tcmu_send_dev_add_event, resetting e.g. mb_addr in case of 
error.
In tcmu_open while holding udev->cmdr_lock we can check for successful 
configuration (e.g. mb_addr is set). If the check fails, return -ENODEV 
and thus refuse the open.

Best regards,
Bodo Stroesser


On 24/12/2026 05:08, Bin Luo via B4 Relay wrote:
> From: Bin Luo <luob87709@gmail.com>
>
> In tcmu_configure_device(), uio_register_device() exposes the UIO device
> before tcmu_send_dev_add_event() waits for userspace to handle
> TCMU_CMD_ADDED_DEVICE. Userspace can open and mmap the UIO device during
> this window, taking a reference on udev->kref via tcmu_vma_mapped().
>
> If tcmu_send_dev_add_event() then fails, the err_netlink path unregisters
> the UIO device and immediately calls vfree(udev->mb_addr) even though an
> active VMA still holds udev->kref. Unregistering UIO does not revoke
> existing VMAs, so a subsequent page fault in tcmu_vma_fault() calls
> vmalloc_to_page() on the freed mb_addr, gets NULL, and crashes in
> get_page(NULL). Skipping tcmu_release() after UIO unregistration also
> leaves udev->inode stale and TCMU_DEV_BIT_OPEN set.
>
> Unregister the UIO device before dropping the configure reference, clear
> udev->inode and TCMU_DEV_BIT_OPEN, and skip vfree(udev->mb_addr) when
> kref_read(&udev->kref) > 1 so active VMAs remain valid until unmapped
> (freed via tcmu_dev_kref_release() or on a subsequent configure). Keep
> freeing udev->data_bitmap (under udev->cmdr_lock) and info->name on
> err_netlink so configfs parameter updates continue to work once configure
> fails. Serialize tcmu_configure_device() with a TCMU_DEV_BIT_CONFIGURED
> flag to prevent concurrent enable writes from racing on udev->mb_addr
> cleanup or double-configuring the device, and return -EBUSY while an old
> VMA still holds a reference.
>
> Fixes: 7c9e7a6fe11c ("target: Add a user-passthrough backstore")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>
> ---
> Changes in v2:
> - Only defer vfree(udev->mb_addr) when kref_read(&udev->kref) > 1; still
>    free udev->data_bitmap and info->name on err_netlink so configfs
>    parameter updates (max_data_area_mb, data_pages_per_blk,
>    cmd_ring_size_mb) remain allowed after a failed configure.
> - Serialize tcmu_configure_device() with TCMU_DEV_BIT_CONFIGURED
>    (test_and_set_bit_lock / clear_bit_unlock) so concurrent enable writes
>    cannot race on kref checks or vfree(udev->mb_addr).
> - Update Fixes tag to 7c9e7a6fe11c ("target: Add a user-passthrough backstore").
> - Fix Signed-off-by capitalization to Bin Luo.
>
>   drivers/target/target_core_user.c | 44 +++++++++++++++++++++++++++++--
>   1 file changed, 42 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/target/target_core_user.c b/drivers/target/target_core_user.c
> index 481b16f..4c5af81 100644
> --- a/drivers/target/target_core_user.c
> +++ b/drivers/target/target_core_user.c
> @@ -123,6 +123,7 @@ struct tcmu_dev {
>   #define TCMU_DEV_BIT_BLOCKED 2
>   #define TCMU_DEV_BIT_TMR_NOTIFY 3
>   #define TCMU_DEV_BIT_PLUGGED 4
> +#define TCMU_DEV_BIT_CONFIGURED 5
>   	unsigned long flags;
>   
>   	struct uio_info uio_info;
> @@ -2214,9 +2215,30 @@ static int tcmu_configure_device(struct se_device *dev)
>   	size_t data_size;
>   	int ret = 0;
>   
> +	if (test_and_set_bit_lock(TCMU_DEV_BIT_CONFIGURED, &udev->flags))
> +		return -EBUSY;
> +
> +	/*
> +	 * If a previous configure attempt failed while userspace still held a
> +	 * mapping, defer re-enabling until all VMAs have been released.
> +	 */
> +	if (kref_read(&udev->kref) > 1) {
> +		ret = -EBUSY;
> +		goto err_configured;
> +	}
> +
> +	/*
> +	 * Pair with the release semantics of kref_put() in tcmu_vma_close()
> +	 * before freeing the ring buffer kept alive from a prior failed
> +	 * configure.
> +	 */
> +	smp_acquire__after_ctrl_dep();
> +	vfree(udev->mb_addr);
> +	udev->mb_addr = NULL;
> +
>   	ret = tcmu_update_uio_info(udev);
>   	if (ret)
> -		return ret;
> +		goto err_configured;
>   
>   	info = &udev->uio_info;
>   
> @@ -2306,17 +2328,34 @@ static int tcmu_configure_device(struct se_device *dev)
>   	return 0;
>   
>   err_netlink:
> -	kref_put(&udev->kref, tcmu_dev_kref_release);
>   	uio_unregister_device(&udev->uio_info);
> +	mutex_lock(&udev->cmdr_lock);
> +	udev->inode = NULL;
> +	mutex_unlock(&udev->cmdr_lock);
> +	clear_bit(TCMU_DEV_BIT_OPEN, &udev->flags);
> +	kref_put(&udev->kref, tcmu_dev_kref_release);
> +	/*
> +	 * Userspace may still hold an mmap VMA referencing udev->mb_addr.
> +	 * Keep the ring buffer alive until the last VMA closes (freed via
> +	 * tcmu_dev_kref_release() or on a subsequent configure), while still
> +	 * freeing data_bitmap and info->name so configfs updates keep working.
> +	 */
> +	if (kref_read(&udev->kref) > 1)
> +		goto err_vzalloc;
> +	smp_acquire__after_ctrl_dep();
>   err_register:
>   	vfree(udev->mb_addr);
>   	udev->mb_addr = NULL;
>   err_vzalloc:
> +	mutex_lock(&udev->cmdr_lock);
>   	bitmap_free(udev->data_bitmap);
>   	udev->data_bitmap = NULL;
> +	mutex_unlock(&udev->cmdr_lock);
>   err_bitmap_alloc:
>   	kfree(info->name);
>   	info->name = NULL;
> +err_configured:
> +	clear_bit_unlock(TCMU_DEV_BIT_CONFIGURED, &udev->flags);
>   
>   	return ret;
>   }
> @@ -2346,6 +2385,7 @@ static void tcmu_destroy_device(struct se_device *dev)
>   
>   	/* release ref from configure */
>   	kref_put(&udev->kref, tcmu_dev_kref_release);
> +	clear_bit_unlock(TCMU_DEV_BIT_CONFIGURED, &udev->flags);
>   }
>   
>   static void tcmu_unblock_dev(struct tcmu_dev *udev)
