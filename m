Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798514074;
	b=rY+8KxO1TTMRSHge3ojr5r+EiXGDGMZenY51POZ+XF3Bd9DfWoxZevKotfngxNw0zwuM
	 Oq68KDlNrNk2in0enJI0JypHzOyZkzhoc9u5I+RTuNEOYLZ5OiFoC7Y0LLc6z/pVmGDsI
	 98A0Wp5zirTtSCCK2Z1tdGs1Oq0w/hKi9LpfM1q4Uu+s6OkJ9Q4Y209G5bvrF61Q+b6ph
	 CPI6zlDcSehsmYSGj/jcwRktYGDipcjepjI7v+yZyyLAXCwRL7BoPTeZZBiUGmSisw5Bn
	 DqNt8OpVKslSZ+nlNuPDYQxXNaN6/hYTapY3SHd8R1VlbQGf1ucOe+yttYGllMlXEWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798514074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jIP5lFs1V+DMI2ueUAyJrpFnq1bl6k0rTOOGQGuyQ/8=;
	b=WAypo6V28FLCdG62HA0ikxZQqMeMtvDrmjqKhGRNrTYeWYyO93d0iU/dFgo4l2IU356o
	 ZoUvvxefNjt414m05Uj/FSEiaCS1iuMtNLY0tM8ShK64KGkzVRLQHqmCRzFr11eEduLza
	 nPN+/m72LZ3kJKiGhh0CO883W2s3txwxGw13JL8hhW+fxHCy5ZKP2FrjuHGrmp7EIK6p9
	 1pMFnTO82gQtzhWUSkyfVSTRHsVeEoRGwRR9K7AjWPgrbw0PsIhkKg48Qy3rnpdM922TJ
	 +mmjaG7quk4b+BkPIIgg5x3EvH8VpciZLyNU/EIxEiqmR5XPUSjtFXhklZrxSdw4Eww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oc94JMex;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9AE9606A335
	for <target-devel@vger.kernel.org>; Tue, 29 Dec 2026 03:14:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9AE9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oc94JMex
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce3ef8368d2so3371565a12.0
        for <target-devel@vger.kernel.org>; Mon, 28 Dec 2026 19:14:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798514073; x=1799118873; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:sender:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jIP5lFs1V+DMI2ueUAyJrpFnq1bl6k0rTOOGQGuyQ/8=;
        b=Oc94JMexqx9AbVr4os9JPY0NPuugrOMfANtppd+wd2rDZ4jrUbKlZ7SD95Yiv5ZLIp
         avrppUjFPT25h0MJ0liy1tIQQW+M+s6/3WNbQkFtMuttP1wbMw8TQfxkWhwQrri4tOuB
         yNN7hFM7RDVrZY1V8+EOiKwA2ZN5m9X8sLYLWfqXLSgJlRxVUejdt2WoBnXwsc1Oijnk
         qMaQAp8YVXxI64S1lZw2Z9+Vp1i5DKKolLwwMl5w2eZJ4F5U52VGUgUtl3UHFZZpmV7R
         X/JpUkXe3KTh72tn4Fxlo1Lm58IdVzilqbRn1e0IhBptuDto0o3lMT/cH1lqVa4iaUzE
         qv+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798514073; x=1799118873;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jIP5lFs1V+DMI2ueUAyJrpFnq1bl6k0rTOOGQGuyQ/8=;
        b=FNxI6tiv+WeAZuAqFekIaviAJJh4qoGosZGkZTGY8Rr0r8464cGYKZQegy/z1JeTPG
         ImRSpFrzw78hhQlLs/90wr7Z4ZQFN74vfNvS9EpG6tP7eywx0lWSaM06AJ+k5ejooN41
         tfM/tZRYbJQc1LxyAw2LsqAt7IZrgztQZQBP9FBc//16gfmOhpymLmKp+yG5WRWmF1Ab
         fS3BHb2cW+ZPIU6AGrvYy7FE+jntw8mqLZcrucjux372p/QsMMKnz8kzWOD+N7j3T6mF
         mwNOxGPwXsBLU/1GYLwvgM0GdxBxdYAbYl/KwKII98PlnGonAq+6CYL9unxEQiSs+gv2
         IbvQ==
X-Forwarded-Encrypted: i=1; AL+hErERQiojVZcJYPakj6gF++eMfbdX4mlF83mZnQu7/PyWh1yc3WI9dpZUs/yzMPRBBJGFPn6K98edUm5N5Tw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEol8ZC/1rx7mSEIjuErmdVVsfuOPtkv7DYo02mwC4f7IA0ehaf
	soHSWgo9pB60OkmcCzV17hSkMCOLmJRJNQCe1fgvUzuv/y89THDvZn3F
X-Gm-Gg: AZFdTZfj9HBsPMjYGXKqszS7Yxvokw5Wgt8fL4qqBenLSNe1ax4HX5KJnn0+iledNPD
	I556VesIQzMLQmYSzqygStOhjeVosaDTx8+6k5qKUHTLnJDL5HRzPd0vsw5y0fkeZsuwi8iA7SK
	X4qpky6BhD/HAQj7F+Tc1x/4rMhi81f281VsLU99fMX2qotjBZM241Kj0Ihsbn/qDfuutkAXGSy
	bjbAb9LI2CBCQ9kg30lzIEWcV3emMUONpBDOEV1InIjGmElppRRr5MQy8p9ReDqD2LPTcBIJF1C
	IfPEC+8NtpeFZejF7MAWYB8upe8tNQ/YbzUhxAknxpaxnAj2a8nrHWHrgM7B5tzUtfOi0FN/LYC
	l2zeyt6qgPW7d3kPUWhhvimARefxGtzEUOPuOyAzr2o6TY3XC1Boy6Qrx+Vu8ahdQL1baunn2UH
	qWvXR66oq+xV4ZcxxVx2a3+xFrrJ8QArYvS37JNrR2tRMBRmFngDMJatWMKVMVeCKLf9JPq0PBs
	PcWG0vxuVjENh2HOzh5SMpiOSZOtsWPDbaZrpvsvv0Wm+G2qDUpkS/XbXlAWuNgpzFKiHpe9QP8
	00FHdMEmKP+qtt8M5i5sQccr9wLr52OexnVQ84mBTLQuSp5YEfm2/IfW4uY1yr1ZYpEB2rhSBlR
	JIuwjsKleR49YvhuOGQ==
X-Received: by 2002:a17:90b:2e8d:b0:3bb:7853:57e2 with SMTP id 98e67ed59e1d1-3bbbb443eeamr11389812a91.11.1798514073053;
        Mon, 28 Dec 2026 19:14:33 -0800 (PST)
Received: from nb-x1-03 ([181.91.84.160])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm27532969a91.2.2026.12.28.19.14.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 19:14:32 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
Cc: Ram Vegesna <ram.vegesna@broadcom.com>,
	Daniel Wagner <dwagner@suse.de>,
	"Martin K. Petersen" <mkp@kernel.org>,
	James Smart <jsmart2021@gmail.com>,
	Hannes Reinecke <hare@suse.de>,
	Mike Christie <michael.christie@oracle.com>,
	"James E. J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] scsi: elx: efct: fix target session lifetime against node teardown
In-Reply-To: <20261022234339.3046449-1-yhlee@isslab.korea.ac.kr>
References: <20261021142818.2782104-1-yhlee@isslab.korea.ac.kr> <20261022234339.3046449-1-yhlee@isslab.korea.ac.kr>
Date: Tue, 29 Dec 2026 00:14:28 -0300
Message-ID: <179851406810.2919601.6668913633172254338.efct@gmail.com>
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

Hi,

On Thu, Oct 22, 2026, Yehyeong Lee wrote:
> The node use after free it describes is real, [...]

I can confirm it on hardware: LPe31004 target, lpfc initiator (LPe16002B),
point-to-point, kernel 7.3.7-1-pve. efct has other local fixes applied, but
the session setup and removal functions match 7.4-rc6.

I had to inject a delay to hit it. A small kprobe module queues a 4 s
msleep() on the ordered lio_wq ahead of each setup work item, and the
initiator drops its link in the meantime:

  74692.242  setup work queued
  74692.918  link down, "tgt_node is NULL"
  74692.933  node freed
  74696.249  setup work runs on the freed node

  BUG: kernel NULL pointer dereference, address: 0000000000000060
  Workqueue: efct_lio_worker efct_lio_setup_session [efct]
  RIP: 0010:efct_lio_setup_session+0x57/0x290 [efct]

That is the read through node->nport, which efc_node_free() had cleared.
The target then needed a reboot.

Without the delay, 8 link bounces did not trigger it. The session was
registered 39 to 164 us after the work was queued.

> I have a KUnit harness that reproduces the use after free, the session
> leak and the stale lookup entry, and I am happy to write patches or test
> whatever shape you prefer.

If you pick this up again, I can test patches with this reproducer. Could
you also share the KUnit harness?

Ram, do you have a preference on the libefc side, where Yehyeong suggests
exactly one scsi_del_node() before efc_node_free() for each node for which
scsi_new_node() succeeded?

I can post the kprobe module if it is useful.

Thanks,
Ciro
