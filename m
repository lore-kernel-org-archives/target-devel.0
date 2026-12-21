Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862015;
	b=WKI7fK+Iwy7pJgn8XOrzYkBlrG9XnLDlK84QYKTVYyvGkVLR5d+PxMadGkrAIoJbmOi9
	 dhyJxfY+fIAu7qKeDmxYf2mp6Uoe2VPHoalS/FgxSHSkze+FSe+KiEB5Q4XyLUkNEA3Oh
	 dxL71wE45EoD1ZLI4Og8HlJSQK2IjjGcF/XO4IWyyZ88kBmu7uzsilvdW34stcCHM+SQ0
	 P78t/0RQSj5gN+hFSzIgAadfxjiVAE5ppiffnAVJgfVMAoP0+uQs50f9g9LJq3URF/f5x
	 sz4w88NnKb8ZhLi3b9AeSnTO3AI6ge7heekmLnJ/8mWcWdKsgte94dsAEoV23L5H1xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862015;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YpjQHIl6GiaVQQOSz5Pvt5GyHeB8NKWP/j5ZBeOIjxs=;
	b=oXtleFwe4w47T3+ig6eUVYo4nbfcz/3xdbBtTyCjjsp+dAOW8f0rPKw5UcyoK1BGP2IK
	 5B9iMQ6HOQQct9xyQzPI4ycb59DYOdOADApxCZiTUSkdGfiIq3VB7czrG+rQHGkcDaqXR
	 aXWcZITVo+9znV9eYZJ92Rj1YLOSKlQcachGaijzFWfgzDfF0dAi7ymu2Z0sAV9DEPU9c
	 nCF8AogxSgQYRkvMZBW7fMEKOTc/yx0n3Sndoa842+JBO5RPtPVpaJcZo4fRlXkNaN0cj
	 CObVr7RfoDo7CQEVZHQpQ0JhieubOo2elm8KZbpSSHe2rnolNqLTjYuKmOILe20hKzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nmGIn1jb;
	arc=none smtp.remote-ip=95.215.58.224
Received: from mta1.migadu.com (out-224.mta1.migadu.com [95.215.58.224])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F07A2606A335
	for <target-devel@vger.kernel.org>; Mon, 21 Dec 2026 14:06:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F07A2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nmGIn1jb
X-Envelope-To: target-devel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=pb/RzWqo74O81GDDg/btNRab5sZFKi10Zk4fHuahVK4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797862013; v=1; x=1798466813;
 b=nmGIn1jbXz+DoqOHvu+weeCdBFpfAaalwwP58v527xtsnlNgYwaf0wrQWj8+vrS8kXNYiqNc
 NM+5qS9T+SqcnQkb/ujUN2T3Uo9wHTErhq0ynyVph659wHT23CZ+HDwt4p9PPaxgjnbTUXUBe4q
 Ntb/w6jQPIUZpeIYD2q9d3k0=
X-Envelope-To: target-devel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3afd1bf526c42c86;
	Mon, 21 Dec 2026 14:06:52 +0000
X-Mizu-Trace-ID: 3afd1bf526c42c86
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: sashiko-bot@kernel.org
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	"Martin K. Petersen" <mkp@kernel.org>,
	Mike Christie <michael.christie@oracle.com>
Subject: Re: [PATCH 1/2] scsi: target: alua: Don't wait for a grace period when attaching a LUN
Date: Mon, 21 Dec 2026 09:06:46 -0500
Message-ID: <20261221140646.97710-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-207137@kernel.org>
References: <20261110-bug-target-alua-lun-gp-v1-1-127a46efdae9@linux.dev> <sashiko-outbox-207137@kernel.org>
X-Mailing-List: target-devel@vger.kernel.org
List-Id: <target-devel.vger.kernel.org>
List-Post: <mailto:target-devel@vger.kernel.org>
List-Help: <mailto:target-devel+help@vger.kernel.org>
List-Subscribe: <mailto:target-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:target-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:target-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

+Cc Martin and Mike, so that the report below is not taken as a problem
with this patch.

On Tue, 10 Nov 2026 13:38:12 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found no new issues
> in this patch, but noticed 1 related pre-existing issue it does not
> introduce:
> - [Critical] target: out-of-bounds write in
>   target_emulate_report_target_port_groups() [1]
[...]
> When a concurrent configfs operation attaches a LUN to the same port group
> between the size check and acquiring tg_pt_gp->tg_pt_gp_lock,
> tg_pt_gp_lun_list grows past the validated count and the loop writes past the
> end of the mapped command buffer.

The race is real and predates this patch. The synchronize_rcu() removed
here runs after the LUN is already on the list and does not order
attach against the RTPG size check, so the window is the same with or
without it.

It is fixed separately by commit 7af18ae6b84c ("scsi: target: alua:
Hold tg_pt_gp_lock across the RTPG size check"), which takes
tg_pt_gp_lock before the size check and is in 7.5/scsi-queue:

https://lore.kernel.org/r/20261111-bug-target-rtpg-oob-v1-1-1c6b9cfb6831@linux.dev

Thanks,
Qiliang
