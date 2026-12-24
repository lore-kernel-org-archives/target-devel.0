Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075993;
	b=lT/rtpTO3oy6na5ht2RqBwbDfFON0H3cFyMEKr4WRD+JlMK2MnOkOSoKk9O/OzcUPigP
	 Aj6riqKApB05b3FrkrlSHe/KKx9+TlxUG590/V3vl99MpQJmsA6Og/ZlvYFEX79uUSuca
	 KcOXH4P/V57yoNGCOkrZv9BLfjfBX5/iogq4VC/VLrMLSoAgzH3CKFjHqfVG50l3tSD+A
	 LWljqkoTQlnuOf37DlOnuYpiKUmSF7hTdB1pxAnJfH/Ybo4RvF2X3KPBPMnpmdwysf83w
	 yzjGa4zCiW9ZcGiwLlSP7L9v2ifyNP7YjEup9enWrOD7hYe5u51CnvcVENlcB1cESLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZoJx5Ea7RzDaKJ5HMWBFUs4umHTkBg8SgDtZJ9u19Uk=;
	b=AzOiim1WBAJP9sQNEPBzEsWSLUqHJmL//ke+k40HqS8dt39M1XsRJTrxkBwJFUwVeQ9T
	 hGcwt10JUcKAz9b58braNDUPj3HizDzOqJjeWqhQ21hnVd74sWIqeTTeRq9LwwZhYULq7
	 tgW8cP2SACmBXSnH9d6WDeTn7C2gGngLylDQu66/ZtggHOgycwRGSBvQ/nEJDDmXK2IWy
	 PR9Gxo5NiwB7ba9tamjLVdzqIDavAi5whoV22c2RYiHCbn2S7TpLQvXyKBFA9xnS8sSG1
	 6iqiY1HBzm/QpVS0uZfj1jpMKspesHjiL6VQ2Bx+ZPnI0wGiH+7wfLclDeSTNAqTJ0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QaZUNJ7e;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC96606A31F
	for <target-devel@vger.kernel.org>; Thu, 24 Dec 2026 01:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CC96606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QaZUNJ7e
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so2103748b3a.0
        for <target-devel@vger.kernel.org>; Wed, 23 Dec 2026 17:33:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075992; x=1798680792; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZoJx5Ea7RzDaKJ5HMWBFUs4umHTkBg8SgDtZJ9u19Uk=;
        b=QaZUNJ7eobjItsZ6ZT5uacpztMWIt3VDA85Agu1WaV+7kjiCef+C5uu86GjXsHJ3bW
         picqtM8Qs0y5BCOpzW9KtkO8v6TPi0kWEaf5if3Re6KGGehrdcPhjm9OKySFUU+KofxA
         Pjb+4WVdZTtEdeDJS7dWiwC1DqpKo6QaI0T/fk8hryHnbdqdgfehcJQ4ZYnpKN9fWYEk
         NhYY4TrCzAnhjUuKgOUGyeWWIHbw6+q0DhieF9Mw+wLn6dTVtcTwDyLfoxEOOP87qkLz
         2r00b9mpoaLcIU1vd8FPib1yIEmSxJp8SEUeKRz86wfGkORq1tPvkM/wdGhd8xXnSkqa
         tdyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075992; x=1798680792;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZoJx5Ea7RzDaKJ5HMWBFUs4umHTkBg8SgDtZJ9u19Uk=;
        b=QviXaPBBlTWo9XVfLCMvALVUt+zztVdbUKEHWR7hhi7NllRBpd7Q9mi6P18MbplhoK
         MrFvmUJbkfb57d+eAgDZS+0FQFLPPZdNq1lGnNS8VCAnOokDlkFqU5R716U2FtbOViJz
         0006E7u9z4lvmbRUYlUQMPsS/Rs0WlMCOr0On+lhK+YN4UTR1ltI2lImAr2THtSaVa75
         X1XtJywTRILBqIMXrtj7++8aXvSGXrxdMhbc7oq7/FhiHObVVKkq34Ly+XF301ObzOsu
         vQAGLX68ngea9+75zyUjsqta707gs/hR9dJXzc4WRXChoNGo90VyIrQkrqfcsPYvYY1J
         y6/g==
X-Forwarded-Encrypted: i=1; AL+hErE/A6EyVoYYaWiGyzjcXepzZRrLyogP7VXIy9XElgd54cA0RYgbqRfE/T8upOYp0MzejIq8Mau0agNcQ78=@vger.kernel.org
X-Gm-Message-State: AB4q+uELCN11ddExJfaiAlpA/5xRyJBgn1S1e2FJrGPuA5W1eVJ2S5wK
	5rAZWfCKnukREktC5VgWB76onsApIr+AIkO6NbSwVqpZjqPsMrfc4r0l
X-Gm-Gg: AZFdTZcYl7YiWCUQ9TTM/dhkuLyn+7BKrOekZ7BR7bz4e0yjQyhx8Vc1HFgxZrL1Cj4
	2GSRg5Y3xZ5VKTEkGqtFAw/i8wSo6IkEdfsjFik0CoYzoXCWMNrkk5mjj8m6fjvr+5CUNqGgbZD
	dbtTb8/Dsihtc/DqkwxCh5KkfFJDo2v1kjWMV6IUkZKbDF43Ddo5bOGyPnU1Q/K29t+HYB7so/K
	8mazm8vZ7JyydVi6Ul8JeXD4fY7P4F5eYVblkmtoaS8Kmm6Ch29o+ph9X9qPg2whIlEq9psS8x/
	FSBvHtYLv8dx2WQYfRhpR2cgTXkQ0015jldwqF6Lu0N10YyGQHPt0GftuiiOMGQk+3lPI/0pnLn
	85O8QNhNZhF2RmdRatwCyGce67u94MMf51lO3++VHM5fsRbp8gGDzA9GM/KJG/nYR/pCQb7Zp8i
	CBXPbrVG80FWbMSnR9Sc/0GOIPom8LvgCEPbDFM+T4aJ46eKwMXF6advKiSDsIijQUS6p9D5dm3
	x3i4XXreMzKMKOCgupQ51qGRTx0YW9Pm7vRiPuRR6FRkB6EUkXpZRtXDHsnlQfGPOuU9mOkhyCc
	cG4fk03a7STMcb6HX5Ss8Ssf/6o18mz9ma6sxrSC5RENz4ZfN/0i7o6yp67dU6OGAgNh/wG5smG
	S4Eruk8nYPYH1gu24N6z/DFiQJHnfG1UiOg9EEwQ5Pwai6MyA47l4Ncuqe9/AoJ6nUe8v5xKF53
	HLGgAaNMvDyDAhezAa3YId3SDKnzB5NTyfKVY/xgMjCwVfJzGgkU7ZteW0I5rJjrXHqc2LVqfIA
	gC+MNTumF+bIkq0UEnEmqj3bSCuZk3ORWHQ84JCeNx5x+WzLul7LSXecyUayrYFOixW0fWLKA1P
X-Received: by 2002:a17:90a:1042:b0:3bb:c3bb:ce15 with SMTP id 98e67ed59e1d1-3bbc3bbd588mr3646459a91.20.1798075991425;
        Wed, 23 Dec 2026 17:33:11 -0800 (PST)
Received: from localhost.localdomain (14-201-175-51.tpgi.com.au. [14.201.175.51])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm22905370a91.10.2026.12.23.17.33.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:33:11 -0800 (PST)
From: Daniel Wade <danjwade95@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Maurizio Lombardi <mlombard@redhat.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Sujal Tuladhar <sujaltuladhar1231@gmail.com>,
	Rongen Wang <security@nitrohex.com>,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 3/3] scsi: target: iscsi: don't attach a connection to a closing session
Date: Thu, 24 Dec 2026 12:02:41 +1030
Message-Id: <4c00176f95a97fba239bb344e2acfbaca0736423.1798073391.git.danjwade95@gmail.com>
X-Mailer: git-send-email 2.39.0.windows.2
In-Reply-To: <cover.1798073391.git.danjwade95@gmail.com>
References: <cover.1798073391.git.danjwade95@gmail.com>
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

iscsi_login_non_zero_tsih_s2() checks that the session isn't being torn
down and takes a usage count, then the login negotiation starts. Nothing
checks again when the negotiation is done.

If the last connection goes away in between, iscsit_close_connection()
calls iscsit_close_session(), which waits for that usage count.
iscsi_post_login_handler() then attaches the new connection and drops
the count, the session is freed, and the NOP-In timer of the new
connection uses it:

  BUG: KASAN: slab-use-after-free in iscsit_allocate_cmd+0x6e3/0x790
   iscsit_handle_nopin_timeout <- call_timer_fn <- run_timer_softirq
  Freed by task ...: kfree <- iscsit_close_session
                     <- iscsit_close_connection
                     <- iscsit_take_action_for_connection_exit

MaxConnections doesn't prevent this, nconn is already 0 by then.

Check again under conn_lock, which iscsit_close_connection() holds when
it decides to close the session, and refuse the login if it is closing.
ISCSI_TF_EXPIRED doesn't need a check here because the timer no longer
expires a session with a usage count.

Set TARG_CONN_STATE_LOGGED_IN after the check. The kthreads are already
running at that point, and they leave the cleanup to the login as long
as the connection is in TARG_CONN_STATE_IN_LOGIN. Apply the negotiated
parameters and count the login as successful after the check too.

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Cc: stable@vger.kernel.org
Signed-off-by: Daniel Wade <danjwade95@gmail.com>
---
 drivers/target/iscsi/iscsi_target_login.c | 45 +++++++++++++++++------
 1 file changed, 34 insertions(+), 11 deletions(-)

diff --git a/drivers/target/iscsi/iscsi_target_login.c b/drivers/target/iscsi/iscsi_target_login.c
index 52cb29d..b63feb8 100644
--- a/drivers/target/iscsi/iscsi_target_login.c
+++ b/drivers/target/iscsi/iscsi_target_login.c
@@ -674,23 +674,31 @@ void iscsi_post_login_handler(
 
 	iscsit_inc_conn_usage_count(conn);
 
-	iscsit_collect_login_stats(conn, ISCSI_STATUS_CLS_SUCCESS,
-			ISCSI_LOGIN_STATUS_ACCEPT);
-
-	pr_debug("Moving to TARG_CONN_STATE_LOGGED_IN.\n");
-	conn->conn_state = TARG_CONN_STATE_LOGGED_IN;
-
 	iscsi_set_connection_parameters(conn->conn_ops, conn->param_list);
 	/*
 	 * SCSI Initiator -> SCSI Target Port Mapping
 	 */
 	if (!zero_tsih) {
-		iscsi_set_session_parameters(sess->sess_ops,
-				conn->param_list, 0);
-		iscsi_release_param_list(conn->param_list);
-		conn->param_list = NULL;
-
 		spin_lock_bh(&sess->conn_lock);
+		/*
+		 * The session may have started closing during the negotiation.
+		 * iscsit_close_connection() decides that under conn_lock.
+		 */
+		if (atomic_read(&sess->session_fall_back_to_erl0) ||
+		    atomic_read(&sess->session_logout) ||
+		    atomic_read(&sess->session_close)) {
+			spin_unlock_bh(&sess->conn_lock);
+			pr_err("iSCSI session is closing, failing login on CID: %u\n",
+			       conn->cid);
+			/*
+			 * Still in TARG_CONN_STATE_IN_LOGIN, so the kthreads
+			 * leave the cleanup to us.
+			 */
+			iscsit_stop_kthreads(conn);
+			iscsit_dec_conn_usage_count(conn);
+			iscsi_target_login_sess_out(conn, zero_tsih, true);
+			return;
+		}
 		atomic_set(&sess->session_continuation, 0);
 		if (sess->session_state == TARG_SESS_STATE_FAILED) {
 			pr_debug("Moving to"
@@ -708,8 +716,17 @@ void iscsi_post_login_handler(
 		pr_debug("Incremented iSCSI Connection count to %d"
 			" from node: %s\n", atomic_read(&sess->nconn),
 			sess->sess_ops->InitiatorName);
+		pr_debug("Moving to TARG_CONN_STATE_LOGGED_IN.\n");
+		conn->conn_state = TARG_CONN_STATE_LOGGED_IN;
 		spin_unlock_bh(&sess->conn_lock);
 
+		iscsit_collect_login_stats(conn, ISCSI_STATUS_CLS_SUCCESS,
+					   ISCSI_LOGIN_STATUS_ACCEPT);
+		iscsi_set_session_parameters(sess->sess_ops, conn->param_list,
+					     0);
+		iscsi_release_param_list(conn->param_list);
+		conn->param_list = NULL;
+
 		/*
 		 * Stop the old timer before @conn can go away and start a new
 		 * one.
@@ -738,6 +755,12 @@ void iscsi_post_login_handler(
 		return;
 	}
 
+	iscsit_collect_login_stats(conn, ISCSI_STATUS_CLS_SUCCESS,
+				   ISCSI_LOGIN_STATUS_ACCEPT);
+
+	pr_debug("Moving to TARG_CONN_STATE_LOGGED_IN.\n");
+	conn->conn_state = TARG_CONN_STATE_LOGGED_IN;
+
 	iscsi_set_session_parameters(sess->sess_ops, conn->param_list, 1);
 	iscsi_release_param_list(conn->param_list);
 	conn->param_list = NULL;
-- 
2.39.0.windows.2

