Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129258;
	b=2xZ5+md8uzUoONlapNtm5dTQVi7ZVLu+loAmvM9A3N32sa5M4Ng4xTR1OBZSMZs3JeSG
	 Nm1aY8em2Bgr+kBNmifyEl17akCeorb8bkOy1ihNBdwzSSSZS+fSogKFwL5nAXiMlb+uY
	 XIA3ORYoqLl48ec4TgXfukAT8Wf9uVQSD8xa9n32zA+v9xWfCBHY8M08wo6ElCmakhndU
	 +ythKG9auOxXLS2OCxruOKjRJLfJCOmEZhtb23znCDkIAyfp/N/pUDkR8x6f4tlHVE30A
	 BlcMv7eisJ+hF0P3ql3/1kz7RzLQNsujxLlH6juPTLs7SqeF6pvlDciiQSKcwaP8O/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qOGhdsRka6bPXlvqcSgSBXRiNUgpKH7dFbPLW3bFvJA=;
	b=jT17teOW5RgmHrt4zdtlstaogKPetJ+oazVuorpNGxb6Bj0HCTA22LZGH50U4cKTdW05
	 057eb+GRyyKM3ZYlnVkkteVaugGIfg1snRBUAYew87hinYCRUhqY3i8cTHxu+vxVkt+Es
	 Yv2evJIuvDgWVTo/tOQP+q6kQ+25qk+yVIGQRdcCMlGGg/JV2yjysordgTnr9jOzGcKy0
	 DWfm4aIXagbGvRhaqM7zBzw0QtKvS9tCTbBE6DrUWdNm2yrKZitJ8iYygwQkEZVhKZUnx
	 pvV8KtA9TYEwE8ged3DZOgEnaVc1z6uCc61Jhvnv8MLRsZp9F9ol561AafTIZYWRFKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TxmoyCWF;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E9A606A32E
	for <target-devel@vger.kernel.org>; Sun, 13 Dec 2026 02:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5E9A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TxmoyCWF
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55eba406428so3036331cf.0
        for <target-devel@vger.kernel.org>; Sat, 12 Dec 2026 18:34:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797129257; x=1797734057; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qOGhdsRka6bPXlvqcSgSBXRiNUgpKH7dFbPLW3bFvJA=;
        b=TxmoyCWFbaBQYluKYv8g3iOKYsrr4yfB4K9natWTPXw0s1FLEKVMHanj/2vj6HGX2Q
         1XKCYrqaI9qhDg83x2KA/Q5+UrtyI5gUsBHQJ4OZLs2Slt/8y6XQpFUuaaVoBusIn1az
         Dx0as9hbi2/X6OcEKXthNjwcDqkxT8fod2CR7BUb93ZA3mnYGPz5/Hqeq54vWFnf01Vq
         Gbeklfg/TPRY3UdcnKnTEMF/lEzIIqr6Wov1tzENDMoF/MvHXKkvh8C5QcA+oSfwkoQN
         4E//7Q5NXTrcnckvcX8gPgH7PfAd9tjJJsUQ9EN5lOJ+CJ1G4nffw/hWzlo7cPrfccbc
         Hheg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797129257; x=1797734057;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qOGhdsRka6bPXlvqcSgSBXRiNUgpKH7dFbPLW3bFvJA=;
        b=EwufVA/UCyHUOUbKi4TcG+d+0MP2Ovzg2pJA8ykHS0WEJWl9s6zDPUJbQcNxvyhutL
         vmwzUr0CeHytTfZ/iPNt1fNxARxFkJIXowUUCzeosy+/cojzDnpvfuWOuEdyL9ki8fiU
         U8PDjOYpWW50tD6V+ue+hMjGLFRnDTpLAPiintaaoTakB6kSSXN55UoUFSGuyCAq0Sro
         6UbIlN1VxEMWiAHW0CnfnLLTCX98SL+8h+VFghR3e+CQrg5YJDlWJw7Ld2K7s3e5MnA5
         ZZGxVxLn/QFPwL0gjn62a5TTeGXWQAhM0mCKRa/bOFHVZTUvsBRwkl5p73GVAmdWwtzh
         OO0Q==
X-Gm-Message-State: APuU4Z9udzAS26GUVTqcrMI4gOt5xJLh2O2gom1q3371oxplnulmdIiL
	ztO2em9ahSH+VvPQr79li9+JBE+sj6mgNwH6xTfhnbG62n/IrxfKiyWfef7uU4Bo5NQ=
X-Gm-Gg: AZFdTZdUUz6O5xKjv79EGxscXwSDJpT67OOMVEnVR+XrX2FnA6Wx05ItEDfmB7vppXU
	SgvnKOz1Aclzhb3VmbyUJ8Vq5teXm69I8kqO+PFE9RvnnKcKPq2g/R4FHhZtnwdqKfQkiWYTOVm
	b/2pjS5syeATo/MvJy0U+7JY1dhzjwyeNBxXQCL67l1667HE7w+ywjVH6AGYLGUyX7dZw4J+aeN
	cqrKQ1Yj5pK4BP5hbbxIPDTv0XB/AKu3V2eL0AN+tEMiTuOy2b2F3THy4D7aYyAhTLnb+Qv2dRa
	l1B96owhNT5ws8dIxZjeyaIkyImDHqLo5jFH22uQyhYvCzOZhUDDjzQyl2LmcHuJLIdaLuuEh5G
	dgD2Rn8RmUrfHIV/jHAgaBfXageV+sabgBstIOv/yUO/K+9yGptw/ZGcEo3VDkz3YbYf1Qd7Ubq
	BnAgAy3Q4DUjniymm6QjLwomhu+RRWsvkijH6XXzXlzTFxCo0uNH6QgRT93zwxb1TIhCZGZVLFc
	kYCN48NsalXPXHdqkJdn9mgfNf0VbpGcvtAI/dsxS4KnPwEH9OAjPnPyLwMG3F+plsRnEoFGLSv
	z6BmSGDee6XNg7Je6Q1tNtam1D0LWmS8M6KmVJVSp1cRkFcWBIoOXqP+FFR08+VlXSTlYVcHxjf
	H2Q==
X-Received: by 2002:ac8:5a4b:0:b0:55e:ee19:b2b8 with SMTP id d75a77b69052e-55eee19b5f6mr15288251cf.26.1797129256968;
        Sat, 12 Dec 2026 18:34:16 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:296d:bead:b9ad:301b])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd28d1fsm4684791cf.9.2026.12.12.18.34.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 18:34:16 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K . Petersen" <mkp@kernel.org>
Cc: target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 7.5/scsi-staging] scsi: target: core: Reject SPEC_I_PT REGISTER of a registered nexus
Date: Sat, 12 Dec 2026 21:34:15 -0500
Message-ID: <20261213023415.86861-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

core_scsi3_decode_spec_i_port() skips a TransportID if its I_T nexus is
already registered, so PR OUT REGISTER with SPEC_I_PT succeeds and
registers the requesting nexus. T10 proposal 08-025r4 requires the
command to fail with CHECK CONDITION (ILLEGAL REQUEST, INVALID FIELD IN
PARAMETER LIST) in this case. Return TCM_INVALID_PARAMETER_LIST instead
of skipping the TransportID. The status of that command changes from
GOOD to CHECK CONDITION.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on 368c8aaaef5e in arm64 QEMU with KASAN: the REGISTER returned
GOOD and added a key before the fix, CHECK CONDITION and no key after.
A reproducer is available on request.

 drivers/target/target_core_pr.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 7b0a32876610..996397482aad 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -1731,7 +1731,7 @@ core_scsi3_decode_spec_i_port(
 			dest_node_acl->initiatorname, dest_se_deve->mapped_lun);
 
 		/*
-		 * Skip any TransportIDs that already have a registration for
+		 * Reject any TransportIDs that already have a registration for
 		 * this target port.
 		 */
 		pr_reg_e = __core_scsi3_locate_pr_reg(dev, dest_node_acl,
@@ -1741,10 +1741,8 @@ core_scsi3_decode_spec_i_port(
 			core_scsi3_lunacl_undepend_item(dest_se_deve);
 			core_scsi3_nodeacl_undepend_item(dest_node_acl);
 			core_scsi3_tpg_undepend_item(dest_tpg);
-			ptr += tid_len;
-			tpdl -= tid_len;
-			tid_len = 0;
-			continue;
+			ret = TCM_INVALID_PARAMETER_LIST;
+			goto out_unmap;
 		}
 		/*
 		 * Allocate a struct pr_transport_id_holder and setup
-- 
2.53.0

