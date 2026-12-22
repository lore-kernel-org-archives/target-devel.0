Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969604;
	b=gr9RAjIT/9pcpZO5wB4w9b/4534znIuXQPKZYyn5mqTvPK0bnXlnUGwPcafjf5m+kXpm
	 pp7uLtVDN6ByXbBWNiNF9t+Zj23GUjjQRQ9bnRE4yaQM0Smk8d/pZfmh8jEEm9vboxg8s
	 wjZvFSiLxzpMed+XEszlTXd9+/Bmu5u0PVEqRCwWPrOkuxgsXdIA/L21cYGZlmaJKIYU6
	 PwnU/8uK3p8kVpdUGs3r+NI/ZexEd4/sJETz4Pe8beegUi1CU54fouzBwhlIMX6TO+nTs
	 V65SO6IObr2phbxcs42ErHOUf58hNa3eE58Uiowxxslvv7f+avFpgvfhSw1e7FbJnoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=8N8bGfKDQYHz1RGYnRitS5dFZDKuPk3dPVw+cADkWfA=;
	b=R7QjGWZwlbB9EP6khriprcgSNLMKkZpk/0JtcoBMLoQ+B34Xz/6BdJQVUXodoMrRf8KQ
	 Mz+CbwpTy/rRrCRCXN270g18BW1XkW9MjOtHHHFLXhJ1hPRUN57PU64P7R3cko16pXwfO
	 WbsPseGDmYmdyp4rvsMRE155aERz/3zeTNgkLmCFMrle8F96mfzeVSjHhtf6cFFUw4ykx
	 4ARxr6XVyByft15J2ZVBGgbS9SO9NFN6s6gJQNiklsLeF1zS1br2xZR/qzFq68EKOZv5K
	 U5GmbedujtxUqXOgNrVpz5biY4hWYXOLovjMPFhPGuH+E6HuE9nOWr+g66WbzBSPAFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aIHPy6+3;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D82606A333
	for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 20:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04D82606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aIHPy6+3
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso692982a12.0
        for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 12:00:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797969603; x=1798574403; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8N8bGfKDQYHz1RGYnRitS5dFZDKuPk3dPVw+cADkWfA=;
        b=aIHPy6+3msoOcHNfv3zaE7wDLsDjAwVN1Lrzy5o9UEoRyWb3Ptx7VF9vlUBuh53lyP
         doA4oe7g7G9JPtKzuCOupsTnMbZy+pgwO3tLaeFa1fE9iZMT0LVAQNS0KM1/+qi77j7y
         v67eiy07V0HfpMxk5+q9OM/T9HAEdtJ6lN475mlaGhyW17inhXUfiWjgSSwWen20IlnU
         ULucINWQaotozXlGUP2ucZf0wUYV5ABrSH+I1vq5t23M6iB/eyTOxmDXNWa3RljsR02i
         9Uh/wEPWbOK2DTd3rbuy2/wGSJoWnOWehnq0YuMOTTsGQhulaFbVP3PGQnWOrevTTPxn
         EXEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797969603; x=1798574403;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8N8bGfKDQYHz1RGYnRitS5dFZDKuPk3dPVw+cADkWfA=;
        b=yhmFhoYUc4tgYn21914o4Ui1dVc7Hrd2jfv1pHr/DVmuVNoqGTHUUGep5uxKhJUCNq
         Y4AB6UkOuOpgbCzOSR7Fh1sLCRO073rzSO3V2ngn2BMdlXxojCcM9BaG3BfgX1UGjOXZ
         1lvf5R3jMxbBwetz6DoRtdFg+nrmc0u0vrlEc70GC0pK8TkmFjjFiIeqdhZZPki9xCdD
         NUsTAt7MoUIE3p7xZEodeeEjVVUc04OCKRxqzW23IM3NSRQuhlMQZHOAN5qa0Hhlvr3h
         XtXKfWEMzVxAhq4Ecx2IprtCoqLhFJbSAW9wv3Pp9QA1fIx6aXGbYXwReS5nblunR0IR
         FCnQ==
X-Gm-Message-State: AB4q+uGt6OqsoFwD1hBWXdoDiKj6taNaicGsWQRTzLUX73DDs5zZvj5n
	as57D13amNWr3MQvcjQRq5Q5AZiooXszlbaiOT9AFwAoJkMlW174SItZvtmwGr8EJrU=
X-Gm-Gg: AZFdTZcWX126l8UnEelf25ugi/Gn6UzG77bjmAeXoXRe0YlXhFV6ecKLyhQboE2ixVG
	k5Zu53uy54heVBxf6TGaePqWIiEgljdMnXdAgB1ebUTIwc7fS0+v4oGT5H1yZkfs4xd3G85ZTjM
	xEt1uJCG83B9Zi11cwaDs9JCZKpuNR3MVFAbnTf8V0Vk5+AcJ2mjwk1g3DvWqh5F8ki+aHaeG60
	6Ur9y9wFQF6PIiHF4INtqsJa+l9JrDgS35tNbP0TDxHp8Tm9GmvXhBpadOMLJfO+Dv73ihUUhvc
	CJJA+oxa57+q+JY3YHOGZr89KVTeQ+Snx8oahQ73qhXrFa0jPCGIIOtxi9jI+Vv1Fjj+V9NqsMm
	TOA8UZ0VrKUufPf3JhDiFWe/atxivBdlaWuodHFJVmHZhWLxCQYcTzyt/A0zKIyxoNTlQ7HgLpK
	BJctRUNU1pHJkZ0w6ubaI/CNw9/JtN12aIC/0gftzLXLvQ805GTlZErgPThGaculeKENDkjg+sj
	VAJ3O7/xxIc7zgb2jCXxTbGoh+NABjiadPO9S1XiftCTu6e9yf9W7L99kHXFFYB7aybaChp4Rvq
	5dxXXVKWO3JxPC6J8WEj5A1LiCz43xdNHInqpyIuW2RIrR2s4lH/u1CFkM+yuPSu1sZGdDFV9eN
	r1SnjD1bny/hA/UZ6nw==
X-Received: by 2002:a05:6a21:8a81:b0:42f:772d:ebc2 with SMTP id adf61e73a8af0-430dca379a8mr3189371637.16.1797969603284;
        Tue, 22 Dec 2026 12:00:03 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d156767sm9714242a12.21.2026.12.22.12.00.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:00:02 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] scsi: target: core: Two persistent reservation fixes
Date: Tue, 22 Dec 2026 16:59:46 -0300
Message-ID: <af8cefad-1b30-45b9-b713-d064cd7ae604@gmail.com>
In-Reply-To: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com>
References: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com>
X-Mailing-List: target-devel@vger.kernel.org
List-Id: <target-devel.vger.kernel.org>
List-Post: <mailto:target-devel@vger.kernel.org>
List-Help: <mailto:target-devel+help@vger.kernel.org>
List-Subscribe: <mailto:target-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:target-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:target-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Martin, please drop 1/2. 2/2 needs a v2 as well.

1/2: the sashiko review identified a problem with the direction-based
fallback in core_scsi3_pr_seq_non_holder(). My reading of the code is
that, under Write Exclusive, it already allows an unregistered
non-holder to issue some commands that can change the medium.

For example, a WRITE SAME with UNMAP, a nonzero CDB block count and an
iSCSI expected data transfer length of zero appears able to reach the
discard path when emulate_tpws is enabled. I have not reproduced this
on a target yet; I am doing that now.

1/2 extends the fallback to registered non-holders. It also allows
DMA_BIDIRECTIONAL commands and can override explicit conflicts for
zero-length PR OUT RESERVE and REGISTER AND MOVE requests.

For v2, I will revisit the reservation checks for both registered and
unregistered non-holders, including the explicit PR OUT conflicts,
rather than rely on data direction alone.

2/2: the new strlen() rescans the parameter data after the bounded
memchr(). With vhost-scsi, that data can be guest-writable and change
between the two calls. For v2, I will derive the length from memchr()
and ensure that validation and subsequent use operate on stable ISID
data.
