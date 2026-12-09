Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777571;
	b=oUV/6U1KLkd2lp+o0gf2cFTKyh7vFSn/CEdqelaQFj3yjNJ89UTxHYMlcGW4yNEMv21I
	 hTd5z+G6OOasTiXewh2BLIiA3bicwQiSXwxvhlqmtWld9RXmoYSQULTssuRiXs5IpW/Sb
	 YY6YbQGkjtVXg/Q2/VCAsBXh1MokoDizmb4FFSD1js3ky6TwfSxosjx7DLL1xshBZ7IcA
	 a5OzlYAadDH91FnnoHQKxj72M+u+YoUAWOY8sAB/Buc7wiCCwcQUsprfVe5jScqGyLGz7
	 eLewdMGehVwtYdV4r1REtZiBuE9Q+IUEpPI4PaNvu9SqFB9BDRbVbkYZoJuwNsRWHmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EHdcLKTf4nJo8DzuYfuePHs9CyGrYZLRApEZTYHsprw=;
	b=zkoMnOFrlkRgJUMRItEke1jF/hTDVnNFjxiN2n1m80OdvfeRT663xQE29wXe9tRCFz7b
	 x1bcRQCjUlmhLMjfUslfHEpusS0oUYRk4UYC8dtnibiH9vZFbk3EN3kRcCESa9ljIuhSz
	 ElNXAUROqiztD3fkIt6EZXPxdMvOS4BSt+hQDpun960Jv8ZsoFgxJP3aEf6DnFHknHfEF
	 rMbTw+WurpQ1mvX0tD3TSJI1x9/xzqkNyIGF94XgyNF7V58D7+ERDzs/6w8gCIOJYVch5
	 2CnczZJ/wWM2kZYE8UFE+i68rh+QquJz3A9FWxc3U2H17Lxn/ehNNEy27D9gGx0seFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solveintelligence.com;
	spf=pass smtp.mailfrom=solveintelligence.com;
	dkim=pass header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=PEJ40R0x;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3FFA606A32D
	for <target-devel@vger.kernel.org>; Wed,  9 Dec 2026 00:52:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3FFA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=PEJ40R0x
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so133429f8f.1
        for <target-devel@vger.kernel.org>; Tue, 08 Dec 2026 16:52:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=solveintelligence.com; s=google; t=1796777569; x=1797382369; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EHdcLKTf4nJo8DzuYfuePHs9CyGrYZLRApEZTYHsprw=;
        b=PEJ40R0x6gXDIrDHkzTZfObER33prThUEhUoKXMpTwhFNX61r5X+5OGVsT4CB6Uqvs
         5bb9UvCDFhqkDFsolMFJSeVuQOyeQS9LAi2SG6orGBtr9lpX9jt+8iecXV3DeR+ocgai
         xK93sLjajmCUsa/2hqo9hbmoLDLeG3liQdKMfM9GNSzaDzr1oD2F8r9i5Ql7ShLlX11c
         ObGQIIRT863VBBvukUIVL2/shnsGYg89wv/W0HcwcMScO5629JbWb1flbYDZkT8wxU9j
         III1q3Ml15KREFO/yRw78NvrKVuE12r9/Wwjh6iFYQrLEBUCOj1BRnrUvqdstdWixyfM
         /rGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796777569; x=1797382369;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EHdcLKTf4nJo8DzuYfuePHs9CyGrYZLRApEZTYHsprw=;
        b=gL3uqP1F1n2gkpBjnL0MKpl9FoMsTtQXJGVB0NnOrTREmzPUGokiqXKwer23hM5v5Y
         EgyCtacuynDJfCcTRRrCw2FQTFc0f47zz0EqpUBL2To22Ti2dLyVBwBHJn0d58Y8ikyj
         PjRQ57RgYO7d6I32TejJt8burf9NZC4ZOUmNILD120nSdMONtgYjyaWgqRwaQdmnShvg
         qDZYpnnJZkc5JLE7MjsZL9mkhhW8Y1y8YspBiEYmixYGS4zW3Kbhd0vI4sKwLWkCteUR
         sBj9abBitlNZW9EZnYLteEog4M36yYKDdqh/qPl3yQfpUEmgNGa4e28B2d7Gy6Lv6f3z
         c95A==
X-Forwarded-Encrypted: i=1; AL+hErFF/wNvr7tabFoZzseAwtUcxO6T0LXF0E/Zzoks2sDPnfw5mw4yTgvLnCPq3IHiE9oB9Hkrb2ys6YuMDlc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqArjgzycWNoFJ52JBfyHOcUp3u/X8HJAdpH04nOnHwOW8/pVo
	MDkE4sS7xFJI4rU4nW8X2RhiVWpENU0CCrHzUo+/s8vUDBaf9UVopibt/13J38/Y3iM=
X-Gm-Gg: AZFdTZfNgZB0BFfvWbQ1P/wQyhstnO9CPRJmR/FPZhkKfCAqBCFAGa8g4H5EgbG1gn4
	1T+0gDQUdaRe9Q7ZaMs8qkFk1ZKTEt1y6MdDXO58kXECudi25FxePl7Bz06PidXBu+XYZ+/nJNi
	usXA5LIIX4dfEdW+TA388rms0MOdsR5zB2F+C+Tg8QSJ9q47vwsELr47tKcTtK0YoxdTIhny30R
	QWfLMmDYb7JoOS+oFrJuuwAPk5V91i+eIKxUI+Ajm8lL+ndHJYFpNZ9yXxnXplRhAq+JMKPLHnL
	1nJrpX83sGu3lZQ05T3Ae+tIgsbj2MrUZSK92lrOcMDCNlGXYEzpzm1k+EtrG+DV1vyRxRDPnE7
	NWK5Vzy6rDyJpkQ1PeMlCNft9dBXhwZ2IRMtT+fQjxRyr9Kz3fsM0nx8r5Py+yPVw3029vpku8o
	1jebdVMyggY9ZCrNASfoFVIE+IOkHriStftgkiP017CqGGHnhlDpvWIqWII/7wbosehiraO2Nsf
	XkhBdvyO5UPoq9Pn3aLTfyZ06j58MKpoYbPWhWU10qyMEpqWkPuTLmVCMo90BE9YM8dMMyU6zeK
	9KJ75R8/zY9zV3ZFYiFb1KJxw3q+JPsF0ZqiZQaVFh3Pj3MTa6GIVC53EmEA7eaQHIlRngN5rj9
	xYmOSfW6e2GgxKhELoHfbSYZYb8xPB3VlD6UqlMdX42smImfpHRtGwOKjacA3ACniur+ZP9n2MQ
	48IdAgzfg6zCHyKu7E8G/PXWtVig==
X-Received: by 2002:a05:6000:18a6:b0:492:3982:a80c with SMTP id ffacd0b85a97d-4e0496eb61amr2205505f8f.29.1796777569458;
        Tue, 08 Dec 2026 16:52:49 -0800 (PST)
Received: from localhost.localdomain ([213.86.244.133])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca70e7sm2856613f8f.2.2026.12.08.16.52.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 16:52:49 -0800 (PST)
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
Subject: [PATCH 2/3] scsi: target: iscsi: keep the SendTargets key across Text continuations
Date: Wed,  9 Dec 2026 00:52:35 +0000
Message-ID: <20261209005237.41766-3-tomas@solveintelligence.com>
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

iscsit_setup_text_cmd() frees cmd->text_in_ptr for every Text Request,
including the empty one that asks for the next part of a SendTargets
response, because iscsit_process_text_cmd() takes a missing text_in_ptr
as the sign of a continuation.  For SendTargets=<name> the TX thread
still needs that text to select the target, and
iscsit_build_sendtargets_response() passes the NULL pointer to
strchr():

  BUG: KASAN: null-ptr-deref in strchr+0x1c/0x7c
  Read of size 1 at addr 0000000000000000 by task iscsi_ttx/135
   strchr+0x1c/0x7c
   iscsit_build_sendtargets_response.constprop.0+0x10c/0x520
   iscsit_build_text_rsp+0x94/0x2c0
   iscsit_response_queue+0x330/0x8e0
   iscsi_target_tx_thread+0x1c8/0x2dc

An initiator that follows the protocol gets there when the portals of
the target it asks for do not fit into its MaxRecvDataSegmentLength.

Keep text_in_ptr and recognize a continuation by its Target Transfer
Tag.  isert_handle_text_cmd() stored its local pointer, which is NULL
for an empty request, unconditionally; only store it when the request
carries data.

Seen on 7.3.8 and on mainline a881f0a88e12 with a target that has 24
portals and an initiator using MaxRecvDataSegmentLength=512; with this
change the response arrives in three parts.  isert is compile-tested
only.  The analysis and this change were done with the help of an AI
assistant (Claude).

Fixes: e4f4e8016e68 ("iscsi/iser-target: Support multi-sequence sendtargets text response")
Cc: stable@vger.kernel.org
Signed-off-by: Tomás Perestrelo <tomas@solveintelligence.com>
---
 drivers/infiniband/ulp/isert/ib_isert.c |  6 +++---
 drivers/target/iscsi/iscsi_target.c     | 18 ++++++++++--------
 2 files changed, 13 insertions(+), 11 deletions(-)

diff --git a/drivers/infiniband/ulp/isert/ib_isert.c b/drivers/infiniband/ulp/isert/ib_isert.c
index 7cff1fafe..501fe25a7 100644
--- a/drivers/infiniband/ulp/isert/ib_isert.c
+++ b/drivers/infiniband/ulp/isert/ib_isert.c
@@ -1214,10 +1214,10 @@ isert_handle_text_cmd(struct isert_conn *isert_conn, struct isert_cmd *isert_cmd
 		text_in = kzalloc(payload_length, GFP_KERNEL);
 		if (!text_in)
 			return -ENOMEM;
-	}
-	cmd->text_in_ptr = text_in;
 
-	memcpy(cmd->text_in_ptr, isert_get_data(rx_desc), payload_length);
+		memcpy(text_in, isert_get_data(rx_desc), payload_length);
+		cmd->text_in_ptr = text_in;
+	}
 
 	return iscsit_process_text_cmd(conn, cmd, hdr);
 }
diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 6cb2941db..fb444b5a8 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -2165,8 +2165,6 @@ iscsit_setup_text_cmd(struct iscsit_conn *conn, struct iscsit_cmd *cmd,
 	cmd->cmd_sn		= be32_to_cpu(hdr->cmdsn);
 	cmd->exp_stat_sn	= be32_to_cpu(hdr->exp_statsn);
 	cmd->data_direction	= DMA_NONE;
-	kfree(cmd->text_in_ptr);
-	cmd->text_in_ptr	= NULL;
 
 	return 0;
 }
@@ -2179,15 +2177,19 @@ iscsit_process_text_cmd(struct iscsit_conn *conn, struct iscsit_cmd *cmd,
 	unsigned char *text_in = cmd->text_in_ptr, *text_ptr;
 	int cmdsn_ret;
 
-	if (!text_in) {
+	/*
+	 * An empty request with a valid Target Transfer Tag asks for the next
+	 * part of the response.  The command keeps its text_in_ptr, which
+	 * names the target a SendTargets=<name> request asked for.
+	 */
+	if (hdr->ttt != cpu_to_be32(0xFFFFFFFF)) {
 		cmd->targ_xfer_tag = be32_to_cpu(hdr->ttt);
-		if (cmd->targ_xfer_tag == 0xFFFFFFFF) {
-			pr_err("Unable to locate text_in buffer for sendtargets"
-			       " discovery\n");
-			goto reject;
-		}
 		goto empty_sendtargets;
 	}
+	if (!text_in) {
+		pr_err("Unable to locate text_in buffer for sendtargets discovery\n");
+		goto reject;
+	}
 	if (strncmp("SendTargets=", text_in, 12) != 0) {
 		pr_err("Received Text Data that is not"
 			" SendTargets, cannot continue.\n");
-- 
2.47.3

