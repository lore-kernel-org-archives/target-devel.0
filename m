Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020095;
	b=R88VWi0f/OEiY58iyMTOAcSY6KiQtkGe3PNN7A+F/cTAFZbnawnUicY69WJiIFjfWlOm
	 ajmbjv8+XwAGdRbY5vic6wn03JhBlYdWKO18VU/6lZi2V4rTa+f8pQaNlN5qjQKCDixHc
	 tcc3d1RhPtQzIKu16CnCp2ZkB3ENFZ9LjBUc9kcT1x1GCMsssL6R9a8kFxZIsmnVmlBK0
	 8HN4Cm1S2s5b33HnPFkxYSIbqojQZtJ8QByGbonccwZMhJqp9pV1qzlVfXhyEMn5kcpwK
	 UG7YYsBnRMU9uau3IEe9nDLRf01dwMPYM63DgOV1I9FcmajrppWrDPZLUFbjwrpSpnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V0vDYMZHcjmkCd4tlyGtSufQb8+uuu7BiIIEcHbXuMU=;
	b=HFaO8CsOWdAX0i8hDDWAOPMhs7XO8bv+2cUyjrQtXJI5Z1/+QWAiZ+19cG8WQWxNy9mL
	 zBGg7AyC9EwFNDEgKinyxjR1PEe0+1oJdTQFPP2Fx5Kv289fQUTFmECUKrDv6v2LYiH+B
	 c7v4a36J0PwE+Uqt/h96S1JvbfDSKDUxumOtDCuseLIBUf5SPFoTb7x7ztxxdoQ50nysV
	 med3RdXm5EMhzSjN2EMfUcjmb8Z+Sy6YK2V9pf9r5AjYvo0ov/S3ZNyBe6CiUYjX+jpiz
	 iDy1m/3cKCAwwo3AjmAN9ji/VtM4V5EC3iLWFWBfRMHrelqyxu7fgae7TbjZlZ+2aDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qxnU2Inj;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28728606A325
	for <target-devel@vger.kernel.org>; Mon, 30 Nov 2026 06:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28728606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qxnU2Inj
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-9211bbce3abso77690626d6.3
        for <target-devel@vger.kernel.org>; Sun, 29 Nov 2026 22:28:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796020094; x=1796624894; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V0vDYMZHcjmkCd4tlyGtSufQb8+uuu7BiIIEcHbXuMU=;
        b=qxnU2InjIJqDBpA1r1bQUwZw0K1Kiv1iNwzjKQzqDx9q92QFT22MjgsujUUNg/YaNO
         nLaMzCxuZTyc7RuObqYetFWeGoc3Rsvn5qEpgfhb2b55vj9Nwppza0pTA1e+HVAYQO34
         BVFi4Mnkrzvfj5UGLdV9jyhNoTOYochmlnnZpRKXE0nlQY1m84eUd5MSihq4nwJBi0Z3
         2w/nFT25jBEU9XJRIhpNg/tDlx6Fqbb8nWGhidQokzQ8vcM3vavi/FT0P8IYphgfHSza
         quPOmQz+8F0QN/wLYeUPvAGl9H9ni2kktKZCowywygzXGAxEnvEs7fmGPt995s3FVyUw
         4lnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020094; x=1796624894;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V0vDYMZHcjmkCd4tlyGtSufQb8+uuu7BiIIEcHbXuMU=;
        b=EheudAd6ayRef+Y3YOIOWl8dDShWry8oW6b0ad0BfZUJ73+9lhiZ7HYWkvAdHpcAE+
         Tg7ukOeC5YLnfd+3iA+DLDmb8hqCDBpHc+n7/FkTFo7DuRdOsw37NREEqSAVncmzLXJU
         klcJBDcf23Ujyx0AfkseASu70F7F57MtdS0dRR944hddEcHtgUgAjWxLKENIKP31uAJU
         2/HlwrMl/c/Bkc9ON/cvOIR58FBjzOsGGnwDECP5SG+s5SFm/QowIqKKOkkj4/bR/mzv
         02NxwzG0Va7pxJNFdORNjKR8cziyLXCwoboUv7Zt3XY5dq7PapLG4RQpBX5aVJ+AhwSt
         pwvg==
X-Forwarded-Encrypted: i=1; AL+hErHZI440zjZcFY3s6/mL82sjFgQ1Pyz26chb3XPlYhzZLPit4BJnHth5LJpHVBV6tbrhqMwQUHR8vWx9gCA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8lNNRL/Cxzi0W6DM9oPSxuWFTnNwkM6G3Dg5byFt0ZLM7IrPRA
	YmmAiWfRDzFxaPgJYSNoaFT7Jv4gWeeTK8FYbsJxyQTsRLvkKT8kqO+Vpzs789TaAhY=
X-Gm-Gg: AZFdTZep+AKI5uf1IUWJp1OZHI6sInzHtWNvZp5Xxi7cw0+yIqZ30u1TwddyBfjSTCc
	4Q8L1eMMw53I8NZWUl+Mg3Pd6tQhZGBaokuLiB+M92ZZOuNa4iRihEacmwDAUfk21uOpj0EmYK9
	hLyH7h7hcTCN/GJnksuW18ktBqtzWJxE96OaapeSxKK10YD7oOwmhlWoqusxgVI3R3m3lm186F4
	wu55XN7rAxPnHK7LWMqXtXkO43eY0Ui/lNKuuZVQ1wBwqFf0tBpgjngsd5GRM+N9z5Oze7ZeqQa
	QTrFe2IP6aT5y3PLO8S6JTXKkn4Hx6ixpgvu+4TbgP18YdhENHQ8XMBFBPXwDbvUU6MwjUaR079
	BLNQf52/23nPRkM+OkyzRt3hnlGA4qNCXz9ngvkz86dQs6JIqpeGZv+UNtwZVMV/A3ByAkBkwoI
	uMihDyxksLHmU613edehK1ZXCGFPliEh7xm0zkgVFKt98/YlYFZiIgJVPHWk15dKS34j6RJXoua
	OCu1vt1xj0rIR3E+Fdtq3SVnTSZcqxcNJGxVsbvSCmMURZ28wGZPERuYy1EESrVb48PxuquuQqf
	tFgLmZmKAYtfHvO+OEABA+ZO8+mXgiQ9zcXMPIpnB11L9/dU7reTtTC1fQb8vOMEfGiLuoQTICu
	vqw==
X-Received: by 2002:a05:6214:2481:b0:921:91b0:b6b5 with SMTP id 6a1803df08f44-92191b0cc45mr221171426d6.50.1796020093927;
        Sun, 29 Nov 2026 22:28:13 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:c430:30ff:570a:a90e])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349d2322sm291336806d6.19.2026.11.29.22.28.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 22:28:13 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH scsi-fixes 0/3] scsi: target: iscsi: SNACK Reject and range fixes
Date: Mon, 30 Nov 2026 01:28:09 -0500
Message-ID: <20261130062812.56660-1-bugs@stellman-greene.com>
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
SCSI command and queues the Reject on a separate command without
closing the connection. Patch 2 checks those SNACK ranges without u32
wrap. Patch 3 rejects Status SNACKs for StatSNs the target hasn't sent,
also keeping the connection up. Each patch changes what the initiator
gets in the case it fixes, and each changelog says how.

This series is based on the two patches sent earlier:
https://lore.kernel.org/r/20261129155252.2217-1-bugs@stellman-greene.com
https://lore.kernel.org/r/20261129155252.2217-2-bugs@stellman-greene.com

It was built and tested on mainline bb13fcd7f438 plus both of those
patches, on arm64 QEMU/HVF with generic KASAN, loopback iSCSI, no CHAP
and ERL=1.

Andrew Stellman (3):
  scsi: target: iscsi: Don't drop live command refs on SNACK Reject
  scsi: target: iscsi: Check Data and R2T SNACK ranges without wrap
  scsi: target: iscsi: Reject Status SNACKs beyond sent StatSNs

 drivers/target/iscsi/iscsi_target.c       | 21 +++++++++++-----
 drivers/target/iscsi/iscsi_target.h       |  2 ++
 drivers/target/iscsi/iscsi_target_erl1.c  | 30 ++++++++++++++++-------
 drivers/target/iscsi/iscsi_target_erl1.h  |  5 ++--
 drivers/target/iscsi/iscsi_target_login.c |  1 +
 include/target/iscsi/iscsi_target_core.h  |  1 +
 6 files changed, 43 insertions(+), 17 deletions(-)


base-commit: bb13fcd7f4385fdf64340e5561a26bd951bc3d78
prerequisite-patch-id: cbbf444d664c0e0b3ed7d409e5c4a01980edd2e3
prerequisite-patch-id: 55cbe7d67b368dfb73231720b0adf91b4320a423
-- 
2.53.0

