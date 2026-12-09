Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777573;
	b=akOeSgUSYWRQLQUueGBJJzczAg0RiAh8qHmT4jrcD5s43QWVVD+/2G+u4Q6rMWvRPR8m
	 HwqwmSkFzY61etEYCoCi3UyP0IZvTPTt+gVXLM4jiKhWzJkFHf35M2RJR9Oa0EA+ytg1F
	 q/ITKgxQ8Cgp/ltrWU/gXRcfOInHfwh7ymLgeCBsZtgWD93PYOBgQyIE8dHKZ6lZblYU4
	 ABNSOYnWWLPQUonu/Ype5XbVPCKLglYaPcgO634o6fVmJlzDFZ6jSM1iqCaTyq+NkIwsB
	 w2O6Wk1eDKdhOUZfURjLRAeOrfr06Q2t3M3xG+WxGLhSyS7WrkwPqeMEw2GnV8Y7sXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ZcP05lmi+k28SagDCO7W/KdMgUP1tp1tv2+3zLlY9e0=;
	b=a3/IhzkA8B85VHlOt3HPYjgAwNio3tBGRzjvPWc64PGj5PcNdNt64svhKN5rzt5ajWoK
	 fMVewECsVVFTsB5qhf3mW5DUwtIIUdFte7UVmZVfw8hI+dI2ENIIm9E++pBD03QNhoxg7
	 K38aTTDkBxsSIn3OAGyOdqofOH+IwStltm9ruzLOgvniAHBoXa58hpqY66Pm/qHuvai5b
	 aUlT/YobNsWsqYmC3jqvwaaynysUAUoI7VTn4jk1hubGx1yvryeJqtNB/5Bh7uDGfslSP
	 jAX1ROljrVBo9EISNlXz9/qwe1cviQ1A5gbn/58E9RAN2zzSkKTw6ZT8HXhdVcxSPUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solveintelligence.com;
	spf=pass smtp.mailfrom=solveintelligence.com;
	dkim=pass header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=doMQwyN4;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D282606A31D
	for <target-devel@vger.kernel.org>; Wed,  9 Dec 2026 00:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D282606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=doMQwyN4
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a42b34e930so351099f8f.2
        for <target-devel@vger.kernel.org>; Tue, 08 Dec 2026 16:52:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=solveintelligence.com; s=google; t=1796777571; x=1797382371; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZcP05lmi+k28SagDCO7W/KdMgUP1tp1tv2+3zLlY9e0=;
        b=doMQwyN4tCdbGQjUkmx/EJfRAm4vOrD0l3esTHfdMMFiYVXTM/j5OzQjJt1MQBrhc1
         f0hw/VB+mQCh0eujaAUGr26cLp8r+2KlXA0pC1uHMxljX/NBYqEYjq0xLT4GjXxIZAGU
         OsIs540OG3GJ3HYjDzRF57hhbW1945K/lX+xdP7+OtxylvECvpOQEsTS7qWAj/WkvblO
         eyZpJxc4JM8C3mLOAJjsVSgkLI4aA/BvjGyVjPMHsUn42oxu3Z4jl5XHp4hm6FzHA/dE
         GQ4y54F7cLLoEF0SqQIr7sls+dFKRG2Wa5UxaO3H42KXfb5DRP/pvGEkZPzNzaRS0WTJ
         toqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796777572; x=1797382372;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZcP05lmi+k28SagDCO7W/KdMgUP1tp1tv2+3zLlY9e0=;
        b=w2Aro27VmPB1iMqjme3QwhZUrABNLTdBvBG26e+bQiYUkvbrBopGHrvT9pbZg17qoE
         xfDkgxksMSwb+b67EDQ4xRZDBz9Bybf2GfxwPoGDOt6FBJqWlz9gkVCeo+gdASp6G+06
         hRDHuAwL/edG8uELxnkDU2mmF4tju+bb8/XJra8Y5ui6cUron4ScrllXgBugDt3xau17
         3TG0tAw0aeX7xkeng8s+f0WWW87Wkw7+DBPY/kREANMrR5tXgcICAkcdtnki9VukH/ZF
         qpjkfzeRDujYanM0Akz7XvWoNpqI/JRpm6ksFvGkS5bJmlebP0UtUBI9dvVUNVOm8JXY
         hjRg==
X-Forwarded-Encrypted: i=1; AL+hErHsHL0umLscCa4DNm59xTK4wxRngO0lg7UM0HLXdfzLRjaBmZ86oYcBeuNiy8TGFQh45VUGV3yuUcuM/64=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNWrmLSD43ciewr+i4phfL4pTh8/OXegT06L0tAzvr/aJfWJoe
	9qolcg/coTZARu7GF6i3DuwG7FM0IXfEcs0yz9FPmPD+uubUI/wL98klyNLTX9Ikuvk=
X-Gm-Gg: AZFdTZdYp+TumtMsPIAIG/R2xPQr5qdceH7E4faIb8YuRUKcuM6jlSuWziCbGpEfQ19
	FeNSZAaDF6pQGDfPiqOwg7jNE4S9/34ugWM1VyHTAhoRhIo7eO6NAHqsY0ClIKrKDkf/NnPp3cA
	l3HIo+rNAfLK5zaeIvbPDh4Hge2KzJ5U71nc4DZmj44wbyvvXP2uvpdf6AISnMvBBqTP3rGkWQ/
	eolhRPsXwyzcAhyrvq3nMh9k3r6Vsx5MdzcrOwlrXLrm5srVVV2qnyrlGgqD5vhuyHB1FRp0RxB
	FhVk8lRsGnQHy5QULLVALMtuuVEifofjrXlXpSN0r/oil5cPblfALlLYvTZFWo1yBGdTUjHht47
	QUoAxQyoc0THThru8mRaBb+hu3DXYrAxEi8VmOdQn+Q4LlkrVqr9BCJ0SJ6Z/8xk33Z4AUsqIEZ
	GDmflSNZadN1jBcu1XfvhiOb2WsaDP3XRfErA9fNzSvmzp8azgyNSikWMFGFxLT9mJ0RxmSfqwG
	VZGhnfLC8fkB/YMQiCLTIHT5IAr3e3iXZBVGHaVKo6jV8G26S5EVfsNw2ouqS8qx5JweFFrU9o8
	Agny4BfqOjr/6EnPsih+NvU4CEjAbDpxEwdkRtNzcM7C1DYscZILb/4jrC+G+IW8N7bXvcQvWub
	AJznZEM+72gyCMpl6SH7flbfd2Eg+jNWPKgi8OKZ3JicSjEQiAgU/613hXamqSfNDzDpxxMt07e
	yYq74lQnOqBRgQyAtsrabhwUCjtw==
X-Received: by 2002:a05:6000:2798:b0:4ab:97ca:c110 with SMTP id ffacd0b85a97d-4e04b7820a1mr1087213f8f.27.1796777571757;
        Tue, 08 Dec 2026 16:52:51 -0800 (PST)
Received: from localhost.localdomain ([213.86.244.133])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca70e7sm2856613f8f.2.2026.12.08.16.52.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 16:52:50 -0800 (PST)
From: =?UTF-8?q?Tom=C3=A1s=20Perestrelo?= <tomas@solveintelligence.com>
To: mkp@kernel.org,
	sagi@grimberg.me,
	jgg@ziepe.ca,
	leon@kernel.org
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	=?UTF-8?q?Tom=C3=A1s=20Perestrelo?= <tomas@solveintelligence.com>,
	stable@vger.kernel.org
Subject: [PATCH 3/3] scsi: target: iscsi: free the previous part of a SendTargets response
Date: Wed,  9 Dec 2026 00:52:36 +0000
Message-ID: <20261209005237.41766-4-tomas@solveintelligence.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209005237.41766-1-tomas@solveintelligence.com>
References: <20261209005237.41766-1-tomas@solveintelligence.com>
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

iscsit_build_sendtargets_response() allocates a buffer of up to 32 KiB
for every part of a SendTargets response and stores it in cmd->buf_ptr.
The buffer of the previous part is still there and is leaked.

The next part is only built once the previous Text Response has been
sent, so free the old buffer before storing the new one.

Fixes: e4f4e8016e68 ("iscsi/iser-target: Support multi-sequence sendtargets text response")
Cc: stable@vger.kernel.org
Signed-off-by: Tomás Perestrelo <tomas@solveintelligence.com>
---
 drivers/target/iscsi/iscsi_target.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index fb444b5a8..3ef8c9bab 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -3462,6 +3462,8 @@ iscsit_build_sendtargets_response(struct iscsit_cmd *cmd,
 	}
 	spin_unlock(&tiqn_lock);
 
+	/* The previous part of the response has been sent. */
+	kfree(cmd->buf_ptr);
 	cmd->buf_ptr = payload;
 
 	return payload_len;
-- 
2.47.3

