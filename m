Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983204;
	b=I204C+QJ/l/1JYSgTYEyVU6iGoj0DEpXGmYF+xZLEtmarWNO55HPcmWVLIeRo9xFDqYt
	 EyZjTXLCt6NxSrKIe7yM7FwTUxxkifONAt5K5cyvrP6E3OWLGVqbkd+xW5E1BptNpusAD
	 6ZK9CEPMdRdN3+JyEfqRjGe3MGiVFCxDDRlQLWYp3l338D0IgSNmwEKO1PfzFPX0JZej4
	 sPJDgLlHPrO1fQXHEu3wyjYW1WQenUZn1Hv4P/WTRS7UNaCx2ACIx1s9BxS1JyPEI5dK2
	 4P5YZte37m9gAYpzQssT2d6YceZVxrSGrxYZrq80uZOOTWXlEZ550EkzWL834E5rFFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=eg3FgpiO0mnodh7Q/jsfHwukmq9O5wbOYH7/OrIg4eo=;
	b=UhsG0tYiFYUoX9zvY8/uH+XiJfuNxZ2pI0XERGls67K9dUMK2PLVaqNmaCn6XE5QgGQ4
	 L4jg+R91frMNYg7x5wegUyV4X60lVb3jASsb1zOG97Vfps77AEd0xIeZuVl6taQAvKdxA
	 1O/CtAXvKJj8YlvK5/u4MPHjM01m0WhQ5l1St3BUAeM56dO7IovUmOrJdgRaLs+7UEdLQ
	 z35i2UnTZln0cB1HD4ysC91qtpU8SlJfezFrNU36UE2dIHGc7dQ8OUb+0pRG1vjq2f+OH
	 ZTtrkVNvlFqr1xrAJEbFFxMXiooqIxWM3Jf55UUo+ECKbZKFinXB6w418igcR9tR/1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jWyLGXJr;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62131606A333
	for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 23:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62131606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jWyLGXJr
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38ab8092b33so2123528eec.1
        for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 15:46:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983203; x=1798588003; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eg3FgpiO0mnodh7Q/jsfHwukmq9O5wbOYH7/OrIg4eo=;
        b=jWyLGXJrX2bJrJpQTHLZ7kRtt/rZaeRINEzEm6/igI8QppSq3yjhU7D9X8wpd7ycNb
         Eoqdn7OeL5TycxCQ4EH36qDHKlLDiFj4Wqlp/Q9DLfdAFjeitJSWYTELkJ2ZJu6gG81r
         WptjGGluiXdy7rcELNE+8xOXJbWlxvqq1rmHInwdaGFu8sIXNk2Mv3usJXR6xqmb0e0q
         iK/CFzcj3V3aT1c3go70U48nwJhion2zAblUWoGsX9FbYvYQ8vN0V8IVzRK7iUMK8d5n
         MPMQGq2rUWmdRBKebP3MLO9iXpFOo3LR7CtvVPqW9Y2czMeJD+qIPD1syelx1wk2ivw9
         1kmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983203; x=1798588003;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eg3FgpiO0mnodh7Q/jsfHwukmq9O5wbOYH7/OrIg4eo=;
        b=EPIvgnOwqqE0Kg1hciqekv34LtUAyJeb6u4Q+3Aqmp5pfIGr2KYfkqzv0az4n7qDtv
         NJ+/hlhaOW3kYgCjQU0aaz9X5dsMsBKxYUwFh7b1Vv7TdZSB0h4BjkX6RM33mxz5x0k8
         e8qsnD1uwi6lq50fb33pZv6xnfzsleKgSV/YZ5pDD32uzrpx0o+DhgizM71sdleJYuVQ
         CCfHE6FCUaHwb5nEN3ETldVWmHU0zY+RBXkKe/unlHE88bGcjtkJX4aej92oGjSimD31
         N+M/iRafssNAU7dNOen/EX4KzRVZ1RP3zDG0SOSiwiVzsEMbAbtkxJSv7gcbhdnS93VE
         awdw==
X-Gm-Message-State: AB4q+uHLi5vR8v+WtbYmNZGCXsd7QKEQOb2xLGQEutr37WfhfLwf2qtT
	IkwpV7OXBZ3QCgcTdjplzCYPBcbapux6RNSV9nYoRE/CbAtnZNKYZqxnnf+EsY8K7S9YOg==
X-Gm-Gg: AZFdTZcq5wBP81locH8Nj7cYuYZW4V3pKFsHHzqNAeOoO9owZWlzyxw4KwulM9msXoz
	LyLGO0jUp+B+uz28wShi1o3LiSaFKyHvBwmlvK7Xfe9gkWe4pNNMDulJqNGE0zCkJE7cHDuqhiQ
	D9OQdQh8bDHwoqJUqM6GXdsIpy5Akh1gYTTqv5kmrlUGI2fRDnuWuNOxCDoGsaBC+B1ADrF5+Jm
	7UWPBWXFordlb9jAcovyZDr5/ItekEzJRScAl+JbcUSUFKI0KxDK0AKS1Tqck1CD9StzKbl0gvN
	AScIqCf4MmHT6HRr6qV76QUrVCY4ARueJWvXtBjyr7oEBEhZyDpR5MoJfsNijYIMhz0PumD6DSd
	eEwaNVii399z/H8D73UMyA5hdOKr6mOomil4bDX5OfY7VnUbuf8fWJEOkUwY++j9ssKsUhgLbhp
	KD2nmVl7oO0B+9DLgR72onxjlaCWXVMsMkpp+vOybJwETZmb9qL78vgWUW+TisgY4jAIev4Vc4V
	HIjeOPfliDV0vlbqXgXGugT/ymhi6fY2KYca6nXAfoJwPKNp+kw6TL5bRMB4W93yPujjLr1D86X
	oYcdkjb/xSKeGiJxSQ1pdGWUGDDFivA+vUOiZKaYMgLJDArK0Bm0+EIF7LAhIZX3g6uaOL/dbEG
	asv2TImAGHEwoapadFJg=
X-Received: by 2002:a05:7022:b149:20b0:1c8:99ea:9d02 with SMTP id a92af1059eb24-1c9b76f8f9fmr3346552c88.10.1797983202355;
        Tue, 22 Dec 2026 15:46:42 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm35176367c88.9.2026.12.22.15.46.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:46:42 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH 1/3] scsi: target: core: Fix pr_kref leak on ALL_TG_PT registration failure
Date: Tue, 22 Dec 2026 20:44:54 -0300
Message-ID: <f859568c-c236-41ce-ac11-6581c2c2add9@gmail.com>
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

When __core_scsi3_alloc_registration() is called without a se_dev_entry,
__core_scsi3_do_alloc_registration() looks up the entry of the I_T nexus
that received the command and takes a pr_kref on it. That reference is
normally dropped by __core_scsi3_add_registration().

With ALL_TG_PT=1 the function then allocates a registration for every
other target port where the same initiator has the device mapped. If
one of those allocations or configfs dependencies fails, the error path
releases the registrations already allocated for the other ports and
frees the main registration, but does not drop the pr_kref taken for it.
Removing that mapped LUN then blocks forever in
core_disable_device_list_for_node() waiting for pr_comp.

A REGISTER or REGISTER AND IGNORE EXISTING KEY with ALL_TG_PT=1, and a
SPEC_I_PT REGISTER with ALL_TG_PT=1 for its own I_T nexus, reach this
path with a NULL se_dev_entry. The other callers pass in an entry they
hold a reference on and drop it themselves on failure.

Drop the reference in the error path when it was taken by
__core_scsi3_do_alloc_registration().

Fixes: 3ccd6e83df8a ("target: Fix PR registration + APTPL RCU conversion regression")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_pr.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 059ba8a452..1b2d100c7c 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -854,6 +854,12 @@ static struct t10_pr_registration *__core_scsi3_alloc_registration(
 		core_scsi3_lunacl_undepend_item(pr_reg_tmp->pr_reg_deve);
 		kmem_cache_free(t10_pr_reg_cache, pr_reg_tmp);
 	}
+	/*
+	 * Drop the pr_kref taken by __core_scsi3_do_alloc_registration(). A
+	 * caller that passed in @deve drops its own reference.
+	 */
+	if (!deve)
+		kref_put(&pr_reg->pr_reg_deve->pr_kref, target_pr_kref_release);
 	kmem_cache_free(t10_pr_reg_cache, pr_reg);
 	return NULL;
 }
-- 
2.55.0

