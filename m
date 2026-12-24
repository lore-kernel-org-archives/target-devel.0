Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075988;
	b=M8wxj6ee8K9u7f7QkDZaInUu0WtVXo0nomup7Su3Od3T8H1UmFqGNu+mxI5Mui/1PbrI
	 SZgu5IS4M0/eGzCSu0bPB2Z7u3XPlddwGgbLb9TTe2wxUBPX7GWDsWkoYET79I1taUGOg
	 FR21ZO4stRxxJkscLnxhRfB2CoP2pKgBpgaLpIyGFjvAP1Qi0G+9kvEAyomtiXeKdfLq6
	 u92jp7PRTZ9ykDeC130iBm4R0pm5i/KSmCpdpyC9v/tHZUQd25g9AWuyn8wWfh1IY2ycJ
	 srLjFDOJmm5MuNcCxj0kjftkTeK78VyO5zXPpT8xIVC5MJbwCQi5k3sdIf5XDX9CXCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=531IzUdQlQN9AoHTwUOHj38X3yvaMLFTiJf/usdb1+Q=;
	b=bqz+gORlEde+JapcILO0Mh1osn8wX0sE13UwEbHov0y2onyXMutrJKUQlMSwcB7mg1aW
	 RkyyTg8ehUm4XS15kK9lbdctLj3MoWksTkoIGkEuAenv4BBQmaCnqUvRByCmP1kGjdrJA
	 tPhG9bbtiQSdqY9C8bQbHqq5ip8BvRaRAM9+UnSHa5VRgq1ihf5Bb/EbV5trfOWTW7VC1
	 7VZ0NM1K0iUiAaEX4Gq6UzonEvtiu3VytPppNRo7RMyrLQdEvNhE2/0jMwer5D7eM9Cet
	 hXGHJYNRybtNs9/NVXNDey59BMTqsMg9pCpHJdGadtXTpx5xANB/PvlWnAeJehl/qzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UY2uyyfy;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 741CA606A338
	for <target-devel@vger.kernel.org>; Thu, 24 Dec 2026 01:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 741CA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UY2uyyfy
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8f27d31fc4cso1377455b3a.0
        for <target-devel@vger.kernel.org>; Wed, 23 Dec 2026 17:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075988; x=1798680788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=531IzUdQlQN9AoHTwUOHj38X3yvaMLFTiJf/usdb1+Q=;
        b=UY2uyyfyKVeLmuJjsA8swAM3nM9nZNqoEuFqEhZNKx1gxvNSU0i48XRMFMkEGYNacQ
         45mcLFnC696NxvNjXaQcILQAsk/IjLWITz04SGhl3CmOU1elbsjlVrK3zN2ny0zu1Qi3
         evwKCN3h8/qDmQzFzYD/AXfRQxU4EHBmjHVg7ArW6BHE0WBpEsyDywdi7CsAvgeGvHEa
         TqdluRkbYeCxmYhezBu4MZbxHcLF8J84b9afck2u5V5Vy4e+BlaZHPOwLT2fIIzZBYe4
         1bLALETM2wrsqtvCV4mxNKqI9+XqftY1qcULblvzS6Tmbmt5SoNQBWF5iCzq+FfW4xYE
         Ub2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075988; x=1798680788;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=531IzUdQlQN9AoHTwUOHj38X3yvaMLFTiJf/usdb1+Q=;
        b=gAOd4Cw4F3prolppoUguAGn6jgV9BAvF5nECVXqab0Ii+J/+c0Wf9PBHjrtOXHINXp
         Ci3sG1KSP9+K7ldEp4+J34qocjlSVOAL2ZCHdaK5oDgjR1dZeZ/03/DzFjCcmBtWcVzF
         0DpNsGsOSpLmCs6pcR9FsE2n8QnUtOxWF3j6g935o2Z3UNU1yMA8Vpx9sFatmFLuMvUX
         5We/3hrXbXEo9K/ykzPeytGZLwqBEVOH3EnYwPD1iDskEIh7CV6qhFLAOJk+o2OwcEYz
         6Z3w7zAHNrck9lc66SwfR2C8zYlwFJSoT/+R+MOX2ZgTUFpflKLHa/VGH856IGLIlfgs
         oeiw==
X-Forwarded-Encrypted: i=1; AL+hErFyZK3VbZPa5GVaxOQvLBKirANMmCK92i0Lh4xLpUx5wy9tM0StWD+dI9kA1i50Oh4dJIB5YXx2aQFllfk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOLMbrWObhRhkbIX2PEChT+9Bof39oCXy3O2QSkSDFGIOWAuYO
	A/GGV59fHbs4QeYZ5DF1QMBgfZo9+iA93HU6MsIp3pXzAb59Vv+vIXx2
X-Gm-Gg: AZFdTZdVzyjwDHR1teARj3HVI9Zcb7VgqlK8qq3xh8ucJy34bIpGlAh0JITGI1dFU8y
	qmOl4xYMWnMqOyNk1eHvay6LetUPJk6YN86e/GatkYdEuH43snmF2pvSdp4vXhTkpYxNhdY09eR
	iTMA3pJBGTI4qadSHcH22qyqUsRtQaY1Dv5p561L7Il8iKcuyQ2rESGetb61LM0ZJVIChQrsHzS
	NOjaQR9Ft7cuVjXxFdCKWIf4XrOL2UmLHuXP1VpdlzYJJgtONC1DAYoVkSsVtKor4qphWMngIud
	mABn2YEhFm3RQH3W04zR2nIq7XwbebbP1SWC5/YQuFwGi51/8iudvJ3oXbWpGb6c/Hw1//HVfA+
	Wy5jmzTX2Ztt9T6FpG6/Lo+98RaVX6aF1J4rsFNuzmab0dXrXafnMDxtF29woPhVFANDf7p3vkz
	CZkEIUAMhR959Gx6EVA3c/29ULGIXxwrpSGuyTFKGmv6nb/FR5+0xvz0Y9wzY/xtRku050TGXxy
	3XD6aGHhAOhEsHthTQLK3C6wVTKoJRr9jvP/Ft0+xrjjiYfe45ToLjlvDw7pnc3TlT3BFauc/uP
	OSjlVXPdAXdks4dMndHPudHYxTRcGgQNtokRq2rnZsOodbDsf8wUAtRbO6pcmcfNKdT4MrX7VI9
	13olG0D8rzm8V0QiBhV81BqACwRdJkxZSQd3ReOHybkpfOj3Z9ntqNGUMHLsguKLZ3N+SOMWkDw
	v0LfKWkZ3tKUAPtDQ1iBu2ePMFoC38bZh3wvXeymWPLmbhI3r5CGW0Leh33G8dp1Z5EtuvaQeZY
	GGBCYd02DYgT/FJlLEZEvU3Ogh0fPYhbBDY6JlPQ8ynxnOmXjn80o+HvQH9t8fdUgxU8WLSD4cb
X-Received: by 2002:a17:90b:3ec3:b0:3bc:368:cde1 with SMTP id 98e67ed59e1d1-3bc0368d064mr1082032a91.8.1798075987690;
        Wed, 23 Dec 2026 17:33:07 -0800 (PST)
Received: from localhost.localdomain (14-201-175-51.tpgi.com.au. [14.201.175.51])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm22905370a91.10.2026.12.23.17.33.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:33:07 -0800 (PST)
From: Daniel Wade <danjwade95@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Maurizio Lombardi <mlombard@redhat.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Sujal Tuladhar <sujaltuladhar1231@gmail.com>,
	Rongen Wang <security@nitrohex.com>,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/3] scsi: target: iscsi: don't expire a session that a login is joining
Date: Thu, 24 Dec 2026 12:02:40 +1030
Message-Id: <b926f822dfa5d6761820d36c9b7e9370e468c9c2.1798073391.git.danjwade95@gmail.com>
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

A non-leading login holds a usage count on the session until the login
is done. If the last connection logs out while the login is pending, the
session goes to TARG_SESS_STATE_FAILED and the Time2Retain timer starts.
When it expires, iscsit_close_session() sees the usage count and returns
without freeing the session. The timer isn't restarted because
ISCSI_TF_RUNNING is still set, and nothing else frees the session, so it
leaks and removing the ACL hangs.

Leave the session alone while something holds a usage count. The login
stops the timer if it succeeds and restarts it if it fails.

A failing login now restarts the timer and drops its usage count under
the same session_lock. Otherwise the timer can expire in between, see
the count and skip the session just before the login lets go of it.

Also stop the timer before the new connection can go away. It was
stopped last, which could cancel the timer that connection had just
started by logging out.

Reported-by: Sashiko Bot <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-215433@kernel.org/
Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Cc: stable@vger.kernel.org
Signed-off-by: Daniel Wade <danjwade95@gmail.com>
---
 drivers/target/iscsi/iscsi_target_erl0.c  | 13 +++++++
 drivers/target/iscsi/iscsi_target_login.c | 43 +++++++++++++----------
 2 files changed, 38 insertions(+), 18 deletions(-)

diff --git a/drivers/target/iscsi/iscsi_target_erl0.c b/drivers/target/iscsi/iscsi_target_erl0.c
index 036ddc1..695404e 100644
--- a/drivers/target/iscsi/iscsi_target_erl0.c
+++ b/drivers/target/iscsi/iscsi_target_erl0.c
@@ -747,6 +747,7 @@ void iscsit_time2retain_work(struct work_struct *work)
 						   time2retain_work);
 	struct iscsi_portal_group *tpg = sess->tpg;
 	struct se_portal_group *se_tpg = &tpg->tpg_se_tpg;
+	bool in_use;
 
 	spin_lock_bh(&se_tpg->session_lock);
 	/* A stop after the timer fired takes ->time2retain_fired back. */
@@ -761,6 +762,18 @@ void iscsit_time2retain_work(struct work_struct *work)
 		spin_unlock_bh(&se_tpg->session_lock);
 		return;
 	}
+	/*
+	 * A pending login holds a usage count. It stops the timer if it
+	 * succeeds and restarts it if it fails, so leave the session to it.
+	 */
+	spin_lock(&sess->session_usage_lock);
+	in_use = sess->session_usage_count != 0;
+	spin_unlock(&sess->session_usage_lock);
+	if (in_use) {
+		sess->time2retain_timer_flags &= ~ISCSI_TF_RUNNING;
+		spin_unlock_bh(&se_tpg->session_lock);
+		return;
+	}
 	sess->time2retain_timer_flags |= ISCSI_TF_EXPIRED;
 
 	pr_err("Time2Retain timer expired for SID: %u, cleaning up"
diff --git a/drivers/target/iscsi/iscsi_target_login.c b/drivers/target/iscsi/iscsi_target_login.c
index 77d4d0e..52cb29d 100644
--- a/drivers/target/iscsi/iscsi_target_login.c
+++ b/drivers/target/iscsi/iscsi_target_login.c
@@ -710,6 +710,16 @@ void iscsi_post_login_handler(
 			sess->sess_ops->InitiatorName);
 		spin_unlock_bh(&sess->conn_lock);
 
+		/*
+		 * Stop the old timer before @conn can go away and start a new
+		 * one.
+		 */
+		if (stop_timer) {
+			spin_lock_bh(&se_tpg->session_lock);
+			iscsit_stop_time2retain_timer(sess);
+			spin_unlock_bh(&se_tpg->session_lock);
+		}
+
 		iscsi_post_login_start_timers(conn);
 		/*
 		 * Determine CPU mask to ensure connection's RX and TX kthreads
@@ -724,12 +734,6 @@ void iscsi_post_login_handler(
 		 */
 		complete(&conn->rx_login_comp);
 		iscsit_dec_conn_usage_count(conn);
-
-		if (stop_timer) {
-			spin_lock_bh(&se_tpg->session_lock);
-			iscsit_stop_time2retain_timer(sess);
-			spin_unlock_bh(&se_tpg->session_lock);
-		}
 		iscsit_dec_session_usage_count(sess);
 		return;
 	}
@@ -1127,19 +1131,22 @@ old_sess_out:
 	 * needs to be restarted.
 	 */
 	if (!zero_tsih && conn->sess) {
-		spin_lock_bh(&conn->sess->conn_lock);
-		if (conn->sess->session_state == TARG_SESS_STATE_FAILED) {
-			struct se_portal_group *se_tpg =
-					&conn->tpg->tpg_se_tpg;
+		struct iscsit_session *sess = conn->sess;
+		struct se_portal_group *se_tpg = &sess->tpg->tpg_se_tpg;
 
-			atomic_set(&conn->sess->session_continuation, 0);
-			spin_unlock_bh(&conn->sess->conn_lock);
-			spin_lock_bh(&se_tpg->session_lock);
-			iscsit_start_time2retain_handler(conn->sess);
-			spin_unlock_bh(&se_tpg->session_lock);
-		} else
-			spin_unlock_bh(&conn->sess->conn_lock);
-		iscsit_dec_session_usage_count(conn->sess);
+		/*
+		 * iscsit_time2retain_work() skips a session with a usage count,
+		 * so it must not run between the restart and dropping ours.
+		 */
+		spin_lock_bh(&se_tpg->session_lock);
+		spin_lock(&sess->conn_lock);
+		if (sess->session_state == TARG_SESS_STATE_FAILED) {
+			atomic_set(&sess->session_continuation, 0);
+			iscsit_start_time2retain_handler(sess);
+		}
+		spin_unlock(&sess->conn_lock);
+		iscsit_dec_session_usage_count(sess);
+		spin_unlock_bh(&se_tpg->session_lock);
 	}
 
 	if (conn->param_list) {
-- 
2.39.0.windows.2

