Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363262;
	b=YmJwERpu7ULMqo6wzVMix0GH33d91q0xmT2qIJKJQE7/Pu7hMG6wrxoc41GOxkJs8T/Z
	 a3xsrOmFvqLYnxEoP1isnzE81s6mEVYA5vK1WGuhTypq7mASruhFy0JRGB3jlmNUolj5Z
	 EAduXzEWQR7DXKnPXKN3XnZ1WHQYH+OcPuqBIEMT2aN2AlrpSpBDQwMPsmaRK1W9FOJYC
	 y3DFIdQXPy4X13YrsLkTgLlRaYUqWLmZ4WzVFxwz2MI65Wp+r3kA9R4s1Qufy2zgqiTtr
	 1AkKS6uhv/iHyhAKIbVSeFe1etikvQjGqPzfxflbSBz1Pet0Xg3IuORezC17DffY7Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iC59lZV6K0NH299CPSy66ZBhAHecdaAQmI+n3zB07ls=;
	b=UdFnGMKnTPWzU2HwuSTf3g2xhLDYdkFSsesNu4Xt6EAN1aZiRq3grEEhJlr5BkhHsJII
	 9j4o88kNlEpkwNSzViq+p0XlxZXMWnsARWHarMsedvtkZhU8WBr0lgN4Gpr/Q1dmPM3WC
	 OkuX3k+GbOSf+q5w/np8FbpO6u3t+mIZ0NV5ZuIT5YUotrj7LJ2DP2xCZ7vBGBgfUnwut
	 ktiL23NzDOu1KW/6VWozf+6MSnG9zJAQD9BLQeLrCJsVT8o0YD7TzjhC0JYJUNbgIYLPo
	 SZdiATMyTlo7OmM2H0tGY4kiNz/9MQvxGppYuX5JvQ/u4dVm73vfi1EPbeLdJseVZ0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="jEn/imgb";
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E89C8606A330
	for <target-devel@vger.kernel.org>; Fri,  4 Dec 2026 05:47:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E89C8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jEn/imgb
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-53634b8328eso5094851cf.0
        for <target-devel@vger.kernel.org>; Thu, 03 Dec 2026 21:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796363261; x=1796968061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iC59lZV6K0NH299CPSy66ZBhAHecdaAQmI+n3zB07ls=;
        b=jEn/imgbpAcFnaMMKFuKYJBidwx7xFREvd+V6/9m4fBKOfN2CdHtmJXc9ni84dQNAF
         LRRTdstooOkS5pdwuLcZo2gfQFpvC33inztkhWXUhZAPNGu6yyv0HS6leZIrhOonNIsC
         dhm2sDl9VU9FFpLLKDXJBsjIblYSJFipGW+PSmjr+xL9UhYxzwSGGBYr3CzmxQFto4mZ
         MIOUfGX7gLWfGUtKbOFmp5gY7eEJXU94wwveb+C45Przx/I1IjXOLf5M7n77yRO+6ubQ
         Ete+SpFf7arWpFvQXInlXB/i26aipII/f5SgZNYf/8gOlazmABNr0zf/DKAB/exCoOXA
         irUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363261; x=1796968061;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iC59lZV6K0NH299CPSy66ZBhAHecdaAQmI+n3zB07ls=;
        b=HI2xYJmb70MDf4ClaL7tHmc8CkafB4ZyVIZw6RCI74jfdPZTSb+5zqgso4dqynDeYD
         98G/gyixovSs15hgLo7sRTBot6DnrPMquIsT/U6lgG/s9ELu3+5t4sIhRnge0ANcjvUa
         FB6an7UX1/M+Q1DSZuOx+6p7FBA5Xi26e3hlW4bBm+o0RtzcVov0x2X/+XTspjOs1p9r
         v02e+GkKvj6p+k/jQiS1/6dmjEHI1fKDNPzL6d7iYMEV5P4bhnXp6Vfp0dR0X5Ehaclv
         mt2AmIvipag9EQZuKIiBcIOqmoE34C9sl9GSTdde8mrzmDlAn1yEhoQVtlrnrbMK8T7p
         lcZQ==
X-Forwarded-Encrypted: i=1; AL+hErHeEZfKjv00A4F7mIAn6OOF1YGT3kal88K75hRc6cFkWNmlUw0xE6Q5dCT49egM0Jxj1MH9NJzjNm29EIU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BH8oTVatz3TX0vk15CPnj8N314gEN4kA+83I2RRm01Mv1cnsd
	bB75jslWSyp0mE/KTAG+a9J51IthWhoJTSNk9FFWI06tqQiamIyoUr9cA4wKVwwOiDzNxXoYDkH
	gOIpEBq4=
X-Gm-Gg: AZFdTZd+DRLiDGZrv1EYEVgEKYCXpxiTj2GGjEzSHSt8JSLLU5vRLs6TkxT90Mn5xva
	FbNrOenV5Jwzs2AMV6/C6GkLIWpi3f5lSMucfjevhLtCTUlt8nPf3gjtaToZbqTJ0oJpANxxLec
	16aExoNm5AVbWFU8X/q1trsKRtBa3wlcYHk9kWf/1RY2SEtL+EgWFn+4mbEjFexdvU2FHgRBY5O
	E9pbKezUa1kxQeliI2uemtn2WSURl0nwdmZeibBP/2Rr4SkHhqMiMnYwLdXzkCzvzG9G/2Hh5Lv
	utCoYpj1tliFxpW7M9z/ApfisQAw/oBYdwPeqAMM9GtCfxj0m+7EJLfTLIO2Oo4eO5D5CrQRx4r
	I5Cr/p8gm3DspU+cZvXGcVM7s2vGTKjpUSx41y8gIiYvr24KQcQzr2cgo7Azc75VFntDjMMfIsc
	/tXq3GLTW5zJJmpioyUIdfR8Ov47wFkV7O5DgLSB/hH7UyHtIr2gdQs4HCnLEf3om072SlRcbln
	lHfCaGRLjFJJ9csoikfBdTlIqoLqezyeZx8HgDxF7KaVoFLdrgglzCWsKGM2m+xFaWHkvcezYRG
	MwrHzy4S6lr/A/blNz7GiGiyqe+JbnFgrjmKAjWTGS838Wo4kU/9+RkOdQbzttrPxRsSJHqIUaQ
	=
X-Received: by 2002:a05:622a:1f11:b0:55e:e8b:d278 with SMTP id d75a77b69052e-55e38972999mr14608261cf.34.1796363260958;
        Thu, 03 Dec 2026 21:47:40 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:62:766c:1c4a:276e])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e3666ee05sm12414581cf.20.2026.12.03.21.47.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 21:47:40 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v2 2/2] scsi: target: iscsi: Reject SendTargets=All on Normal sessions
Date: Fri,  4 Dec 2026 00:47:35 -0500
Message-ID: <20261204054735.45435-3-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204054735.45435-1-bugs@stellman-greene.com>
References: <20261204054735.45435-1-bugs@stellman-greene.com>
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

From: Andrew Stellman <astellman@stellman-greene.com>

RFC 7143 Appendix C disallows SendTargets=All on an operational
session, but iscsit_process_text_cmd() accepts it on a Normal session
and can return the target names that session's ACL can see.

Reject SendTargets=All on Normal sessions. In testing, the connection
now closed and no Reject or target names arrived.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), this changelog with
OpenAI GPT-6 (Codex), Claude Opus 5.5 and Claude Sonnet 5.5, and both
were reviewed by me.

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v1: https://lore.kernel.org/r/20261130063456.58615-1-bugs@stellman-greene.com/
Tested on v7.4-rc5 (fe6ff8d5d675) in arm64 QEMU with KASAN and
generate_node_acls=1: ten Normal-session SendTargets=All requests
returned both target names before this series and ended at EOF with no
names after it.
A reproducer is available on request.

 drivers/target/iscsi/iscsi_target.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 7bf4a3b0998f..eaaf0a4177b0 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -2197,6 +2197,8 @@ iscsit_process_text_cmd(struct iscsit_conn *conn, struct iscsit_cmd *cmd,
 	text_ptr = strchr(text_in, '=');
 	BUG_ON(!text_ptr);
 	if (!strncmp("=All", text_ptr, 5)) {
+		if (!conn->sess->sess_ops->SessionType)
+			goto reject;
 		cmd->cmd_flags |= ICF_SENDTARGETS_ALL;
 	} else if (!strncmp("=iqn.", text_ptr, 5) ||
 		   !strncmp("=eui.", text_ptr, 5)) {
-- 
2.53.0

