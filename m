Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363271;
	b=hSsaZehyOlQKjVwonm8Iv4yql2uTMsKKQn+m6BXp8TBcyNeme+bVQmSMomwZ0+K5ik9u
	 I1PQiYkMYXRMRpe4rOVocBkvxcWog05SGESA/JdfK396WAs6Tciud0RMpcMXo19joMzpv
	 TMXgyKDCo1G4vCQ4bGxX/GTYFjacww/fDAnFQXNBJEHSCoNbOEzP8rz/e0AlP/+mX47NP
	 naHhcj1WXnhO0RapYoIJUYE6UvfvM0ETMSUmOzmI9n1nlMAfgauiK/Hg5rysnKp14UXtk
	 eLjGYLcZBUi/+ctjTosg/M57S6Z0tdFRStUCBeK1BEFo8aQs8V31Q1f9QfvLGyG2gHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=07JnPhaIV9EA54qyRY4RkRKLb1+jDSQbz3+Pj7vOsxk=;
	b=5NdzAm8somyoXDDDuYCmzmeCuoD1AVAvPnhDjWIPzzz6vzp2Iq2l/GUaHPdutnrKpCX1
	 weJmKgQ2wNkCUr4AQ1oYkZPQfVgqkGuathjZvWfoPFCH9vB3a7BHVeieWnpGHCiWMqfq/
	 6XZ7mRZnIPfMql93bo6ASoNoZ+oGHR9U6bwau0/3RpUTaWvGR0AuLLrds85PhBmrwaWsD
	 HwpKaLUU+waHtr9McbiPARfExXO2vPym3Yd8+IG/41pH/M+sGY9SWPhPxVd4YA4FGZvjq
	 jAI0aIZBW59HeFuvEpWEUIL2c3LPNTb98Lm4N27Xu7M6itj2FUiN739JT8VseqkOkBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gQUJbcNX;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2CB4606A322
	for <target-devel@vger.kernel.org>; Fri,  4 Dec 2026 05:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2CB4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gQUJbcNX
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-9496317b730so61608385a.1
        for <target-devel@vger.kernel.org>; Thu, 03 Dec 2026 21:47:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796363270; x=1796968070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=07JnPhaIV9EA54qyRY4RkRKLb1+jDSQbz3+Pj7vOsxk=;
        b=gQUJbcNXdsxMzKvb7sQYONbfAJXky+BHwaTXjip9VZhWGgeSpcV+e+tPCF+gI8tFh6
         RciXcycVgk6eI8OxFY+F7mby24gGSE5pbVpFtdExE2/htri7+8W8ib5t/Xvf9H00ql0R
         pMlhkEXinUzO8TJGOtWaNRynA24yLgWlqbgsngFtdb+nFyXs87x9jyCbmaPtC4lJ76QD
         PPIPKFazOK0M4DvKfEphAtE03fJ7fT2i+aN2NVg/aTF8CBER4rCyZmmVQQB2qPQTppU5
         Bh7OpWn5cLDBmsunuWrDKsFL+zFaJMt4ndOs2vZASmmro4SQ3qVnbipF4xYXMMmIBI9+
         Wyyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363270; x=1796968070;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=07JnPhaIV9EA54qyRY4RkRKLb1+jDSQbz3+Pj7vOsxk=;
        b=lN8KGKSiOrkZ29Dg7Kh5HKnL17rqqWg19IIKPjbm0/uAM1Jn/tFX4QIBteQl21NkPD
         QBRNrZm47aF0RuK7RFzsEFqPykoCeSq9RGyHwk0xm7QWR9TpQVsseaU1EbvX3Gikt6Fb
         Rvx77+VkDVRxXKzEUrECoDoHMZm8W+m02XVQBLp6q5hB98VkT8ESQV0NQDE89UDUyh9W
         nxiKGlbnc4WUFiVWxmR73QOz8wH9gXWWFB11ip4w1eaAtDRVwaYeXip0hvDc7aM3xeoh
         7jNK+t0yJS5SzM6oKFvYxpyZuBkZth7h5leX6ucI5g5Lq/BP1gyEeoNDUb46T9s7VCsr
         hDMQ==
X-Forwarded-Encrypted: i=1; AL+hErFGjpM608YWD3ZzSMG7uq0RXr8qaQ5fFAGGZA/GqHQ+q+6U+VTYaOcFiijIoX9VgmbLZqdcGTdP5ovjBpw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+vydtswu8SGWAszFyt/OuVYYDwMbauXqPL45gxwoqS9dfzodhJ
	7hjQ2THgUsWEqIkTY46ni2j/n3OujoARLdNMKpYiFan7bCgkYmPGPwGRi1b9pKxkTAjLU13T3wD
	IEWCPh3g=
X-Gm-Gg: AZFdTZfeY1z7f1m6dpUYXVSWTLJAZQ8SOrt+5GT1+24jXj66LX2lVjYG6KbsZkKCvvs
	aN6SJuFtA4b9BmkHcEATNtC8NQ3DxBMQUuHqE0zG0NnnJYz1No7pbSF2z1jpSY8Y8HXqx1Af3BU
	+lrfVKjRJtw1UXVASr7wYgnYfn00TKj1ylgX6Ko50NPsaer9b9E5v1LwJmTR9ujuFTfwwViCa+K
	jKlMFmQZyTNwxb0yROAwwHwoUpC9SXTjq3E17l3Cg624zW6nl+i0AeD5cYuGybBLGqwXN8iL0zj
	4B7d/Ey7vsy4kVnrGqhgc/idd7UhLe4z/ohy/WwjBEI8iluAzGeUXoKN6V9rgl3aqzkcVD9rEjZ
	hswq5oLLDHkfq878nL4MNHPxsaUIwks9kJSGQ1vt+oYNXO7TT9Pjf4Cdw5KT2WplA98N7n8gXUg
	XSMNzWEIGcXXKt/0ucGRJpnTmuN0y1oIEEuM8g0n27wa9YWoaEpf/pux0nCFT+lFX/gQzsowSVX
	Isz2geirr8/uGAKWieomB/9x6cTOORHNHzeRf+W4ixrcpsmndveAQeU1NTyoCMqnFA9mmSCBPDm
	3AWKwT8KCjYzv2fjLZqn22P8Qz6VXaUs+jrIm7kVEaNhBlOKGLENHqpW+rOXZLHWbk1PisFrTc4
	=
X-Received: by 2002:a05:620a:2714:b0:949:5fa1:4e5d with SMTP id af79cd13be357-94a82f119afmr138289485a.64.1796363269657;
        Thu, 03 Dec 2026 21:47:49 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:62:766c:1c4a:276e])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05627a5sm14788926d6.10.2026.12.03.21.47.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 21:47:49 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Ziheng Wei <zihengw03@163.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v3 scsi-fixes 0/3] scsi: target: iscsi: SNACK Reject and range fixes
Date: Fri,  4 Dec 2026 00:47:45 -0500
Message-ID: <20261204054748.45560-1-bugs@stellman-greene.com>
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

Patch 1 stops the Data and R2T SNACK handlers from rejecting the live
SCSI command and keeps the connection up. Patch 2 checks those ranges
without u32 wrap. Patch 3 limits Status SNACKs to StatSNs that were
sent and not yet acknowledged.

The series applies to Linux 7.4-rc5 after this two-patch series:
https://lore.kernel.org/r/20261202164950.49838-1-bugs@stellman-greene.com

Ziheng Wei's patch also holds cmd_lock while queueing in
iscsit_handle_status_snack(), so it overlaps with 3/3:
https://lore.kernel.org/all/20261130103511.1384218-1-zihengw03@163.com/

v3: 1/3 allocates keep-connection Rejects without sleeping, after the
Sashiko review of v2; 2/3 and 3/3 are unchanged.
v2: https://lore.kernel.org/r/20261202165734.51018-1-bugs@stellman-greene.com
v1: https://lore.kernel.org/r/20261130062812.56660-1-bugs@stellman-greene.com

Andrew Stellman (3):
  scsi: target: iscsi: Don't drop live command refs on SNACK Reject
  scsi: target: iscsi: Check Data and R2T SNACK ranges without wrap
  scsi: target: iscsi: Bound Status SNACKs to unacknowledged StatSNs

 drivers/target/iscsi/iscsi_target.c      | 27 +++++++---
 drivers/target/iscsi/iscsi_target.h      |  2 +
 drivers/target/iscsi/iscsi_target_erl1.c | 74 +++++++++++++-----------
 drivers/target/iscsi/iscsi_target_erl1.h |  5 +-
 drivers/target/iscsi/iscsi_target_nego.c |  2 +
 5 files changed, 68 insertions(+), 42 deletions(-)

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.53.0

