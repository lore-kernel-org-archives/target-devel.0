Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181650;
	b=d/7rRsIeIWJziJWTbUP7+UFd7bXttLJwLMGefV6DZDAZ/uVdKG5Qm6nrUeyamMs3ZfK9
	 nqMEvA8vXDROT6k4SdMtWAbb1yjZ002R8Azw9AZdspS/V27GKayH/6Wsb9XqguCk2MMXc
	 1BG1yWiJUETNwWz2XIKLDCJYYN90gNpETzGSj0ogu4eCk7QfwRLr0n2XD/NsFeb1MFB0Z
	 lL9AQ4wfzb+IQanKQ0QK0xolnqqEnG1t9E7suK2Z18y2MCKUDNl5hoMsVpdysACqxWDtT
	 k+GQhytQ5L0/iAIqG2H1mTGNWkBTtOwYFOa8ZM1jyRgRbHNY7EluE6SxD37UJOchP+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:In-Reply-To:References:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tQ6N3q0SQinDfOCFqG4Tg0iHIql+AyPMje4T0hTwWVM=;
	b=Td91cVEAnVZCouk1OUnmHU0/9jDWZX5ZCKqSNjG0qt2yGALxYFhYKnQyQgn3GLTB6+Ow
	 VxkV5fYljo4U+Fma+i2nHamYzvxHqp4EnWJiKy3KZQ/fHKsAgJR/aGzeDEerZ0gpITVra
	 +yN6yiuqxw5yLQ2A6tuIzRvFxNvCGfLXIYOh1MQB3hD8YuzeU1TcWgaSkuYNccBYcrak/
	 L2qoE5zyvt5EzUjFdpH7ixr9HabOxE4Xf6SqoHA18rHa1rrOIPOa20KWC8HqNo48OTy+T
	 XBH8gsRlcVkUVspN2mwyZdgEk1i26ifAoqo9ww6ThiOpm9leeuNy1+qjDqWriLfWy1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yAVZIWJI;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 425E0606A327
	for <target-devel@vger.kernel.org>; Sun, 13 Dec 2026 17:07:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 425E0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yAVZIWJI
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-389b2887035so2821168eec.1
        for <target-devel@vger.kernel.org>; Sun, 13 Dec 2026 09:07:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797181649; x=1797786449; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:cc:to:from:sender:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tQ6N3q0SQinDfOCFqG4Tg0iHIql+AyPMje4T0hTwWVM=;
        b=yAVZIWJIKgPrKMHHg0kDauVwVTCUfmNJNdMyO3xAH0Zk6bG2/5WB83J8AebKBm1xBh
         h2uE0RHQFklSI5rp6vOq0yYgGAFcOOca0HKN2qhbkAPToRh2mU+H9LtP93IVl6TlFk5g
         7HSa72wlfOGlkQLCBsUW+AU5N86ZnLMFsKrQICqOcTTMd9Mzs0xEXoqQ8ynSl1+jvk/M
         jp1jThWoROeDXjR/DYq7SmhYIanfEwNwddylIjho/7abnFZN0QjtM+FIYpuD0S96c98r
         DkUhxYN3GikzCAiOyw8QiTUdJilXI/yv/ddaFnlZfEJzsAAL62Kxlv1Yi+zniwEZWQJM
         kRBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797181649; x=1797786449;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tQ6N3q0SQinDfOCFqG4Tg0iHIql+AyPMje4T0hTwWVM=;
        b=zNZ6ygdcwkYn6DONsr+I5ixOsO1gKJN32+55VZGppRMJaMBkgSjBFZOMb9J0Nc0BLI
         nK/ahzErcRnbCchJtoBLuqRQuDuZ/EI5O/sYJmU7awu1wTOCYKnvRrfV9g9yMU+VIwxh
         csi/NczI/qy3JWTqNw63tvWJvA2lIr8uSuxcB9pJJXvUbGygxILMEKbYxKEBbeZFgvq4
         pNO9b4HA5N/xIcniWU0a23RDhOfx6tnCuRdyDI5qnsxFedukB1Abefbfw3H3pMtjciRn
         7xm3G3oWDkr4D/aO5TCE9oT8IlhHxYeyjCIHGlXlOM9rnLykbk9kYf7Z7IvmC+4U8jG6
         0+fg==
X-Forwarded-Encrypted: i=1; AL+hErGyvcXdOVn2i3P48ya2EPTjHF7vHvxTB6ytlJM4a3hAw29uk2GLeRk0S1Ii360yDUeqBBRoSIWE7yTqFAQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8411xqcaW4arV65VtyQjxBqOtHfWBjKpcRAs7spBOKzGTFZXVq
	5jHuGm9ekJzDb3nJTgR5NGhy++IGz0ZIardb672O7FWf3cyht9Y7X3YF5tKZfoQ6
X-Gm-Gg: AZFdTZeHX68Y1cwJn6P7n2uy0+UcpWsxorDUeHGpZHrzkVK87U9Reo+6RuKtjl0CmiL
	K5zEGrDHavO1qax8V8rCNvLeTBTmYlNfFxLHODIyqWZETcPCSr2OxefPIT8T0lGp6RA8zR7M0nq
	2XpCaIsRT8EocEKXdygSrErUEk//2gRMvWsGCZpZTaQzQQwQF0UejsDIR/XjnZNXAguQoMOoB4A
	ZRD3izxUT4Gfha4O/fzugijvZQ+FRMqYBOSKd73eFs0QunMt7nz1vcO6NkPjptusqfA/W086/iI
	adQ7TyyNV7Ltufo7WqZlUX1uTsc/vpWOK3yWxcwmB7mT045PmrWuJEuileGVt5qwZLJkG/P0wce
	n6/GwnrZX3qcRwZ3KE0iK8jCFjRwcmfkNZ/EgulZ4zeYy56n+fIC2Nh72BTTa8++Ui62pki3e09
	7NnmzqtwGNPKBtAOxATJnR2xS79D2dxNLLurgPnj4h7kztzMOOBWOPGE8quXvVTmUOhkRR+suH1
	YsNrPEtAbIGGIvS7fHXgR4lI7og5gG6IUVFZCgLtjdW6CUp3Dt2Ys3E5YqvWRZlVNKVX+8jKpG8
	8RktAQu+F3A1KwcXsVI28IGjTymVauPi7O1oVwEjkL3b3GjQi3fTyxO0u8gGNOIQMCA8aX4=
X-Received: by 2002:a05:7300:5b89:b0:387:490c:a366 with SMTP id 5a478bee46e88-389fc9b2ffbmr4902582eec.41.1797181649355;
        Sun, 13 Dec 2026 09:07:29 -0800 (PST)
Received: from nb-x1-03 ([181.94.226.15])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm24517715eec.19.2026.12.13.09.07.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 09:07:28 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Ram Vegesna <ram.vegesna@broadcom.com>
Cc: "Martin K. Petersen" <mkp@kernel.org>, "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
In-Reply-To: <2e2c18bf-6600-487c-a96e-f592340d3af1@gmail.com>
References: <2e2c18bf-6600-487c-a96e-f592340d3af1@gmail.com>
Subject: [PATCH 1/2] scsi: elx: libefc: Compare WWPNs when picking the point-to-point winner
Date: Sun, 13 Dec 2026 14:07:22 -0300
Message-ID: <a7a29822-df53-4bf0-a10d-e994df20de74@gmail.com>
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

On a point-to-point link, the port with the higher N_Port_Name sends
PLOGI after FLOGI; lpfc implements this rule in
lpfc_cmpl_els_flogi_nport(). efc_rnode_is_winner() compares the local
WWPN with efc_get_wwpn(), but efc_get_wwpn() returns the remote port's
WWNN (fl_wwnn), not its WWPN.

When the peer's WWPN is lower than the local WWPN but the peer's WWNN
is higher, efct decides the remote wins and waits, the peer decides
efct wins and waits, and no PLOGI is ever sent: the link stays up with
no session.

Seen with an efct target (LPe31004, WWPN 10:00:00:90:fa:cc:8d:7c)
directly cabled to an lpfc initiator (LPe16002, WWPN
10:00:00:90:fa:73:80:94, WWNN 20:00:00:90:fa:73:80:94). With this
change the lpfc initiator logs in straight away. A QLogic peer with a
higher WWPN and WWNN was unaffected, since both compares agree there.

efc_get_wwpn() has a single caller, so this covers both the received
and the completed FLOGI. The "r:" debug message prints fl_wwpn, not
the value the comparison used, so the debug log did not show the
mismatch.

Fixes: ffc3d500930f ("scsi: elx: libefc: Fabric node state machine interfaces")
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/scsi/elx/libefc/efc_fabric.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/elx/libefc/efc_fabric.c b/drivers/scsi/elx/libefc/efc_fabric.c
index 12e82deb2a..193781d0e9 100644
--- a/drivers/scsi/elx/libefc/efc_fabric.c
+++ b/drivers/scsi/elx/libefc/efc_fabric.c
@@ -1083,7 +1083,7 @@ __efc_fabctl_wait_ls_acc_cmpl(struct efc_sm_ctx *ctx,
 static uint64_t
 efc_get_wwpn(struct fc_els_flogi *sp)
 {
-	return be64_to_cpu(sp->fl_wwnn);
+	return be64_to_cpu(sp->fl_wwpn);
 }
 
 static int
-- 
2.55.0

