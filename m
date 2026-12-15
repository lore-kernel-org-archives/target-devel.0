Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378648;
	b=t0cMd0n23WUyXS7dEcsKIoWPirF7+m/+dujSSTmPosODJWguTJikUWnixrfYJfYGceyu
	 PT1LO6IpOpPJKlrUG/PQlxveBc1xKz/NV067XLtkiBbe51qGs53nndSah7mRiYFj6qbK4
	 JLF8/FQCN1zk9het2RRT8APEZyQn53j+QtwPk+1b3Malb3IIFv/ddBzfQIbk3RKPhcql7
	 Hs1Fmk/neC9hBulKyy6jUQ0yG3P8G7FFRKaptqI5GIeDumbytM9WIG0U8AwOwNHN4/5pw
	 Oa+CeS5QBynni9l+lBClpripkeVGO2mML5VHkxMp/E8y4eS7+NFbEKcflCYkQBXZsag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lk0khoNOFaxyINOz+cC1PgSFCyngJvE9y+ppKdwaxyU=;
	b=AE/1xgGAR4k7OMia5nf6ZM8Vc/DY0LdB7Ku17Yd3TUXkCTyh05zDitzFy69c49CLDyai
	 rTeHNiAxX8QNC/S4ObI4VYzXN/KRzdpdqnJ6hjuRoTu16xrGlCgTXRyWC12QoK3mC5lLb
	 tDbmsPx8FCz+h39gQPuhCE5giM9hZUo2CR7HWGzgsfEHqsCb1mN5Om4PH4PDDjCvDXN6y
	 7lm9Ba4yavFlXYfNq5Tvmtd8avAAqGFsCMw0Uo8hIEnv8TlP5MnOm1daGQ9/Dlv8dmrVB
	 uSoKc2dUVypayVHXou1BcR4TONm1KqdUWO6RXsElbPgFQlMAIy9f9Js0zBDPJYwDvdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lyoRHEzE;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84670606A31F
	for <target-devel@vger.kernel.org>; Tue, 15 Dec 2026 23:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84670606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lyoRHEzE
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3869f03af6aso1646130eec.1
        for <target-devel@vger.kernel.org>; Tue, 15 Dec 2026 15:50:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378646; x=1797983446; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lk0khoNOFaxyINOz+cC1PgSFCyngJvE9y+ppKdwaxyU=;
        b=lyoRHEzEgCW9ztDniocjPU8BsVuafX6r2WPjPFGJFP83t+1ETNWSv4Fo1bb6rC5Gas
         3QF4wMe7xp/wlmOiVXJ+GbbwMUbaxmKdWicVXKrotm+ZOywE4T+H4FodEu1Adqdjn7lN
         bvFiUrjNSncayvH/LSMBz56LeMlx+W36p47TQ86uVdPH4E6nQGklMKcmw0uHa4lBsG+R
         eEvfg9N3OLzBIz3DgiF3vweSCy0xy8+JffQpNmuu+bsmAVi44sRUhFyuwuWcKC/gyURR
         M0UOLOoMeq54Kd7X03aR1cTTcqiAxMfdaypmjZ+HnJFzSGRnzqtH772dpuk+RKt8K0KC
         qf3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378646; x=1797983446;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lk0khoNOFaxyINOz+cC1PgSFCyngJvE9y+ppKdwaxyU=;
        b=yyk50wJD4iIAd5ld4KHiD7hHPrJBMbTBp6jlzmkXRwJMHE0WPGfZ+NJY8HqBwATCyJ
         xeH9L6GfQ/GdSYw8r2j2Olu/ikphhB7eoXjkF7sJ2ho1ESQ70uh5eBbgPQWKlgCMTTgB
         QA+W2lLhQ9yS4tq2t3xrPnI/x2D83HjGS27Mk4uLGLzAr5v9xqPs7Fg+doASa/JuXz1I
         246yPMLKtPZZBLStIxI+EyIObxsqhaurh1k4hdxfCp9QoINxa5ijSFSWLjXAY+9ol8be
         AS/Co4aHYIbCphpL7ZaOeL864NUA7eIlF61mWsGmstfRXNxEj/w2Wr6SLdD3S3KLJvUQ
         Lkow==
X-Gm-Message-State: AB4q+uHsabcEuQvVt8gqpUwoMyBeeUXY65yNZieV1K0kWX9NO/aDa3pa
	CihnM0/dixIC7MDdY4KknBWiQW7eczSp1eJ4VXhpxPn5ywH/F8zmJ+Kl
X-Gm-Gg: AZFdTZcNAEnhqdn1uCgJMWqc7lRysR6IJRlY/joTOwy6cNQVe58GnPfCcOZV2ceEUy1
	aUiF2rHhfw8e1du2rfHAMgQTNJnM4/1wVYguJFoc8nAT23cBWfLLi4oifXgu0/o8mijW+XDR797
	X41iMHuBXOa3+ehEmOFjF6q77vRqNqhvHMXmd3obs34xSKTYi5ksAdqj8/TdvE56udNdKIGX0mW
	rqZPpnDorMKyyNzcdmTitXr9dSjP64Gkg3Q8Cte8dQ6qY5ZdXkQdp3XJeZrxcoZZE0+BDHpYzoO
	EhtvusVUXsT2y1Y+MeAN0phr90eCLHDhco9VdyJcqyzqV1yr0UoE6PzsoWcnmxXbZU0uFhAZWH3
	8DLdsOxHVo1EAwAkI425FFiGnZhMHTCIPlQG7R8K/PC3GiW3JjceNVU3zieTQRILpirbQ+JH0We
	m9GhPUWYCS3m9HGVbyuisrty5SUSImX+zmohH+6yIYmkv+zRrzikYJcEzePrmTzk49Pftq/kwnk
	7dMYz41uIpsCesV5H+d67n1DcvMS6TLwupPTa/eBbdYYJvi3zQF09M/Gl6UCMlEmL4uhOOH6X/W
	vtxzkGpbae/O08AXc3FCa2ZvI4Bd0aAurJv9JvkTcY1ObZ8TD0i/nZLuEAlxTOjRcJzC3GcYx7v
	JQ0gop+mz3FwODIsW7w==
X-Received: by 2002:a05:7300:1149:10b0:386:bd8:7abb with SMTP id 5a478bee46e88-38a578d3591mr240495eec.11.1797378646199;
        Tue, 15 Dec 2026 15:50:46 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a64d9dsm7791667eec.23.2026.12.15.15.50.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:50:45 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] scsi: target: core: Check the I_T nexus registration for non-holders
Date: Tue, 15 Dec 2026 20:50:09 -0300
Message-ID: <2d7f0a3b-b11b-4787-aea3-b4aabdc0f495@gmail.com>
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

core_scsi3_pr_seq_non_holder() decides whether a command from an I_T
nexus that does not hold the reservation comes from a registrant. Unless
the session belongs to the holder's initiator and has a different ISID,
it reads DEF_PR_REG_ACTIVE from the se_dev_entry. That flag is kept per
initiator ACL and LUN, so all sessions of one initiator share it, while
a registration belongs to one I_T nexus. For iSCSI the initiator port
includes the ISID, so two sessions of one initiator name are two
nexuses that register separately. With an initiator B that is not the
reservation holder:

 - once session B1 registers, session B2, which never registered, is
   treated as a registrant: under a Registrants Only or All Registrants
   reservation WRITE(10) from B2, and READ(10) under the Exclusive
   Access types, complete with GOOD instead of RESERVATION CONFLICT;

 - when B1 and B2 have both registered and B1 unregisters,
   __core_scsi3_free_registration() clears the flag, and B2 gets
   RESERVATION CONFLICT although it is still registered.

Reproduced with open-iscsi against a ramdisk LUN on v6.12.113, with and
without a backport of commit fb8fd1da808f ("scsi: target: core: Compare
all six ISID bytes when identifying a nexus"). Holder A uses one
initiator name, B1 and B2 a second one. Under each of the reservation
types 5 to 8, WRITE(10) and READ(10) from the unregistered B2 completed
with GOOD; after B1 unregistered, WRITE(10) from the registered B2 got
RESERVATION CONFLICT under all four types.

Look up the registration of the session with core_scsi3_locate_pr_reg()
for every non-holder, as is already done for the holder initiator's
other sessions, and drop the isid_mismatch argument that selected
between the two lookups. core_scsi3_locate_pr_reg() matches a
registration made without an ISID for any session of its ACL, so
fabrics that do not report ISIDs keep their per-ACL behaviour.

With this patch, B2 gets RESERVATION CONFLICT for WRITE(10) under types
5 to 8 and for READ(10) under types 6 and 8 until it registers, B1
keeps its access, and B2 keeps access after B1 unregisters. READ(10)
and WRITE(10) under Write Exclusive and Exclusive Access, and the
same-initiator cases, give the same results as before; other commands
whose handling depends on the registration, such as MODE SENSE under
Exclusive Access, are now also decided per I_T nexus.

Registrations made with ALL_TG_PT on the other target ports are stored
without an ISID and still match any session of their ACL; that is left
as it is.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org # 6.1.x: fb8fd1da808f: scsi: target: core: Compare all six ISID bytes when identifying a nexus
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_pr.c | 42 ++++++++++-----------------------
 1 file changed, 13 insertions(+), 29 deletions(-)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 7b0a328766..376ed8cd4f 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -336,12 +336,12 @@ target_scsi2_reservation_reserve(struct se_cmd *cmd)
  * This function is called by those initiator ports who are *NOT*
  * the active PR reservation holder when a reservation is present.
  */
-static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
-					bool isid_mismatch)
+static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type)
 {
 	unsigned char *cdb = cmd->t_task_cdb;
 	struct se_session *se_sess = cmd->se_sess;
 	struct se_node_acl *nacl = se_sess->se_node_acl;
+	struct t10_pr_registration *pr_reg;
 	int other_cdb = 0;
 	int registered_nexus = 0, ret = 1; /* Conflict by default */
 	int all_reg = 0, reg_only = 0; /* ALL_REG, REG_ONLY */
@@ -349,28 +349,15 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 	int legacy = 0; /* Act like a legacy device and return
 			 * RESERVATION CONFLICT on some CDBs */
 
-	if (isid_mismatch) {
-		struct t10_pr_registration *pr_reg;
-
-		/*
-		 * Another I_T nexus of the holder's initiator.  DEF_PR_REG_ACTIVE
-		 * is shared by all of its sessions, so look for a registration
-		 * made through this one.
-		 */
-		pr_reg = core_scsi3_locate_pr_reg(cmd->se_dev, nacl, se_sess);
-		if (pr_reg) {
-			registered_nexus = 1;
-			core_scsi3_put_pr_reg(pr_reg);
-		}
-	} else {
-		struct se_dev_entry *se_deve;
-
-		rcu_read_lock();
-		se_deve = target_nacl_find_deve(nacl, cmd->orig_fe_lun);
-		if (se_deve)
-			registered_nexus = test_bit(DEF_PR_REG_ACTIVE,
-						    &se_deve->deve_flags);
-		rcu_read_unlock();
+	/*
+	 * DEF_PR_REG_ACTIVE is kept per se_dev_entry, which all sessions of
+	 * an initiator share, so it cannot tell whether this I_T nexus is
+	 * registered.  Look for a registration made through this session.
+	 */
+	pr_reg = core_scsi3_locate_pr_reg(cmd->se_dev, nacl, se_sess);
+	if (pr_reg) {
+		registered_nexus = 1;
+		core_scsi3_put_pr_reg(pr_reg);
 	}
 
 	switch (pr_reg_type) {
@@ -606,7 +593,6 @@ target_scsi3_pr_reservation_check(struct se_cmd *cmd)
 	struct se_device *dev = cmd->se_dev;
 	struct se_session *sess = cmd->se_sess;
 	u32 pr_reg_type;
-	bool isid_mismatch = false;
 
 	if (!dev->dev_pr_res_holder)
 		return 0;
@@ -618,16 +604,14 @@ target_scsi3_pr_reservation_check(struct se_cmd *cmd)
 
 	if (dev->dev_pr_res_holder->isid_present_at_reg) {
 		if (dev->dev_pr_res_holder->pr_reg_bin_isid !=
-		    sess->sess_bin_isid) {
-			isid_mismatch = true;
+		    sess->sess_bin_isid)
 			goto check_nonholder;
-		}
 	}
 
 	return 0;
 
 check_nonholder:
-	if (core_scsi3_pr_seq_non_holder(cmd, pr_reg_type, isid_mismatch))
+	if (core_scsi3_pr_seq_non_holder(cmd, pr_reg_type))
 		return TCM_RESERVATION_CONFLICT;
 	return 0;
 }
-- 
2.55.0

