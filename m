Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020097;
	b=JEAYyeWqibQwbNzn15XRZ+GP4N2z/AwMzct7WXYvxGHwOdIjIhEaHA4SpTYJCdQPSIIN
	 ZsnysG5fIP0cn+NY2wumWpN6r3KTFPeKqKxQO2oR8ihNijg2xV5g7ho4Dgqu/mjITU9wl
	 2ZPJHXhUHbnbYAC4hsnLnbS9JwLCy7LA8afNhK/00hfTlIu9w3OERs0K3DBOccqnxW6kz
	 jPfbqeoIHZkWXIgy7hq2KRFtc0/cOkq+m1/VZ0Q6YGrMX+Dmslpm4c9Zu4/FCW95K4Jl7
	 Smo1UvFZr5qtoLgSlk/QnNXZGBs7up6uwt6qgT1Jo0OHjmrNBXyWzc2vGgsarL1XJpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N/p+Ps0UwlDU6Xr0V+/8kcXxpzAJVWjXQJH+HjipSqQ=;
	b=Lc0jg9tGGiZpOcaacDGzX4T2+Xy3Dn8gsW3S9VhmUNTXKWBFtLZq5ETCoQraos2j/Fec
	 tz9yYky3CCy3FlD2Re7fGaMpOo+R3fZqNrwe/dpcVc0XhcbTM9cKUJocGe0CxVmLWIJSO
	 kRxL8IZRPre/5HHep2188wAPQgwblaXu9Xz2z3p3T9//Gi00+G+KlAhvrSmqprE/2eyfj
	 DYnp0T5D5zXlOml1roPIgJAPQvB5GFqQn5F0iBXDmgtvasck4kxMfQVleoe9Q2B0jiX4R
	 8SsCVHV5t5mqxW4+NGN8yyTuo91ss2TmFrGUL4C+apiSNb9lEq/AT/7CqB2Vu3T5JpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=o3wAyvXx;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E6FC606A33E
	for <target-devel@vger.kernel.org>; Mon, 30 Nov 2026 06:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E6FC606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=o3wAyvXx
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9213fddb596so67495166d6.2
        for <target-devel@vger.kernel.org>; Sun, 29 Nov 2026 22:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796020095; x=1796624895; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N/p+Ps0UwlDU6Xr0V+/8kcXxpzAJVWjXQJH+HjipSqQ=;
        b=o3wAyvXxRbiEE79bZYRrMVfGkUzH1vz82NQi7x6opCIr8VgRmAJYlookUQpTKHWTd+
         4vk++CxvfdozvMxOUaDNlTk4GrTDj7PCqXVszXCB5pnTe5K8pfyQUKd+yjzmlij92/wU
         tMDyzE7pPcvwsN9AqXt5pYJsttU89FKEVn6sxzk/ZaTCLsNfJnnDaT1eafN2hz80BO7w
         /oQQhm5xUkedl5ItCEJbUDjuVGFU+YtFZnV1EjGvtRAnCQrtz5gQkwNhf7QVXKVLBzQQ
         QqMxWrt03uyfYtpdGazCytIsiSSsP5h1LEIV7zYYvJmhOrJs8YTbL5cFV8TSizzcbxQm
         JV4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020095; x=1796624895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N/p+Ps0UwlDU6Xr0V+/8kcXxpzAJVWjXQJH+HjipSqQ=;
        b=sHZ7cN4RVUYCChwoxGvsQm01L4KN2SI+OMWLukI5LFRIExsppDC2u2Rx4Zxr+S19Oc
         Fad31zhEmbu+F7XZZqr2Saoyik4E2jRw6/eXImcTLIiyb5sKY0WYf+S1JyWfGO8MqB6m
         ZTZT+kpaX6dbJYBrSfYmAnkQqsCMYvjHI7tTg9CXyhhQfLnz+TpRMDWOaShzpyywPyRi
         IMPrEvtSNzMVGVm6XzyByRh0q1NfKhEgtACAFZc72PBmmjus23Ouy++3wOhe72o9ugXH
         gbiKXC3bXN6BOQGpz1lil8CSRv96Bo5Z4PELg0jK0S9/GdsNKeDBZkmQA0QGrvfoBlnE
         czSA==
X-Forwarded-Encrypted: i=1; AL+hErFsZedtc8MENVnbb/n894VeNm4ay6Q/P6PRDbKZ1yhXMJX3Q95zdWGhB9Omai7GspL2XOSVXRiG9aElRPE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8h8k+d3agTXpUrCfpcw78zXGKj78FhmX4/hASU2lb1wp5KT4SO
	zp5brPdbUjpGINXAqgXSCgMJdXDF+tJfWV0eSLA2pEE7409X4EjmJpkEuw7pXXdInlU=
X-Gm-Gg: AZFdTZf6+fO1hYhIWAWGsEvSQ82jmsWvjz0POWqIcRgM011+WM5tgwudsUugWmH5tf+
	wfCoAU7Rowac4HPEiGj/n/IV+hwypBUiNPyHx+dBNO9xP+U89ReAoqdAxagqgilgb6J+CUyKfk/
	BA1ql3onistxXbb1J7un1Zao9gM2t6Xq4kQ1IR6cQ224jNd74pSNx87B0ajTssjvBxWFKbjG9KN
	j78SI1XiLaf8KtwFW8e7SYyYm3zugdFsfcKMKM7tXWY7QwOP3mvFY75F+hTgX/i+nYgaN4CSO6R
	NHDfD5vM25MpIM4aelsUD+gVgjgNoGYprla1hDHGoaXGZiFoKze+WIHlVIDuxfaZDDA2egxlx1m
	gTUFDdD/GwcsJL1sNBUQEZx3xDNVpSqVFkObA4X2GkXLih9I/JNIhVqtzn+zjJWq3CzV0MJ+RxQ
	1LYhYJNtz0TIVbzxCzf3iziSqDpHzlUZ7qqE1+lQCwEnqPjNnNVnx6k1Z4JywITLsedlq2IWfJw
	vJBHf17xt+cVQgjpNHarE+/RAb5We219qHAMCwF4njMAOFYc7Izi45FhyMg072s19el+wQapoOP
	1OBChCYEBzbdC6kxv2xnwhw82NgAdt2fw68qph/Gb8rN8vq/itUj2/6Iz4lcJpiAA52TGcTVTdJ
	xD3s=
X-Received: by 2002:a05:6214:1311:b0:91c:7b1c:2748 with SMTP id 6a1803df08f44-9213498a6cemr644946676d6.2.1796020095617;
        Sun, 29 Nov 2026 22:28:15 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:c430:30ff:570a:a90e])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349d2322sm291336806d6.19.2026.11.29.22.28.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 22:28:15 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH scsi-fixes 3/3] scsi: target: iscsi: Reject Status SNACKs beyond sent StatSNs
Date: Mon, 30 Nov 2026 01:28:12 -0500
Message-ID: <20261130062812.56660-4-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130062812.56660-1-bugs@stellman-greene.com>
References: <20261130062812.56660-1-bugs@stellman-greene.com>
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

iscsit_handle_status_snack() doesn't bound the requested range by the
StatSNs sent on the connection. For each StatSN in the range that it
can't find, it logs "Unable to find StatSN" and moves on. With this
patch reverted from the series, a Status SNACK with BegRun 0 and
RunLength 64 logged 64 of these messages and got no Reject in 6/6 runs.

Save the StatSN at login and reject a range beyond the StatSNs sent
since then with a Protocol Error, using iscsit_add_reject_keep_conn() so
the connection stays up. BegRun 0 with RunLength 0 stays a no-op when
there are no unacknowledged responses. This changes behaviour: an
out-of-range Status SNACK used to be logged and ignored, and now gets a
Reject.

Tested with the whole series on arm64 QEMU/HVF with generic KASAN,
loopback iSCSI, no CHAP and ERL=1, with a 3-second peer timeout. Status
SNACKs with BegRun 0 and RunLength 64, and with BegRun 0 and RunLength
1, each got a reason 0x04 Reject and then a NOP-In for a following
NOP-Out in 10/10 runs, with no "Unable to find StatSN" messages. A
Status SNACK for a sent StatSN still got the SCSI response
retransmitted. With all responses acknowledged and a WRITE pending,
BegRun 0 with RunLength 0 got no reply within 3 seconds, and a following
NOP-Out got a NOP-In.

The issue was found by Claude Opus 5.5, Claude Sonnet 5.5 and Claude
Haiku 5.5 running Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex) and this changelog with
Claude Sonnet 5.5, and both were reviewed by me.

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
A reproducer is available on request.

 drivers/target/iscsi/iscsi_target.c       |  2 +-
 drivers/target/iscsi/iscsi_target_erl1.c  | 10 ++++++++++
 drivers/target/iscsi/iscsi_target_erl1.h  |  5 +++--
 drivers/target/iscsi/iscsi_target_login.c |  1 +
 include/target/iscsi/iscsi_target_core.h  |  1 +
 5 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 93670172f4ebc..d32ecb9a8445b 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -2555,7 +2555,7 @@ int iscsit_handle_snack(
 			be32_to_cpu(hdr->begrun),
 			be32_to_cpu(hdr->runlength));
 	case ISCSI_FLAG_SNACK_TYPE_STATUS:
-		return iscsit_handle_status_snack(conn, hdr->itt,
+		return iscsit_handle_status_snack(conn, buf, hdr->itt,
 			be32_to_cpu(hdr->ttt),
 			be32_to_cpu(hdr->begrun), be32_to_cpu(hdr->runlength));
 	case ISCSI_FLAG_SNACK_TYPE_DATA_ACK:
diff --git a/drivers/target/iscsi/iscsi_target_erl1.c b/drivers/target/iscsi/iscsi_target_erl1.c
index 3562e9ad5e4c8..542467dd5960d 100644
--- a/drivers/target/iscsi/iscsi_target_erl1.c
+++ b/drivers/target/iscsi/iscsi_target_erl1.c
@@ -468,6 +468,7 @@ int iscsit_handle_recovery_datain_or_r2t(
 /* #warning FIXME: Status SNACK needs to be dependent on OPCODE!!! */
 int iscsit_handle_status_snack(
 	struct iscsit_conn *conn,
+	unsigned char *buf,
 	itt_t init_task_tag,
 	u32 targ_xfer_tag,
 	u32 begrun,
@@ -475,8 +476,12 @@ int iscsit_handle_status_snack(
 {
 	struct iscsit_cmd *cmd = NULL;
 	u32 last_statsn;
+	u32 sent, offset;
 	int found_cmd;
 
+	if (!begrun && !runlength && conn->exp_statsn == conn->stat_sn)
+		return 0;
+
 	if (!begrun) {
 		begrun = conn->exp_statsn;
 	} else if (conn->exp_statsn > begrun) {
@@ -486,6 +491,11 @@ int iscsit_handle_status_snack(
 			conn->cid);
 		return 0;
 	}
+	sent = conn->stat_sn - conn->initial_stat_sn;
+	offset = begrun - conn->initial_stat_sn;
+	if (offset >= sent || (runlength && runlength > sent - offset))
+		return iscsit_add_reject_keep_conn(conn,
+				ISCSI_REASON_PROTOCOL_ERROR, buf);
 
 	last_statsn = (!runlength) ? conn->stat_sn : (begrun + runlength);
 
diff --git a/drivers/target/iscsi/iscsi_target_erl1.h b/drivers/target/iscsi/iscsi_target_erl1.h
index 12472eefe5598..81e7f7ad6f93f 100644
--- a/drivers/target/iscsi/iscsi_target_erl1.h
+++ b/drivers/target/iscsi/iscsi_target_erl1.h
@@ -19,8 +19,9 @@ extern int iscsit_create_recovery_datain_values_datasequenceinorder_no(
 			struct iscsit_cmd *, struct iscsi_datain_req *);
 extern int iscsit_handle_recovery_datain_or_r2t(struct iscsit_conn *, unsigned char *,
 			itt_t, u32, u32, u32);
-extern int iscsit_handle_status_snack(struct iscsit_conn *, itt_t, u32,
-			u32, u32);
+int iscsit_handle_status_snack(struct iscsit_conn *conn, unsigned char *buf,
+			       itt_t init_task_tag, u32 targ_xfer_tag,
+			       u32 begrun, u32 runlength);
 extern int iscsit_handle_data_ack(struct iscsit_conn *, u32, u32, u32);
 extern int iscsit_dataout_datapduinorder_no_fbit(struct iscsit_cmd *, struct iscsi_pdu *);
 extern int iscsit_recover_dataout_sequence(struct iscsit_cmd *, u32, u32);
diff --git a/drivers/target/iscsi/iscsi_target_login.c b/drivers/target/iscsi/iscsi_target_login.c
index c282b6a702968..83e721075f8df 100644
--- a/drivers/target/iscsi/iscsi_target_login.c
+++ b/drivers/target/iscsi/iscsi_target_login.c
@@ -177,6 +177,7 @@ static int iscsi_login_set_conn_values(
 	ret = get_random_bytes_wait(&conn->stat_sn, sizeof(u32));
 	if (unlikely(ret))
 		return ret;
+	conn->initial_stat_sn = conn->stat_sn;
 
 	mutex_lock(&auth_id_lock);
 	conn->auth_id		= iscsit_global->auth_id++;
diff --git a/include/target/iscsi/iscsi_target_core.h b/include/target/iscsi/iscsi_target_core.h
index 51ca80abacf7b..db57d88e9e81c 100644
--- a/include/target/iscsi/iscsi_target_core.h
+++ b/include/target/iscsi/iscsi_target_core.h
@@ -531,6 +531,7 @@ struct iscsit_conn {
 	u32			exp_statsn;
 	/* Per connection status sequence number */
 	u32			stat_sn;
+	u32			initial_stat_sn;
 	struct sockaddr_storage login_sockaddr;
 	struct sockaddr_storage local_sockaddr;
 	int			conn_usage_count;
-- 
2.53.0

