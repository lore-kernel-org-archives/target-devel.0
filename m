Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795893448;
	b=dYSLjpOJHj0PnhrVo39Yn20PW5f2K6/ENYgp4zmVp/4QpG5ZvGxvLjKWfezlCAjEa1l/
	 W+qqcA/VJVddskRvukSJBbgjwsHadUqC066msNKFAnPK8CsQROFfq2i+kNKQPcTxwwBrb
	 xAVprWcj6ibek6NnUJ5kWeCWY8P4RlzRkAvZ/gwN5UO3Fm1k7w1Rpx/Knig3VoiLo90nx
	 k8qBJlSlbNk31aL7Hasg3H+LDJMupSLESrHlSVpLW/Mcopy25Muuox+jL3TYRLP8QjTCI
	 KOgKV04iqs4KxpVQCMSMggDfcZku3IqcRoTfdlIy5/G6kU7ikT7EotTuutM9E9F/X8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795893448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xlPXKuzExTtPzqqZUYMGD9yACRFZ3A+I+/GK8kr3fUM=;
	b=nTyiI3CyH/rpqLKB80aCdQd2BIyKtP3fzlBS2KBgkMBMc0SRgY3m5/BD6S5nehxcpY0H
	 97FztVLmG6A5q+rHfd42/yO+OlP5QOkJ74qjEvYLabH8tepRGidEvvu+BztVKJOMDdcEe
	 YXyWx6JsqJ96G+LzAK67BHVP/C3T79nvCvyUYma3UKkwOXRIElcBlxfkyQP45rxVA5bgY
	 LrUA4rpJkbE2UxEYFf484mKenp5bEZIbKCa6jG3X5J5Y2puy/bsS3PSRBL53FAIjETZ8c
	 9DKEsKDaqs5lHjYK1naesTJUfdt6yVi9dgZvUJ+avlOEHaO4qgRU+AgWAj6rm2D7NiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WVIE2Gr+;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93122606A31C
	for <target-devel@vger.kernel.org>; Sat, 28 Nov 2026 19:17:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93122606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WVIE2Gr+
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94961b68685so743156085a.3
        for <target-devel@vger.kernel.org>; Sat, 28 Nov 2026 11:17:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1795893446; x=1796498246; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xlPXKuzExTtPzqqZUYMGD9yACRFZ3A+I+/GK8kr3fUM=;
        b=WVIE2Gr+WbNznHJvbY+6Z9prdXNL/nM+u+yHWQFCWSUWEFHn6HRYtO6nFCiD2xmTYD
         cRbJSG8oZa6uQm1Nc6NSRrGdv8Waz7liBZmigVk8YS/+lxicXri0MpN7wv9kaW+T6SwC
         UtVSn46UOQ+/Z7g7eOilTtGqY8W+kPPvpTpyZ38tKqmYreDbjfVKODZMK3jGs//2gA0m
         XD3PciaSBSjxXR9VQU7/4qRNi3VfPgZGlbTKEM3VlpLgaFUSAUUr+qGKz1SoX4WXpGLA
         edr0oDzwOJhXiXG6v9/p+Z2QYBsqxpKVjRlkUgrPwmxKo3U4MmS4T14JMrX9v3wPa9Wu
         ij7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795893446; x=1796498246;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xlPXKuzExTtPzqqZUYMGD9yACRFZ3A+I+/GK8kr3fUM=;
        b=M+8oLrIsEVMHFI0yTNwmMEIghdwO26miI41CtSfGijw+2imzE5Emi3kayMz6lS/ZyV
         VEtW7sOxTIFufB45qdWlsBGEkZATvWLmJNU58Opf0GVD3ytMk26xkCYyo9MmjUt9XV1Y
         r79T9lAD36upuBAMw7ruA18sDJm1TMvBS0lchbqatxs8FUqJbAAnQYqNLzAb7gt4BxSV
         QAz4PCLADxzxPL3t8tMswKAkUqZwPP8rBxAqCBvJv48hKs0LDhJPfpaK6fsOefRRtJfv
         Gcz2pg2sYCw1+Txa7B1UgIc7ltNld0ck61TH1UaS0fXOwIF5rp07lKET2X8JYjj7ETck
         CsgA==
X-Gm-Message-State: APuU4Z9VkhxrzdRmH5c0WBpHVNWaVacl6ykant+b0bEVmLYckLOTyqXc
	0R87S9TQTfWf8OhLZyv2+4gLa0OBGUxdtfBe+lm8c2yCkTo3KR77eIReaafiS8C4LjA=
X-Gm-Gg: AZFdTZceoaUkwdEM6gqeGtPjOtBd6XgKvtPMKU5+mtTC/mvsUCOfD061yftVI3i9Ic9
	HnmiCW7H7C2z/ovZWpggtiGeMPpK1wRO0k0yhXQVe8nPGy4z+Kk/o/ey7Yjw2VJIIRntKvaqG4O
	P7Xtz1XeuEnOGLJVu5EDwDXWIz/ShTV/Od7mk7YnTyd6030qG2pP/J3we11VRauyxesvkCQVsmt
	kdv/66yF5OQZfAVrFhgrjKrJXVRe5JpXuAayGfF49HkZaX65U70V9UKitB3hMFQeTFAG1jp4Fkp
	pjl+nS/fm/1M2rL4q9Nau75Y9eFKFKWPOlOg790qmMj0AGVam5OxOmNtnnfvh43qlANpB3YrMc3
	cIDZOH4FhptDcAT/M+Rs5jQTBZlTKCxFrdXw7xBnyDc3I7LNglHqqvy2Q/vtl2pvzIdI+rkrldR
	7Ev8lGiR0N4LroCaO5XajKorItkl6TRIdu12tuhP0TMsena4bTisr+UNs28tGD0h/Dt5cfMZ36F
	3HDpDrDIH7M5jCt7uKG06fseYgvEa4wOtzNPtKHFJ261aATO780hqAM4FDRtckkgCA1PrnFu5YL
	/Cg/Weoh2Q92WoMQRwacQZGk5KqjPu6p+f3/CQ3lwKj0MDPEK298lyPmugwQsovA58bD+NopT5q
	9Jg==
X-Received: by 2002:a05:620a:260a:b0:949:7502:6a0 with SMTP id af79cd13be357-949bac8117amr4686537085a.77.1795893446476;
        Sat, 28 Nov 2026 11:17:26 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:a4e3:fb15:aef5:60c7])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3f2de5sm2116732085a.29.2026.11.28.11.17.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 11:17:26 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH scsi-fixes] scsi: target: iscsi: Fix UAF on an immediate data digest error
Date: Sat, 28 Nov 2026 14:17:22 -0500
Message-ID: <20261128191722.30110-1-bugs@stellman-greene.com>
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

At ErrorRecoveryLevel >= 1, when the DataDigest of a command's immediate
data doesn't match, iscsit_handle_immediate_data() calls
iscsit_reject_cmd(), which queues the command on the response queue as
ISTATE_SEND_REJECT with the Reject header in cmd->buf_ptr.
iscsit_get_immediate_data() then also queues the command on the
immediate queue as ISTATE_REMOVE. The TX thread services the immediate
queue first, so iscsit_free_cmd() frees cmd->buf_ptr before the Reject
is sent:

  BUG: KASAN: slab-use-after-free in _copy_from_iter+0x770/0x10d0
  Read of size 48 at addr ffff0000e3270d80 by task iscsi_ttx/400
   iscsit_xmit_pdu+0x62c/0xbb8
   iscsit_response_queue+0xa84/0x1340
  Allocated by task 401:
   kmemdup_noprof+0x34/0x60
   iscsit_add_reject_from_cmd.isra.0+0xc4/0x2e0
  Freed by task 400:
   iscsit_release_cmd+0xbc/0x2c8
   iscsit_free_cmd+0x80/0x14c
   iscsit_immediate_queue+0x104/0x8ac

Before commit ba159914086f ("iscsi-target: Fix iscsit_add_reject* usage
for iser"), iscsit_add_reject_from_cmd() waited on cmd->reject_comp
until the Reject had been sent, so the ISTATE_REMOVE entry was queued
only after that. That commit removed the wait.

Don't queue the ISTATE_REMOVE entry. This changes when the command is
freed: instead of right after the digest failure, it's freed when the
initiator acknowledges the Reject's StatSN or when the connection is
cleaned up. cxgbit_get_immediate_data() has the same code and gets the
same change.

Tested on arm64 QEMU with KASAN, iSCSI over TCP on loopback, ERL=1 and
DataDigest=CRC32C. Without this patch KASAN reported the above; with it
there was no KASAN report. A patched build with debug prints and
kmemleak added showed the command freed after a NOP-Out acknowledged
the Reject and, in another session, after the initiator dropped the
connection, and a kmemleak scan after target teardown reported nothing.
The cxgbit change was not tested.

The issue was found by Claude Opus 5.5 and Claude Haiku 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex) and this changelog with
Claude Opus 5.5, and both were reviewed by me.

Fixes: ba159914086f ("iscsi-target: Fix iscsit_add_reject* usage for iser")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
A reproducer is available on request.

 drivers/target/iscsi/cxgbit/cxgbit_target.c | 6 ++----
 drivers/target/iscsi/iscsi_target.c         | 6 ++----
 2 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/drivers/target/iscsi/cxgbit/cxgbit_target.c b/drivers/target/iscsi/cxgbit/cxgbit_target.c
index 3698f2eb097e37..445bf5439964cc 100644
--- a/drivers/target/iscsi/cxgbit/cxgbit_target.c
+++ b/drivers/target/iscsi/cxgbit/cxgbit_target.c
@@ -946,8 +946,8 @@ cxgbit_get_immediate_data(struct iscsit_cmd *cmd, struct iscsi_scsi_req *hdr,
 	} else if (immed_ret == IMMEDIATE_DATA_ERL1_CRC_FAILURE) {
 		/*
 		 * Immediate Data failed DataCRC and ERL>=1,
-		 * silently drop this PDU and let the initiator
-		 * plug the CmdSN gap.
+		 * reject this PDU and let the initiator plug the CmdSN gap.
+		 * The queued Reject retains the command.
 		 *
 		 * FIXME: Send Unsolicited NOPIN with reserved
 		 * TTT here to help the initiator figure out
@@ -955,8 +955,6 @@ cxgbit_get_immediate_data(struct iscsit_cmd *cmd, struct iscsi_scsi_req *hdr,
 		 * intelligent enough to determine the missing
 		 * CmdSN and issue a retry to plug the sequence.
 		 */
-		cmd->i_state = ISTATE_REMOVE;
-		iscsit_add_cmd_to_immediate_queue(cmd, conn, cmd->i_state);
 	} else /* immed_ret == IMMEDIATE_DATA_CANNOT_RECOVER */
 		return -1;
 
diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 03d618cd767218..1ee6362d270062 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -1358,8 +1358,8 @@ iscsit_get_immediate_data(struct iscsit_cmd *cmd, struct iscsi_scsi_req *hdr,
 	} else if (immed_ret == IMMEDIATE_DATA_ERL1_CRC_FAILURE) {
 		/*
 		 * Immediate Data failed DataCRC and ERL>=1,
-		 * silently drop this PDU and let the initiator
-		 * plug the CmdSN gap.
+		 * reject this PDU and let the initiator plug the CmdSN gap.
+		 * The queued Reject retains the command.
 		 *
 		 * FIXME: Send Unsolicited NOPIN with reserved
 		 * TTT here to help the initiator figure out
@@ -1367,8 +1367,6 @@ iscsit_get_immediate_data(struct iscsit_cmd *cmd, struct iscsi_scsi_req *hdr,
 		 * intelligent enough to determine the missing
 		 * CmdSN and issue a retry to plug the sequence.
 		 */
-		cmd->i_state = ISTATE_REMOVE;
-		iscsit_add_cmd_to_immediate_queue(cmd, cmd->conn, cmd->i_state);
 	} else /* immed_ret == IMMEDIATE_DATA_CANNOT_RECOVER */
 		return -1;
 
-- 
2.53.0

