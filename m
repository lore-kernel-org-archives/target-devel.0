Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798243218;
	b=enKyd+XuWOW+RMJsq+55qL4StEdx+OwMZz+xuhVWl+BT1/ZbpsDeggpMg5r1mE6H1U4z
	 8/oYiRz6/Dzj5KhFRufYJpqYO+zmcC6EnnnscWMyQlf/KeVoNVYK8o7dh4gywG6RhLyPk
	 S/liWDmztTCrjXzmhmHGeqsfB9cJDMMCtmYJVD5Ng0nEeN2RegzrubA2/pJR/Dc/p1SFI
	 uZFLe1hDvG5twhH31e/ZouDx6jNv7gQYq/uQ2Pcxv1HemsoSeh3mup0PmllSA+wuQqUcq
	 WOj2qHuMaoU/Crd69gVZmfZxZKPCFL58mK0EpxIsFZb1U7kNkWvFRixFUkr+Tl6SBGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798243218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=o5TlYI3uLfV+EebOR5rau8D8LRWLS9aJzSm1aZ5l4cs=;
	b=ds85oBiX/5tIrNIJqiQSVLJOQYZS5WHRHiTsYP0Vof0J7Qmo2HAO+ZWgB7eC02w0sdhw
	 bsbhmT7yDFr/T1pwfpi4CoKtKbQaHxUyuEga913Kh+OtQX7aaaQB8Wrp6DRvd/D2LNT5m
	 hhNHcBDRikYFhEAXOElwJja9oI3BzVZsRJOwHMIh5xVx3zcKxZPKtOmUjZhYdk664/oL7
	 sJulD3jMjVUTu754vI0+4Ya+PJum7B4GqARUWSWiKuuVy4vujlZLac9z6/E4oAWnBu17d
	 cb091E7/CwxR9mLGOg0GilinX0Zjo8ajGzGqED3NE3fIaG/yQYXenR/0uc2UDOncv9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YnDhwgkC;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E3F606A31F
	for <target-devel@vger.kernel.org>; Sat, 26 Dec 2026 00:00:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76E3F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YnDhwgkC
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a3a7cb097so7296717eec.0
        for <target-devel@vger.kernel.org>; Fri, 25 Dec 2026 16:00:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798243217; x=1798848017; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=o5TlYI3uLfV+EebOR5rau8D8LRWLS9aJzSm1aZ5l4cs=;
        b=YnDhwgkCR42c8MMpRiHi0muZbsm4EFmrurA6bomqN55aARM0iHK+rsZmmEgYodPHwQ
         BuuliofPsEQXgkKUGsyxFfjHX6x5jvoxS3Op5TtudQCTd054T0/cGV2AFuUi3H49jIs0
         BjFhoB1rY/NKaaosIO/QMC5VTVFR2tZDsCOMfgZA2UnUuNtZCODd24mU9YQiGsezKVG1
         zEq8yrAYoevE0N2U4FuSCFr9oe78mQ72kArnRGm0L3gcBScCSXZf76C9T3JbigGGoC4J
         vwLVtF3o4gO4jeQFM+TtFCG/NuSu8mwd0/6VTK33hJ0NQeSoYmA5yhprxgSa7U492DM8
         9MFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798243217; x=1798848017;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o5TlYI3uLfV+EebOR5rau8D8LRWLS9aJzSm1aZ5l4cs=;
        b=19JI/okTtiMZkMe/b1kKAUe4b35ZRa/S4Rn1REsFdX0cQqdTLeoHZ+Ob6ls1ayEXIr
         QVgjKxU5qE0QXWll+XIN9uwe2ls3Y6a4u/8vMzmDWBFXFWyS3wizabDDI6c9kY3ft/Cz
         +D8Hf6Z9y2M5T5F7Ta48gPNeV7bAes7EAb0ed0a2jxjJA1jnYEmYKycGkZVyKkDgvS5a
         +07mZa6Vq6ziOczB3BJ/pwUC1t/rPLSpL5jQePxuyCKWYawj5hDhzdhDPXKCQjio+XR9
         pbPdoD8dqaLaQWtDhSdvMJFGSpYjJuHFNjl2piahTwNqk3fHXllB9AuiD1xIVor5P3vn
         zSWA==
X-Forwarded-Encrypted: i=1; AL+hErGv9f7lrwSTflb7WmAp5UCUVwj9EYNgjEE3J36JRVAcbbw0mL9tsznPjQPMz2+upnyhYRSN2FuOJ35wkN8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnq4vgy7+u9F7tZ4fszN17FLxOjTWdcteVUd8gtz8fokD3iV0f
	YWfu2irNybG4Dq3cWbyGr8ufDmUOkTLyAuYp/bIW7AMeHimAi4lc8frppGDvBLHN
X-Gm-Gg: AZFdTZcJdg8ukygGpryjC1OgoMGaRsQP4DscdcePcUoH/qmBPlP/pGVSNxOhCpGbn5L
	f+njzmqfgDc5EJbosZHaf+au8edinvrUJ6hkNX71xcs19IbSDs5ffLXJDfUTQDySxXETushUXkK
	f8CueETp9CsNCeZ8WwOZZMOzDvIlJcMnCy06BBtSomV5NatYvvoGGfReYKDWQjneG3YAa33S5aP
	rwa73ofbGiOTOBp7k8qFFyA8H+KV8LoeMpWWh7Q9GlmKmHrm598ihkPpwFjaabDWYyK2sYj3ZXN
	0Fxo8r5lh6ORILeYoJD4RyUlBNIwzt0dh07xbQ8puOond5aLPzawjpjHuTKfJvzowKFF5H10dK3
	li4Qt+VfDS4dG70RgX4JgtFPNFrMv9ltp9XlIwZNQkwIdBw9V+oLI4Mx7UH/g0NP9jnzW3f3k5g
	hUjiDiQox1QOd/V1/m6wlG18aRAINEkytntIQNVaaqRTZnHGjGei2tLYPP3Ad0Dn7TaZVME/rd7
	pkas2FqWuIze7KHjgeNGtrWLnoelf7OZ55UJD3KxEVFuqWVm39vommcRyY80+SmKyv03mbSeWsa
	shbhBDo2HXTN3dBUfZQ81Mg9ganZnDe1Aq5+1jtwTWaDpBuS0enTYVe25I8xuywhPY6NyWlw/SP
	K68BNvV8W/pklj3kElSnUEOrddnHuIzY9xo/gBaE=
X-Received: by 2002:a05:7300:80d5:b0:376:19bd:2af9 with SMTP id 5a478bee46e88-38b2787ba68mr18977490eec.5.1798243217507;
        Fri, 25 Dec 2026 16:00:17 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm12460040eec.13.2026.12.25.16.00.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:00:17 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
Cc: "Martin K. Petersen" <mkp@kernel.org>, target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/4] scsi: target: core: Reject WRITE SAME and UNMAP without a data-out buffer
Date: Fri, 25 Dec 2026 21:00:03 -0300
Message-ID: <e2742d3b-b74a-4791-87e9-50bd43773fdd@gmail.com>
In-Reply-To: <20261225075804.87746-1-sujaltuladhar1231@gmail.com>
References: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com> <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com> <5737067b-9103-4592-b3a9-06b4cd0589e7@gmail.com> <20261225075804.87746-1-sujaltuladhar1231@gmail.com>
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

Hi Sujal,

Agreed, I missed your WRITE SAME patch, and this reply when I sent
v3 [1]. v3 2/4 still has the WRITE SAME check and does not apply on top
of yours.

Martin, please take Sujal's WRITE SAME patch. I will send v4 with 2/4
reduced to the UNMAP check, based on it. Patch 1 relies on a WRITE SAME
without a data-out buffer being rejected; with Sujal's patch that is
still the case.

[1] https://lore.kernel.org/all/fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com/
