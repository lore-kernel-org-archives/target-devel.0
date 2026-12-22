Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923257;
	b=IzqOeIFXDmX0jALZQk8Gs7/8bAtl1IB0zRNXtSx4aexEX8dYeS1DYaqQmu0sGOj0afbm
	 Fi06JPecczIata68F8Zj48H6LmiP+YIsozDXhHSS7x+jp+MTTiTQG7k+CTMQ10Fc0H8DF
	 Y11BjBEwbJqyCaFTu65C+kebjXzFvdwsZt8sgLycsMdwmkXk7RInELiM5+fijQbEC9U/m
	 cgKBx72WMr4qKdYdZLQV7T+LGgSfa5swKG7i5q8ljCmzIxE8JMhRkW+xI+LtCEM1kDmzO
	 MI+wXwVP4UfCHvXUwQtgu9WCMtnqVESkwYq7A92d6HQ9xaIMzEtUYRx/CV2IXsqnG3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=6lb8ijaEUgbPRpkR5iv/nuj9djc5WvwAO4mWlCFozQw=;
	b=V8rdvUeqS3jwyF7H6u7PjkjQ+AZXwUeOOvfX6UA1LHFwbxTBHdT08Z8lEepKKWQ/Z5mI
	 FJ9Y8eg7tUn4RsnlP/J7hMxjzu+5QqrGH3Ixqu/cjWTM5RqLYrf/+LhAu7Mx9w9lBlL2T
	 x9Iv0JP35QhKP3WpEGKSGqg2svzUxugB5v6EhoR4nH1ZEvgB3NXOEi4OAFN/tUvuzRc3t
	 /CAoHf6qvKSRRyN7qlEhRZ9O1ntq11wkgdzh6Ae72af9UaIQE4etL8zhTrNmZA95Ki1pb
	 XfU2mVSCqWwshj+cMmbsJu8qM+MNzQkv8pL9MeigZWuy292hAyA23UP4xUCJR/7HcDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rl9Dot6/";
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11C64606A31A
	for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 07:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11C64606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rl9Dot6/
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so331683b3a.0
        for <target-devel@vger.kernel.org>; Mon, 21 Dec 2026 23:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797923256; x=1798528056; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6lb8ijaEUgbPRpkR5iv/nuj9djc5WvwAO4mWlCFozQw=;
        b=rl9Dot6/QYbkF4pyiPHQDCg2f3qUrCMn4YYtDwKBmXO22Gx2YFR/VsKdvA/lXt5ncg
         UdAMk/JgB/pgp3AWYsd8oslmlwNLFGyr/6V3xGEgycZA7LO/5nHPc0yDhpbGcp0yONGM
         /delG+a5T+X10BNuv/Vv8kIAbiJWf9VB46lCFYBPj4WiMKWjNVaX2JJ6957nXwKZWuXS
         bb9EqRRHoEAlFbcAJzcb/esxjlSLhtCTKDI6CWa2kcmQv/TXsEmlcTaRp1cBGJRGj0qS
         IlmzZLnnwutSBZJ1izhwfEFM04vjWv+riSITi1yFZ12pUDdaSTz2/jlRjOig/C2KB/Xx
         3hJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797923256; x=1798528056;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6lb8ijaEUgbPRpkR5iv/nuj9djc5WvwAO4mWlCFozQw=;
        b=110IBgFvAMy5v8iJK4rjrzIw0trVCcgwBHwYartgrPU6eSVUIHfL9yuH52UknoTL0h
         gpKtMBcs5K62JseQRTIPZV9+N7W4rIBTfSs+VhN/osqwlKKIzt5ocWq+VkiAytrZe3xg
         KeihYOwpphSAVZ9dPuhp/rttAcYL6DfzLsGfTh9Ibx42Kib7AQUZpuE0CN5xUXC7wT6s
         b/O8l7OWWSEJ353Q/uuPrP1T6pNUtld/92/ymGObrd/yQQ3MPledz88GH7yciiev36JZ
         YFqbXpb/AIIOV2Thbv+bNujLparlDhaZMmszBy9vsQL5m48KTtKIS7WqeeABMGPDD1nr
         hBRQ==
X-Gm-Message-State: AB4q+uEOs4BOOZRVeiLrqxhyoBb5u0ejFgZ2Tz4ge/O+CsqQwaCSrye3
	MBgSuCROgkNnf6lDzrjhFmc6NoZRH2zLH18+IDIprfBhZ6NEBUDjRK/4v6jJhccmnEo=
X-Gm-Gg: AZFdTZdZz6C3SZVPR5UMfiJAbLPzT+k8qpgg4/dDIA+U8o3Gqq7cZL+6pdjyMUWCR76
	t3f5JWP4ddiPdg4oRQnRI/BySXkt41F7Zbhsj2nPHYL1Ui3nba49BY+3XprseFsC1olkHTlhKj1
	segUmxkN7ijJt4J6vuTN2BhamY6D1WjlzfUWYSgJNcnrbrrDoWva+Kq/Gxhu/4cvD6RNq3JrjJu
	GkQwbmvZrKgfG1hlMpF64YgphOegjnLuRgYbSH9XmbLCWeRDAP6EBOf57H8/yBxQY0dtbbX2OIq
	1XUdlRIWNVtAqlDy9Dn75IlmSQnV9V4jJfQtGqnwspID0Fq4y9hA7LQ7Krm4IyUPKXEL6kJL0qS
	VkvGzmjk4RV60xKae6Z5YBvPsTelRvWOa7eIHqpn5U6unzPgmXfBnrtglMWIyVTTCCuRrjvKqy3
	VfL2QT6tSc9UgjdZz4N9JnYbzl29Jx3zAo8AcBQ5T3l3CMnTcQlQZTxUvhjs4W15eboDyUNsvrB
	tZ7vJy2fwS3PSansh5hzRUy/bc0nIPYV+B7vbvh5epw1/vx/S0D/dsqAO2D7WWFyDkrTOtU+xd5
	eUxoohDaDOfe8BnEtBKJMUKS8iVMsiBbEnKV1kEOvDuAH6kTI9tYlhiFP0WceAL6aTyY0oB5njv
	Y0PoobUDksfO3e1iThyo=
X-Received: by 2002:a05:6a00:92a7:b0:8e9:cfd7:adb6 with SMTP id d2e1a72fcca58-8f274e39953mr1045675b3a.54.1797923256458;
        Mon, 21 Dec 2026 23:07:36 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462529bbsm7482483b3a.23.2026.12.21.23.07.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:07:36 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] scsi: target: core: Reject malformed ISIDs in iSCSI TransportIDs
Date: Tue, 22 Dec 2026 04:06:42 -0300
Message-ID: <709c8c0b-cb8e-4a42-8246-2d1f8a9681a1@gmail.com>
In-Reply-To: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com>
References: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com>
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
PARAMETER LIST as for the other malformed TransportIDs. Registrations
restored from APTPL metadata do not go through this parser and are not
affected.

Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_fabric_lib.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/target/target_core_fabric_lib.c b/drivers/target/target_core_fabric_lib.c
index ccfeba6451..150832cb7a 100644
--- a/drivers/target/target_core_fabric_lib.c
+++ b/drivers/target/target_core_fabric_lib.c
@@ -299,6 +299,7 @@ static bool iscsi_parse_pr_out_transport_id(
 	u32 tid_len;
 	int i;
 	u8 format_code;
+	u8 isid[6];
 
 	/*
 	 * The 4-byte iSCSI TransportID header (FORMAT CODE + 2-byte ADDITIONAL
@@ -373,13 +374,17 @@ static bool iscsi_parse_pr_out_transport_id(
 		}
 		/*
 		 * The registration code reads the ISID as a C string, so
-		 * require a NUL inside the rest of the descriptor.  Keep the
-		 * existing minimum of 8 bytes after the separator: a valid
-		 * ISID is twelve hex digits, and target_isid_to_bin() falls
-		 * back to the first eight characters of anything else.
+		 * require a NUL inside the rest of the descriptor.  The ISID
+		 * is six bytes (RFC 7143) carried as the twelve hex digits of
+		 * its value.  Reject anything else, an empty ISID included:
+		 * it would be registered with isid_present_at_reg set and a
+		 * binary ISID that target_isid_to_bin() makes up from the
+		 * text (zero for an empty one).
 		 */
-		if (buf + tid_len - p < 8 || !memchr(p, '\0', buf + tid_len - p)) {
-			pr_err("Incomplete or unterminated ISID in iSCSI Initiator port TransportID\n");
+		if (!memchr(p, '\0', buf + tid_len - p) ||
+		    strlen(p) != 2 * sizeof(isid) ||
+		    hex2bin(isid, p, sizeof(isid))) {
+			pr_err("Malformed ISID in iSCSI Initiator port TransportID\n");
 			return false;
 		}
 		*port_nexus_ptr = p;
-- 
2.55.0

