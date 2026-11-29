Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795958298;
	b=n+EYChJQrAqGwearIm0j0GBs0A8auOWp1ex7boysAkFZ70Oe72P9vPA4O0v8+mcROu7P
	 V4nKWOif+9XUxa6ZC2qdllYmJ0hAH1UXu4/P85Zng2bT3VIf1R9J8CiLODvIlc+IkZsW/
	 O4K7Sm6mLb0AgN/iNwyU6PJ1nE7a7ggN5JnVwyOzvnU997qb0sgseH7ZVLip2fsjUZCU5
	 Ej1XyqhiYPObWtoIVv6iDI5hLNipsdDn/l47AwozT0e380NW8R0O9ij/oeoT6KUR86WPC
	 cmqymQRvQ4a0AqKo3tk82J4A6Hj7qLxv1/4g4jv9VE8xtP5iDSVzYHu4z8AkkpEKAaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795958298;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pq0W9FEnSQ0UWJf1K1Ka7tyXux70BOv2m031mat6h1c=;
	b=5i4LhM3N/1HkzPeh2GpcDqe3pZ4rPiZzozYfEfXkAj/+qcIltnBuAmaRI+R6g8NltUB/
	 +IFv7gm1peFfURfI90vE7ebF6nZinTtCZTylOexQ7L2IZoCCcdWkbzW4BSMkHWt4KdbjC
	 0UyZ/uy9IcuR4566tvOIIYesTvOEsdpRgqbYQPhIBnom50xnEH899hNLkjvet5OXpoVuH
	 zCsOazAEpYuvZlf6HTk/rKgBtY/ERDMv9LM9Kw7RKDxI+umH4N1oZZDuT6gKSDncu6eZs
	 TjMOqaB21CglNTtQHWOoVFfnJ4LbVCDIuiiTK1VQuIlZavFskiK/QcuUqskAMOb8KMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ib/DMmxz";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B07E3606A323;
	Sun, 29 Nov 2026 13:18:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ib/DMmxz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CD151F000C1;
	Sun, 29 Nov 2026 13:18:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1795958298;
	bh=pq0W9FEnSQ0UWJf1K1Ka7tyXux70BOv2m031mat6h1c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ib/DMmxzsZ97Is3GZDv7yT/tnaQKRBh7tyfZv+3sxOEsrevqmClTyVtLvpFpl1qY3
	 HnCY0cggobeZxOkAkjnqEx9ZhWrOGzQGClbxg+PlhOFzI8yPY4XuJDD4kTtNkRFDcq
	 /7Keos/ap/N1AefUV3qbHZAHCTButuO2oQkToq8I=
Date: Sun, 29 Nov 2026 14:18:14 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: macchacat@pm.me
Cc: Breno Leitao <leitao@debian.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Slawomir Stepien <sst@poczta.fm>,
	William Chuang <founder@logarcheon.com>, Roy <rongh7426@gmail.com>,
	linux-fsdevel@vger.kernel.org, linux-usb@vger.kernel.org,
	target-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+8c0a48f6c8357c9da819@syzkaller.appspotmail.com,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>, llvm@lists.linux.dev
Subject: Re: [PATCH RFC v3] configfs: don't lock the root inode in
 configfs_depend_item_unlocked()
Message-ID: <2026112946-curing-bankroll-840b@gregkh>
References: <20261129-configfs-depend-root-lock-v3-1-82417fbbaba0@pm.me>
X-Mailing-List: target-devel@vger.kernel.org
List-Id: <target-devel.vger.kernel.org>
List-Post: <mailto:target-devel@vger.kernel.org>
List-Help: <mailto:target-devel+help@vger.kernel.org>
List-Subscribe: <mailto:target-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:target-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:target-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129-configfs-depend-root-lock-v3-1-82417fbbaba0@pm.me>

On Sun, Nov 29, 2026 at 09:56:21PM +0900, Haruka Amakawa via B4 Relay wrote:
> Changes in v3:
> - Annotate the two new helpers with __must_hold(&configfs_dirent_lock)
>   instead of a comment, as Greg asked; no other code changes. Checked
>   with CONFIG_WARN_CONTEXT_ANALYSIS and CONTEXT_ANALYSIS=y for
>   fs/configfs (clang 23): no warnings, and dropping the spin_lock() in
>   front of them makes it report the calls.
> - Link to v2: https://patch.msgid.link/20261129-configfs-depend-root-lock-v2-1-8e7210fac4f3@pm.me

Please please slow down, there is no rush.  At the least, wait 24 hours
between patches, usually longer, especially for stuff like RFC ones...
