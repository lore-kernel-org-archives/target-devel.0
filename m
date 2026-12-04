Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363261;
	b=eUNARolaTiPEMrUBALaUZxSWTb5PrTRBr2r8Cf0UR/OirrAMZXbRiQFw3lykYlIEjMul
	 5LOGWWP3s5vd/jZAT/s9AexIwQE9ahhYkevKLKDF+aSU8WvrZiocXo28HlCIA6oYNt9LT
	 k7wl5LQpSb//RD+LfgC0Wn4q2GBuj8NgsNRr+iALGTITM2HtRRM3pZpO0vdFR88ipBbmL
	 9w9rIDYEUlRG1MPsU0aWLHOy3yUqK+oOHxQu70PiAx6tfrlpRZwl7uGf38NCpBVkIQ2a8
	 WhZYMarVv5Sp7Pbbgjq/cUZXed1BIO5gbS5DfjLFLloFZ0kOtu8CQ4niAcL8XIPjksg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k11S+THrDokEnD9VwsGCDh8MiSr7zwU36VQXICNYyJg=;
	b=1D4nJZaaXeGbdiqFq1aJ0rvQhE0ZIxZmrq/sGEiWniR4vQDevUsMWCJD4GIn4IIGHt8b
	 3r9fnN7xRvBVpGmsFnxP/bqHeJBl8rWwZ3ZkcNsMpcASMDP+lPp1elwV5sOReaq5VI423
	 E2TAEmRj/Cf56nUhoKeTzysOs1NTuJkKZRy4r++BKRM2YA5eFfadfg9dspdF4ptnEVtF5
	 P0IxoNbmxUvHeP9lYCGy/I5s6Wa8M1S8ogTmYGaZY7BNnB8xwsZPWn6/upPe/+tRu9Ess
	 TYsknKC0Isl/YJxizNzTlfSV07t173xklpdPn1Gc+RTXoqoQwYuUaKODEthEbG6EGEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hAbO5N8S;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BBEF606A322
	for <target-devel@vger.kernel.org>; Fri,  4 Dec 2026 05:47:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BBEF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hAbO5N8S
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-53639b8903bso7215481cf.0
        for <target-devel@vger.kernel.org>; Thu, 03 Dec 2026 21:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796363260; x=1796968060; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k11S+THrDokEnD9VwsGCDh8MiSr7zwU36VQXICNYyJg=;
        b=hAbO5N8SYM3eDxP2IIQMBUYxaAxZQflVx42IihmReHYfwZL02CJ47t2wlmKa5b0vkM
         lnoixv2p2fz2dlpFSC8OSFoqhuV1VwBWo9uKDs77AdxIqHndd1j2Jitkf6sXBsM4FGvo
         s+tCarGRZOQNYSmN59RLJw6QmOVFNtj4+EmkWqtqAeibs+lyDfE43saSs2GsXMTcYacy
         XGpmt0+j/xZryCo7rYyVz/KhcgNoi5ZxB0VmJshZfaYQGbkm3cfpKg7XPkGwr1MkOGxZ
         Nv4sVUwHxG1WqK4YtW3kJhmogMimPtEOJ5f/54xjgvCy+FgCAAPzhEAVDhItrerigatZ
         hsrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363260; x=1796968060;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k11S+THrDokEnD9VwsGCDh8MiSr7zwU36VQXICNYyJg=;
        b=soAjf8ZZLoyMZ8oGg06CEhFxpvlXDHCZYRygrJPTLIBlPn6de1oc1ZHyTCoDpUeJ8x
         ZlKdwM1RwYpDkj6DqES1L7qm12GOqveRQ3CpbqqACJddJ1Z3tcw7z6rk+uHS7StXbq0C
         QCwpLG+OW5MzAj92kHD/gBoqKQ3gxE5JQpK8wTc9BQROQRgXuaoKB+vBfmAoiyv3/iEA
         Zp0UK7X7pio1XdJa4o+24pqv8ndWifZJoIewdBoeWifXYUT+8GjqSxoqaTnC/pqJh2JW
         6sMRoakyz4fLIriphxvHfAuXPnzIMRURT1KpmaAAOcQZmunqAW77xCHv4xaxvXjx2lSu
         oqjw==
X-Forwarded-Encrypted: i=1; AL+hErFtKjsReF1eT8Cc4+cdIkNvSRNzKZOQbdHKOxIEeh0x814BUnfSEPtxIzuIxj4TqJbEyu0mnH6ubMw4USk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8lXQ3UFiXkXABX/ZOoFWhoZAkJ26BPFuHKaGW6ru3P+hsAilBF
	Ch93eHfuhmsolluPQ7PRDh0/xG0YCDRA0lz/rgOQbjHPIpHmfe2jYWUQ+BpZXbSJxZY=
X-Gm-Gg: AZFdTZdsiyHBFXu+5RYYqS+IRw1j3gtQbDrS6SqrvM9MbAylKhHpbxPiIcCQR96BY3C
	qS9Fcu/JibQxmZZal6f+1eQbq0M17zOGkKGLHyceVL3a78etaEmosfcHQoSZ41TpCy7Gr4E5Zco
	zDOdh6QV8JDnhD5MIXBLfVnFSBVYDuToFVb7dk1qBwjKRt1DlviaMG+gwLYjPngAw99qM87a8KO
	8T/dQM7Qjp6V85IFthkRkZovdjJWUBVB7uA758YcJRNQxfpZ6dZwC/WQGpGjC1rsmi9NYZAkwKt
	kAHtSLIiwRjrt5B35wO/h3aRqnsG/uA+w6uqH/H/RNv5HzQ1EqpvNgnjSUXJ2bbFcH5QKeEgIyv
	n+HXZ5WAHECVE4XYqViCtCG3MLWE7J7RZ90xfRBVs9AdzZp0Wi5rSfPK8R+UoHB+LS6NfYDu7MZ
	JPu5PJ+WHyu7XhqEybb+eUXq0GuILQ560PNjesyMcNjZ6YZ4vsi5d9akxQoCSx7GHceqwp3/Y4X
	qnCGR8lrp3Zjv7wACArzs6eA1FycE0+vDXDfULpFifUrd3QFHl60MFKzglPWz8Zy7ujQhaxG2Cp
	oDO+8vLI8Ze9OkQ6s6ZkPVkiOvTy7GnF8pKK1wNTyaZGbyclT3z+WHEG9444CbDqwN4+rrXecZA
	=
X-Received: by 2002:a05:622a:2592:b0:55a:eed5:7ba1 with SMTP id d75a77b69052e-55e3897619dmr12689731cf.17.1796363260479;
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
Subject: [PATCH v2 1/2] scsi: target: iscsi: Fix leak of a Text command rejected for invalid SendTargets
Date: Fri,  4 Dec 2026 00:47:34 -0500
Message-ID: <20261204054735.45435-2-bugs@stellman-greene.com>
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

iscsit_process_text_cmd() rejects an invalid SendTargets value with
iscsit_reject_cmd(), which doesn't add the new Text command to the
connection's command list, so the command and its Reject header leak:
ten immediate SendTargets=Bogus requests left 20 unreferenced objects
in kmemleak.

Use iscsit_add_reject_cmd() for a new command (TTT 0xffffffff), so it's
listed and freed.

The leak was found by the Sashiko review of v1:
https://sashiko.dev/#/patchset/20261130063456.58615-1-bugs@stellman-greene.com?part=1
The fix and this changelog were drafted with OpenAI GPT-6 (Codex),
Claude Opus 5.5 and Claude Sonnet 5.5 and reviewed by me.

Fixes: 9864ca9d27f7 ("iscsi-target: Move sendtargets parsing into iscsit_process_text_cmd")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v1: https://lore.kernel.org/r/20261130063456.58615-1-bugs@stellman-greene.com/
Tested on v7.4-rc5 (fe6ff8d5d675) in arm64 QEMU with KASAN and
kmemleak: after ten immediate SendTargets=Bogus requests, the second
scan found 20 objects without this patch and none with it.
A reproducer is available on request.

 drivers/target/iscsi/iscsi_target.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 2b4956f46c13..7bf4a3b0998f 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -2226,6 +2226,9 @@ iscsit_process_text_cmd(struct iscsit_conn *conn, struct iscsit_cmd *cmd,
 	return iscsit_execute_cmd(cmd, 0);
 
 reject:
+	if (hdr->ttt == cpu_to_be32(0xffffffff))
+		return iscsit_add_reject_cmd(cmd, ISCSI_REASON_PROTOCOL_ERROR,
+					     (unsigned char *)hdr);
 	return iscsit_reject_cmd(cmd, ISCSI_REASON_PROTOCOL_ERROR,
 				 (unsigned char *)hdr);
 }
-- 
2.53.0

