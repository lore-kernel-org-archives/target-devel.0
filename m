Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983207;
	b=sAbPg3XuwKNacG+sYw0Ka+ypnaPrqs7luR8L+erdreBlfT1CUvZICxhKCpK4dj2e73e0
	 /dBd7f2jKkz5M3R4NWoibdbJC2iCeYXTbti6Aea/HoIg20A5HMVZnD+7AjnjibE2iHeYf
	 01oIIP4ahI+gijoDL2NJnpyO1DmPdH0qN66/rio83RLr6l11qWNMPeznaYPEbBeepCkkD
	 C4trpe4XSSJ4QuB8+lHaXrprz1xCQHlp9LDgfO8kiEkXxJYh+0B21pQnhy0pu7+MZ7VLH
	 JI+ezQfkGMf6xaDRNiNb1LnyviQrEzIlz625IyNn9UhncR+FHCM3u98zXeESVLcYBHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=jTkTZVyi1RFfnqTEQPkl7oDi5RaA7Lt7ORZYlw3fDGw=;
	b=EwAuu3SY/TLuo1g1d6099St6w8dXRDscsfIz6TvsI3OzZ0umgyiTH8EIz8T4JVf256RK
	 jm8/+YIPjj/yuoYtBkbT+xexTNayXljWBYiKkB6+MKRXMm95dIt59rUGSLxpHRkBLZsZc
	 uqC5smsksqBbB1Pg8w+pN2t6tL3r61y5cSKz7UwzvLmr5BJIg9Ne77mOdmIqfYFrI5ApS
	 inHM1lBNi+ihRCaA8mYngH1PSSJHa4xDP7bRl4Qrmm0oIvyYDdD+Z4q1si/VBHNBzUGaY
	 atnzFp5muchj6DopA1DabOhf88JMHw0OTaH3zbi2sUUaS+E5BykSOEz82mZi/Y0oScw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=drr1FQht;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DD8E606A33C
	for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 23:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DD8E606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=drr1FQht
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38ab58f2d41so3026350eec.0
        for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 15:46:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983206; x=1798588006; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jTkTZVyi1RFfnqTEQPkl7oDi5RaA7Lt7ORZYlw3fDGw=;
        b=drr1FQht2g1AG1MrdYTO4wrN9u4RnTkMkavMn1dMzyygn9gPj/AhHQgc7AbKKPXZCN
         6AyYq0jaN2AG+UHqLhE9BwnvdFpqIlhsd5ssKbAM5KGPKZCnoaswQcAHivq0ORd56RTx
         PnCdObZGMlqzovSfNS6IYv5QdbvKWoGWkuStbKaWO5E0Sk1mQybclRv0zmcc8b0x4auu
         ZrDNsr1C8U6TKv7yBJW6XqWPeKj21I/BuVVMJE7ZNBlse/NLB654zURjiIfvg+J8XM7F
         Aq93Fsd67oRj9okjRRcCrvamozWZ94zlhkBE1gM2BJEPADr5EdM7vGQmPby15PCZlWac
         /fgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983206; x=1798588006;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jTkTZVyi1RFfnqTEQPkl7oDi5RaA7Lt7ORZYlw3fDGw=;
        b=Tbwzt6ua6G5DFlk3CssZ8AOeUKcys+EO//gbyazVTF+R++grpjoY6iSdQRjpNiP9M4
         ONWqmurmKZLCxrzipaxL+hNxrqKpFVfjLziuOCtwwb4sYr0o/OttxG/80Lzr67TFGO+K
         iqruSN/xwEU5PgKswbIwEE6xklL7Hw+srt+K1MxtQ7RfxEe6GeXISLMIG2toNq3ngxy8
         xRyF2NLXyhhoSSuTzaNM/9r/n3ZuxjUOwGrMowjknwVGv0Qa5vif0lYrsTRU406yZ+0d
         K02EDFZkr7MeDZQU23Rwnl6s9goN5a8pqvmMbD/jz2GL1MXkpeSURq4t52k9qqkLy+Hk
         S1LQ==
X-Gm-Message-State: AB4q+uGoKZduHXX+YDbP7LeKvo8YnmH4wZAsro1EfSKHyaWVAZA4I+uH
	Z0s8U9a+tPrX/yb3kziyAf4h2dIQNMvdGF4sBaojsng+/jhCwEUYiKJy
X-Gm-Gg: AZFdTZecyJPbRWalo2ZcR+e+Bb3hI4F+xcu8xJobf7y+yyV2QI0trQLI1k4hTAFhimf
	OUwFEcbr1qKCzhJr249tIfq9Scj0P199i8ZMdkXJtWlxKjMV4IRjyT9dFeAyjxy9WtN/hlNtlYX
	0TIC8GKEHaqCvIAZUM5KAPAOT35VwJYIbtE6aDsMyM/crhMBNtnpKAkrzSlMbxhAQIKopDdq6+I
	t4SG6xKAfLBmxf8wuyHxcfPOVRhyXrA32ifQJ8UFnIy+vY7BaksAHxgRKTk3DOMGsWB+oTwrYm3
	pYA5b7Wp18Cl0+vrzzeIJAMmwl5cj/VJg7anM/G/vj5V1ITC2Z1ETd3TwO4ES2xxIELqbT6RzZV
	ctUKTfpTiBe+74fD3ROGa0rji5PlYJfv501Y2hglPdZfz/+eQlYUFbnBu27UnxCYkhzQMor6tHF
	ZC2NVIVFIpmowzbmDBoQodsAwMQQ7FuXwcIIrXxyPBnHkaFVwhmzZJJ2PGi2QpIptJMtun2DtFN
	97CiSbZIxkwfz0aX+Q/H752dfQ8XIt5z+shAIYOOEEczFdnydHdUEd1gnkfv97Zgy+CxhT6Ke8M
	C3mWaXpxkQuXU3pb1sNcAQhMQM3k7K1mDuoMJaB2rc4X+akhgf43Y6cL4Rg0D+3MA1VrOISnqcs
	MpR9qBf3uci+J8df8PA==
X-Received: by 2002:a05:693c:2211:10b0:36a:1f4f:3e9 with SMTP id 5a478bee46e88-38b2790ab01mr3540794eec.20.1797983206068;
        Tue, 22 Dec 2026 15:46:46 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm11322573eec.15.2026.12.22.15.46.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:46:45 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH 2/3] scsi: target: core: Release ALL_TG_PT registrations on SPEC_I_PT failure
Date: Tue, 22 Dec 2026 20:44:55 -0300
Message-ID: <71411351-4cc8-4a07-ba79-6e41575c569f@gmail.com>
In-Reply-To: <4f331d3b-273a-4320-8b5f-6a9071298826@gmail.com>
References: <4f331d3b-273a-4320-8b5f-6a9071298826@gmail.com>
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

For a SPEC_I_PT REGISTER with ALL_TG_PT=1, the registration of the I_T
nexus that received the command comes back from
__core_scsi3_alloc_registration() with a list of registrations for the
other target ports of the same initiator. Each of those holds a pr_kref
on its se_dev_entry and, for an explicit mapped LUN, a configfs
dependency on its se_lun_acl.

If core_scsi3_lunacl_depend_item() then fails for the receiving I_T
nexus, core_scsi3_decode_spec_i_port() drops the pr_kref of the main
registration and frees it, but leaks the registrations on its
pr_reg_atp_list together with their references. The mapped LUNs of the
initiator on the other ports can then no longer be removed: rmdir of
the lun_acl fails with -EBUSY, and target_core_mod cannot be unloaded.

Release the ALL_TG_PT registrations the same way as the error path at
the end of the function does.

Fixes: f32ba612ef0f ("scsi: target: Fix crash during SPEC_I_PT handling")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_pr.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 1b2d100c7c..40b919e78e 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -1556,6 +1556,13 @@ core_scsi3_decode_spec_i_port(
 
 	if (core_scsi3_lunacl_depend_item(local_pr_reg->pr_reg_deve)) {
 		kfree(tidh_new);
+		list_for_each_entry_safe(pr_reg_tmp, pr_reg_tmp_safe,
+					 &local_pr_reg->pr_reg_atp_list,
+					 pr_reg_atp_mem_list) {
+			list_del(&pr_reg_tmp->pr_reg_atp_mem_list);
+			core_scsi3_lunacl_undepend_item(pr_reg_tmp->pr_reg_deve);
+			kmem_cache_free(t10_pr_reg_cache, pr_reg_tmp);
+		}
 		kref_put(&local_pr_reg->pr_reg_deve->pr_kref,
 			 target_pr_kref_release);
 		kmem_cache_free(t10_pr_reg_cache, local_pr_reg);
-- 
2.55.0

