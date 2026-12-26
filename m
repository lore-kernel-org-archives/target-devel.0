Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798245590;
	b=LMidmk7qW3FayGkNNyXasC+SJxczwn3qT8z7TPVsopWpJctW9Z3DwA1Xy+kqIDHyyfNF
	 qt0pCX6sz3I06cRN0L+WonkRdgwxYOPx7p98r9Uz26kDGnG+sYUtAzvySeiJOUWvss2R4
	 LtixSBarKr4U1/6efrWEkcZersq6dH5zeTaEpltgfxL7NuSl9daBEFbK+Z0Xu1u8N3edu
	 0gKrGRZH9ecye2Vs40NEenvTfpfVzX/tU1fXU6Wx0fjg+JhPAeY6TYZ7cI88omLAiMk9W
	 WAeEZwsAKyLDkyrxsUWhcfssrfXLy0AL1eU3MTrE63HcXeXQC4WB7V/48NuCUK7pyLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798245590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=nKP0h4gNIutPftbw2kvhsD5iVGzeGqk/lfYTypyEEqg=;
	b=BTrRlNv2OWk/CcFC/QlISxVbRSzizAJBeCTmoPIa+7cWqLKshy15rlnYWCUNy1pWz0sB
	 AQ+1HnhRz1dMBmm6zacwkI0FKQPLWlNRVon8U57N12FpJqB45tuU/iNAFy46Iubc55+v7
	 s5GtpkMKJs3DVgVKOzhQJFKClUv51/SdQ+fOQvsAPjIAEvkQrmya+EmHL0jLHGKCkzFGV
	 qYh/5UF7ZWFleFKIVK7jpvQn6su8pnAKhK20M0bhpjUCxFLmI12+tQfGAfT9X0I5Dy35C
	 Cum2ATRtv94XOG6HlYb6DrnZwLbWxn4fQet/XK+x+K/W+emjOpTbmVjv4OOGws/jTHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xR8wKB7f;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37679606A320
	for <target-devel@vger.kernel.org>; Sat, 26 Dec 2026 00:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37679606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xR8wKB7f
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3282db206d3so4708448eec.0
        for <target-devel@vger.kernel.org>; Fri, 25 Dec 2026 16:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798245589; x=1798850389; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nKP0h4gNIutPftbw2kvhsD5iVGzeGqk/lfYTypyEEqg=;
        b=xR8wKB7fvjk7NnY6HWAMkPAcewhkIgce+/EH18oBIsM4qZvRuiShTU38g/YvwSpf4L
         uzyeC6TUL/UTAz3geb0eMVL0W2YkglYlz/hxtM00OEQgUPWNhk050VGkz/8nDfAcJLo1
         1eZPFarJsxuUv4w7Qpt4QD6QDdsBJHnseCHQrepVVNbpirdgDhPIoFVY3NcHPpsRttHj
         Z+Q5AhV6Fc5ozbdg+M4lKCHJHhl4+QI51Q0SLoIWTaC7zL5JIcWDtBnyOLzpyiKJoS9c
         UMmZfeC3+MJLYk32XMMycskSdtCUIUhTuRFrU3wfq1gadnon/UZCZkja4pWDYBru8IGN
         MiQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798245589; x=1798850389;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nKP0h4gNIutPftbw2kvhsD5iVGzeGqk/lfYTypyEEqg=;
        b=dF932wmWTm+XytUH4PlaTJXHloSTy/xm+q6Xrza1XisbroB4IrAgjB29JaSp3a03nv
         QCplPd0M5QVtMARNP4wUHJ+dQqjBgwnsWqEUQQQEko3jwoAfQksIERGP5BAfV6lCAgCM
         4h7jDRGmjSSjU3epw0jsMzK+UORkUU7H6HOAWsbFdBjq3HeEf9VfJL7E74ylYaiuEHXk
         keP/3n9bZASGzv6ul9QhqrtGt4tsKoanJZcmii21ZJASKZGhcUVQSVkhYqeq04RW3INb
         dlu1HvGGm0a/EUsWnaVzX1Hd2OSwQ1CAHRuCCsRD6Wl0QJTHia3T/cOSusaKGBE67jfN
         G83w==
X-Gm-Message-State: AB4q+uH0Vq3ZfpUEzVhZujKjLSrvyqD2qV9aHdI+Qzdt9PxVHRpAv+h0
	u/dRq2i3BctGchoRiSTbOuBZmIBroj3riMeSHGda8VcTe2k2yRmx/k99B+H0Kg+v
X-Gm-Gg: AZFdTZcwqiLCbsyHMElbzvnWQGmCbK9cUeqQAWiVcw9RjRV/VMon2YtJvXZPE/xT2Rj
	n4iW6UrAJUXtW3io3KSFT6ESiD7HDCeUXAd0GvoaTE+WXqrU0Ht+N3I4i/OefG6W5NO+9T4Op/O
	zrr2ZugdF5CtEbValXhVpRgoWXpq0u9hcZEfYAwsPO6vzfCSqIW+Zq6XG+s8HAj2jtvADna9x96
	LqmIwMaVUm9ecdE9DQuyyC5pkVQgsu1Vr7raJ2rcjHknjHvcTGL2PblxriAWnJRH8ybdOQzyW7R
	YBfWj0nT9FGknZDlULg4wOWoO3nPX1LjR7TTKkSxocVgnVC2ERuqIYsQ90P9eAhpdmu5m3EjbOQ
	gixFlJ0DBMFCKO6n3dCcqVJ/h8R1W3OxIPSDrue021siFCt9o5XXSV/Lt5TbOJj0eyHCewEXXEW
	jtV72REnYvWZPoOkNh2Tt7ncqTOK6sMdSrSFVdkG6iDC20vZ8vz7TVngEvBZtMJ4qWK5AKeTzyE
	VtnBZDc3ViE1S5JzyZ3k8Hs2Q4YmrEgLP5oZnyLEywJhyom4UdZitPVoOPMixZvz92tTbH0wzZH
	RfZ8FTipHeGsqwhBISo39Knx+jr/YW1aFmxxpmdQ5IUQc+wsyyU2oyIdDfi4FirGPVI4Ptoz34L
	7E4xv5z5czPrywUZCRg==
X-Received: by 2002:a05:7300:2383:b0:389:acac:40f1 with SMTP id 5a478bee46e88-38b27b00d42mr18932940eec.29.1798245589231;
        Fri, 25 Dec 2026 16:39:49 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm19178457eec.27.2026.12.25.16.39.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:39:48 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v4 1/4] scsi: target: core: Only let reads pass a Write Exclusive reservation
Date: Fri, 25 Dec 2026 21:38:18 -0300
Message-ID: <5dc6ff51-83fb-4259-aed0-9807418d24f8@gmail.com>
In-Reply-To: <7a36a63f-cdf0-4453-9243-0214b6a0b8fd@gmail.com>
References: <fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com> <7a36a63f-cdf0-4453-9243-0214b6a0b8fd@gmail.com>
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

Reproduced on an iSCSI fileio LUN with emulate_tpws=1, without Sujal
Tuladhar's WRITE SAME patch that this series is based on: initiator A
writes a pattern and takes a Write Exclusive reservation; initiator B,
not registered, sends WRITE SAME(16) or WRITE SAME(10) with UNMAP=1 over
that range and no data-out buffer (expected data transfer length 0, so
DMA_NONE). Both complete with GOOD, A reads the range back as zeros and
the backing file no longer has those blocks allocated. Sujal's patch
rejects such a WRITE SAME while the SBC emulation parses the CDB.
Passthrough backends (TCMU) do not use that parser, so they still
receive it, like any other no-data command, from an unregistered
non-holder.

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
A WRITE SAME or UNMAP sent with a data-in buffer still passes as a read
here; for the SBC emulation, Sujal's patch and the next patch in this
series reject those while the CDB is parsed.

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

