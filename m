Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785291;
	b=EL3LFWAEWNZpSB1ZJKCM6SL7ptcZvJ4TI8xCFbXkYjHLgPN7YT3LinhgBt3jSZ9m7sF9
	 zg+k20hJER2XjYw9ho9zPdsKr/ECL6CnBwJ8w8CIqjk8kUtQPRPg8iH9m07Z7JO4IJ6Eh
	 w9/ZcNnYEn7wcB4B4SlB1qj9uNZ1qP36bLnpX68g33KDUJxN1K+BvG7BICtvZStwffuml
	 57XotD6xpPCAZ+x9OrIbSq/qNFM+z9hhR9YEMsROsRRoU6Cx/cc04U5LowE/+zBAhaT0/
	 9dQqK2Ivh4msX3isrRPJ8JJAAJR1RI70Bv9r5bOAQFq/8Val/au9HI2r+3DwYJ5HtVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fQGSqw0DKHVbv4ZKDih01tQTg1kZ+XUS8k/Gg2IffhQ=;
	b=TovwKDakN4mdKhFDOqGcYdMIs0Zx/MvpXv7328o+Fwcd+lGulOt8lhT/+dozIyc231H3
	 r1tf+B/6PPGVVT01RfIVluga25sJfldFQQaPG1ZRD71mM6cWbCTqiH2urucozz3gvMEKQ
	 KRtwDHU0t/JY+D0/qjuL69Gkb1FJD4E+kJHH1oR/arjUNMYfCUoALPRgmKv5fArocJife
	 bWYkEZ0NJ42iSj288FokdPwcZmcRNDjL8xWOa3qMISH+KgjoAjOZDDvaOze7MORZJDp8Q
	 LHUwQy9d8X1fW06S9vrc+cFx6WjDl7Gto28hjD38qAM5W+AmBUTt7yW7oAR4XlS4RIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solveintelligence.com;
	spf=pass smtp.mailfrom=solveintelligence.com;
	dkim=pass header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=Vp0yi3Io;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81EA7606A32F
	for <target-devel@vger.kernel.org>; Wed,  9 Dec 2026 03:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81EA7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=Vp0yi3Io
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so296232f8f.3
        for <target-devel@vger.kernel.org>; Tue, 08 Dec 2026 19:01:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=solveintelligence.com; s=google; t=1796785289; x=1797390089; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fQGSqw0DKHVbv4ZKDih01tQTg1kZ+XUS8k/Gg2IffhQ=;
        b=Vp0yi3IouM/fkpdc0CFLMk7iQfGiUsEUkHIReOdSbBltdeHzfuO3YyLxZQPJjvcerK
         XyUrRb+Ysc0q9blG/0/nQTfiPO1WvrHHCoF1gbFZMuNr/TGHGdCqZMLXpCe43Ke1ePT8
         LdWJf7SEOnHx5+mmveiMuyOEt9XdX+v78NhbNl2OS9PbmSfKnXONJF811eENoG2sjjVE
         gB6a2CshaNzIDSVWneZuZkRqGPpj70XIj2ywwWB/GZLO6F9veNM83qvxH7uEahtf5zoa
         8DpOsHpqzII/56mB26wGPr9qj97cED+7lj/Qxn1gPqr+YMF+p08AnwsKm+KtAARIMoqi
         sibA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785289; x=1797390089;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fQGSqw0DKHVbv4ZKDih01tQTg1kZ+XUS8k/Gg2IffhQ=;
        b=khf93NQvRsZHTtzhuySVocvSd8fhJCSnskgwCwd2ScbqzLjjoxzKRsN08dngp/gIcl
         reukJUftW5YIG/onJikA14AbakLnaEXO6NCISqH1KAPscPSSlIrxYC+TquQSee04v9/W
         Uh+JFZ8PqRfD4ZPxA1SxaQIcbYrosXJG4n1iMyTLoRVxpBKtX+MFhvPlusCarslEY6+/
         nChdezb6ZnEacKnLtkllTozP13zGhVNNLrvsxCMXcAX1oOfFlbZxjEG72dV0Wt3f5Buf
         ljlJiVcH1Rwqvw5Gu3QxcQLwk5ZWgAl4Fp3evHtodUqIRSPz3qQ6ayUtpT6VntBstI9d
         +Rfg==
X-Forwarded-Encrypted: i=1; AL+hErGon/hx1yWIC+yHI3w6llfRYvoBc6b08SGHY17I3W5TauKv5ZVNqvhPeP88/J3u8LDWPrinKvkw4W9HBHc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/PvZ5rVyh0+tZRkcqxBr14o+wCImkCPPyyt5QjMXQXvZ6rimE
	wBwhI4CwlJTHCPdfmDG4R9G/0JXeIQ7X18w/ygWiagVt+4T/rajemHyE9En//2Uvm7n71S/PxjR
	gb3q58Fxw5iXe
X-Gm-Gg: AZFdTZdKiGCB6D/usZ1vQCVY0RBCVk8Trgd8xOyW5Rr2KOFOBdC1xtAkaeGRN0cbSNC
	S4XzFgZBdwuSVJJat7r2ZhJiMsxgA3KE+DvGCJkgmJr3TQhqX5FF2eDlC60WXptW1uqPNhTjF8e
	9VeoJlDWIVZMbfFz7cS7EerwhVcMp2Awk/CNxVtYsBElxrI0hf85x387AD28i+Pu01aAyR5lD2c
	N62Mb3SSO94db44qLXjz+0651uHBsXwoeV7tWdiB4rLCfzkEZ54H3q2nRiCM8tWiB434WCx+hNE
	ObS0mf5qMOx8skxSZRDpLM67pvp6hFcupZegHR4A12v7NSMGShT8/GdSzwPTyFUtuClrWWigOLb
	Fyc+829SdnuX8kVRrhZ79AsA9yyRhShdxutZaJf1UYmrDMWjDx1X3f669Bu+jJLrRPZ+3CMEo3E
	Nhohk2gjPxkLLGdeb67uglHE47GaAVPnStnViL1Hi0mxmfjD5ux7kMn91udpj/Z+yz7jCsP8A5f
	DpT11nl2FWjVAICOIY1h3ZOFfD/TeCTe3SFx2ULxw27HWPGFLrIpASD43TFVxIJF2WylXUCNYsD
	Zfkod+Mqb2tI5HYu/qQ/yDZAQ2OiYksELMzSKxKLpDgTYxMwympNA3o2SmCK3Uc3syQ5RlNvKbi
	oeiUjlwOImWg9GzhXMU1LO+RAw5x1s6gEQoYTHR3LjWKCg97UgOpq0jK1jaOmRfUU5gv10Dskfx
	gmwRve1LhCD5VXjH9bTRIdtGc5iw==
X-Received: by 2002:a05:6000:2483:b0:4a5:a777:b5df with SMTP id ffacd0b85a97d-4e03aa12641mr2898874f8f.0.1796785289079;
        Tue, 08 Dec 2026 19:01:29 -0800 (PST)
Received: from localhost.localdomain ([213.86.244.133])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028671642sm2846664f8f.26.2026.12.08.19.01.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 19:01:28 -0800 (PST)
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
Subject: [PATCH v2 3/3] scsi: target: iscsi: free the previous part of a SendTargets response
Date: Wed,  9 Dec 2026 02:55:42 +0000
Message-ID: <20261209025542.89773-4-tomas@solveintelligence.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209025542.89773-1-tomas@solveintelligence.com>
References: <20261209025542.89773-1-tomas@solveintelligence.com>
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
sent and, with isert, unmapped (see the first patch of this series), so
free the old buffer before storing the new one.

Fixes: e4f4e8016e68 ("iscsi/iser-target: Support multi-sequence sendtargets text response")
Cc: stable@vger.kernel.org
Signed-off-by: Tomás Perestrelo <tomas@solveintelligence.com>
---
 drivers/target/iscsi/iscsi_target.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 06b8e3702..5652f2506 100644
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

