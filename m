Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797920267;
	b=TugruC6VBDp7ocFsWebENTqwsrhwM+rHdc1NZYZDTvr789AMMLjSu8FajbkbtOnJhzXh
	 UujFAT8qgJT6hsKU+WWXfNpP5sHblnTCjv0dRe5eQyihQ+DP4UvRIQp8az8RX76zIbhFJ
	 b4yTCdxrAmsvWkFRj0wIJVugYAI5zzC6NlccKub1P1q+K3KZxKcCuzLlN1q5eHvNggv5e
	 ei+KHEq7a89rfvDQxIXkPlN7FvkjDxZT2A2AXgiJ3QDGb/ivakuevVxDtyf/YSl70eIJC
	 DVbAZs35RjXD4TlcMnjt7cez98RtN0M/JB/YMOz0+gbxRzNEvbP+7LXcgi6oAdexBcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=J3Px/Kwhqf0Rb4+1+2X2AeG43/AA0m6SndqDn30dS6s=;
	b=XT+zQp5DgNRDv5uPNIZVDVfC5aBg3FkON9+2hqAqWAMEFTZykY/+CEPpUZIx60TanxeJ
	 +M1+QUqSArS0U0mV3KFiIdUnK1+Cq92Zx5R02oM8IaJnshtarHcktMSR3Dppqc6PncVPl
	 VpJ8cq7cDAplu5sROElnxSf0XcmBbt4qr3ug7V6x7sqS9l7Ka27J6N5zGSd9R4owI53MO
	 XfUxEoyexP4h9KvopIZXkdoFiB48sjjCj3pNu3HPYX1WseNqH5uF1oRXmb8wd7uePLYG1
	 GxDLNj9NmltpT3kboYbxLsCCFuL/9v3xotkacSyWOm6BYASKeccGxix5sGe1LoI/bAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jlw4x3jL;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33DC8606A31A
	for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 06:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33DC8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jlw4x3jL
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f1d18fbb98so3323065ad.3
        for <target-devel@vger.kernel.org>; Mon, 21 Dec 2026 22:17:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797920266; x=1798525066; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=J3Px/Kwhqf0Rb4+1+2X2AeG43/AA0m6SndqDn30dS6s=;
        b=jlw4x3jLr+eFE74kViL+IO08ZGrY4LEIWiO1vShLGHGAsF5mJX9dhPxe3mvdPf4DxW
         1RM/okgmq3T8vtGQKt7LR/G8HXRoTWHB6RNqQP7ntn/ocLoVDPE/vOXKl1NDJZJwe7fx
         1HU31ydWl5xuKeGyHuuBKF7Kukc0Ki8bJHe9+7BcD8g2hM4osD4MBKArSQwr79aTG+/O
         0O99QmHHF4hNAydpdq7JE/l7VU84wJZZoiaV/BShDDAWcBgBB3rfUj2K/gY7BDFIochX
         k18ZB5JNG4MX3WSxRTuAfmgRvUzC1AtrXF5AaDdfTC5KuJDLvgDGnWIViZ0GHrGWT/yA
         qZPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797920266; x=1798525066;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J3Px/Kwhqf0Rb4+1+2X2AeG43/AA0m6SndqDn30dS6s=;
        b=k4HFc1NgkH18xuHIc0+ySl81jmiiLrmq1858k4yySBPvL1Tr1N6H6YvMy7uN0Ecdnv
         Z9dNRk4IXdosDQTS3+dQl5iMUtY1O0X2/vosCelDE/7GUeCmQBJtQmD/KR5OZPbAYQP+
         gOCKqSm17SbS4SWTo9uOjsP+JFxtXu+JxeLWcfhoDkzBtv4N2F6E4EupIgjWFfYp0ifJ
         B/m7tz3OZQbz/+u2ORXuYXVd/XwXglgWGNwWYhbAt6YP2gnT4QXn+0/3tHbVHyB1eGaQ
         PxHRNsBHNYieSSo4azPuuHagImSYGWiM5AtQZ8hvdKt3yL2uXXbivl4PS58gNmkEVz+X
         7Vfg==
X-Forwarded-Encrypted: i=1; AL+hErHGuDyEdc5fq+51peW+iwEcR5+KSL0p02R2VR2iHh/G9frZzcvNTZKkYf/bTAIYmx6TfGwoavSZOkg12EE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE25c2kwwA7+sv4d8ovKePUz29GB3azdd/wWRqi9SkZmCD9a6Ff
	m9h5qZ5llkxZoFf2Hz3ESvZXp61NiAETCqLRz8kx3trYL4g3uSrHaFXtichIXMNX+0M=
X-Gm-Gg: AZFdTZeVOJ7GhaUJV4mjhqcByl2f20/5Mde+OPFwcCWetndBVYy/7+reLaHQlL1BECQ
	XdYr930My6Pe7qQHjod2jVSENJABmK+wMrJe/WS297eVh++FNMfxcALDess2L+mVgv6qn8fAwnE
	I9PcMPNLKqlbklodsOofL6RmQ/n0RB8pkSgsWmRn/fPt+7BdXhXfax+0+vmYNAQSelUDUIWYv3u
	V5jJ9NQ7OV77atjxPSWD1KVLhsRwqdT14Ndww1e2uAwnVPft73qidzGbInoQQ12Kwyv1ojkfPde
	HZt2D2fV21aUkpQ1p82e/4oYpoUNRTB917d/P8OewGgmzQpN8yEtiDdzxGnNfrQFuZMx+Rd07XG
	MQVlNoOUbDDxFPKPMZ9zVk7GEXtZj/5+RclRTLs3bFLbHLuZFKOVOsFrRg1YgMNFXP5ZftGWXKt
	ibhBWN3FLUzRxMplGPUs/6CdrDJwplTARY4zhKMBOpybCrBmW8MV0PD74kjVZYxqaBpUVTB4kMv
	6ASpJFFXvCoGXzRnsOvrBjKI4GycxBv+bOFde3avjt2UxNlRsW0AKmo+LjScus36UBA0GtaM6FI
	pNAk8E3ENQWQWXvOQONaI2N9J8JcgoC2cYplTCOVWMdLfaM1lIqlaGE/kAisxjDSP1X26IvV1+u
	O3twJxEDCz7FNMLQp4A==
X-Received: by 2002:a17:902:c94d:b0:2f5:9f20:d408 with SMTP id d9443c01a7336-2f77157bd18mr9104225ad.0.1797920266447;
        Mon, 21 Dec 2026 22:17:46 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f752673088sm27778665ad.8.2026.12.21.22.17.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:17:46 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: sashiko-bot@kernel.org
Cc: Martin K. Petersen <mkp@kernel.org>, target-devel@vger.kernel.org, linux-scsi@vger.kernel.org
Subject: Re: [PATCH v2 1/2] scsi: target: core: Check the I_T nexus registration for non-holders
Date: Tue, 22 Dec 2026 03:17:11 -0300
Message-ID: <54e24d4d-2f7d-4e57-9c86-bd5c1beffe1d@gmail.com>
In-Reply-To: <sashiko-outbox-274565@kernel.org>
References: <2d7f0a3b-b11b-4787-aea3-b4aabdc0f495@gmail.com>  <362d9b46-7a57-41e6-baf8-d281479beced@gmail.com>  <f3fbb96c-199b-4a99-b57e-200455fb0078@gmail.com> <sashiko-outbox-274565@kernel.org>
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

On the two points:

> - [Medium] scsi: target: hot-path lock and O(N) scan in
>   core_scsi3_nexus_registered()

- The normal emulated-PR path already takes dev_reservation_lock for
  every command, with or without a reservation. The new lookup takes
  registration_lock inside it only for a non-holder under an active
  reservation, and only in the access-check branches that read the
  registration. That nesting already exists in
  core_scsi3_emulate_pro_preempt() and in the previous isid_mismatch
  path.
- The walk does lengthen the hold time. In the two-registration VM
  test in the cover letter it cost about 50 ns per command in
  target_check_reservation(); the IOPS runs did not resolve a
  difference. That figure is for that setup only.
- Registration still decides opcode-specific cases under every type
  (MODE SENSE and SECURITY PROTOCOL IN under Exclusive Access, PR OUT
  actions), so any further skipping has to keep those. Making the
  registration list RCU-safe is a broader change than this fix.

> - [Low] scsi: target: binary ISID collision in
>   core_scsi3_nexus_registered()

- Both cases (an empty ISID in a format 01b TransportID against a
  session with ISID 000000000000, and upper or mixed case ISIDs in APTPL
  metadata) are listed in the cover letter. The lookup agrees there with
  the binary compare that already identifies the holder, but it can
  differ from the text compare in __core_scsi3_locate_pr_reg(), as the
  review says.
- An empty ISID does not encode the six-byte ISID a format 01b
  TransportID carries. Rejecting it in
  iscsi_parse_pr_out_transport_id() is a separate patch, which I am
  preparing.

I can respin to drop more lookups from the generic tail of the access
check if that is preferred.
