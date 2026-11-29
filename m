Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911477;
	b=Lbl6zLJ0zyLsPABVzz11iZmQyltSwiSkVEKQr6+qlDWZrQxP8ssE6tdNXzQCMKNNID14
	 YcB+CrinI3BHtXTLPaQz9JM21IwcBBq1fuxOgMh04SIOH/RjVTvgul907gtv+cPCLY2iF
	 8FXDKkQVHZUs92tpSi5SqfumgjmPblRf4GkpeEeJoBCFlLUbzePu3YS7erUkEs32zEzq3
	 LBABDa/oJKCRQh1Tg0HX60uw21Iro/nZfz6cP6PluV9BnDAFM1Hw6rTmZxPSxqNmYHDUA
	 JoX68qhv5wBmGY/gaVPKRpAja9TiKNlb7ofiLj1lHKLa5XHW5LPFAjKCzBtd2M3OBFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wttrqrbWqTSeEl+8VB6tZmKMsq8j/ZD8/WWnC0LTOOE=;
	b=wAJTVkCRb0UDDMvPOC7SzunEy4xN4Wk9nHbDN7yj0dNim/eBJX24CCxSZLjifN+1BnGW
	 HuUhE0SQW6Mymjowq4NQUZ1S31F+vp3pOoL3LqodazKng6XNeMyIU5db70z3ayv/ANjbg
	 buAXN0zWIJYvZEL5uNjpexE+6bmcjrPgaF65E2vZQt8BJkMFaVQdo280FC+WPBARZM3/u
	 QpYcr8qdTIM9JZq94PLCB0OXFpyghFAnJYzHbPqGGExdOSDGwZUhNoYaeMmqIPcHg1DM+
	 9MniLjhYv6LaouG9ivDb6KO7tQOSf2he19mKTGZMVoOUFoxTtBYqFAMda1E+MA4+hQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RHFpyDbO;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53376606A323
	for <target-devel@vger.kernel.org>; Sun, 29 Nov 2026 00:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53376606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RHFpyDbO
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5430f70c827so109541991cf.2
        for <target-devel@vger.kernel.org>; Sat, 28 Nov 2026 16:17:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1795911476; x=1796516276; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wttrqrbWqTSeEl+8VB6tZmKMsq8j/ZD8/WWnC0LTOOE=;
        b=RHFpyDbOrmPPJrbsSrdzHG0IEShhPyb+XHQTMjGztvbBjAd1sImYynoEr3jDMU9yQC
         E1TUf7/LT/3b4DvuXhoDmixhx4lrUiEJYhMtQJ39gmpy/vqujpnIQeZkEUshLXLvlSQG
         pXdXCL8eofC2sqatS72oixNXZkOk8L7D3+Dk4PBLkkHC7Cq808Usw7aEp6LEoKOQY+5M
         xzPtyKF1XqOXyX4vwbMicKwiM2Q0NHqudGK0EoFwXjV3M38329jezaKLVuMht7B2ehjd
         FUrKpz1kvajV83tB9BjZ/VHJDXKcD5e52moO9JR6SvKHKMI0f17fSarENbvbcWA3E6i/
         pQVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911476; x=1796516276;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wttrqrbWqTSeEl+8VB6tZmKMsq8j/ZD8/WWnC0LTOOE=;
        b=L49+KwTrw1ehAraPrek+H29fnGXCW2XmePIhq7WW3LuqGuBeu06Wuh5uH2GyKcG5pr
         ywwNCayey+ipx8K0uluCAvTBj2lLoM24Cd0q/sobC4euaHGKjuAppuU/OiuhN5AxIUNs
         T9Z4fUDIMr/ZnWUUUf6stn4+HpP4CFusmDFZmbRu7PB0MRQLjQngJAl1xpGD3ylVG5RE
         NjHWWmp/a6eQXKwOC2J87hHdjTPNhGI4PRUjpeJfhUXj/8o1q9gMlJl1ittS1ptYMRBc
         nOmwYeYa+tHfM0lSmvIFW7T/yWjaJ/yHBTM85fCtqIh4v45zgE8XsLojS7+3jsaK65Zn
         LkcQ==
X-Forwarded-Encrypted: i=1; AL+hErGJc4yLBe21Ii8OAy/wuqTSruafuiS3lNjogvaDNFishbWiz4PBRgmVie9sKdkVP1oTByVM0k3J7epCqHk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/LdXJmQwxYWgBj1r79mPhBW2DB5BHiBuorD3MwEu7WjlNV0cER
	WZWLAk6y7vr/pGeO46ratoW/d4pIN1gta0XTK5I5nLbAAFf9dnLGpSkXEU5RSW96y4A=
X-Gm-Gg: AZFdTZfl/SIFly5qy58YnMaN2/G7BX4o4tENG4c/JC6MPfUgav2wx2pOTBDCbD05x7f
	rrNvey/DjlzKE1W7s69S7MlgRhkzplWsBxxIvIk7vEwozWbiH4ual7zVVQ+DUHMaAkE4oNWBaIb
	zg1p9DM7pahunS0jPEoQIQUCSw7qz98UliLAqDzlxp4ZdLWde5uThGgVl74TkADTJpU8J8fMirr
	bhaSd+3tn/5QdcGNqOo5Lk6p/MGrt0UeOoDkwADSzvM+eo1kBLhKHs2sa2QUbCD5pLl6b676C7i
	VJc2XHGp4EdbRzoTHhqxT8SXKU//LUiJuLiZdRRi4RpMu84d7jnT9Sw08gdeF7RDLIlSEDRoXkZ
	AvlEEH0Or6PJdIeiQobv8F9rOGhtfH84gr7xAACIahfe1DIU7hBnpzWQaEzOal6ekcFfr7pBlhz
	SZ3WDQMmq/B0BXwBghkhgYR5j6LCYhrEdnoE/4TuUTEAWmlBR2pou5+PNZ2IGMcxtbo0nPR0xEf
	5PqqYe6Dy8il0qeVWvSxyfPcgHa6a94aTox+RA5t1A9TJZcrvF1UyYS1MB+E/lt9V933r+IDW4u
	/Nn+ylaCWqSSCAg4QueCRQwc8pEodK4r89zOEYtU/CoBkHThgvh5AkD4Jfzgtbvp68pbZrUrUz+
	B3A==
X-Received: by 2002:ac8:5f85:0:b0:55d:32ed:38bc with SMTP id d75a77b69052e-55d76aac74fmr539569611cf.76.1795911476241;
        Sat, 28 Nov 2026 16:17:56 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:3c29:a645:a023:b4a7])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a08552sm252005186d6.34.2026.11.28.16.17.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 16:17:56 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v2 scsi-fixes] scsi: target: iscsi: Fix UAF on an immediate data digest error
Date: Sat, 28 Nov 2026 19:17:55 -0500
Message-ID: <20261129001755.78909-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128191722.30110-1-bugs@stellman-greene.com>
References: <20261128191722.30110-1-bugs@stellman-greene.com>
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
  Read of size 48 at addr ffff0000e43f4b00 by task iscsi_ttx/376
   iscsit_xmit_pdu+0x62c/0xbb8
   iscsit_response_queue+0xa84/0x1340
  Allocated by task 377:
   kmemdup_noprof+0x34/0x60
   iscsit_add_reject_from_cmd.isra.0+0xc4/0x2e0
  Freed by task 376:
   iscsit_release_cmd+0xbc/0x2c8
   iscsit_free_cmd+0x80/0x14c
   iscsit_immediate_queue+0x104/0x8ac

Before commit ba159914086f ("iscsi-target: Fix iscsit_add_reject* usage
for iser"), iscsit_add_reject_from_cmd() waited on cmd->reject_comp
until the Reject had been sent. That commit removed the wait.

Send the Reject with iscsit_add_reject(), which copies the header into a
separate command, and free the failed WRITE directly, as the
ISTATE_REMOVE handler does, instead of queueing it. This changes
existing behaviour: the failed WRITE is now freed by the RX thread
before it reads the next PDU, and the Reject is sent from its own
command. The cxgbit code has the same paths and gets the same change.

Tested on arm64 QEMU with KASAN, iSCSI over TCP on loopback, ERL=1,
DataDigest=CRC32C and InitialR2T=No. Without this patch KASAN reported
the above. With it the Reject (reason Data Digest Error) was sent, and
there was no KASAN or refcount warning when the Reject was acknowledged,
when a Logout left it unacknowledged (also with a test-only 100 ms delay
added to connection cleanup), or when the initiator dropped the
connection. When the rejected WRITE had F=0, a Data-Out sent for its ITT
was dumped as an unknown ITT. The cxgbit change was compile-tested only.

The issue was found by Claude Opus 5.5 and Claude Haiku 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex) and this changelog with
Claude Opus 5.5, and both were reviewed by me.

Fixes: ba159914086f ("iscsi-target: Fix iscsit_add_reject* usage for iser")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v2: Sashiko's review of v1 pointed out two problems with keeping the
failed WRITE on the connection, and both showed up in testing. With
F=0, a Data-Out for the rejected ITT was logged as outside the WRITE's
unsolicited sequence, and the initiator got a Reject or a reset instead
of the response to its next PDU. With a test-only pause added to
connection cleanup, a Logout before the Reject was acknowledged gave
"refcount_t: underflow; use-after-free". v2 sends the Reject from its
own command and frees the WRITE right away.
v1: https://lore.kernel.org/target-devel/20261128191722.30110-1-bugs@stellman-greene.com/

A reproducer is available on request.

 drivers/target/iscsi/cxgbit/cxgbit_target.c | 13 ++++++++-----
 drivers/target/iscsi/iscsi_target.c         | 17 ++++++++++-------
 2 files changed, 18 insertions(+), 12 deletions(-)

diff --git a/drivers/target/iscsi/cxgbit/cxgbit_target.c b/drivers/target/iscsi/cxgbit/cxgbit_target.c
index 3698f2eb097e37..0b0a3cc3361f36 100644
--- a/drivers/target/iscsi/cxgbit/cxgbit_target.c
+++ b/drivers/target/iscsi/cxgbit/cxgbit_target.c
@@ -871,7 +871,7 @@ cxgbit_handle_immediate_data(struct iscsit_cmd *cmd, struct iscsi_scsi_req *hdr,
 			return IMMEDIATE_DATA_CANNOT_RECOVER;
 		}
 
-		iscsit_reject_cmd(cmd, ISCSI_REASON_DATA_DIGEST_ERROR,
+		iscsit_add_reject(conn, ISCSI_REASON_DATA_DIGEST_ERROR,
 				  (unsigned char *)hdr);
 		return IMMEDIATE_DATA_ERL1_CRC_FAILURE;
 	}
@@ -946,8 +946,8 @@ cxgbit_get_immediate_data(struct iscsit_cmd *cmd, struct iscsi_scsi_req *hdr,
 	} else if (immed_ret == IMMEDIATE_DATA_ERL1_CRC_FAILURE) {
 		/*
 		 * Immediate Data failed DataCRC and ERL>=1,
-		 * silently drop this PDU and let the initiator
-		 * plug the CmdSN gap.
+		 * reject this PDU and let the initiator plug the CmdSN gap.
+		 * The Reject uses a separate command, so this WRITE can be freed.
 		 *
 		 * FIXME: Send Unsolicited NOPIN with reserved
 		 * TTT here to help the initiator figure out
@@ -955,8 +955,11 @@ cxgbit_get_immediate_data(struct iscsit_cmd *cmd, struct iscsi_scsi_req *hdr,
 		 * intelligent enough to determine the missing
 		 * CmdSN and issue a retry to plug the sequence.
 		 */
-		cmd->i_state = ISTATE_REMOVE;
-		iscsit_add_cmd_to_immediate_queue(cmd, conn, cmd->i_state);
+		spin_lock_bh(&conn->cmd_lock);
+		list_del_init(&cmd->i_conn_node);
+		spin_unlock_bh(&conn->cmd_lock);
+		target_put_sess_cmd(&cmd->se_cmd);
+		iscsit_free_cmd(cmd, false);
 	} else /* immed_ret == IMMEDIATE_DATA_CANNOT_RECOVER */
 		return -1;
 
diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 03d618cd767218..ec12852f3d498f 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -1358,8 +1358,8 @@ iscsit_get_immediate_data(struct iscsit_cmd *cmd, struct iscsi_scsi_req *hdr,
 	} else if (immed_ret == IMMEDIATE_DATA_ERL1_CRC_FAILURE) {
 		/*
 		 * Immediate Data failed DataCRC and ERL>=1,
-		 * silently drop this PDU and let the initiator
-		 * plug the CmdSN gap.
+		 * reject this PDU and let the initiator plug the CmdSN gap.
+		 * The Reject uses a separate command, so this WRITE can be freed.
 		 *
 		 * FIXME: Send Unsolicited NOPIN with reserved
 		 * TTT here to help the initiator figure out
@@ -1367,8 +1367,11 @@ iscsit_get_immediate_data(struct iscsit_cmd *cmd, struct iscsi_scsi_req *hdr,
 		 * intelligent enough to determine the missing
 		 * CmdSN and issue a retry to plug the sequence.
 		 */
-		cmd->i_state = ISTATE_REMOVE;
-		iscsit_add_cmd_to_immediate_queue(cmd, cmd->conn, cmd->i_state);
+		spin_lock_bh(&cmd->conn->cmd_lock);
+		list_del_init(&cmd->i_conn_node);
+		spin_unlock_bh(&cmd->conn->cmd_lock);
+		target_put_sess_cmd(&cmd->se_cmd);
+		iscsit_free_cmd(cmd, false);
 	} else /* immed_ret == IMMEDIATE_DATA_CANNOT_RECOVER */
 		return -1;
 
@@ -2654,9 +2657,9 @@ static int iscsit_handle_immediate_data(
 						(unsigned char *)hdr);
 				return IMMEDIATE_DATA_CANNOT_RECOVER;
 			} else {
-				iscsit_reject_cmd(cmd,
-						ISCSI_REASON_DATA_DIGEST_ERROR,
-						(unsigned char *)hdr);
+				iscsit_add_reject(conn,
+						  ISCSI_REASON_DATA_DIGEST_ERROR,
+						  (unsigned char *)hdr);
 				return IMMEDIATE_DATA_ERL1_CRC_FAILURE;
 			}
 		} else {
-- 
2.53.0

