Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129256;
	b=nM3ZL7/TR6vIROIcaW+XtAaMPeUJNYqn+wazahfI3RVJoTJaQNjmf8DOFaKvnTGMP4Gp
	 XO50IKn+tTuvWkFsTaKQ0p+hENma5pszvE/xCQr1pdaNo1p8jc169sx0If+wIgdbPm7jS
	 cmeqbv9dmoSnKLqpOjXfgBzZ3ZaFRAa4pE46WUyOrbWKNwrOXg8f1E0kYNAq8JypfYwov
	 hjVTbpup3rJhx6IE137u1gmNZG+SoRNvzKcx505uyZOOu99dEXpUh0dMpE53qyrhg5cSG
	 fCDbTfXHMQ7eu8Ynb1lcLkRm5mpbboUdvcZJy+xTW4PGBQqyvXlvD6VkCCMeMb3Df9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BHZhCzt/Sc+KlxVqu7hTMToIlF53u+h/SfKi8SNhZT8=;
	b=yxXiEiYwfGy5XoKNgnY8qTmN7zc4OVnRS80OtOsQO/CU6pjwzQrRO3zAwLGxiOXQJrkP
	 cGrHzwzjqt0aJyj2lxH8twMqKlnwV1dnnG9q0B5NfFKE0t+r2LWtKc7ziOmcuikP4DbR/
	 hYs38JOa8uW4biCm+c4Qo4OJUsMz5CM2hH/fOczyCSbme6VojcAnFE6FPYAs5VuREzKkR
	 WyasKPnA0xQH9g/QFjkZgbVTYdj/tDDgTWLabjnTT46iKRTYmyngopC88jLhd02fAzuwx
	 sMST4TVqSuT3fic5DZHrfbGvW+Mf6ggCltK95NoXI/p4y8FSK18/mzJL2tOiTFM1bQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iAjAhHFU;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5EF9606A32C
	for <target-devel@vger.kernel.org>; Sun, 13 Dec 2026 02:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5EF9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iAjAhHFU
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55eb0cae896so3252701cf.3
        for <target-devel@vger.kernel.org>; Sat, 12 Dec 2026 18:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797129255; x=1797734055; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BHZhCzt/Sc+KlxVqu7hTMToIlF53u+h/SfKi8SNhZT8=;
        b=iAjAhHFUxKv58x9c2UAb2TJm9LH5TGOzHEdXvoHxC6Mal7FyUeVd+BLLK59wHhliYH
         jTndHcHMoS0icsHQqpr9nHyLeJi7rreUF9oggWCOBMIs4C6eQtegqeI2jyrW8nBk2GlK
         MekcrQMIfnpt47gRGO81h6Z0XiiXJ7eEw8BD9SDWmHgJHBH5tKXhYfKRm8CAM4+BGmHK
         XZRijCUgB6ea7eIvOc6ZRmWqFhT5OYzb2IMV+FgMoE40H+XVVtok7horlXOSUWfnQV2K
         D70P3/LSutgp0q5uz4ueRkbQN+GIhG6Vd0e+8plizOi+kG+ZuRrnedy5hEX2OeDhmv+Y
         6vuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797129255; x=1797734055;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BHZhCzt/Sc+KlxVqu7hTMToIlF53u+h/SfKi8SNhZT8=;
        b=XIaNqlqhPH6ie34gzHzc+61bwfommT2nCcqLNN3wFQQRYsbO+fRWm6DJzy/gVJQkjy
         ZsBaBNdciObvcKKQcbz/7vob++yvkVXLQzi4+w08+URMs7NeIQIkuOqWRaWzHpXcCOiQ
         g3Wpi2+lIBgUSRDl7uY9Q9IE4euKWo7ap7IVtpkCxQBG5Xf8Bn4uVb/BR0jfztLYGqBF
         6JVWpP5IWzSzElB5OH+17j9zEZqoL4vY0KiLW911joTpXbqIoVSlADOktzJXzgAKdXlJ
         vU7MqXPoPdcxpGndpebUPhJ0rAdGM/13uewdZG3t6w8JjGbeZ5p8pj6dKCVXJrX60G8m
         U5sA==
X-Gm-Message-State: APuU4Z9exuyJt0+3x+YeAsdjy20jv9cTChEHHbisQIxctapQWkIpJE8V
	NC46uMPn/s5s4Sj9XCRDxAagueLvbH94gSgqKa4c/11zCQblfNnnOm1UUo5MbHvyiXc=
X-Gm-Gg: AZFdTZfy6V791R24TBqgPHD3unu7dhleEHxFWcoYQOPd9egb5ZhtkBIcUp8iUdBfULg
	Ls+DrsTGPXMj/rr59Ii8ARHUi57wz5g/nvNU50ygdYHIr7ud+F44e0GD2LSHmThQgQNedr+JO/C
	gGAE9VlVaNUql1I22yWn2neVefc6kJFy+a1fFzsq6nAvxBxuhtOlJosL3cYtMxVaqYS6DseGLTP
	L3LWfc+C8c5f1TPWA0y97l9Qpm3YN5td3gY6Ydf5ZjB0tEW1wFQROCtTswlebA62iYYbwmDB5s0
	WY5FCN1tfsvz58XrbsDkb3XiBg2paOSW7/4dr6xDMaCkAV70/H9CagPvJ7EYlaIE8Obf85zSVwL
	J7X8xhY1hreWfbGHaZeYZd+fI90QRJHbc0Zov45ag7pF3uBsgzsPA1GkLuRucOQtAJ/XeU3htV5
	OKtj2kJYLsaT2byJ1iWCQH/jTWqxJITkMQuWTEYQtYWUy8eRo5wa/x8iqUcv32HZ6cvYC0J10rm
	Q7+XB+PO1YSqQFJ2ioW1za9oCvoDUQI66PqtO/pVy9z/B1Su3VMgQOhThOTZwUpxweCmeekwExS
	VEbl+Bt4xaRx9sTx+fYTCwfsnenuqhhXr2aM43EkSO/ltc6iCPiuKj/HkCZ1/Mn7LrpnbTcTUYe
	JOF4bn+qcYu/fcGeDZxfr1LE=
X-Received: by 2002:ac8:6190:0:b0:55e:ada1:bf17 with SMTP id d75a77b69052e-55eada1bfe1mr25958281cf.6.1797129255018;
        Sat, 12 Dec 2026 18:34:15 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:296d:bead:b9ad:301b])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd7a40bsm4598211cf.24.2026.12.12.18.34.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 18:34:14 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K . Petersen" <mkp@kernel.org>
Cc: target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 7.5/scsi-staging] scsi: target: core: Fix the MODE SENSE long block descriptor length
Date: Sat, 12 Dec 2026 21:34:13 -0500
Message-ID: <20261213023413.86839-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

spc_modesense_long_blockdesc() writes a 20-byte header and block
descriptor but returns 17. When LLBAA is set on a LUN with 2^32 or more
blocks, MODE SENSE(10) overwrites the last three bytes of BLOCK LENGTH
with the first mode page and reports a MODE DATA LENGTH that's three
bytes too short. Return 20 instead of 17.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: d4b2b867193c ("target: Refactor MODE SENSE emulation")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on 368c8aaaef5e in arm64 QEMU with KASAN: LLBAA=1 on a 2^32+11
block LUN gave length 39 and block size 528900 before, 42 and 512 after.
A reproducer is available on request.

 drivers/target/target_core_spc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/target/target_core_spc.c b/drivers/target/target_core_spc.c
index 904e9a6b0a1e..e56d3b980dc5 100644
--- a/drivers/target/target_core_spc.c
+++ b/drivers/target/target_core_spc.c
@@ -1045,7 +1045,7 @@ static int spc_modesense_long_blockdesc(unsigned char *buf, u64 blocks, u32 bloc
 	buf += 12;
 	put_unaligned_be32(block_size, buf);
 
-	return 17;
+	return 20;
 }
 
 static sense_reason_t spc_emulate_modesense(struct se_cmd *cmd)
-- 
2.53.0

