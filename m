Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235813;
	b=5py+1tXekMXE5FiGt3pzDwTkX4d2n5M5K7PmFI5XDqtqm8Rwj3ge6Mw8sc9iEmtXVc0E
	 pdDnI5S+U74RIScjFenEq0b2AFl6NZP5VqN14YAcr8ukhMEoZc5qWQzc4/26b3RSP0WB7
	 OeZyfQ3DWOgP7mie4UdNWRowIlQ1ho7IUruxOsRaCjEAuj+dQCn5YGgLZ9dMgA4UZhWz1
	 ML1E2byXv/BsyjCjoqDjg9hCvqYR/0pXDNSU49rooOA8WrV7XXzknsqDafIrgVww2HdbQ
	 O0cMJAZki5dslfDlFl8nn2SyHWPYsgXGkMesAkUn/mv1HjGf+2087AI6TASvEgLxPRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=wwIZVuOeudpOSuXuDkIHi6pNfaCE7G9WmCF5JnASgUg=;
	b=AFbLfhxxBKKbie99Q3TcL9DXkkWsZ5uAAheDnBiwP8aHTizX3ymZqDV2mFjr71CWWQV7
	 P6i4B1kfINpQV/pw7YZu+q2jlGIdp21un2ywvkz3PWvZCE1xEUHxhL1BmUA06oRZPHx0P
	 sSlXst0/Lik+91cl5etpi5Gk9ryzQAKO9Ob1VUoEgPrv3evaLrUmhfnonSQNSWO0Ez2p3
	 6Qvr5ikCVGVvTNZ9AwY8k/YO3lgZIPGXkKB6r3ZaAYM0zQXza8jBF6NJsqmtmq30GjJkf
	 qHFmiB2zaIqyOsLiidWwP8H+pLCvfmm7GD1yyXI32JqUGe9vO5l/eoawDoSBS08ZIlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=re3kMZJD;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C06F4606A31F
	for <target-devel@vger.kernel.org>; Fri, 25 Dec 2026 21:56:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C06F4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=re3kMZJD
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3282db206d3so4581791eec.0
        for <target-devel@vger.kernel.org>; Fri, 25 Dec 2026 13:56:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798235812; x=1798840612; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wwIZVuOeudpOSuXuDkIHi6pNfaCE7G9WmCF5JnASgUg=;
        b=re3kMZJDrOvP6lwbw7ezm/MIYxgGUrYjQC/7G4Ej8ceLm8h+UO4h4OV4+x6sV0C/yJ
         tFo2ynLeQ55+MnH9vmKjhisAzKbLgL4fGHtM1ffw4Sc1gjhtqQRaHQnHHUG90Rp06K0S
         EF56HRSJjCiHj2QMKOKDCEuA589qOQGlewIAzZEiSjwBhV2cDJoPTkP8pzYIbNTIKEeS
         YnKNmg6HsxQ20EZ15dYj2giwOkMIdnB5K4+bfX5atEME4hsfcaUpbMelV+6HYyUCJ3VF
         M8CBUb7BVE2d32dGkZwyUnb5opmUCFs4mulh7bkDUDgeoyHgn3MNeVC+lf4GMJvXgzo+
         VJxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798235812; x=1798840612;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wwIZVuOeudpOSuXuDkIHi6pNfaCE7G9WmCF5JnASgUg=;
        b=JlEhvcIR91s72t8jCV2l0DXvYmtxeuH4A3C33QMaKHInkhFe2c0A9OVeF5ClN9gSmP
         vt/MHgwK5m6YontPuUqkPK0s5nD12GmFLywYqpykAorU2N1lftrfF36AHW2dJZYWP4dd
         YwogT/XZDXHcY67UYwTqyD6Oext0Miq5GlrKDVRSZwHbzV1cH5ihZqlN2GFnOkKw4qoE
         rz7kksHE7fmMq+VOg5CZSPWL0BudFHv13FcwSRR5Y+7l52q2oraAW3v7r+hosHKZcTCT
         5X6dxxoOluIA7WeHvTQQ9EkrV4j6pGr5VmSlXpFnUlQWdepydNpQFW6jMWHuRiu38XN0
         rJGA==
X-Gm-Message-State: AB4q+uESopub/8NyDiYPc5vUry1ebje6kyxASrzxFAePTvFBLVxonbY3
	LemJhnA/nTcMF4tefqCwYjPj4VN8V6S5tiYI6BvioMqGaYiuXlbsPo0yt3j7vxvB
X-Gm-Gg: AZFdTZc100/+v07pmgzaIUkIbTLVmE6mhcHho5A4kQbGGcRzrKQN/wxkxByelgYHXs+
	Am+T/c0LgSqq94tPEQvUC+hEL925vqBJZHAVTV/C5zwNa+Hg1bUWYXHb2tTCie/oxsdqd3a4r5c
	XmFoPteROnb3BG1/QcE/y8FIxaBhpd44VYAI2KIDliunZuM90kND+8UBd4uNzlbb72QU30rohiz
	SPS5HjnimdLS8CRVrfVJbQPu6S93CUpM4Dhk8SSXmgfNxIFeTnXZmU3y60iaxWS+Wf+l17cQlBi
	be76d0rgsa/3Y9nl2oGcQBQDM0gkhcr0tgawDRHSryteVFx7D0ejFHr2I4YWBzn3j/1r0ktuE8n
	tpfCpsXV55pZ1QWG0uahFLKkBrk08iX2qeJ71vFBNDyrL0eVjvmfIzhPbG9v8BSGDPv/qhftZjs
	8aou+m7F9zcb1BqmLotACNWhV2xT1EHp9AIbapFmEtacXWCQtcs7rHtoB8UZ2LWXDZfJIsbx5ht
	jl4Bvpep0UFY95JU494sjh45mLX9+BKrHQXIKspXzGnpUgd5tIu0p2UigISlExuC/9kdoDJ0tBO
	8r4zFvQs7Sy2Zi9Khn9L/+YkN77H5JL54KNdNiD8dErp/sr5oi4rmc//YhjvLAcJD4tbmenJ9XC
	SUEFGAbE+4qjRBHX5
X-Received: by 2002:a05:7300:dc05:b0:38a:b4f3:1e48 with SMTP id 5a478bee46e88-38b181ea948mr17839106eec.2.1798235811680;
        Fri, 25 Dec 2026 13:56:51 -0800 (PST)
Received: from nb-x1-03 ([181.94.226.15])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm61621795c88.6.2026.12.25.13.56.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:56:51 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 4/4] scsi: target: core: Reject malformed ISIDs in iSCSI TransportIDs
Date: Fri, 25 Dec 2026 18:55:39 -0300
Message-ID: <123a54b5-a953-4914-9e05-3d3e7e694dc9@gmail.com>
In-Reply-To: <fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com>
References: <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com> <fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com>
X-Mailing-List: target-devel@vger.kernel.org
List-Id: <target-devel.vger.kernel.org>
List-Post: <mailto:target-devel@vger.kernel.org>
List-Help: <mailto:target-devel+help@vger.kernel.org>
List-Subscribe: <mailto:target-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:target-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:target-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

iscsi_parse_pr_out_transport_id() accepts a format 01b iSCSI TransportID
as long as at least eight bytes and a NUL follow the ",i,0x" separator.
It does not look at the ISID itself, so an empty ISID (a NUL right after
the separator) or one that is not twelve hex digits is accepted. The
registration that SPEC_I_PT or REGISTER AND MOVE then creates has
isid_present_at_reg set and a binary ISID that target_isid_to_bin() makes
up from the text: zero for an empty ISID, and for other malformed text a
value that no iSCSI session reports.

The field carries the hexadecimal digits converted from the binary iSCSI
initiator session identifier (T10 03-203r2, the TransportID update for
SPC-3), and the ISID is six bytes (RFC 7143, section 11.12.5). Twelve
digits is the form that preserves all six bytes, the one in which
lio_sess_get_initiator_sid() reports the ISID of a session and
iscsi_get_pr_transport_id() returns it in READ FULL STATUS, and since
commit fb8fd1da808f ("scsi: target: core: Compare all six ISID bytes
when identifying a nexus") the only form that can match a session.
Reject any other ISID, so that the command fails with INVALID FIELD IN
PARAMETER LIST as for the other malformed TransportIDs.

The parameter list can change while it is parsed: vhost-scsi maps guest
pages into it. The parser so far returned a pointer into it, lower-cased
the ISID there, and the callers later read it as a C string. Take the
ISID length from the NUL that memchr() finds, decode the twelve digits
once, and return the ISID as text rebuilt from the decoded bytes in a
buffer that the caller provides. The registration code receives the same
lower-case text as before, and the REGISTER AND MOVE ISID no longer
aliases the mapped parameter list. Registrations restored from APTPL
metadata do not go through this parser and are not affected.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_fabric_lib.c | 57 +++++++++----------------
 drivers/target/target_core_internal.h   |  2 +-
 drivers/target/target_core_pr.c         | 12 +++---
 3 files changed, 27 insertions(+), 44 deletions(-)

diff --git a/drivers/target/target_core_fabric_lib.c b/drivers/target/target_core_fabric_lib.c
index ccfeba6451..f69661e840 100644
--- a/drivers/target/target_core_fabric_lib.c
+++ b/drivers/target/target_core_fabric_lib.c
@@ -19,7 +19,6 @@
 #include <linux/hex.h>
 #include <linux/kernel.h>
 #include <linux/string.h>
-#include <linux/ctype.h>
 #include <linux/spinlock.h>
 #include <linux/export.h>
 #include <linux/unaligned.h>
@@ -293,12 +292,13 @@ static bool iscsi_parse_pr_out_transport_id(
 	u32 buf_len,
 	u32 *out_tid_len,
 	char **port_nexus_ptr,
+	char *isid_str,
 	char *i_str)
 {
-	char *p;
+	char *p, *end;
 	u32 tid_len;
-	int i;
 	u8 format_code;
+	u8 isid[6];
 
 	/*
 	 * The 4-byte iSCSI TransportID header (FORMAT CODE + 2-byte ADDITIONAL
@@ -372,41 +372,24 @@ static bool iscsi_parse_pr_out_transport_id(
 			return false;
 		}
 		/*
-		 * The registration code reads the ISID as a C string, so
-		 * require a NUL inside the rest of the descriptor.  Keep the
-		 * existing minimum of 8 bytes after the separator: a valid
-		 * ISID is twelve hex digits, and target_isid_to_bin() falls
-		 * back to the first eight characters of anything else.
+		 * The ISID is six bytes (RFC 7143) carried as the twelve hex
+		 * digits of its value, ended by the first NUL inside the
+		 * descriptor.  Reject anything else, an empty ISID included:
+		 * it would be registered with isid_present_at_reg set and a
+		 * binary ISID that target_isid_to_bin() makes up from the text.
+		 * The parameter data may change while it is parsed (vhost-scsi
+		 * maps guest memory), so take the length from memchr(), read
+		 * the digits once and hand back text rebuilt from the decoded
+		 * bytes instead of a pointer into the TransportID.
 		 */
-		if (buf + tid_len - p < 8 || !memchr(p, '\0', buf + tid_len - p)) {
-			pr_err("Incomplete or unterminated ISID in iSCSI Initiator port TransportID\n");
+		end = memchr(p, '\0', buf + tid_len - p);
+		if (!end || end - p != 2 * sizeof(isid) ||
+		    hex2bin(isid, p, sizeof(isid))) {
+			pr_err("Malformed ISID in iSCSI Initiator port TransportID\n");
 			return false;
 		}
-		*port_nexus_ptr = p;
-		/*
-		 * Go ahead and do the lower case conversion of the received
-		 * 12 ASCII characters representing the ISID in the TransportID
-		 * for comparison against the running iSCSI session's ISID from
-		 * iscsi_target.c:lio_sess_get_initiator_sid()
-		 */
-		for (i = 0; i < 12 && p < buf + tid_len; i++) {
-			/*
-			 * The first ISCSI INITIATOR SESSION ID field byte
-			 * containing an ASCII null character terminates the
-			 * ISCSI INITIATOR SESSION ID field without regard for
-			 * the specified length of the iSCSI TransportID or the
-			 * contents of the ADDITIONAL LENGTH field.
-			 */
-			if (*p == '\0')
-				break;
-
-			if (isdigit(*p)) {
-				p++;
-				continue;
-			}
-			*p = tolower(*p);
-			p++;
-		}
+		snprintf(isid_str, PR_REG_ISID_LEN, "%*phN", (int)sizeof(isid), isid);
+		*port_nexus_ptr = isid_str;
 		strscpy(i_str, &buf[4], TRANSPORT_IQN_LEN);
 	} else {
 		*port_nexus_ptr = NULL;
@@ -473,7 +456,7 @@ int target_get_pr_transport_id(struct se_node_acl *nacl,
 
 bool target_parse_pr_out_transport_id(struct se_portal_group *tpg,
 		char *buf, u32 buf_len, u32 *out_tid_len,
-		char **port_nexus_ptr, char *i_str)
+		char **port_nexus_ptr, char *isid_str, char *i_str)
 {
 	/*
 	 * The fixed-length SAS/SRP/FCP/SBP TransportIDs are 24 bytes; the iSCSI
@@ -501,7 +484,7 @@ bool target_parse_pr_out_transport_id(struct se_portal_group *tpg,
 		break;
 	case SCSI_PROTOCOL_ISCSI:
 		return iscsi_parse_pr_out_transport_id(tpg, buf, buf_len,
-					out_tid_len, port_nexus_ptr, i_str);
+					out_tid_len, port_nexus_ptr, isid_str, i_str);
 	default:
 		pr_err("Unknown proto_id: 0x%02x\n", tpg->proto_id);
 		return false;
diff --git a/drivers/target/target_core_internal.h b/drivers/target/target_core_internal.h
index f0886ea290..86f8856644 100644
--- a/drivers/target/target_core_internal.h
+++ b/drivers/target/target_core_internal.h
@@ -105,7 +105,7 @@ int	target_get_pr_transport_id(struct se_node_acl *nacl,
 		unsigned char *buf);
 bool target_parse_pr_out_transport_id(struct se_portal_group *tpg,
 		char *buf, u32 buf_len, u32 *out_tid_len,
-		char **port_nexus_ptr, char *i_str);
+		char **port_nexus_ptr, char *isid_str, char *i_str);
 
 /* target_core_hba.c */
 struct se_hba *core_alloc_hba(const char *, u32, u32);
diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 27885d0a2b..3d8639d58c 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -1530,6 +1530,7 @@ core_scsi3_decode_spec_i_port(
 	unsigned char *buf, *ptr, proto_ident;
 	unsigned char i_str[TRANSPORT_IQN_LEN];
 	char *iport_ptr = NULL, i_buf[PR_REG_ISID_ID_LEN];
+	char isid_str[PR_REG_ISID_LEN];
 	sense_reason_t ret;
 	u32 tpdl, tid_len = 0;
 	u32 dest_rtpi = 0;
@@ -1623,7 +1624,8 @@ core_scsi3_decode_spec_i_port(
 
 			iport_ptr = NULL;
 			tid_found = target_parse_pr_out_transport_id(tmp_tpg,
-					ptr, tpdl, &tid_len, &iport_ptr, i_str);
+					ptr, tpdl, &tid_len, &iport_ptr, isid_str,
+					i_str);
 			if (!tid_found)
 				continue;
 			/*
@@ -3211,6 +3213,7 @@ core_scsi3_emulate_pro_register_and_move(struct se_cmd *cmd, u64 res_key,
 	unsigned char *buf;
 	unsigned char initiator_str[TRANSPORT_IQN_LEN];
 	char *iport_ptr = NULL, i_buf[PR_REG_ISID_ID_LEN] = { };
+	char isid_str[PR_REG_ISID_LEN];
 	u32 tid_len, tmp_tid_len;
 	int new_reg = 0, type, scope, matching_iname;
 	sense_reason_t ret;
@@ -3337,7 +3340,8 @@ core_scsi3_emulate_pro_register_and_move(struct se_cmd *cmd, u64 res_key,
 		goto out;
 	}
 	tid_found = target_parse_pr_out_transport_id(dest_se_tpg,
-			&buf[24], tid_len, &tmp_tid_len, &iport_ptr, initiator_str);
+			&buf[24], tid_len, &tmp_tid_len, &iport_ptr, isid_str,
+			initiator_str);
 	if (!tid_found) {
 		pr_err("SPC-3 PR REGISTER_AND_MOVE: Unable to locate"
 			" initiator_str from Transport ID\n");
@@ -3581,10 +3585,6 @@ core_scsi3_emulate_pro_register_and_move(struct se_cmd *cmd, u64 res_key,
 	core_scsi3_update_and_write_aptpl(cmd->se_dev, aptpl);
 
 	core_scsi3_put_pr_reg(dest_pr_reg);
-	/*
-	 * iport_ptr aliases the PR-OUT parameter list mapped above, so the
-	 * buffer is unmapped only here on success (and at out: on error).
-	 */
 	transport_kunmap_data_sg(cmd);
 	return 0;
 out:
-- 
2.55.0

