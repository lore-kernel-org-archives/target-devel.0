Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796355830;
	b=FzDZJn0MbGFLDpoHLA9TkwiReUJKiZrOVTVgTXfhY5mLWNQ4AqmsuMkjMTq54eNedv6T
	 4dnrryo5lSdKEgBpmZyl6HeZXzckwkufQY/3FtT8v2R+BWfe680U3xlZZw4WQRU7550n7
	 wb+FYvd99xiuI9tGNYqxkt7WFlz4arNahR1dCTIeon+Y+u4+HMOr1ZiG70JYNkzje02Vl
	 3V98/TqRhL5CtcDvl3jUv1E079HhI1lc0odN8gsq//a9mcMyQ8dnencSOiqTo6nJ4Aoh+
	 NMfYyqxm4X6hfU5PpdGqGqaukQaGca1/4wlahULUn5misiEfYvBbAJKYVw5R1SfvuRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796355830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wXcQbiVaSnt2PO08DEpbA/S8Ap6n5J3LllAkkl9El18=;
	b=k6E9iL7DNba0ke3um8CBTvTxRlQ6aFZVoErKyzD8ZZo/TX3dBfqxo4K/q2pbd8IKkdLw
	 zjW/rtwxE9DpbuD8ANWoa+HBsFtPpOExaJWFOi6zVNGryBZNrbkb3rSLpKhEzDuTuJWJz
	 q+bVUAL2APFhC53d0S+YB7qLIIrqGgdPkNhHe98+DFpfaP7d4QEL6zYxh87L9MwmQzqk4
	 AQ20mW0q9bpvwSBYYOpV0m0sjws5woK+UyjwrL+TuyjQXnNpxD6d/PomT18r4foyKFeJV
	 S52zhVPgrsVetqPvfrtWdObeecyWwV3JrcMv8UH8Wzj5Hiq3TOiQdmfAFu4qbYCPlEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="MO+KhcN/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABDA0606A32C
	for <target-devel@vger.kernel.org>; Fri,  4 Dec 2026 03:43:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABDA0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MO+KhcN/
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so539775a12.1
        for <target-devel@vger.kernel.org>; Thu, 03 Dec 2026 19:43:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796355828; cv=none;
        d=google.com; s=arc-20260327;
        b=NeC7Pm1l1ebWfcIDjj/fy/1YTTpyGcEuRbe5MAIr+dTNgkaKMiR34XUwhK3KN11bTZ
         rCdNV6AdGRaurEKPBgIQ9tvos2q8ha2FjirroHaKnoZFsfKnkumD5DKw8C9eq9jMRTpn
         6hFWtoUYGdJmV8s9PtEAtLngdFaMlIBUZ5hAoeRFapDvjdSKJMI5XJGO4t97xsLWsWnP
         UmJWikUAR7mMdUHez7oujS47Qz5I1GZ+dcijvHZe0Z2jMIk5sQRgpftJi8fwrpVfm44g
         pd8RoLqiJvhfbgNKKBqrEO/C9FYED7J3eht40es9yUPlGnj460Kfl1XJ1jEukOO0K8ql
         FIGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wXcQbiVaSnt2PO08DEpbA/S8Ap6n5J3LllAkkl9El18=;
        fh=RwFrGExIawQD5MWLjjZHVl/nBuf5Fvo+VQtV1YIwdd4=;
        b=DRonQbvW+T3+uKLA+etT/S6QLqBQ5g+SFNrOJ6UBWBYgq33/R7coJ5l0G+LlLoXvl/
         6LpI1ugnYzQtkYKYdH0OmH11KQk5qPqIjKkNgz6VSRFhd9qKs6X/4hYYDnWuOahflm+Y
         aEDcsR7QjyvVWRF9uHczvwRl30tH/hKOkfoShjG54jLRB194tc/GUCaKislQ+UffdonV
         0PhizHTAbnNBIH/bjgcEr+zUkbGYRMAUpKvzJPuMURKuNmIMXrWkX9oufNsu+4vQEfxE
         BIu9Vs+rG67uLzqvIl53rkBFvtizT2vm4qQpAqEa8xFW4+BA++khjBM4FLIaxPAFa9rD
         bi+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796355828; x=1796960628; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wXcQbiVaSnt2PO08DEpbA/S8Ap6n5J3LllAkkl9El18=;
        b=MO+KhcN/nHK2RtTi+8Bbfbo56cHBia2VDJO9ZACs+5VfRJzR0RLv8nnSnkSDSTi3KB
         oXH1TBRmCJXNnheS9XaI2bsHtMx0n72r7yuISIN2dLAOr0DNVcGaKx32Zd4YAYimtsmE
         Zr1OjFVX2aOCgYMHO2jnCRZPGbRlsed2PC/0JeUrLb7g1yxPsgpnNcgTvAZmeLvmV0R4
         OJJc3uscvIfZ726vD5hZyI4RnY/tjJPO8pRaVgvA6NQNQpQCZWlwQJ5cXnVPl2jWvjoZ
         vLisbNIb6zsBcXcC6u9h8aC5cDxID2Qs5JqpQRFpoMFSuvJjEJdUO3gaqkknFpswZOo1
         cv0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796355828; x=1796960628;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wXcQbiVaSnt2PO08DEpbA/S8Ap6n5J3LllAkkl9El18=;
        b=gV9erEifdDhPyrJvTrqhI8dUAtxZjM1j0Rrq4OCg2sRtpinBui7MBa/bwlB0+N8Bhl
         +G2D/G1dUszMQkr2lRtJU8I4DWLcKLMqBdEBE/PaAL8E34i6TguqDgYO1gM8T8JL9wWM
         NOwbev7LMhr1tzLtFgEDiHkgf+IzXjT58v6DsnwzzHn0AMOaKQdeIakfaRCAYfDACv0o
         NCbNVQMpj2sINJ+mlAnnannkWzBOPkpm+bk1aaZCy5oh5JxBlOcsjf5L9Y49mqgtdQIe
         Z4RkmLmwBJOgy60viIY5uPgxhuZcSM+p8sSKAck2SV8u0StuaXp6of2FxXpWWQBaPoNI
         iMWw==
X-Forwarded-Encrypted: i=1; AL+hErFaLMcZvAy+WpJWlfNS8KzGxtG9Rweu32aHMIirDywPbQ+04LK/9WOljr2p59xR1XZbdOgdZ782vqh67kM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/gKJdxvqY3xhXhdxl49nn+Z0f84vXCxbVW7x7nuYoQ0ol6T9c
	Fczntr0/NjxaG91xRmEXjTbFss6cjjm9ji9bPXFjxwTO2EnR4lY52JePxUhdaya41X7arAEA3mH
	T3iOovWG+TZ9y2dtLBzyyzuImaxm2+d0=
X-Gm-Gg: AZFdTZc4gEkktwEH1wf5au6z0yB5bwN3l+CzDSz0+0hvq6ifI37FIsoWH14NimbZpWj
	pX3MndNYpXZMFbWHasEqig0JAKTcl8BgpWvcYF7UwHVki+CQrqTTPw/G3i+typa7tVMZ1SQsMO2
	batFJbsAuPVihlaCiomRMDZIZeApIsdUTtvlGM7jLQiJjzBji6Sqi/eI7RuAUQNDkoxR89arhJ5
	jIuc8e7mfRvDbxkyWV7FA8PwXg6DTN9KpIJ5xwdjic3RHHxLy2RVwUFHXOxcP3qJBIYso5DpYAR
	Uj/U2TiJYPIebCR8kqUK0eHpTKHD0BOyjwepZS5fbuexvnS09tkejjRR6U2s/AO2Jimns7maa/w
	2ZoXItlo0PHCs/yigCXBhR2wc3/7ATBya5jo=
X-Received: by 2002:a05:6402:1cc9:b0:6b8:823:9b4f with SMTP id
 4fb4d7f45d1cf-6bcc2258628mr416391a12.38.1796355827839; Thu, 03 Dec 2026
 19:43:47 -0800 (PST)
X-Mailing-List: target-devel@vger.kernel.org
List-Id: <target-devel.vger.kernel.org>
List-Post: <mailto:target-devel@vger.kernel.org>
List-Help: <mailto:target-devel+help@vger.kernel.org>
List-Subscribe: <mailto:target-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:target-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:target-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-kbug-l986-v1-1-00584b0bc42a@gmail.com>
 <sashiko-outbox-249015@kernel.org> <CABjBT5U5DUoT2UyZVT6SSxT4VAdSDna-RmnrAwf2kZZnQE86xg@mail.gmail.com>
In-Reply-To: <CABjBT5U5DUoT2UyZVT6SSxT4VAdSDna-RmnrAwf2kZZnQE86xg@mail.gmail.com>
From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Date: Fri, 4 Dec 2026 10:43:36 +0700
X-Gm-Features: Aa3M54qMph_F5dGdqRCwKwzb1rAZjSrDAbGfF7yJnr4NU6N0rUMLqVfg2f7KAVg
Message-ID: <CABjBT5XRusiYPLOPy28KVhBWdv_Y-km_dJZZ=9tPze5rGWmaYw@mail.gmail.com>
Subject: Re: [PATCH] scsi: target: configfs: Bound the output of target_dev_lba_map_show()
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 04 Dec 2026 03:02:23 +0000, sashiko-bot@kernel.org wrote:
> Can these scnprintf() calls still exceed configfs's 4096-byte attribute
> limit on kernels where PAGE_SIZE > 4096?

Yes. On arm64 with 64K pages, v1 still hits the WARN_ON_ONCE() in
fill_read_buffer() and the read returns -EIO, the same as without the
patch.

v2 limits the output to 4096 bytes:
https://lore.kernel.org/all/20261203-kbug-l986-v2-1-a30c20afbc2f@gmail.com/

Anh


V=C3=A0o Th=E1=BB=A9 6, 4 thg 12, 2026 va=CC=80o lu=CC=81c 10:40 Anh Nguyen=
 Hoang
<anhnh.4work@gmail.com> =C4=91=C3=A3 vi=E1=BA=BFt:
>
> On Fri, 04 Dec 2026 03:02:23 +0000, sashiko-bot@kernel.org wrote:
> > Can these scnprintf() calls still exceed configfs's 4096-byte attribute
> > limit on kernels where PAGE_SIZE > 4096?
>
> Yes. On arm64 with 64K pages, v1 still hits the WARN_ON_ONCE() in
> fill_read_buffer() and the read returns -EIO, the same as without the
> patch.
>
> v2 limits the output to 4096 bytes:
> https://lore.kernel.org/all/20261203-kbug-l986-v2-1-a30c20afbc2f@gmail.co=
m/
>
> Anh
>
> V=C3=A0o Th=E1=BB=A9 6, 4 thg 12, 2026 va=CC=80o lu=CC=81c 10:02 <sashiko=
-bot@kernel.org> =C4=91=C3=A3 vi=E1=BA=BFt:
>>
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Medium] scsi: target: target_dev_lba_map_show() exceeds 4KB configfs
>>   limit
>> --
>>
>> commit 3c3acef60382791667727ab0d330848e93b99d18
>> Author: Anh Nguyen Hoang <anhnh.4work@gmail.com>
>>
>> scsi: target: configfs: Bound the output of target_dev_lba_map_show()
>>
>> This commit replaces sprintf() with scnprintf() bounded by PAGE_SIZE - b=
l
>> in target_dev_lba_map_show() so formatting the LBA map cannot write past
>> the configfs page buffer.
>>
>> > diff --git a/drivers/target/target_core_configfs.c b/drivers/target/ta=
rget_core_configfs.c
>> > index 2b19a956007b7..bb35d2dc48add 100644
>> > --- a/drivers/target/target_core_configfs.c
>> > +++ b/drivers/target/target_core_configfs.c
>> > @@ -2601,12 +2601,12 @@ static ssize_t target_dev_lba_map_show(struct =
config_item *item, char *page)
>> >
>> >       spin_lock(&dev->t10_alua.lba_map_lock);
>> >       if (!list_empty(&dev->t10_alua.lba_map_list))
>> > -         bl +=3D sprintf(b + bl, "%u %u\n",
>> > -                       dev->t10_alua.lba_map_segment_size,
>> > -                       dev->t10_alua.lba_map_segment_multiplier);
>> > +             bl +=3D scnprintf(b + bl, PAGE_SIZE - bl, "%u %u\n",
>> > +                             dev->t10_alua.lba_map_segment_size,
>> > +                             dev->t10_alua.lba_map_segment_multiplier=
);
>> >       list_for_each_entry(map, &dev->t10_alua.lba_map_list, lba_map_li=
st) {
>> > -             bl +=3D sprintf(b + bl, "%llu %llu",
>> > -                           map->lba_map_first_lba, map->lba_map_last_=
lba);
>> > +             bl +=3D scnprintf(b + bl, PAGE_SIZE - bl, "%llu %llu",
>> > +                             map->lba_map_first_lba, map->lba_map_las=
t_lba);
>> >               list_for_each_entry(mem, &map->lba_map_mem_list,
>> >                                   lba_map_mem_list) {
>> >                       switch (mem->lba_map_mem_alua_state) {
>> > @@ -2626,10 +2626,10 @@ static ssize_t target_dev_lba_map_show(struct =
config_item *item, char *page)
>> >                               state =3D '.';
>> >                               break;
>> >                       }
>> > -                     bl +=3D sprintf(b + bl, " %d:%c",
>> > -                                   mem->lba_map_mem_alua_pg_id, state=
);
>> > +                     bl +=3D scnprintf(b + bl, PAGE_SIZE - bl, " %d:%=
c",
>> > +                                     mem->lba_map_mem_alua_pg_id, sta=
te);
>> >               }
>> > -             bl +=3D sprintf(b + bl, "\n");
>> > +             bl +=3D scnprintf(b + bl, PAGE_SIZE - bl, "\n");
>> >       }
>> >       spin_unlock(&dev->t10_alua.lba_map_lock);
>> >       return bl;
>>
>> [Severity: Medium]
>> Can these scnprintf() calls still exceed configfs's 4096-byte attribute
>> limit on kernels where PAGE_SIZE > 4096?
>>
>> In fs/configfs/file.c, fill_read_buffer() caps simple attributes at
>> SIMPLE_ATTR_SIZE (4096) regardless of PAGE_SIZE.  On architectures with
>> larger pages such as 16KB or 64KB, an expanding LBA map can still format
>> past 4096 bytes, triggering WARN_ON_ONCE() and returning -EIO.
>>
>> Bounding the output to min_t(size_t, PAGE_SIZE, 4096) (or exposing
>> SIMPLE_ATTR_SIZE) would avoid that on non-4KB-page kernels.
>>
>> --
>> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-kbug-l9=
86-v1-1-00584b0bc42a@gmail.com?part=3D1
