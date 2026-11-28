Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795893458;
	b=LZjh/j3PPpeU3LeKoph0ZcOeYRLLaOq7HDrCbL7FkXWjZtZHqzxFV1fJ4K3gOO6E2oRd
	 4kjrGxgh5z/Kvw1nLWjQ4VfdheTxp38AmN0hfIX6/BhJUsi9HlErUfIBzSJlkdjmnQFHv
	 4m+JGqDgWKnrxKXt8ljBytqs+NbHLEdHZbosBR/Xk9ta/LllRKZZyVdqNosTUqzJK7Bis
	 ALkmc20azzPZ3N16pO5SzDP9WIqw5GEXxkp6A9eEYWnp3eb2MQDULF3F40SwkVealTQF1
	 l3BfQYzEKB5BLGdeQd6BoX8YVt4EDi2q/U968ptcwyqRS/JOowlCm6EtRYnLZl8u3ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795893458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=5FPwnX4q9h9ylomkqEqYMXYVI44otbBwJwFKczqB4/g=;
	b=4i4aPifmgiISLJWkqpFN2hxZzt53VAZzP5GnFCArLcR60R1owXP3UjHUuIVyGJLqqhwn
	 l+61Da1RUuWa78igjvXu0SwrWJfaV9nZVe3Y3Q35iqCbhaNZvaVIkr/yt7fgvLe/5UA3a
	 Bq4CXQHrTGwTxLOkNA6QvMUup2XuZybxKUQUBLZ4uEvPHqtm5/0c4BUgS68BZHkJW/rkT
	 6g6NM4sZ15qEFhez0MntDg5yJR2Ca+SOoSP2Ybhp5TcI3dHfhjkrJQcVIRiSif1qluYK1
	 DqsykDIYF7+xUwGurUDceeqAEf95yE03m7d+PcWpCP07K5fXgo8v9uPxyul0wL8ph7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FJ1PD06q;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C98606A33C
	for <target-devel@vger.kernel.org>; Sat, 28 Nov 2026 19:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24C98606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FJ1PD06q
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94999a08973so848544785a.0
        for <target-devel@vger.kernel.org>; Sat, 28 Nov 2026 11:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1795893456; x=1796498256; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5FPwnX4q9h9ylomkqEqYMXYVI44otbBwJwFKczqB4/g=;
        b=FJ1PD06q+4Ir0jA/Ppjo0aeKuttuD3t/XnxSxzcxfgxvqKqc+quLSoeMmsF2HdeLqm
         2Gxrs5oMgiMFTXG2bjIJzFFarytBxcpCC3Zdctr6gTYvOg3jUIn2xhOt7rA4wWmkScXp
         olXKo1eWQDs6jdTk1cVfoNaTPb9rbp2AeVhKzQB5F7DdSpNc9XVi+oXHClLqEYqmBV1w
         qmUt8TjUyXfUjIu9xbR9WCXf7VxUvnOe9viTHsIN2kL9AoujeEZ0OS8qd1AYTFEF0gY9
         lCv5B2L2h1dZ5bjjzSDh7eitNe1laxJLOz4HlLN0HmWqDapltRlU4sCw24hER1yU/a3z
         +0XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795893456; x=1796498256;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5FPwnX4q9h9ylomkqEqYMXYVI44otbBwJwFKczqB4/g=;
        b=DDs0eTS1c88q/DUVrJgZGTbTh/KHsj629mpsTPRoeiPn1dICid23bAoUHkcKg7MCer
         T3XNinunF3hUYI+ykErKNrk+A5el9NhecesZTWtu6NiAJ0C262Sv9KMYC0fHflFyjGia
         8E1caJPqQsCS3Z2fez39A4ZV0INDJA39I0htR3tsBpAopflM2WTEgqYCy0auMxjuM6Ih
         iWEs6Jb1RaETox3mbqFaJHADMhV/BRCLqwPph+idtUoDg2oCiHbvYOE6FLiRKrDFVsSi
         /vk+fsJAka2Sp/P3sHfAJA+x1VvfsI8J0aNzXsDAYPbyrZi/2EjZirz/bHBXrZ4Nbcgj
         mijw==
X-Gm-Message-State: APuU4Z8U2nsi/SJVD61wq1RatB290IhwEiDFHJwF1hySUNF6jse4OJFb
	V9mqh/kjJnlQK4e4GbIY6GLYqEulD9/ZZoHcpIOQi4QYahZ5/bEX8vLwHx4LrkDw5WE=
X-Gm-Gg: AZFdTZcQWZ7d2XbgbQKc1gndcOJTyt7jebQ4+KeG05+O8PbDH4K0Upo/y/hXU/THGMQ
	D9TqCUdBeuD5R2GntzbiOQZU6X8TyIFDwUiV4GdTbVCE31+RL9F8TQCqsYFDhJKv2JATPdWU+2d
	uU2oUdeSH67yt7SgRHvP1+sUb50Htsy9deteX7nB/4klMYd/PZaNUdpZqFR9L9s55i4pTpSIQbO
	yCy3EH4XBF5+kYmdrs2PcwPlZBwk6wV4SFXMlaT7o/aMFO18/txrjmh9tJvZZYtxdNTNF+mOUR/
	DTpRyGBWpKuxjLIGcyyWPYJFcFtJzDEHFCFEtWI2uY1fstuSZVO4JgSD+JvHIo4tmjMB/+xNVXk
	htmIh+QF5tixdve1A/AYj9wI4rWJWMzS4R1hi2DY6rTp/ZVVmz+/Uu/ae8EHSjulQX4Kzv16csZ
	9wDW5+OLIZxm36xcV437xoRmvWT0h/5bX2rfW7nn6EDKV9qCripSyu8njWTMNsW0I4tduKyu3eR
	T2xg5Ha2T+ropRRlQhNyTre62d2uAN1bW8xQrl3PzDgklhjtQXEl+nNO8nHv5JiikDAiKsvFEzL
	By0E67L8D9ZnNJtMfa0QHOt0n+igzuGZg4bDlpzC/nyLNbHZc5ar1d3/2ODMe89krrO80CjBsWb
	dIQ==
X-Received: by 2002:a05:620a:4386:b0:949:ba11:9612 with SMTP id af79cd13be357-949bab0cc38mr4674516485a.69.1795893456159;
        Sat, 28 Nov 2026 11:17:36 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:a4e3:fb15:aef5:60c7])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb38c903sm2129793985a.19.2026.11.28.11.17.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 11:17:35 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH scsi-fixes] scsi: target: iscsi: Fix the Discovery session opcode check
Date: Sat, 28 Nov 2026 14:17:35 -0500
Message-ID: <20261128191735.30260-1-bugs@stellman-greene.com>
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

RFC 7143 section 4.3 limits a Discovery session to Text and Logout
requests. The TCP and cxgbit receive loops check this with bit tests,
which pass any opcode with bit 0x04 set, so a Data-Out PDU (0x05) sent
in a Discovery session passes the check and reaches the Data-Out
handler.

Compare the masked opcode with ISCSI_OP_TEXT and ISCSI_OP_LOGOUT
instead. This changes existing behaviour: in a Discovery session,
Data-Out and the other opcodes with bit 0x04 set now take the existing
illegal-opcode reject path. Normal sessions are not affected.

Tested over TCP on mainline in an arm64 QEMU guest. Before the fix, a
Data-Out sent after a Discovery login reached the ITT lookup in the
Data-Out handler; with the fix it was rejected at the Discovery check.
A SendTargets Text request got a Text Response in both cases. The
cxgbit change was compiled but not run.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex) and this changelog with
Claude Opus 5.5, and both were reviewed by me.

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
A reproducer is available on request.

 drivers/target/iscsi/cxgbit/cxgbit_target.c | 3 +--
 drivers/target/iscsi/iscsi_target.c         | 3 +--
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/target/iscsi/cxgbit/cxgbit_target.c b/drivers/target/iscsi/cxgbit/cxgbit_target.c
index 3698f2eb097e37..79fc3ff458dc34 100644
--- a/drivers/target/iscsi/cxgbit/cxgbit_target.c
+++ b/drivers/target/iscsi/cxgbit/cxgbit_target.c
@@ -1301,8 +1301,7 @@ static int cxgbit_rx_opcode(struct cxgbit_sock *csk)
 	opcode = hdr->opcode & ISCSI_OPCODE_MASK;
 
 	if (conn->sess->sess_ops->SessionType &&
-	    ((!(opcode & ISCSI_OP_TEXT)) ||
-	     (!(opcode & ISCSI_OP_LOGOUT)))) {
+	    opcode != ISCSI_OP_TEXT && opcode != ISCSI_OP_LOGOUT) {
 		pr_err("Received illegal iSCSI Opcode: 0x%02x"
 			" while in Discovery Session, rejecting.\n", opcode);
 		iscsit_add_reject(conn, ISCSI_REASON_PROTOCOL_ERROR,
diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 03d618cd767218..dcb4c4a8e829f1 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -4088,8 +4088,7 @@ static void iscsit_get_rx_pdu(struct iscsit_conn *conn)
 		opcode = buffer[0] & ISCSI_OPCODE_MASK;
 
 		if (conn->sess->sess_ops->SessionType &&
-		   ((!(opcode & ISCSI_OP_TEXT)) ||
-		    (!(opcode & ISCSI_OP_LOGOUT)))) {
+		    opcode != ISCSI_OP_TEXT && opcode != ISCSI_OP_LOGOUT) {
 			pr_err("Received illegal iSCSI Opcode: 0x%02x"
 			" while in Discovery Session, rejecting.\n", opcode);
 			iscsit_add_reject(conn, ISCSI_REASON_PROTOCOL_ERROR,
-- 
2.53.0

