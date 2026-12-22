Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983196;
	b=hhqCn83g6nXbqYTUjQlCPfmEePHL5AnS4QZbdhhbW7x9siP71FroHaDTWvVpTXmzMKSI
	 mUj5jJHmsO7DkUJT4RBGVK4wrJJz8CyGoHzEkZlVMWJlyby6jmS5bbD1dWWyzcWP6X4B3
	 9JJ1rbJP/gQ8wY+EHpRQB18gILtJNGW/JjWgdAHf/VG2X2yozFnhV2rbS16IXv/TgkOkx
	 hHkDzYlCml6xwS4cbIp/OS6qcGHafXdL5Qbe9QZc+PMsk3NGYqT6nOAo8KeuiHtzZSvdt
	 F+twhTargqLuc8r1s9ynlQNYk+BIXDcu4IzNsdwy3z1u8eulVjFmDRz37QpRbxCM5Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=C6HO91l7UoQBH4AQ97ZCeCHKQOeJqOK4aGeNNGu4dE4=;
	b=t2Jd3v0vLgzEjwR+6OIhjMpzwo3JMkdyDEDyuQhpqYBl9SDjIMAPx+jLrkR6c4FzrITr
	 9BpIS89BECpYI94Li1t4zNFjy+X7CBaWgy9A9RD/EX8LeRFjV7FZGbS04Jz9YlOoOGxk6
	 neRMcfds/+qpg+230WQ9jVDlBwslQbHhX3Hk10pt/nMtyAt3kGXdwyZHZ5W/hGYgKzN61
	 GI2KvHVzXrIdm7fAgk9WzkBVLxWiGKpBQ7t3w0r4GXRXbUltdZn6lYnr/oquUxaXKFmcg
	 bru5NZTGiq2O+czh5yA6B58Lyo5IVb2Xt4nnlMjGn0maRqA2LYQmo5A9pX9J6X/fVGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yweNv0Sk;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0DCE606A337
	for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 23:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0DCE606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yweNv0Sk
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38af265f23cso2395514eec.1
        for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 15:46:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983195; x=1798587995; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=C6HO91l7UoQBH4AQ97ZCeCHKQOeJqOK4aGeNNGu4dE4=;
        b=yweNv0Skc5XlszaNREOkd/QNbZQXOz6oU8wc6DuNqne1yGe4sv4zY3j7zh7kZ3u+tT
         MurhSTSAZgUklsHiU4Ysi7zIRORW+piWt+tJH3wlYtS+bb2reZDMlmtBeIk1Pa0Tg98N
         U2ELZYftvas43EVGkb8BVV4bZq7EfMzQ8MIgp7Od/lnS905nsU8bqEH+DfPBBoo79Q+h
         bTQOwrC/SHPySlx/gNr7hSyxuPg+myIAEsrCUheA4yfRrG40VFY0iIDZ33v2drqpgSmQ
         +yS45IPX4HTTk0gdojx/40xa4MgAdvijIkPOEZGMVGB/aZDf7G7uHYwGrj7HuzXHcIP2
         ZbUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983195; x=1798587995;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C6HO91l7UoQBH4AQ97ZCeCHKQOeJqOK4aGeNNGu4dE4=;
        b=O83smUVhseA94gEUOEZZwE95Px9HHA8UNd+lSmsKKbWiKTf0cUjCQdzN0zvgyz10p0
         zWNGSe4uLAc72p9QACYqvxweERseJbEisqucHl/zKcWwTDsa6/yufujeK5XXGvtp7eXU
         hD4JwGP1I1Jnaug6GHyVUHWiHHOkonUgLmIth+24cbUjNT1y39T8gurPbdE53ojEV7Vo
         WdXKLbIHUnPyQ4nEe59LdPTYBHY8uKo00b6oBrK3PDKNicu7ALu/5CIZW3mOnDYVHRQH
         61i3LIYZLtCWtCaQG6Hx6oc10UmLr+6j9J0YTstD8qnIRVY2v70GWQ8vh0F7+fn2/Wal
         98CA==
X-Gm-Message-State: AB4q+uF5smfpzn/09/OlpaoF+0+yptfID0jFh7zmSczFhVe0DRvQdMhU
	D/QW9MgVALq2X76jVpT6SC6fqSU5GnTK8KcMNpoHtQBu+RmGiuYCNMs7
X-Gm-Gg: AZFdTZcqHhqqEoCK5hCo4UuAJg9DgdQ+XVi6oQR6bQpHHsNGgRe4/eFP5Z1V+MC+O1V
	YYPnoikRXa+XsreaqG8jruTC2QUuiOo0kNRNkeBRQmnZ43Seupx8OIzM+bTU1WZNp0EIwdsj1XC
	B13drWelWXuHbRCvZpo3tAwZuM8lTIS/Ea7U+rJ+6+UmPQkosej38lPiXLRAtCWvIZtxtIIo6TZ
	CSS+M4V2DpAAkvupMmJCeV/q+QJe7mlH2z3lvB8uaa6r8nCe+OaHQukgGkFcoOpbvNdIVJp+tJm
	IamzjvklkG9rCr+5tQa06PpawCfxWGJsg+mX1bhjP/AQZ+lDgBFjgPP+adkJ6XTz4G1a4Ubj4s3
	39PrxYW+yNRJBxx3hFOaInn3JoXXY9lelP5efUhphrJcelRFLm0cIqSedECrOtw3d7binia6RVX
	2wg+/Wakema4+EC6AJzx+2jotDeSY2ndSMIuCt6AoFMCepfmI/cbiCrC0i/So1uE/ddcTypBG0f
	rZzeL3hk23EPJ/U7LgAESApcayXgKcMO3t8EyE7O+wByesNlCcsw1wljBvO6PSQfXoT8k0IUrzG
	JZrwjn84ZOr3eKg6sp0xKyFBNvC4Jj4AjjsduOq9ldKvzyPcAUULyZtl2cNp6AKGYlgqLgRuztK
	PV8a7FP6As0arZ2sOMw==
X-Received: by 2002:a05:7301:1e8a:b0:38a:474c:f835 with SMTP id 5a478bee46e88-38b2787c11fmr5086658eec.31.1797983194612;
        Tue, 22 Dec 2026 15:46:34 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm39562805eec.9.2026.12.22.15.46.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:46:34 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 4/4] scsi: target: core: Reject malformed ISIDs in iSCSI TransportIDs
Date: Tue, 22 Dec 2026 20:44:24 -0300
Message-ID: <c9e3ead8-5f3c-44ea-aad7-a54ee0913b5c@gmail.com>
In-Reply-To: <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com>
References: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com> <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com>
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

Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_fabric_lib.c | 56 +++++++++----------------
 drivers/target/target_core_internal.h   |  2 +-
 drivers/target/target_core_pr.c         | 12 +++---
 3 files changed, 27 insertions(+), 43 deletions(-)

diff --git a/drivers/target/target_core_fabric_lib.c b/drivers/target/target_core_fabric_lib.c
index ccfeba6451..a74add8bc9 100644
--- a/drivers/target/target_core_fabric_lib.c
+++ b/drivers/target/target_core_fabric_lib.c
@@ -293,12 +293,13 @@ static bool iscsi_parse_pr_out_transport_id(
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
@@ -372,41 +373,24 @@ static bool iscsi_parse_pr_out_transport_id(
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
@@ -473,7 +457,7 @@ int target_get_pr_transport_id(struct se_node_acl *nacl,
 
 bool target_parse_pr_out_transport_id(struct se_portal_group *tpg,
 		char *buf, u32 buf_len, u32 *out_tid_len,
-		char **port_nexus_ptr, char *i_str)
+		char **port_nexus_ptr, char *isid_str, char *i_str)
 {
 	/*
 	 * The fixed-length SAS/SRP/FCP/SBP TransportIDs are 24 bytes; the iSCSI
@@ -501,7 +485,7 @@ bool target_parse_pr_out_transport_id(struct se_portal_group *tpg,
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
index 7d024a49ee..187a3e623b 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -1504,6 +1504,7 @@ core_scsi3_decode_spec_i_port(
 	unsigned char *buf, *ptr, proto_ident;
 	unsigned char i_str[TRANSPORT_IQN_LEN];
 	char *iport_ptr = NULL, i_buf[PR_REG_ISID_ID_LEN];
+	char isid_str[PR_REG_ISID_LEN];
 	sense_reason_t ret;
 	u32 tpdl, tid_len = 0;
 	u32 dest_rtpi = 0;
@@ -1597,7 +1598,8 @@ core_scsi3_decode_spec_i_port(
 
 			iport_ptr = NULL;
 			tid_found = target_parse_pr_out_transport_id(tmp_tpg,
-					ptr, tpdl, &tid_len, &iport_ptr, i_str);
+					ptr, tpdl, &tid_len, &iport_ptr, isid_str,
+					i_str);
 			if (!tid_found)
 				continue;
 			/*
@@ -3185,6 +3187,7 @@ core_scsi3_emulate_pro_register_and_move(struct se_cmd *cmd, u64 res_key,
 	unsigned char *buf;
 	unsigned char initiator_str[TRANSPORT_IQN_LEN];
 	char *iport_ptr = NULL, i_buf[PR_REG_ISID_ID_LEN] = { };
+	char isid_str[PR_REG_ISID_LEN];
 	u32 tid_len, tmp_tid_len;
 	int new_reg = 0, type, scope, matching_iname;
 	sense_reason_t ret;
@@ -3311,7 +3314,8 @@ core_scsi3_emulate_pro_register_and_move(struct se_cmd *cmd, u64 res_key,
 		goto out;
 	}
 	tid_found = target_parse_pr_out_transport_id(dest_se_tpg,
-			&buf[24], tid_len, &tmp_tid_len, &iport_ptr, initiator_str);
+			&buf[24], tid_len, &tmp_tid_len, &iport_ptr, isid_str,
+			initiator_str);
 	if (!tid_found) {
 		pr_err("SPC-3 PR REGISTER_AND_MOVE: Unable to locate"
 			" initiator_str from Transport ID\n");
@@ -3555,10 +3559,6 @@ core_scsi3_emulate_pro_register_and_move(struct se_cmd *cmd, u64 res_key,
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

