Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797078295;
	b=EfewmjWASIEio+vRLfX7cyWKb5g/wryecZXnddpz2bGUr3fgJmHbKEJTHnKQfqGtRPQK
	 02aiQ8x97eo5ERIWqf8phV1ysO7VRWlKZaTP3urtDQ0GOCFnNOIXFuYuPSot10jUVIHcm
	 TNEjAg9iFbuAH4gcnTnBlS3n6ThB/gIyUugAh62gX5UI2l+4HIBO7UUmJLM2lWRCfVnRe
	 01vR8v80+HHHLcdPWYsvtG+KUYMirDH12A/gtWSI+N3oX/Sj3iAIICNpOYuCCWrpf/DVy
	 4EoV2uvUriM1OFKghY7cBPlNhGhC6hq9kWOhf1mjJUtVYppWXRq2HJTUxgVNujiuRYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797078295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=e6V02RGIoG0ldnLhGiOtrQZLrmrAOvA7YC/7nRwiyPQ=;
	b=YWc0XrdXt2I3I31zRFkhP7grxwvbPqmO7qzbhxwMgka4dwmx0RBJcw7u+/vIoaXmbXIh
	 uKaTB5iGG3mxQDJzX8c+fFkSpX/4mrmnBR+OEePlG4MN7nWtc3+DzLhxBwncDYk4t+clM
	 gqcMclLyqVfVkZAAsvq+2SKq+Ejq56skH8UkF4TbqQUsvNTvOLxRA68t/+lJ3y1Ay3+H9
	 bEDPKD52tmwUXG2w3zLlNTG2aZKChweUUNmJljAs53nHg1joJGovo3/uvk3dqqPJ6bmJ/
	 zZx805soQmcQj5WXI/vu8mBB6UuPYbYO/bz6HvRt7YOdh546sUMd5WRpFMx3VkyuPwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NfDvh8qt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E2EC606A325
	for <target-devel@vger.kernel.org>; Sat, 12 Dec 2026 12:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E2EC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NfDvh8qt
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-93a40a9a01aso180560385a.0
        for <target-devel@vger.kernel.org>; Sat, 12 Dec 2026 04:24:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797078293; cv=none;
        d=google.com; s=arc-20260327;
        b=TlLLifUJad6HYT14ZNzrhOf7vmnK/ML7sgDZ71moU33ouOmN18DB3xVlyohL3y1rHz
         NSvjIWsUnOjRVwFaQz40wbLQp07p1WgNTKmlgFDv1tjHCfS4bOhnH3Uaukrc0MhJ1AnE
         MZspRGy+h2Wxfdj1JaiFlQrwfdI9C7NhjjZszI5iXNU5Idx1VqWWZD6R8LPCtTiRNQlh
         zuQGxBHkc8w78qEje1Y1C8ibLuoWP2MaAcDPM0qqZQMMRfj0TZXnaKYwEMvJjvGPOw7W
         oamqk6A+ARywbyBFtf37o4tElffatcD53/wnw8MhYLPhJzuALKdbqJ0A3fqaeOQ4RrHs
         7FeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=e6V02RGIoG0ldnLhGiOtrQZLrmrAOvA7YC/7nRwiyPQ=;
        fh=53LVwjrd7jBl+WXFUH8UzrJQgeLvELh+sylqwNhI1Vg=;
        b=fKpdwSak9WtPwkxpYCU7a5NNsc5pgx6abqb0PTa+4Hlzp4jqnVaIhYTwuRHvkYsdy4
         Zbp5rc5gR8T7pMNHPJY094t6T5JqKfkBFm6zn2XlYYCCEB6W6bqE6Io1b6UX/womhcez
         ZYNJmLVnEOPz8g8FUgqapdwAi2VrDQxLeoN+Y2Meg7BEXZEuZ43HfSHBF8SZSYsCyzUD
         RTpsWTl7kjIhy9mzMwSbNw3m/Eqp1LdIf+H06eSNLKMsaRb6u1pXE0eht4Njw1rzeK21
         m9Sq4oI3tV2K5lb/iDY2q0VLV2R0LlKxDwY9Nmlhwnotv037/4haiJpFmJx8xg4AnWb9
         p4nA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797078293; x=1797683093; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e6V02RGIoG0ldnLhGiOtrQZLrmrAOvA7YC/7nRwiyPQ=;
        b=NfDvh8qtxAf9DwKKaP/ypocT2wgJhCW+uU8TVvfjeVfKoyHIEzF/5/h+O6uVmk3hG1
         O3kM3S4Yl7uSlInt9uB8a6uW7Ti1Fn6Yu9KDsc5/7PD4Lcpt/jTp4QBfl9WECDEQXYzP
         tz8osCrsWKPnhsoA/TIwX86ujOy4vAlXtV3g567SMNbSGgEofjD3PFBvL6LA4VTbM4q5
         XNtVU4TW7wanxC+cNsysbP0sqKnwXWwE3uBnwMxmyScAI6gfCrbeaNi2bBW7TXa5usLo
         SteZmX2VfYNic+4oFYDdD0amiHXqWtV8IwCIhOv74ACJ3TqO7EBCq2VDDO0oWKquu/YE
         fPGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797078293; x=1797683093;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e6V02RGIoG0ldnLhGiOtrQZLrmrAOvA7YC/7nRwiyPQ=;
        b=Er6v7VGEhiIhnxCZxHCB+YjblI+TObxivXNy1KjHlMjQfh1xgqP7ArEwhQ1628OMKQ
         C2ahZHn1ckc1ejrXVPj8DeLFjOaGspPRQWH4Somi8Yf7HW6QvwRLtP/7oveq828cl01n
         oQpvSDuJck9o+V9iW1yciT/55AfutG/kuJigT+Y/ZuoRbbP7eVGsn0DY1+tjQyhgKgsd
         UpMApMzRXhEoM4p5+FuunM4fwhOthbwAGQcfWSX4fB7dUtZCv8r4FnuMPt1ydVvdYGrA
         kwIG8YuRneGeBFcCP5aBm5wjVHCowPz4AKHlaMsgpzsMWum7S+igR+ejfgVFi0tmkBDP
         yXzg==
X-Forwarded-Encrypted: i=1; AL+hErHoAAh2Sd2NNgmF0OsJObNtQXeSYu8A2e9rsNBQf98ycAcdXcW9yIef3LEOjyzLad5k5bysda1FCsPAL/A=@vger.kernel.org
X-Gm-Message-State: APuU4Z+XBjA1Ed47NBm1DZ5DpF4cZI9WeOvq4UuxwxtO6tT/3oWqytX1
	R6rkctRfT6e1SxYbvqi0cVw6MX9EEPXna/nO7/cV0nxyk5TqxKHv/cpbYte/82txtVcw+adolVK
	nOUOwGd4YqjULp+F25cguGB4lT31WSK6fD3fn5f6Oiw==
X-Gm-Gg: AZFdTZdZ60q5biUvOD6ewkx2jO1UVjfFmBQdW7sVXnKJ+80GkVvQ56xcHIjbMwcf4Mq
	R/w3iIdDT2zXHq9iJf0tpgvlXw9RYRF4zonDtYpl00NHg83AAkgIQN7ShbR9w3RRdcI2Iek3yRU
	PS9NNuicTiWUiO79QHQxL/i9FZs59Gc1IOmzDFrkClq1nQ3CdqyPMJ8g9fz1yPNmUWyvwl0wDx7
	UBllKwziz2ROsYOqQtoQVARQkTg3P5gZbiqZfI4Agbckb6v16AdJ/k8cwtff4oMaGZVYdbKbpp3
	Z0GKGFkXJRxvStWncIR3WjL5bRnAvEHh7y6mJ4NTLuDMvKLJxU9/g/4PjwvKCfP7HHy9dpu2gVo
	u6zrvA/jgHPDivRKIP6ASPo07lgLWf+gXdbfPe9ZI7fh4//4oGxRdQ6kWXA==
X-Received: by 2002:a05:620a:2995:b0:94a:cd45:78ee with SMTP id
 af79cd13be357-94af8793786mr319944085a.21.1797078292650; Sat, 12 Dec 2026
 04:24:52 -0800 (PST)
X-Mailing-List: target-devel@vger.kernel.org
List-Id: <target-devel.vger.kernel.org>
List-Post: <mailto:target-devel@vger.kernel.org>
List-Help: <mailto:target-devel+help@vger.kernel.org>
List-Subscribe: <mailto:target-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:target-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:target-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212103153.13627-1-physicalmtea@gmail.com> <sashiko-outbox-265441@kernel.org>
In-Reply-To: <sashiko-outbox-265441@kernel.org>
From: Jia Jia <physicalmtea@gmail.com>
Date: Sat, 12 Dec 2026 20:24:16 +0800
X-Gm-Features: Aa3M54pylKja8qu1VNeLAKWFKm7Km2Blnfstct-gdfceHU1Ni_mE9gJ0Ee4zYyM
Message-ID: <CAJwVaM+vW=sTLY3+9K9RF=Vuw_jiruZ8z7trhsBAjDGb2Ctp+A@mail.gmail.com>
Subject: Re: [PATCH] scsi: target: sbc: reject protected WRITE SAME before DIF processing
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] scsi: target: sbc: sbc_setup_write_same() leaves
>   cmd->data_length mutated
> --
>
> commit 159903d83ad8a54ad365e5e1888bc73601dace7f
> Author: Jia Jia <physicalmtea@gmail.com>
>
> scsi: target: sbc: reject protected WRITE SAME before DIF processing
>
> This commit rejects WRITE SAME commands with a non-zero cmd->prot_op in
> sbc_setup_write_same() before DIF processing or backend execution.
>
> > diff --git a/drivers/target/target_core_sbc.c b/drivers/target/target_c=
ore_sbc.c
> > index d50be66d32b95..e8b4c17a7994f 100644
> > --- a/drivers/target/target_core_sbc.c
> > +++ b/drivers/target/target_core_sbc.c
> > @@ -342,6 +342,11 @@ sbc_setup_write_same(struct se_cmd *cmd, unsigned =
char flags,
> >       if (ret)
> >               return ret;
> >
> > +     if (cmd->prot_op) {
> > +             pr_err_ratelimited("WRITE_SAME: Protection information no=
t supported\n");
> > +             return TCM_LOGICAL_UNIT_COMMUNICATION_FAILURE;
> > +     }
>
> [Severity: Medium]
> Does this error path leave cmd->data_length mutated by sbc_check_prot()?
>
> When WRPROTECT is set, sbc_check_prot() overwrites cmd->data_length with
> sectors * block_size before this check runs.  On TCP iSCSI with Immediate
> Data, iscsit_process_scsi_cmd() now sees cmd->sense_reason set and tells
> iscsit_get_immediate_data() to drain up to cmd->se_cmd.data_length bytes.
>
> For a single-block WRITE SAME carrying 520 bytes (512 data plus 8 PI),
> cmd->data_length shrinks to 512, leaving 8 unread bytes in the TCP stream
> and desynchronizing PDU framing.
>
> In addition, iscsit_handle_scsi_cmd() still calls iscsit_allocate_iovecs(=
)
> after the CDB parse failure, so an inflated cmd->data_length from a large
> sector count drives an oversized contiguous kmalloc.
>
> Restoring cmd->data_length and clearing the mutated protection fields
> before returning, or checking protection support without mutating cmd,
> would avoid both regressions.
>

Thanks for pointing this out; I'll fix it as suggested and send a v2

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212103153.13=
627-1-physicalmtea@gmail.com?part=3D1
