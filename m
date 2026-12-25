Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185494;
	b=XU3wKYoAVoP55f+kR3uv+JasJvPj0IhCuZkrNTZXjrajaYHj66ZUamQPIkmvIvHLizQX
	 tf9fjBZBuJhLwuyUUAv3E+M7RZhwDwVdb3ol6PP7cJIvAmkMQ4zVPeR1t6GNvTFcqrZ4T
	 HMbi0opK2TAPDnp3gHz2AlSYg20Lz7voclfkLyLgtLyWzbd7JgzdjmGozPQ8a4HMgDzxc
	 11fi7bKQWfFUphQLmINx/U+Wy96kfaChq/wKCpx0/81jzrR1zdc4rZlhV4J9MiDk4/ygs
	 GWqFIGoqFwni5ilZUmRyZeXkmOgpCRgPDo8Y0us7A/2OO9OfrrvxIHbh1viRQoVTJNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t4JcOlmIPezGAk9Gsr5Ge8mEt/hVluHsD1S7m9tDvZ8=;
	b=JLDJn9/RXDd3G3/j25BbefPJ1/I1K7y2mFdmBKskus55kNWup88peBtK5cvkxh9qJnJH
	 WlW/+ClBvl9h7X5h25YTc6Q5aOpobzMUj/J3wqlynpOwYimfyucqY2U3qXSh2m0lYD/e+
	 genIex5i2F1RAwWgFNRgBwcgAQjhVSGhFQip0r21pj/TDJzR/dZ+7mnvW4I+aIIcfiFKW
	 gMW1cJPnq08rldTcLTJ+eTlch043QITnMj2c0iVSdCmS2+yXFb4xvnRqTYhQNtnJBADTR
	 yEXEiWlwZbckJ575BscY1qUrQymo07fekQngFZoWD9IWaRYtqdX40TldzJSP+2Zv5OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tTPH/d+g";
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DB3F606A31A
	for <target-devel@vger.kernel.org>; Fri, 25 Dec 2026 07:58:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DB3F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tTPH/d+g
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b877050391so1785316a91.0
        for <target-devel@vger.kernel.org>; Thu, 24 Dec 2026 23:58:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798185494; x=1798790294; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t4JcOlmIPezGAk9Gsr5Ge8mEt/hVluHsD1S7m9tDvZ8=;
        b=tTPH/d+g7AvC/WwtG2Pl8M2EgK/1amsRXf+0QQ2x7aRuBzeIKt7uaAVb+GNkmfCsg8
         C2ftLNt9FoaL5n6vcxWTZtP+b3L9oD0Ok4pAx3btzLrSMWQ7q//YKDu+J2HQcLeDlqHo
         lEcyQye9Xpm685ao5loYHwrmaEjQJhfHttICnmsJe92BIi1wqPXoN7vErEdSESGhcgS1
         D3MPtLGaKrX21fpMABa4Lp8eglP7emZ7D68mcfj454xNMyr0YcRsH9oFoXQ65qInoH4v
         q+Bf0Y2SFCvGLe1lp8xLuUs0Q4Ow6CDGgoF8rXNqkhRxVpMxq6kBNlpQLaobi7f3Wa8J
         VYCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798185494; x=1798790294;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t4JcOlmIPezGAk9Gsr5Ge8mEt/hVluHsD1S7m9tDvZ8=;
        b=cDTOjBRK8wNXNQOjeg/Z/i889KVcxPNOAlU/csLlI9VhRp8Lr9EYjljUlct0nXeMh/
         5ksa3jmyq0hDt4T3Qh56deW63XevCQGOhuT544YubKBa7yhOI3Vj6UC2LlOvhAOm00sN
         7lwivoltg4IOBj1tnlu2+u7DQla6qKTWcACnUzpHTFQuR/v/wpNwPBssR2Izal+26D3M
         FYpubxUWBJOufOxIOJu1vbtVHVDXAOXItfV5702hq4celxpkrArD3bJKaHLTBcA4uDe+
         xYIc17lp42IfuWgST2f52WPB632qqDiISFlhIMYCv6LnlUltmrUMUd5+Ql10C2kZhGz3
         pTsA==
X-Forwarded-Encrypted: i=1; AL+hErG7s8p4JY48cDfYHgoVtXUtg6Q/UMwciqpHHluy5rs9RfFj9ckBaK+VPHQr2IhjJtB7NW2xZW1XftsDGuo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4zhOXGjR3GCDqePQhe4UI2Vqv+EU8qeMoBY1nxcZ5nsW+/v4h
	70WviyxV2tcL/TMMucnxrOZsWo5mRIrJ0d+VINc9uABRrsgLikfg1aQP1FF/+jw4YWs=
X-Gm-Gg: AZFdTZfxeq+oChg1d1m2/5R62G7HhwrsjKlhDuA1NeTNU1VEXwEJL6MYKjjwEcFopN4
	0A3rTBIVGhGwlBxPX6MLGjTc+uIr8LxwXc2HdUFXulknQU0MzxvJT9ujwRhRJqX6YgHdNvSpsig
	otLz+A/z1+EHbRT/rOWfhUOf1oqg3CYOklaQSPgBsusvi4zaPu55GpEkOYinI2aQhme13BZnRui
	RaZfTJ21R5QLToU/xnQtDExme/AaHLs/+BPP3BQIvpych69Jhm7IDS8ybNWuOkqxFDDHN3/s2uE
	E1Mca8I3lXgbiwpkPqqFhUPHkYLDKlTyy2phBFX5anSmASruEDfjGNDv5pugHqcLEbvRbnb4OaA
	oTQCsISBvkwZcte6ZqZaWlihbDmsUut4awaIo5D2HIYdja6b0heTQyg2pkmIBZIKLTxGsSZMzzH
	n5F/L1R5Lgdwh6r2LSp/XQrBrwh8ELN153TMvkgif9N0heSEekRtgOVNidy+0ilNMherBkvzSDJ
	sbjSzWR3csv8AkDndJoJ+yMGFAt+G0hFaSV3Mwjl6CpPnkswOaYgqMUcwqAxvbLtnB7xbh8Wl/V
	a7FMgtg0UXv/Y6NSPqBzhb2O1ssCBssZE6cX+Oj3J4J3SNVjWr9u6+kAAcF50/xx/sKVmeG7NHp
	VHNOUTooXgzjxEUCEX+bRDPgtITzz+2KilQ+SLQ2mD4pL+G8iaUt3ILlaaOv77fJpRe7rHcdGOL
	aV8ph88WA2OjicNJoauaWuYPGK7VEkB2zIo62A3FecWFuBxftKJmkCsMyWymylci1qwUyxRNpTA
	A==
X-Received: by 2002:a17:90b:4a89:b0:3bb:89c0:9ebc with SMTP id 98e67ed59e1d1-3bbbb7cc8f8mr6767436a91.34.1798185493592;
        Thu, 24 Dec 2026 23:58:13 -0800 (PST)
Received: from end.8.8.8.8 ([49.244.122.131])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7d64c49dsm14000204a91.3.2026.12.24.23.58.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 23:58:13 -0800 (PST)
From: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
To: Ciro Iriarte <ciro.iriarte+software@gmail.com>
Cc: "Martin K. Petersen" <mkp@kernel.org>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/4] scsi: target: core: Reject WRITE SAME and UNMAP without a data-out buffer
Date: Fri, 25 Dec 2026 13:43:04 +0545
Message-ID: <20261225075804.87746-1-sujaltuladhar1231@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <5737067b-9103-4592-b3a9-06b4cd0589e7@gmail.com>
References: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com> <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com> <5737067b-9103-4592-b3a9-06b4cd0589e7@gmail.com>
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

Hi Ciro,

The WRITE SAME part of this overlaps with a patch I posted on 16 Dec,
now at v3:

  [PATCH v3 2/3] scsi: target: sbc: Reject WRITE SAME without a data-out buffer
  https://lore.kernel.org/r/20261218120334.45074-2-sujaltuladhar1231@gmail.com
  v1: https://lore.kernel.org/r/20261216155009.93582-2-sujaltuladhar1231@gmail.com

It makes the same check in sbc_parse_cdb() and returns the same INVALID
FIELD IN COMMAND INFORMATION UNIT. Yours also covers UNMAP, which mine
doesn't.

Martin, so the two don't collide: since mine went out first, could the
UNMAP part of Ciro's patch go on top of it? I'm happy to adjust mine if
you'd rather take it another way.

Thanks,
Sujal
