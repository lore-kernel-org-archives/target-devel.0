Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762710;
	b=hdiSi56iNDjSIRz6WaWD85/umXneekUm2G6KPXrnxjq393ewn02zXBKxDKzVvHyA7GuN
	 OxMMTH28yvG1qGQ+XVeut2sh2IB/+hCQVm10xP89bJYVUlvRHfzjdaYjM1YwaJ7XsqWLJ
	 PqLV8QXuqv5ZgYb8EMN5GIFzKLyOhuEMAOl2HVVAD3SnZvHdWhL72U5QltFLY3tbxZjFH
	 cs1BsPda6n5O7acfSdT3vk9x4CK/Kcfte7I9Vf+h4R0xXMKavW7Xk6Fo/qg6ywCzS0UsX
	 BsWWH7qLV/WOjRiQuPJhCsSAZ7vjdN5THtAlPRUkmHXNcGwDy1GjUgrx1Ru4bPn9kRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=mzyTGdpjadqA+tD0bsVYlNRPsho4t01HTP4Wmiybkx0=;
	b=e6uYJYVdorX3yCwlNMr6TGDMsJs+Tm/4BlH6gxMUjzQ41sJbqdBveuyNTiFCwHlqbhwu
	 3E5/C8EFAOhHI6Em0uRY7c+yxitypgraHXovd37sFAyE+iycQB+luoh1ZpC5oNWOBrzBl
	 P32C2cVQbEQczEdCXsWNtiFtzwvx02xyn7uUd1K9lUWLXsbGKpi1oFtTs4qOGMVCJOI5k
	 /iOY98vOpVcQy3pBiQH6M1k3zONH47/ubtjJWVxst0H9muR3KJEK+86wNaojtoz0e2OWx
	 JYFPUw/zRqe3yhmQCONxIXfuxdLlXHAKUOr+OvP/+WCxQEH5dN/3P81Wou9YqhqbJeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ju0Tnjsq;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39920606A685
	for <target-devel@vger.kernel.org>; Fri,  1 Jan 2027 00:18:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39920606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ju0Tnjsq
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso60364325e9.3
        for <target-devel@vger.kernel.org>; Thu, 31 Dec 2026 16:18:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762708; x=1799367508; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mzyTGdpjadqA+tD0bsVYlNRPsho4t01HTP4Wmiybkx0=;
        b=ju0TnjsqfdJ2GjyQbnIWM4GyDxSjlj0XMo/b1xUvR1wdmwoBHAAmdDwk7sN06d3foB
         /o5uoMTQ0UoyFFjDomFtZ7nMsvIm3nkLI8DtSaGkoupDkwUOiiy+mY7O/jnWQWLE6C8j
         8HknJPiSQjW0u4RttjTNtciZqaSU2qkN0bFK1y7PMMPLRDywE5YaegqnOqmIJI2P7CmS
         A+9o/+10tJFatQ/AXzilgBn5HJRzs117Bt+S/HWvVx6PQs11ZASfh4jqK5kS8cohLYo6
         X4HyfweU2nMsTsbYcLa2pplUi6ETEJ67NTRweokOgSL8gETPGtsdDeH402/hHyuiIb+G
         NwsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762708; x=1799367508;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=mzyTGdpjadqA+tD0bsVYlNRPsho4t01HTP4Wmiybkx0=;
        b=fRATMxx0wu2MsrHCiANe5wEe5OniTkMgO3wtLkKzIHbO0n4p4e+ndb7N+m3j0+r0Sa
         3WPQ8dgrPsuaiMlnMofFF9GNsMD2tgpbmfZSYWlvoTEaAZlopA7Am1e2NEqtCe79xgpm
         4rVRqvarTE2g2gAuVUpJAENV5m6xyJIpt0pgq4l7JC257ICaIWuyCC7E1+dmwVKTKCPl
         ccuveOz06ZWdppNJY+Ev2XVOlF5FPXhcA2xnYgF4jqWAhN59fcvdfz+nSlo+/DY5kTeU
         O4IIoJnQsgra2Qs7yUinZMW1FRw5n42Rz0JR1VTrX04v7STpuFMorIgbszk3EwCzzUSk
         gpmg==
X-Forwarded-Encrypted: i=1; AL+hErFRgzVnlhqeAIa2CIerr+GheX7veAT2hcrFWW+GcketAEl5/ZfIerig3qtMWq2tzUqv9VX01DCcKNLi+R8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+3KrBUz0t2PQpRKHkZHWrVLrB8HWq489qJe9iLmJ54kw1ve/e
	DPzznm4yU5zq/56DI3rqjUNBxzBKLT81w5kl5CR1gU04duqA+XRZBEkZ
X-Gm-Gg: AZFdTZcYl2gK8sJNnNr5V4CYqPzDy09Viqo4K4GNEeB7owZQlIBKZ7RgqnX88CHO4sn
	GvEmL/jgq9KX2Hpy9rEyp61gYGz5Qu2wJtfY3TA2Magr6M5NGEXD2bH0XYho3qP0Xr7gADjQAez
	fkZh2P7Nyct6P8sJfmrFUB/Yk9VvPIGmVIUQfI16l5AsthoEXMz6qVRvOa3DxMISc2z3zaEXZbY
	9Lnj/Adot7ZjgqRggTIz7ARqR6uWkZH4fUtIA0X8W0VaczV2jhHIPAdYFzHdPc0JEI43YnP61AH
	wyHrtBstsDX074FDlDJBCc8/yWdLIhOvXwfXJSnKT0R+XBhFh6y9G8T9kZeqqBXKE6qkLp4mGej
	xjU0k++ZbvetyaDoTGkxa7TvQ6albv/L3hAbpZO+e8rIYh3XjnKGEaE3VOrUg9BL2i9ytFF/Nsh
	+11pKFmncpXkVufvHEDKMfmDK/VYHIwmVrZBOUh2L4HGDMyLf2sKXDnHNWDcbxdlHTtdRP1tN1O
	DrmN39eqiIl7fvrXgILC1z2ItZORyCNjlG7W1R0zGVUX7x4S/v8f0C/mX74UtpT0MLrr1nSV1Im
	Eix8KJdPl9en1HckgEL3FAXPeBw+T78g4pOr7ihxkQ6ZycvrpsUjvTjUOA==
X-Received: by 2002:a05:600c:8b82:b0:4bd:c852:6e51 with SMTP id 5b1f17b1804b1-4bdcf8df3e5mr504099225e9.30.1798762708554;
        Thu, 31 Dec 2026 16:18:28 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf3baa405dsm314402025e9.14.2026.12.31.16.18.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:18:28 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:18:22 +0300
Subject: [PATCH] usb: gadget: f_tcm: check the command IU length against
 the transfer
X-Mailing-List: target-devel@vger.kernel.org
List-Id: <target-devel.vger.kernel.org>
List-Post: <mailto:target-devel@vger.kernel.org>
List-Help: <mailto:target-devel+help@vger.kernel.org>
List-Subscribe: <mailto:target-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:target-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:target-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-f-tcm-cmd-iu-len-v1-1-ae0d004af197@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBBA0avIrE1SlRCuIhbVThmhpEUk4u6K5
 Vv8f0EgzxSgTi7wdHDgxUVkaQJ6UK4nZBMNUsgik7lAi5ueUc8GeceJHKpSWZVTJUxRQsxWT5b
 Pb9m0v8PejaS39wP3/QA45GEtdAAAAA==
X-Change-ID: 20261230-f-tcm-cmd-iu-len-a7afa3e90d67
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neill Kapron <nkapron@google.com>, Hui Peng <benquike@gmail.com>, 
 linux-usb@vger.kernel.org, target-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762707; l=2275;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=WLzftsl1zXSM7eFoKBo90nJolmZ6zuFYAiKyQcMIMgQ=;
 b=H78Z/P1kWv/SMt8VdKV+1i7gH/qI3H6QRBQsRY1cFtXvv9IQuK12FiRw6Gc+2VfFByNfxx2Q4
 cRlbz5q/9v9C/3Z+UK6yBQXj+9laaL9286XZzRvEl3eYnMUIm855kc/
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

usbg_submit_command() copies cmd_len bytes of CDB from a UAS command IU,
where cmd_len comes from the IU's length field and is only limited to
USBG_MAX_CMD (64). The IU sits in a buffer of ep_cmd->maxpacket bytes
and req->actual is never looked at. At full speed the command endpoint
has a maxpacket of 64, so a host can make the copy read up to 16 bytes
past the buffer, and at any speed a short IU makes it use stale data
from an earlier command.

Answer a command IU that is shorter than the CDB it claims to carry
with an INVALID INFORMATION UNIT response, as is done for an unknown IU
type. That path sends the response and then queues the request on
ep_cmd again.

Fixes: c52661d60f63 ("usb-gadget: Initial merge of target module for UASP + BOT")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
A short IU now gets the same response as an unknown IU type; the existing
oversized-length path, which returns without queuing the request again,
is left as it is.

The same length check was part of Hui Peng's combined patch "usb: gadget:
fix f_printer ep0 overflow/list race and f_hid/f_tcm/f_eem bounds"
(19 Sep 2026), which review asked to split per driver; I could not find a
split f_tcm version on the list.
Based on current mainline (f69035c81d). No reproducer was run.
Build-tested with LLVM=1 W=1 and USB_F_TCM=m.
---
 drivers/usb/gadget/function/f_tcm.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/gadget/function/f_tcm.c b/drivers/usb/gadget/function/f_tcm.c
index 5b358acb4a..947edaca06 100644
--- a/drivers/usb/gadget/function/f_tcm.c
+++ b/drivers/usb/gadget/function/f_tcm.c
@@ -1458,6 +1458,10 @@ static int usbg_submit_command(struct f_uas *fu, struct usb_request *req)
 		hash_del(&stream->node);
 		return -EINVAL;
 	}
+	if (req->actual < offsetof(struct command_iu, cdb) + cmd_len) {
+		cmd->tmr_rsp = RC_INVALID_INFO_UNIT;
+		goto skip;
+	}
 	memcpy(cmd->cmd_buf, cmd_iu->cdb, cmd_len);
 
 	switch (cmd_iu->prio_attr & 0x7) {

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-f-tcm-cmd-iu-len-a7afa3e90d67

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

