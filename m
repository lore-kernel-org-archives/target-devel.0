Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795958620;
	b=LXtUBP5SQtMOLvuJE8emqmE17EQ/1QDPggh1BKkrgBTXu0/YQ+LIlAFNm6o9WNMB3sAl
	 Xz4GJxkBxwa2W8P4J2Ef62o1X2Wxh9H8YoZSRXY/VI630mM2TL5cDBuw2G9ad23n0W3BI
	 gY6y5XRxVlipgJi4PPI2CYSG505QAu1StVmnYQixBXxGGADZeBKzQj8o5N8LrxancS1Sb
	 plMQQ2DHg7gQMGwe6m0D4/C33xjTFpzo9NCCALy5XzjOKSqwXd45D8hH+ZQRR6uFpcLKx
	 c5j3c8O+2h4YIDJiRj4NXlKlVWWsIzhjNKsqPVGRAPeuSFdUm/URZ/H1k09DpuGnJTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795958620;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=C9uKug8YsY30/c5qBqeGoAtr4CvhC/JE1jKAM7+Zj54=;
	b=YLal11QACk0nr4qutr0YqAdQrPcoMBzF9sSXdX/2o7PUyyTr6kfdLdxZDxhyJQahUb+j
	 0wfMDkUDhngDMWxGSlmPcGmksxYxnlc1ZRD5FoUwm0i1hrqmMbXiv3h+jRxd5mo0gBv5g
	 kem8J4dET7pv89y4twQPziVDnBLq8cNCYsmtYh6HwiWDV09gxttXJ6IooABqdxDzS552v
	 ccVfilas6cNTd8IKxgDMh13anzQ2+1147H1xU0Ak1Z+9JJOPTckCqsKoG5MAnmURj1xoO
	 kl7UBYZkaJFsl/quNy2pRQxaCDYvBQMNOdZUl12GMOgD7ezlNHbz+eDCIXIko2tWPQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=VW95Pvu3;
	arc=none smtp.remote-ip=185.70.43.101
Received: from mail-43101.protonmail.ch (mail-43101.protonmail.ch [185.70.43.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29D07606A325;
	Sun, 29 Nov 2026 13:23:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29D07606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=VW95Pvu3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1795958618; x=1796217818;
	bh=C9uKug8YsY30/c5qBqeGoAtr4CvhC/JE1jKAM7+Zj54=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=VW95Pvu34lYs41Qtu/TC7PbjpHgeEmydqb5t0c8mRPl9NN68V/zWYCIk35f5/903a
	 M5Z6T88NM4UUcbhmfUnCTUf+MHnY1gm9vAImxtM8HIvYrj+FWhUJbNZkgGEjfULNjD
	 EORSF3Pt+uMZcNGqu8GXbE49jd3vJcisx1/VJFjT444IGwoLyI7dg8juPUkVUqpoiX
	 8APOT55Am9qCYae6NSLapaszSr70aG7r1hlaBvsM5EZZsKvuU1vmW7aswYkS34fcjY
	 GlEJzDntU01iajGGybcZmh+mt9BvEbuiqnsV0RGEdsy0qAX9QeP06qbthsEr/SLMRz
	 /OHU+1PHWSBGg==
Date: Sun, 29 Nov 2026 13:23:33 +0000
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
From: Haruka Amakawa <macchacat@pm.me>
Cc: Breno Leitao <leitao@debian.org>, Andreas Hindborg <a.hindborg@kernel.org>, Slawomir Stepien <sst@poczta.fm>, William Chuang <founder@logarcheon.com>, Roy <rongh7426@gmail.com>, linux-fsdevel@vger.kernel.org, linux-usb@vger.kernel.org, target-devel@vger.kernel.org, linux-kernel@vger.kernel.org, syzbot+8c0a48f6c8357c9da819@syzkaller.appspotmail.com, Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, llvm@lists.linux.dev
Subject: Re: [PATCH RFC v3] configfs: don't lock the root inode in configfs_depend_item_unlocked()
Message-ID: <DC84RzKfckmiafrYLvhq6tSVs-mKwIhzAS9cXzOen2z8rhHvJpbvahq-at76-v5QFhi06nfrxQzO6sXhlK4YLR9WoNNPLD9pgcvD7su_1Kw=@pm.me>
In-Reply-To: <2026112946-curing-bankroll-840b@gregkh>
References: <20261129-configfs-depend-root-lock-v3-1-82417fbbaba0@pm.me> <2026112946-curing-bankroll-840b@gregkh>
Feedback-ID: 234364414:user:proton
X-Pm-Message-ID: 9a96a2dffdac75582792dab0008c64cc24334b97
X-Mailing-List: target-devel@vger.kernel.org
List-Id: <target-devel.vger.kernel.org>
List-Post: <mailto:target-devel@vger.kernel.org>
List-Help: <mailto:target-devel+help@vger.kernel.org>
List-Subscribe: <mailto:target-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:target-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:target-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 10:18 PM Greg Kroah-Hartman <gregkh@linuxfoundation=
.org> wrote:
> Please please slow down, there is no rush.  At the least, wait 24 hours
> between patches, usually longer, especially for stuff like RFC ones...

Understood, sorry for the churn (and to the LLVM folks for the stray
Cc). I'll wait for review on this version before sending anything else.
