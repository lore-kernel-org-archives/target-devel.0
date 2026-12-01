Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796153644;
	b=VXqnd2PTC99wpPbjI9V5ioUNps1/gADpQAdigsJFsdqYg8UCOopogDytCx+TAFiRecHA
	 nmifTvIpDFfsPZdx5qz0I0MvbE6PyXNaeGQDDOms0ez+zqWmqAxrwY4eWcuYFMlLAGelg
	 FHNDWrxy2SEKn0Yt6SWyHKL9fNVfiOsvOXMgcVFf+K7XCeEFTd609Y4m8aBUTI2ejrfAM
	 aFM5IrmVHSbP8NX3wLd6pDRxWYkktpDJOSu8T+1dvV8JZDNhevvtTi5uGDY/c4zZMyCNg
	 oDnp2L4FrY9PYJ+drGv2J1GrM62GlpCSN8RWcmxmcjOHxvvU+MHSKRpD+JxAuPcTeYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7/yiGvoe/WSGUWmM4eJMN8nNMztXrZQcT99wF0plj1c=;
	b=BNI0dG3UFkPt2UqlezwCAHun0J+Tq/tABwHf91Z088YX+c59AD4YEwhsqbzyoZlVggyG
	 kfRyMbRVY+knOEkG4ir0QwI09YMLH2i7AH3VKSDTYP+iC437Nft+mOmdvtYvKr6OnInhU
	 KE/8Tbxy8daTmf8anS+04uGLIYf8i2zsQk7ZqFiOr5ltZZ4pBd2ZpiFJBv9PkwTcoGroM
	 fsYMUhBzt7ZeJIpTW/5o5tPmdFA5hF8I5lcExJaqf7Ffs5/AsbNlnnAvObeLDk5xsbDbj
	 K7nd7MfHPq17GyRidgP0SHfQw/LDERNaiQcAUII5FXk7qgOeoiHBUSbWPkUqR9w5r1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rac7PBLB;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CECCE606A320
	for <target-devel@vger.kernel.org>; Tue,  1 Dec 2026 19:34:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CECCE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rac7PBLB
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48dee593f18so11635945f8f.3
        for <target-devel@vger.kernel.org>; Tue, 01 Dec 2026 11:34:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796153642; x=1796758442; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7/yiGvoe/WSGUWmM4eJMN8nNMztXrZQcT99wF0plj1c=;
        b=rac7PBLBsrhQMBAfdXMYVe1Q8aZU7DZktzwcaX3Zdhmy72fwEC3zn8yJM8RyLtofsW
         Bv0dAttTQv2z5WlysnosZwtv3BCBodPVtdDY54KCGLQpnb0LSkCzcorIDFInkxsvtp+c
         MLR69BP/RXjxvbP82g3uWlov9fc7La9X1GtqcgQavT8bD/DaHNEPrNk//jGXzX1pTTS9
         GQgTxAaDpe3ix+2g07J5sz5mafJ5B8IWD8JtlTAnhLYGjimhEQViQf4G8RQRcpYM7vdR
         6xTmnOMW0elXaQOAe5LojZGshrHoTX2sy8xQYqeAtR1duJJznVRikfgE2Bv0tOv9lSEQ
         duLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796153642; x=1796758442;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7/yiGvoe/WSGUWmM4eJMN8nNMztXrZQcT99wF0plj1c=;
        b=dk92s+/xOD3gFGA9nGZUIuLE4qdZCWsD16Y2AVgAcMGpGSHq0yv5U5KPWTpGMyf36G
         gatQZlYFr2HSjzQc1E36PbLlTjajdeA7JnSAVmQDvd7kNNOD7EJT0t0hNQBO0OGtOmRF
         sXmFKgHdVyYNFG7+VAV62u+8c7XRKPTpZx4sD+yIOYt6UDsQhzoJT3As9nvBsqHUSy6n
         DLLtU20CMHXUrztIMnCflcm/mnhMhGsBtBBD/ZFtmLAeOAYNfVbdEvLXJ9+TTmQZd7u2
         I1NG0HezVyxwk5jqqEfx9w470oy22G4XWuaKPQ/N8O2dvl1G00DJzfdC+JXFyfN1eO4J
         Oz0Q==
X-Forwarded-Encrypted: i=1; AL+hErFF/5Hzln+gwB7Acbrm32G9ZnpBImGe2RraHN2L3MSQ1vqYfgppGFSKYNbxtoyaJ2uNMsP40896J7yyESc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/xNZq7xWdNNxACgzG3WTeBFeviCCYAihPmXOSeCSiCITwDzgoi
	ocQVQeOr2K3rYqh6FAFTUiZc2hM1TLqnoqw/utR3Lbd1e4O78QrMmSdQ
X-Gm-Gg: AZFdTZeKgZzQ7VYWSlOabtdtPChYuySRMOd9Dx9aFvpFG+dVIOMJFFmVY4oc5IJA3Q/
	+lAcfNofvZOxHmCLu+SosqrXaGCJcvMCodeADoDELBHALumd2EXN4NRMRsJN834gM9nP7raFgPj
	D1J3JATnazpWbQb+HhOJ/gPMv6TN/jCoM5mQIj/Z8tH2EpK4bNlYjcC7aotqoxKJzBMKKXhBAUO
	lok78RFcNsypLcLNsvS9esOPDVjTwe0AtY3xLi/j8LSxsUIKiyeNA5USJ6SKtxjbBb19ZC0QfMY
	sfB5nQRFCFbirPxMGsPo+Ld8+uLWv6SGCp2wuoNBdok4HSyeKlDtaX+zvQM5V8qqK1fJ+1F20DY
	c0340EzPdV+AidYLd+GNRBPH3bt9ZWVlmIrprCEmFkaAYgMTYqg2b0+tjBg8D97i/9dYQdImyIV
	HUIXrlnWeZ1LEbrUPszexxsOwnSnK3yjewcfiI0uahb3NaD5U9IPk4qGahKwYx1gOuA5TeKtECI
	vYpx3nPVY2Y6DjM9Y8e/i3BdN/6mE/vMelSaGtI9ldrR93Q9KnRgzOXQ44wM7URPAqWktmPc4yj
	aHr7aQQ0cDFCdkPLWGTPIIpsfRFdVdMakVXfm5NRPnzpVIiVgK4afYsxEnUMC8ABS08DW9aQ2Ea
	r
X-Received: by 2002:a05:600c:8184:b0:4a3:5a7b:6002 with SMTP id 5b1f17b1804b1-4bb8881e969mr736687695e9.28.1796153642014;
        Tue, 01 Dec 2026 11:34:02 -0800 (PST)
Received: from ?IPV6:2a02:810d:7e03:5f00:ff3d:5e0f:31b3:cce? ([2a02:810d:7e03:5f00:ff3d:5e0f:31b3:cce])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf6804sm72412194f8f.10.2026.12.01.11.33.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 11:34:01 -0800 (PST)
Message-ID: <b58202d8-8030-48e5-a8aa-3fbedc4c85aa@gmail.com>
Date: Tue, 1 Dec 2026 20:33:59 +0100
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
Subject: Re: [PATCH v2 1/1] tcmu: Fix inode use-after-free in global data
 block pool
To: Tao Zou <zoutao@linux.alibaba.com>, "Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
References: <20261127023346.37933-1-zoutao@linux.alibaba.com>
 <20261128132934.11219-1-zoutao@linux.alibaba.com>
 <20261128132934.11219-2-zoutao@linux.alibaba.com>
Content-Language: en-US, de-DE
From: =?UTF-8?B?Qm9kbyBTdHLDtsOfZXI=?= <bostroesser@gmail.com>
In-Reply-To: <20261128132934.11219-2-zoutao@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 28/11/2026 14:29, Tao Zou wrote:
> tcmu_open() stores the character device inode in udev->inode, but
> tcmu_release() does not clear it.  If tcmu-runner exits while the LIO
> configuration remains, delayed global data-block reclaim can later
> dereference the stale inode in unmap_mapping_range() after the VFS has
> freed it.
>
> The open file and its VMAs already keep the inode alive while mappings
> exist, so no additional inode reference is needed.  Protect the pointer
> with cmdr_lock, clear it in tcmu_release(), and skip only the mapping
> invalidation after the final close.  Block reclamation still runs.
>
> Fixes: b6df4b79a551 ("tcmu: Add global data block pool support")
> Signed-off-by: Tao Zou <zoutao@linux.alibaba.com>
> ---
>   drivers/target/target_core_user.c | 9 +++++++--
>   1 file changed, 7 insertions(+), 2 deletions(-)
>
> Changes in v2:
> - Drop the extra inode reference, which did not pin the mount or
>    sb->s_active and could leave a busy inode during filesystem unmount.
> - Clear udev->inode in tcmu_release() and skip only mapping invalidation
>    after the final close; block reclamation still runs.
> - Test the original reproducer and a separate tmpfs unmount, reopen,
>    delayed reclaim and device destruction scenario.
>
> diff --git a/drivers/target/target_core_user.c b/drivers/target/target_core_user.c
> index 80da90a..481b16f 100644
> --- a/drivers/target/target_core_user.c
> +++ b/drivers/target/target_core_user.c
> @@ -1959,7 +1959,9 @@ static int tcmu_open(struct uio_info *info, struct inode *inode)
>   	if (test_and_set_bit(TCMU_DEV_BIT_OPEN, &udev->flags))
>   		return -EBUSY;
>   
> +	mutex_lock(&udev->cmdr_lock);
>   	udev->inode = inode;
> +	mutex_unlock(&udev->cmdr_lock);
>   
>   	pr_debug("open\n");
>   
> @@ -2000,6 +2002,7 @@ static int tcmu_release(struct uio_info *info, struct inode *inode)
>   	if (freed && list_empty(&udev->tmr_queue))
>   		run_qfull_queue(udev, false);
>   
> +	udev->inode = NULL;
>   	mutex_unlock(&udev->cmdr_lock);
>   
>   	clear_bit(TCMU_DEV_BIT_OPEN, &udev->flags);
> @@ -3255,7 +3258,9 @@ static void find_free_blocks(void)
>   
>   		/* Here will truncate the data area from off */
>   		off = udev->data_off + (loff_t)start * udev->data_blk_size;
> -		unmap_mapping_range(udev->inode->i_mapping, off, 0, 1);
> +		/* All VMAs are closed before the last fput calls tcmu_release(). */
> +		if (udev->inode)
> +			unmap_mapping_range(udev->inode->i_mapping, off, 0, 1);
>   
>   		mutex_unlock(&udev->cmdr_lock);
>   

Hi Zou,

thank you for this bug report, the analysis and intense testing.
I'm still wondering why we didn't see crashes in the past. Probably 
block reclamation isn't used very much.

V2 of the patch looks very good, thank you.

Reviewed-by: Bodo Stroesser <bostroesser@gmail.com>

Regards,
Bodo Stroesser



