Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235801;
	b=tN0iEMlpoA6DajQbFAklnbzugINUg5SvyDu5MnUY8PU9h89nj/fmrptbrFJiaCXs6pkm
	 ts0Vel4M6c6TIgoZkfH5TVqCHb6ZYcokSIAtJeVhlnuHjpI29eZt5LHWb4WU2jv6bLa2o
	 f7qUW7UwlBinHv5LXXz6wZ041b84NbuS/wYHGXTmYKjwnqp1vxN8XsM+fL/IheoZzJMXS
	 YLJSH7AiXLHhlZHTkiV6Gj5Er5cY49HP9N2vBoUMvL9tPL9zZVYjRV3rNVhi6ITlGGf08
	 vfQIdKCrMjCPgYXgi79LejPQ7rtzfk/37583qQq4sXpwKtFIOUfO4W4UjFk4dRu6Ofw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=/CDW5emPrZ7Iw4r6hlfbPDeEuqZQg/8E5q0BEzqDrcM=;
	b=y4z2kfNn6Ir5zQT2HzEluagJth0noonQ/KZlj3lpNwa9JgyqDPV+vAidJtERhtIcgyos
	 KCJnZP3ipNgYrrB5iQMoleqD3EO21ea81ynu5Unyb+c9VIhWQJ1pjOxMIFAdT7XmsOagm
	 48yoC65sOjdRCE9JczWive1DctqEexDfNn1BRtV4pj5fDRjbJrmgFJAb38ib7TCYMf/QK
	 jwMKMCgoI1dCQ6KdyN8MDpyITB1xXujMPAlqQnHvq5ePizBy9u1NTHmHTE2OvzA3GOek3
	 lPo2dLDFns7NFgs9znvj9vcUPmfsh/4gX9+oREMM/vaGqmi6aAqXJSdVQHQTSxQaCew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K0Nn27xN;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E934606A31A
	for <target-devel@vger.kernel.org>; Fri, 25 Dec 2026 21:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E934606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K0Nn27xN
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3282db206d3so4581674eec.0
        for <target-devel@vger.kernel.org>; Fri, 25 Dec 2026 13:56:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798235801; x=1798840601; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/CDW5emPrZ7Iw4r6hlfbPDeEuqZQg/8E5q0BEzqDrcM=;
        b=K0Nn27xNlJqtYXp9Cq6YlTAM8nxVC5FT1s08xkiKIDaFRy+pFEjQQtZcMGx1ZEOYcR
         I0gWGP1wBmrsOwdA/OFQz2uUAUAwirbR2tc9IwDHP12Oh+7d4igGmoMBzi9vVpDuhDRV
         HBOdtiG54KtzbIwvw3gWs3dvz4WrcWeoLxAxNNEOJNlhfA8hpXcWcCQZH2DQmAK6HNTF
         ++L6QEm9aPZrYD59koQwZ3Nl0u/lL+Qc7RzDdCSJWGuJVsbGn+nP2cQ++fBUWH6MDAVB
         Xw7YTHXYch/NlNB4M86grYN19K5TceXHHJLSk1H/DI2tdZ/rdaNksvoTuPPm8vSO3dYa
         aUaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798235801; x=1798840601;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/CDW5emPrZ7Iw4r6hlfbPDeEuqZQg/8E5q0BEzqDrcM=;
        b=xc0+raqk+uGqj4qtP0E1aDP+ebJlG9gj65DuSt2L7cmu4kBOXNrwLF/oxUFLwaL5hG
         nH1+aVnOh4txn58S10I7koNfqk0LDyiYidW3/4lLNRbOC3f61L3DfPDOeHV5V7pYMHpo
         2MsVDnSvEK5lV+awxFNx6fW3rjqDoj9qzqHdhGAjPpOqL9CfiM482ukvvHUGFRJL1nNi
         Jq/P+qiyRJsJWFBJO947/MfEZN7dTWAYuzB+nUfAVYMPPyobJOkrEGorte/AAy+284bI
         tsDcPU7Jdj0TVUQcGG/lacu4KiXy7eUZy1A4qQw2uc4Z9rlC1cKMgE7DlDyq9EMYIT5E
         MNyA==
X-Gm-Message-State: AB4q+uFSvMhzNR1zU+RX9WPIPq+SiD+3UgSLZCA9VMvb3SQF6qIrgqmz
	a1KvcAEjj7qNwIQ+CSpvtHUcGqSxR5YN4EMfwnz5y0Q+odwGkhf0lzwZa4L/wbmr
X-Gm-Gg: AZFdTZe/INSZtDptR2/hwxTM0K6Y+gs25lJB8hrDN+UHU+j1Re1FO54EGGQNdIlKDyR
	iQ3c0z6IUng7Xx+6+FsfNk8JNJAVIVfP1hPentrm8OmwgnzY3O9yx0BbFAWcH4waoQmg/KAxFog
	dbA4CNCZx01tcBfdLD6DWvid/67dEtOm9RYrngSm8yCzKfG3Vi3Zz54r5kHOOHuUD1wBrjSetSN
	bJCO7S1dn10bG4Va6D8Ih4hcEsyMYNHAtmsq+WkGPI7BerXU2AFeguRXF7PsgXVdxnm/KfuzGCC
	tEr9gsbPeqBepNG+XpvDOccvigkO8CJdsZcDSH4jP4Xe/cqAWsRVNu6L0SzK/2I+4OcO+TJNECg
	OnEDANe4Zzsad0py2hnKwib5XqDjBtaeNs/ANaxzh5YlZtPP8kvuzL+nbEFrmkmhMxDrJkYRCbC
	JvLbfWcvb+ZOwg6U6fmQDc9jXtrYZaYKb0tDGIEbp0bwdst7YYg00qSrPasclvMz+hTF+r3YKnY
	RBBPWjCSzsRBwn9Fvd3/2UnTwIhudEAUaGuJ29sp0vUjgUOSiuAskHB7yb4AGj8H9TcgVvNl2v8
	sd5sd50HSN9zIEqW4n1CbBNVpaRPLVERjpz+8tBtmiqKfYlgffNSnVubHxVH79K6vVwgohwfkhv
	wCK9oPt6uHTfOD7AONAKdJwCJdELNnzDoLFl0tw==
X-Received: by 2002:a05:693c:2281:b0:38a:c470:1ed7 with SMTP id 5a478bee46e88-38b181eb94bmr19179229eec.1.1798235800612;
        Fri, 25 Dec 2026 13:56:40 -0800 (PST)
Received: from nb-x1-03 ([181.94.226.15])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm70265465c88.11.2026.12.25.13.56.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:56:40 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v3 1/4] scsi: target: core: Only let reads pass a Write Exclusive reservation
Date: Fri, 25 Dec 2026 18:55:36 -0300
Message-ID: <348883b7-8133-4b5d-80f3-dd1bcf97c1f6@gmail.com>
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

core_scsi3_pr_seq_non_holder() decides the commands that its switch does
not list by the data direction that the fabric driver reports. Under a
Write Exclusive reservation it lets a non-holder that is not registered
issue every such command that does not transfer data to the device. That
includes commands without a data transfer that change the medium, and
DMA_BIDIRECTIONAL ones, which the ramdisk and fileio backends execute as
writes. With TCMU, such commands (MOVE MEDIUM, ERASE, FORMAT UNIT, ...)
go to the userspace handler unchanged.

Reproduced on an iSCSI fileio LUN with emulate_tpws=1: initiator A writes
a pattern and takes a Write Exclusive reservation; initiator B, not
registered, sends WRITE SAME(16) or WRITE SAME(10) with UNMAP=1 over that
range and no data-out buffer (expected data transfer length 0, so
DMA_NONE). Both complete with GOOD, A reads the range back as zeros and
the backing file no longer has those blocks allocated.

The fallback also runs for the commands that the switch has already
refused (ret = 1), such as PERSISTENT RESERVE OUT with RESERVE or
REGISTER AND MOVE, because only an explicit allow returns early. A
request of that kind without data-out from an unregistered non-holder
passes the check and fails later with a different error.

Use the direction only for the commands that the switch leaves to it,
and treat only DMA_FROM_DEVICE as a read, for registered and unregistered
non-holders alike. Registered non-holders already get only
DMA_FROM_DEVICE commands through this path, and the Registrants Only and
All Registrants types keep allowing everything from registrants.

A read for which the initiator expects no data has no data-in buffer:
iSCSI clears the R bit when the expected data transfer length is 0, so
such a READ(10) or READ CAPACITY(16) arrives as DMA_NONE. Unregistered
non-holders could send it so far. Keep accepting it, now from registered
non-holders too, for READ(6/10/12/16/32) and the SERVICE ACTION IN(16)
actions READ CAPACITY(16), GET LBA STATUS and REPORT REFERRALS, when no
data is transferred. The opcode alone is not enough: the ramdisk and
fileio backends execute a READ whose direction is not DMA_FROM_DEVICE as
a write, which here has nothing to write.

Other no-data commands that the switch does not list (VERIFY, START STOP
UNIT, SYNCHRONIZE CACHE, ...) now get RESERVATION CONFLICT from
unregistered non-holders, as they already do from registered ones; a
later patch allows the ones that do not change the medium.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_pr.c | 90 +++++++++++++++------------------
 1 file changed, 41 insertions(+), 49 deletions(-)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 7b0a328766..0d8452a2f8 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -342,7 +342,7 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 	unsigned char *cdb = cmd->t_task_cdb;
 	struct se_session *se_sess = cmd->se_sess;
 	struct se_node_acl *nacl = se_sess->se_node_acl;
-	int other_cdb = 0;
+	int other_cdb = 0, read_cdb = 0;
 	int registered_nexus = 0, ret = 1; /* Conflict by default */
 	int all_reg = 0, reg_only = 0; /* ALL_REG, REG_ONLY */
 	int we = 0; /* Write Exclusive */
@@ -515,6 +515,27 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 	case PERSISTENT_RESERVE_IN:
 		ret = 0; /*/ Allowed CDBs */
 		break;
+	case SERVICE_ACTION_IN_16:
+		switch (cdb[1] & 0x1f) {
+		case SAI_READ_CAPACITY_16:
+		case SAI_GET_LBA_STATUS:
+		case SAI_REPORT_REFERRALS:
+			read_cdb = 1;
+			break;
+		}
+		other_cdb = 1;
+		break;
+	case READ_6:
+	case READ_10:
+	case READ_12:
+	case READ_16:
+		read_cdb = 1;
+		other_cdb = 1;
+		break;
+	case VARIABLE_LENGTH_CMD:
+		read_cdb = get_unaligned_be16(&cdb[8]) == READ_32;
+		other_cdb = 1;
+		break;
 	default:
 		other_cdb = 1;
 		break;
@@ -530,42 +551,7 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 
 		return ret;
 	}
-	/*
-	 * Check if write exclusive initiator ports *NOT* holding the
-	 * WRITE_EXCLUSIVE_* reservation.
-	 */
-	if (we && !registered_nexus) {
-		if (cmd->data_direction == DMA_TO_DEVICE) {
-			/*
-			 * Conflict for write exclusive
-			 */
-			pr_debug("%s Conflict for unregistered nexus"
-				" %s CDB: 0x%02x to %s reservation\n",
-				transport_dump_cmd_direction(cmd),
-				se_sess->se_node_acl->initiatorname, cdb[0],
-				core_scsi3_pr_dump_type(pr_reg_type));
-			return 1;
-		} else {
-			/*
-			 * Allow non WRITE CDBs for all Write Exclusive
-			 * PR TYPEs to pass for registered and
-			 * non-registered_nexuxes NOT holding the reservation.
-			 *
-			 * We only make noise for the unregisterd nexuses,
-			 * as we expect registered non-reservation holding
-			 * nexuses to issue CDBs.
-			 */
-
-			if (!registered_nexus) {
-				pr_debug("Allowing implicit CDB: 0x%02x"
-					" for %s reservation on unregistered"
-					" nexus\n", cdb[0],
-					core_scsi3_pr_dump_type(pr_reg_type));
-			}
-
-			return 0;
-		}
-	} else if ((reg_only) || (all_reg)) {
+	if ((reg_only) || (all_reg)) {
 		if (registered_nexus) {
 			/*
 			 * For PR_*_REG_ONLY and PR_*_ALL_REG reservations,
@@ -578,18 +564,24 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 
 			return 0;
 		}
-       } else if (we && registered_nexus) {
-               /*
-                * Reads are allowed for Write Exclusive locks
-                * from all registrants.
-                */
-               if (cmd->data_direction == DMA_FROM_DEVICE) {
-                       pr_debug("Allowing READ CDB: 0x%02x for %s"
-                               " reservation\n", cdb[0],
-                               core_scsi3_pr_dump_type(pr_reg_type));
-
-                       return 0;
-               }
+	}
+	/*
+	 * Write Exclusive non-holders may read.  Only the commands that the
+	 * switch above does not decide are judged by data direction, and
+	 * only DMA_FROM_DEVICE counts as a read: a command without a data
+	 * transfer, such as WRITE SAME with UNMAP=1, ERASE or MOVE MEDIUM,
+	 * can still change the medium.  A read for which the initiator
+	 * expects no data has no data-in buffer either (iSCSI then reports
+	 * DMA_NONE), so accept it by opcode when nothing is transferred.
+	 */
+	if (we && other_cdb &&
+	    (cmd->data_direction == DMA_FROM_DEVICE ||
+	     (read_cdb && cmd->data_direction == DMA_NONE &&
+	      !cmd->data_length))) {
+		pr_debug("Allowing READ CDB: 0x%02x for %s reservation\n",
+			 cdb[0], core_scsi3_pr_dump_type(pr_reg_type));
+
+		return 0;
 	}
 	pr_debug("%s Conflict for %sregistered nexus %s CDB: 0x%2x"
 		" for %s reservation\n", transport_dump_cmd_direction(cmd),
-- 
2.55.0

