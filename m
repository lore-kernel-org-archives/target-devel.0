Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639834;
	b=3SRbRkQvnn/D7wjoQ0OzYwUogwS3DWveR5qm42uOGgHIia+Y/OjbwTBtqDR9eu08jl1J
	 nPlipUUhjn1yW2YBN8DRGphmHjULoNwiKuXrO93DPIMZm/Gcv9iVWz3BXM3mryPxVMzLv
	 8vOyrLPDkSBZsE4cqPZkAMjX6q/W5UFYwuEv83/FNIt6RHB4Ra04GfW2ls6F3+6jfBFBj
	 TgIb5W1ri2TyBbfPM4NScaNbUtLWpn8DN9p2tEZ4Fo82hxnrMl02Cxolue559l9XxWgOy
	 /ONwoneiipvSXazEi7aEU2M9+WUL6kaZEb+dSVIhv9+qetTyY2rbB8AmQQbmOzv5YYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xew2wz+iLCs5tm5lBdft9EnOhwqEuCbOXfsm1bLUfHM=;
	b=vs0LyF4dtbF0QGfxDhBiNTnZkm77BTIT/FF9slOsCuG02H9sQIJ/e8FXMfBytmJQPMxx
	 BE6QCrunyLlpEcej7/hyOIQZvclnwpF29yDLAEt9MkYfaJBpVpiGaBQzHBKkSqwSkfdiZ
	 pMZ16yRenb/aTOg6FFXCubecH6Kw18L/G+5BZf+RdWuVF+EEGsws68v91WurHDGgwhfox
	 3NaI/VhXL/xc0/jxbiI9mDMy09daX3Mpypil+soHbPFFQKXCAeSXdGl0W2Ugn1E/jyvOU
	 VAxpRbk48m6iWIqqPN0TTiCaQlkKfDOV4kuxSMiv07OKcDMqB5q1fJzKVz2XSPazTEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y+z7AU3m;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4101A606A31D
	for <target-devel@vger.kernel.org>; Mon,  7 Dec 2026 10:37:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4101A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y+z7AU3m
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0426a65e0so17868465ad.3
        for <target-devel@vger.kernel.org>; Mon, 07 Dec 2026 02:37:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639832; x=1797244632; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xew2wz+iLCs5tm5lBdft9EnOhwqEuCbOXfsm1bLUfHM=;
        b=y+z7AU3mdl/UIvHx9U2SAK+jEVdtMIuZ1TBxyFeSh3tDfwczfWdIFnPw1Mr067JtYR
         JkZTU7W1qZfnkH6zqV6NpP+pz8/PzU5Y8hwNg40V2ocn8+mv4iyirq2AiEa1ifwMGZHy
         VOeVcvxRFsS7tmXpvoAaTF2efuY3nbUQjGdwe+jY+MhCgvEb6KZx+1S1XRwdiUMEZNDl
         Dk74fyjgW+BRhjVV4ZH3gUuEKduvrcmIV3a781JqdHfBGW6n/S0nq+UGV8DH46c2H2zr
         w+b+JNgC8JArsDr/SuzaunRgx5hqpAYKtWBVQuyVGCncDFXdKeQJOO3Mlr+2ZYIBrjT4
         r5Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639832; x=1797244632;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xew2wz+iLCs5tm5lBdft9EnOhwqEuCbOXfsm1bLUfHM=;
        b=aRtpmbqJ93sINE64ZDSnA9ZswLuWfmYRTUjOG6/I2EXpFxjmRsANtPWuSGupbIOpR/
         PHrtIq+zWUDh37EThw1awoUEuzXkB+ETaHJKzJKf0wgq623YbdPoQrjN14661pNkaYHC
         dBnMGqvOjKuY5ROxQkc4JyOHEHdKsBX/Hak23Z9SzcNMnpExZlrEbGqftongnaW8pBaq
         12R1lhp9Xn4Xa8GBerllgaOrENlUi446Sv2EJ/fye2FsdUY7ON3vYzqnY3DYzCHdhPu5
         cVXRJzueELzYfL6tHUHl1ynOj+5hvK5wFusaoriLFnAxRN7DxFk13kGl6C4KVDmoQ/8+
         hg5g==
X-Forwarded-Encrypted: i=1; AL+hErEwtOAe2rnnSqhG+tYYkmmQoyfM/rirnfUzMkn+FghJMKBYM5cpA1+B21X9WBvOeHCWDy9t0j0mxvPd+yY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfaKq7izlbdAcU+BGENFn1z2xi5EObY0Fw0o+6FyPQ2YIwU8Ye
	/MPilsxTkfYE75s6TLePm4mrx+tlJRXYHN4W7yvA8mNBIhdJ8zcJxdIziFCt+yYE7kA=
X-Gm-Gg: AZFdTZdZ7fXiPIP6XsVOGsOfiuu9sViZHL5FgaZaEqMo5vR9krJeujU10Fob9MWirBb
	/ncCFCBT8wC8BYXh01BJEpaN49nAiHQw0+JtIEjNXokBkgcE6CIZ8NmayMmC6vWkZFCGf0BSfzG
	KOawGvtG2EueokUy4iqvvYSlcQoH50oujUK50CEs2sarnpHjSN5WI4370PIVRKkBVVJ5jgVPNKs
	j+petLOVKFz4xe4Cg8OQ00Tdc/GTbsP0zWHpgVUssY/6FIQSAjKnrfF4ilqUKZho/Whb0Il2gti
	l65zeBmyGOrTlWKI5m2IhFeAkbHU2fPihqSrr/UJ/b+yYdQd+8mW7s4vpsrVU7mCLqTUtkj0PNx
	5bNOPA22Bsv8LPIfLMcIIdfcCtzNPhCHBtaCV3/2A5+vZXlQaY78XdI1lru+rR2yMgNRQUp+cuV
	XjRUBFgkqhrUTxZaG+oRIL8rS9VKPtlSNfvF+Uc1rPZV6YBRahMjoqyopAzxmHZPl4uePQBnk8n
	Accr67cb31DwwoSBNEDF0bmMS2fG/D02MUpbfxefjSFzJl0rrVTuZg3HqnGFX045gSyWfObwj7G
	WrxMfsooJ/UvTkKJuc0jsLimmwwnwivEYv1hwdBuCyVVxaMxSc0ezPmgaEdcqA48brWtUK+uzw=
	=
X-Received: by 2002:a17:903:1ad0:b0:2ed:4b23:c417 with SMTP id d9443c01a7336-2f1ba0c8601mr85031495ad.11.1796639832241;
        Mon, 07 Dec 2026 02:37:12 -0800 (PST)
Received: from nb-x1-03 ([181.120.144.175])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de134963easm5595525b3a.48.2026.12.07.02.37.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:37:11 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Ram Vegesna <ram.vegesna@broadcom.com>
Cc: "Martin K. Petersen" <mkp@kernel.org>, "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
Subject: [PATCH] scsi: elx: efct: Use attrib_to_tpg() in the TPG attribute handlers
Date: Mon, 07 Dec 2026 07:37:05 -0300
Message-ID: <51092d52-855f-48e5-b624-081b43300724@gmail.com>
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

The show and store handlers generated by DEF_EFCT_TPG_ATTRIB() and
DEF_EFCT_NPIV_TPG_ATTRIB() get the portal group with to_tpg(item).
Those attributes live in the TPG's attrib/ directory, so item is
embedded in se_portal_group.tpg_attrib_group, not tpg_group, and
to_tpg() returns a pointer 544 bytes too far forward (in an x86_64
build). tpg->tpg_attrib.<name> then lies past the end of struct
efct_lio_tpg: reads return whatever is there, and a valid write is an
out-of-bounds write that leaves the real attribute unchanged.

On an LPe31004 (efct bound through driver_override) a freshly created
TPG read 0 for all six attributes, although efct_lio_make_tpg() sets
five of them to 1, and writes had no effect.

With the fix, values written to attrib/ take effect. Of these, the
driver only consults demo_mode_write_protect, prod_mode_write_protect
and demo_mode_login_only; efct_lio_check_demo_mode() and
efct_lio_check_demo_mode_cache() return 1 regardless of
generate_node_acls and cache_dynamic_acls. So setting
demo_mode_login_only=0 now lets target core map the TPG's LUNs to the
dynamic ACL of an initiator that has no configured ACL, read-write if
demo_mode_write_protect is 0. A targetcli saveconfig.json written on
an unfixed kernel recorded 0 for every attribute, and restoring it
now applies those values, so such configurations should be reviewed.

Use attrib_to_tpg(), as tcm_qla2xxx and iscsi-target do.

Tested on the LPe31004: after the fix the defaults read back as 1,
written values read back, a value of 2 is rejected with -EINVAL, and
with demo_mode_login_only=0 an initiator without an ACL sees the
TPG's LUNs.

Fixes: 692e5d73a811 ("scsi: elx: efct: LIO backend interface routines")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/scsi/elx/efct/efct_lio.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/elx/efct/efct_lio.c b/drivers/scsi/elx/efct/efct_lio.c
index 67d686dd6..5efb7a7d7 100644
--- a/drivers/scsi/elx/efct/efct_lio.c
+++ b/drivers/scsi/elx/efct/efct_lio.c
@@ -1468,7 +1468,7 @@ efct_scsi_recv_tmf(struct efct_io *tmfio, u32 lun, enum efct_scsi_tmf_cmd cmd,
 static ssize_t efct_lio_tpg_attrib_##name##_show(			  \
 		struct config_item *item, char *page)			  \
 {									  \
-	struct se_portal_group *se_tpg = to_tpg(item);			  \
+	struct se_portal_group *se_tpg = attrib_to_tpg(item);		  \
 	struct efct_lio_tpg *tpg = container_of(se_tpg,			  \
 			struct efct_lio_tpg, tpg);			  \
 									  \
@@ -1478,7 +1478,7 @@ static ssize_t efct_lio_tpg_attrib_##name##_show(			  \
 static ssize_t efct_lio_tpg_attrib_##name##_store(			  \
 		struct config_item *item, const char *page, size_t count) \
 {									  \
-	struct se_portal_group *se_tpg = to_tpg(item);			  \
+	struct se_portal_group *se_tpg = attrib_to_tpg(item);		  \
 	struct efct_lio_tpg *tpg = container_of(se_tpg,			  \
 					struct efct_lio_tpg, tpg);	  \
 	struct efct_lio_tpg_attrib *a = &tpg->tpg_attrib;		  \
@@ -1524,7 +1524,7 @@ static struct configfs_attribute *efct_lio_tpg_attrib_attrs[] = {
 static ssize_t efct_lio_npiv_tpg_attrib_##name##_show(			   \
 		struct config_item *item, char *page)			   \
 {									   \
-	struct se_portal_group *se_tpg = to_tpg(item);			   \
+	struct se_portal_group *se_tpg = attrib_to_tpg(item);		   \
 	struct efct_lio_tpg *tpg = container_of(se_tpg,			   \
 			struct efct_lio_tpg, tpg);			   \
 									   \
@@ -1534,7 +1534,7 @@ static ssize_t efct_lio_npiv_tpg_attrib_##name##_show(			   \
 static ssize_t efct_lio_npiv_tpg_attrib_##name##_store(			   \
 		struct config_item *item, const char *page, size_t count)  \
 {									   \
-	struct se_portal_group *se_tpg = to_tpg(item);			   \
+	struct se_portal_group *se_tpg = attrib_to_tpg(item);		   \
 	struct efct_lio_tpg *tpg = container_of(se_tpg,			   \
 			struct efct_lio_tpg, tpg);			   \
 	struct efct_lio_tpg_attrib *a = &tpg->tpg_attrib;		   \
-- 
2.55.0

