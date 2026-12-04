Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363271;
	b=ilMtM/JFszmdxUbCrVsCvt4pMMKpIgijDTfKdeM1QcNZdVDDsRrWB+ku5/V29cqMTd3u
	 Ve5eM69+EQWd1Pv8hPUWVppT5b0x3S20334v4t9oyDAEHWUJFKRJpt8NazbxzG2CSbMbm
	 ozyPZSQUy7JVAISBhTf+ZnXSgfgEAwdu64CRU0XuJ9isl7cdDpeI9E2PyfCuzwHKeZsdL
	 +w27gOAGVjqOQR8BNngm8/YIs1inBN3iZtEgkoEOsA/AVaLF55i1e/cLabQgutUUIjHq+
	 yEZxEMixvxP66LoKJFoyg260nNDq6Y+OrfWXfnfzrCFKWaEwFi62Y8F5XpcP4RRL4/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=doqCPdLgdlTZSa9o7kccBJ5NMJ8VOc/Vhg/7rOrSIbI=;
	b=hkgr7qi45m4MMwbj2VDxiRWhDMbmdx8x7TQD7Hc0fc0SKBx7TXQMiQsiLnu5CvExRFnS
	 srY6kukDLqlQRrgL7L3Jn9ytVJ1ELuBL5XQ+EUPS2Jxlf/7QeE7z1/1DGdaU3NZMbBVve
	 7GuGNq4BO2qT8XgEd4Hf6tX5mrLSSdpqILqxRhyqB17kZY/uzP1leddoq8QauYkJhXqBL
	 otTzRMA3qBa1xWYWRF5ZlB1Icz792JKXALMzjjgmCJtDjLeL935FKJKQ2wiMY3IWIRA4J
	 cTkQkN4P7RbgmNsBUu4GK9iZPTOo44AhRVk7zE92T3QSTRl6veS2bXKIA1iINIcgOtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=omg6X1zO;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F50606A330
	for <target-devel@vger.kernel.org>; Fri,  4 Dec 2026 05:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53F50606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=omg6X1zO
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-921d59aa5d2so4269186d6.0
        for <target-devel@vger.kernel.org>; Thu, 03 Dec 2026 21:47:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796363270; x=1796968070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=doqCPdLgdlTZSa9o7kccBJ5NMJ8VOc/Vhg/7rOrSIbI=;
        b=omg6X1zOZHxSMVte6PyZtYrh14xYxL8oQPgj9MxrL85Y5ZkgZWjY09zH6e8Qy49Ajn
         aZtt2FyMvTAfWAxGGkAV9fZ2fr5HIk9C4IL4TIVAvwu8JhjawWlClDuxYafCmU4iNlfF
         mS5u2mpB1K3V7fYs6Kbe2HhYgfkUjVpNDyINkN60V+ScnQbecp9kcIGlOS8GxOSWRclA
         M5WCgLyoGdyAxvryC66iajNqVZmm6vqUX47JnnPdmTCUSytPYjRAC1Qwnpj2Xe/obciF
         if4AuM7OgPPoqJsqlf26ya5/ovomhzPVixI1seK9je7hA8yF3L+4WULHiKaJVK5pR/s5
         /8ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363270; x=1796968070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=doqCPdLgdlTZSa9o7kccBJ5NMJ8VOc/Vhg/7rOrSIbI=;
        b=voYhn7nxfHzz/7KkL2DFdYbxmO5WLkTCUxW6GRHSoCdcuzkWimLJ68rQGNluGq461C
         GaKTw1oQ/pulOjUeZs0JyvWKiu8zJSMgIhqfY5F3b9jKxHYdFRh3NFoQhFQhgRTDjiv+
         TI0KlEomBEoudLjr3fFlVOfhu/Izy8AkKipRLLc2lsdNa4uO8Sr7zspibUnyxttyaCv5
         KVNh58MKbfDJro/QZzt5Cq+ehl2YF30pm8XXJjzKKCt+ctQ0uHc5VnD3OuCaVaK3ZpWO
         4CgyC5mOvLugTIw7GnqSVJiA53cjE//+GkG5BGz10Ztvc2yFA6gr6GwS1EHIrEDMqZ2T
         F1+A==
X-Forwarded-Encrypted: i=1; AL+hErENItyC9CsvNzKuHjBR6O8mnTjEcAt+WC5lyeexhn3AB36U27CGWle3TCNE6ZkqVjlf6mwjlXVrIJcDtbU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/u5+6uW66v7jhWSYbf4U0y1/rVGq6my4mQJRdnLxQ+gz6xWW3W
	lux/iDcytNdcwDZR1EbwphxvctvBDCvH8310W1lieYXRgoRYyTDpvoatN2NwOs4hixE=
X-Gm-Gg: AZFdTZe4o12UCR7+s0P3VjQSTdppKQlzQRu2lK3mya3F17hZOON/2PiJKwS1e3pi0Wm
	hsgP4dUktimAMR8FiMBBXRTRbY0GX0CEqvd87Q/KLKdnTFIJjNkCEBpmONpRGrIriGyFWt0boZU
	920sQbZ1vCrm4PdU3pIf4tLmpOQS0q9sK0nBq1VbGHj0ZNIlLUfKS+dMX/GTQohym3Sz95qKG3z
	OUduyJfB2jcRgyk56HbRnPvV7hGRp9Rjsmiqf+P/SoP7rMW1JArM5/ChKlAK4IQX1U2kBpc4vh9
	r2plCEXYFv+FwEC41R652WC8gBm2SZHPtpw68jeFPJbVNZDfHkVSNDLkSJs3fvsHa2gQx5Yh8YV
	oCFEXkoX1/nZy+54Po7ovkOX4YDjttXa3VgUjjcaxtC5ichT8wTljE7uM6TIwZ/iZ8FQtvogMB5
	cGVKrx82aYw1SOTrKDCa5Cdd6KDJQaFh4UTtLrnU6fEY/CyE8S/og01X5ZTk+2IieJUpEisOi9A
	XOoVZNC7XRYya9tksKnfUeWp01yDwUgEhswHvT+9ICL2tefXAuJZgRSb6PkA9UxnDyYB6yT0eAK
	Vw9gQnh7hBdXB7OpAG2haJBj0/QugjdXJtD1Jv0RN4V9abc2EcdU5r2FCbFlsJzhZIJAImB8SpE
	=
X-Received: by 2002:a05:6214:2241:b0:921:2124:71e with SMTP id 6a1803df08f44-921e244eebcmr13984026d6.16.1796363270282;
        Thu, 03 Dec 2026 21:47:50 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:62:766c:1c4a:276e])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05627a5sm14788926d6.10.2026.12.03.21.47.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 21:47:50 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Ziheng Wei <zihengw03@163.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v3 scsi-fixes 1/3] scsi: target: iscsi: Don't drop live command refs on SNACK Reject
Date: Fri,  4 Dec 2026 00:47:46 -0500
Message-ID: <20261204054748.45560-2-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204054748.45560-1-bugs@stellman-greene.com>
References: <20261204054748.45560-1-bugs@stellman-greene.com>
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

Out-of-range Data or R2T SNACKs make iscsit_handle_recovery_datain()
and iscsit_handle_r2t_snack() reject a live SCSI command, dropping its
reference. Queue the Reject on a separate command instead. The
connection now stays up, so allocate that command without waiting for a
tag and close the connection if none is free, so repeated bad SNACKs
can't block the RX thread.

The issue was found by OpenAI GPT-6 (Codex) running Quality Playbook,
an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix and this changelog were drafted with OpenAI GPT-6 (Codex) and
Claude Opus 5.5 and reviewed by me.

Fixes: 3e1c81a95f0d ("iscsi-target: Refactor RX PDU logic + export request PDU handling")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v3: Allocate keep-connection Rejects without sleeping (tag exhaustion
found by the Sashiko review of v2).
v2: https://lore.kernel.org/r/20261202165734.51018-2-bugs@stellman-greene.com
v1: https://lore.kernel.org/r/20261130062812.56660-2-bugs@stellman-greene.com

Tested on Linux 7.4-rc5 (fe6ff8d5d675) plus the prerequisite series and
v2 of this series, in arm64 QEMU with KASAN, ERL=1 and
default_cmdsn_depth=1: before this change the 40th out-of-range Data
SNACK got no response within 3 seconds; with it, the target closed the
connection.
A reproducer is available on request.

 drivers/target/iscsi/iscsi_target.c      | 22 ++++++++++++++++------
 drivers/target/iscsi/iscsi_target.h      |  2 ++
 drivers/target/iscsi/iscsi_target_erl1.c | 16 +++++++++-------
 3 files changed, 27 insertions(+), 13 deletions(-)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index a8d44ac00abb..780adb06970e 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -784,14 +784,13 @@ static void __exit iscsi_target_cleanup_module(void)
 	kfree(iscsit_global);
 }
 
-int iscsit_add_reject(
-	struct iscsit_conn *conn,
-	u8 reason,
-	unsigned char *buf)
+static int iscsit_add_reject_common(struct iscsit_conn *conn, u8 reason,
+				    unsigned char *buf, bool keep_conn)
 {
 	struct iscsit_cmd *cmd;
 
-	cmd = iscsit_allocate_cmd(conn, TASK_INTERRUPTIBLE);
+	cmd = iscsit_allocate_cmd(conn, keep_conn ? TASK_RUNNING :
+					TASK_INTERRUPTIBLE);
 	if (!cmd)
 		return -1;
 
@@ -814,10 +813,21 @@ int iscsit_add_reject(
 	cmd->i_state = ISTATE_SEND_REJECT;
 	iscsit_add_cmd_to_response_queue(cmd, conn, cmd->i_state);
 
-	return -1;
+	return keep_conn ? 0 : -1;
+}
+
+int iscsit_add_reject(struct iscsit_conn *conn, u8 reason, unsigned char *buf)
+{
+	return iscsit_add_reject_common(conn, reason, buf, false);
 }
 EXPORT_SYMBOL(iscsit_add_reject);
 
+int iscsit_add_reject_keep_conn(struct iscsit_conn *conn, u8 reason,
+				unsigned char *buf)
+{
+	return iscsit_add_reject_common(conn, reason, buf, true);
+}
+
 static int iscsit_add_reject_from_cmd(
 	struct iscsit_cmd *cmd,
 	u8 reason,
diff --git a/drivers/target/iscsi/iscsi_target.h b/drivers/target/iscsi/iscsi_target.h
index f4addae2aae4..6c31fbe58588 100644
--- a/drivers/target/iscsi/iscsi_target.h
+++ b/drivers/target/iscsi/iscsi_target.h
@@ -30,6 +30,8 @@ extern int iscsit_reset_np_thread(struct iscsi_np *, struct iscsi_tpg_np *,
 				struct iscsi_portal_group *, bool);
 extern int iscsit_del_np(struct iscsi_np *);
 extern int iscsit_reject_cmd(struct iscsit_cmd *cmd, u8, unsigned char *);
+int iscsit_add_reject_keep_conn(struct iscsit_conn *conn, u8 reason,
+				unsigned char *buf);
 extern void iscsit_set_unsolicited_dataout(struct iscsit_cmd *);
 extern int iscsit_logout_closesession(struct iscsit_cmd *, struct iscsit_conn *);
 extern int iscsit_logout_closeconnection(struct iscsit_cmd *, struct iscsit_conn *);
diff --git a/drivers/target/iscsi/iscsi_target_erl1.c b/drivers/target/iscsi/iscsi_target_erl1.c
index 44b851e4a602..312e0502b9f0 100644
--- a/drivers/target/iscsi/iscsi_target_erl1.c
+++ b/drivers/target/iscsi/iscsi_target_erl1.c
@@ -129,7 +129,8 @@ static int iscsit_handle_r2t_snack(
 			" protocol error.\n", cmd->init_task_tag, begrun,
 			(begrun + runlength), cmd->acked_data_sn);
 
-		return iscsit_reject_cmd(cmd, ISCSI_REASON_PROTOCOL_ERROR, buf);
+		return iscsit_add_reject_keep_conn(cmd->conn,
+				ISCSI_REASON_PROTOCOL_ERROR, buf);
 	}
 
 	if (runlength) {
@@ -138,7 +139,7 @@ static int iscsit_handle_r2t_snack(
 			" with BegRun: 0x%08x, RunLength: 0x%08x, exceeds"
 			" current R2TSN: 0x%08x, protocol error.\n",
 			cmd->init_task_tag, begrun, runlength, cmd->r2t_sn);
-			return iscsit_reject_cmd(cmd,
+			return iscsit_add_reject_keep_conn(cmd->conn,
 					ISCSI_REASON_BOOKMARK_INVALID, buf);
 		}
 		last_r2tsn = (begrun + runlength);
@@ -398,7 +399,8 @@ static int iscsit_handle_recovery_datain(
 			" protocol error.\n", cmd->init_task_tag, begrun,
 			(begrun + runlength), cmd->acked_data_sn);
 
-		return iscsit_reject_cmd(cmd, ISCSI_REASON_PROTOCOL_ERROR, buf);
+		return iscsit_add_reject_keep_conn(conn,
+				ISCSI_REASON_PROTOCOL_ERROR, buf);
 	}
 
 	/*
@@ -409,14 +411,14 @@ static int iscsit_handle_recovery_datain(
 		pr_err("Initiator requesting BegRun: 0x%08x, RunLength"
 			": 0x%08x greater than maximum DataSN: 0x%08x.\n",
 				begrun, runlength, (cmd->data_sn - 1));
-		return iscsit_reject_cmd(cmd, ISCSI_REASON_BOOKMARK_INVALID,
-					 buf);
+		return iscsit_add_reject_keep_conn(conn,
+				ISCSI_REASON_BOOKMARK_INVALID, buf);
 	}
 
 	dr = iscsit_allocate_datain_req();
 	if (!dr)
-		return iscsit_reject_cmd(cmd, ISCSI_REASON_BOOKMARK_NO_RESOURCES,
-					 buf);
+		return iscsit_add_reject_keep_conn(conn,
+				ISCSI_REASON_BOOKMARK_NO_RESOURCES, buf);
 
 	dr->data_sn = dr->begrun = begrun;
 	dr->runlength = runlength;
-- 
2.53.0

