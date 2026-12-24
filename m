Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075981;
	b=Nnbkyy2vJ3D8KhZBVoA75sjg3CtLJQL8ap2BU7JIA/NptUe4ua4Uli0E5fNg1fZYfr4M
	 jDJuu7Ax+rX0zVQObsdo2hGsHf0t3Xt7WeZf81to21qRGQaw/s/Tvx+Hx0IxlKAx/yKIY
	 acchdSpa+Cg6bd0AMIIynIvufvpZN7AJfiFlLF/t9ExMf25MQy2/LcjVhWLtG4Rv70Mn8
	 GJRiWMgDFJiPcsofKDqXWccO75JTzKZNwhHGRuIR1lpBTJjN5U4Z1hbfnpX9l7Wx1cZIL
	 kXWS7v9UsCJ6Q25/be/kyo6ApqMf5Crb8kTFjQJhVtxiU2I9bHWBYcjvbWAvoXBN/Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RF+n/NUe2RLFBxde9J5MrQGmdi+Ng8tEkHdivS3jAlk=;
	b=AQZE/QXlkhPYikPA1qZFyMUd+eVWwTYgqbdfEIzqIDfRcZuzjR4v7heCC7VR6sfNlFEq
	 zApk2YpyxW0ksc75/ROO5ETCUU4+ClrWDdNHcxvl0c3wm8OdWV6+DbLjeWXh7MRdJDKBr
	 s7GE15NPlu2vMNnyuQ1YbCYchqi+PJD5eefx/IeluvuNpU3upvk6WkhotVYLQIOqa/Eau
	 emNdkqYarwnhGm4Rsvv4rIPBIHPmWJFZd2M/Q/NBLb1IsX2DeX0+8uMhkWKZJAdpsFwbH
	 BjuSwzFcRj6uQ3FU7rP0RFZD+0Xa1KHsleZXjVHZYPHejtmcFtmG4lt/gE5jQzi+j6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q901bJ8f;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB1EF606A31F
	for <target-devel@vger.kernel.org>; Thu, 24 Dec 2026 01:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB1EF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q901bJ8f
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e647b688a3so1542411b3a.0
        for <target-devel@vger.kernel.org>; Wed, 23 Dec 2026 17:33:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075980; x=1798680780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RF+n/NUe2RLFBxde9J5MrQGmdi+Ng8tEkHdivS3jAlk=;
        b=Q901bJ8fbNyw6MShPwyKSFqpZaR5aNgurgLFCTZ8R3gJkUFDd167Dgawlftnsk6GHb
         J/uW6tW2FKKRJOwgVcKTlGxgPntgJQCJapg7ytjo8zzIS9BWE8nb3b8nPYNMG4RHjgEc
         erefau9i62E4LFK+IoZ2ws5Gry7TRyVzSdDV/ec7CDThyx4Jw0L6e7gSCoG6ukSrLF3k
         oNc0UVwo7hB3/SOw7aS/wCFWs675oSLC0I9zGsxv1bUllt3EkkSz2+6Mxc1hH/XEVtyo
         Zo1YPVSbWLw3rlE36jjC/7OucW4jaaPJYefCkZMb6qbsOfyiNM1V/nyfJwBOCWQAE8nu
         DCTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075980; x=1798680780;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RF+n/NUe2RLFBxde9J5MrQGmdi+Ng8tEkHdivS3jAlk=;
        b=G8LuPWfAgz6ogKCZbmWj0KROOVyzjh50b0j0EZamvDj3DWGtiBTV13viJNMaM1/ZHP
         np6FpNa/Zl+ihh0Z90ElLiCNq4GMO/FiVj82m3gJd+nsLFh6k2FJS12GfeqglK7kSiI1
         m7dqT0QYgd65idnpORA/MmfKgn7lIJZEWBJ9fLYOGg9hDNxabG9DZ0e+fZlFI7QCTCqY
         sWlYT/GqXFJOD8GOneeE7hD2MEgN9NSi7oIVPtAiAh8GH8xUlQ7Zn1fMdm6QFmrHiV8b
         CpyxkEkHu2YdeokulT6zoghmEmoNKo/T6WeTE9OxusXom8sh8U9tZKbYoHECPGq6dKM0
         4t0w==
X-Forwarded-Encrypted: i=1; AL+hErHFLDzgvDgGTOVDrKXN8LyNFFW1Jq32z9wOleERlfhfcyyXeH35GG4/kv8UABkn3HGxqyhAhlaUoRMql4M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRVRXQgrRbtl+Lug/uxKrofaqYbuG86PsvrlbUqcQqUQrZ59oD
	XVzOs2rv2Ea4Gpb192nk8o1WgmJRJT4lsF5EZqgK2JsA0SP9AREWF/eIJXJfN8wNxxpXBZ6f
X-Gm-Gg: AZFdTZc5E1j14Nw5/S3E7TNNPEfK7BXO5Af90ac8Mj7625Btk/czt1+yOFWu0p9hmlv
	T6H03/R8X2UkAO7/6VlgO23K6GNlG8g2BEw29JQGCZ9+yri+ZSQTN9TdnJDBc8btHvzz1CZnctR
	2RPEq28R/+ZCz9z53ogzl2CPsbSfcRuCFFXL9xOlhEjatjihG13b8jV0LUU2S6R6HghsOgXiDIh
	ZXQobIrE1yT8WBwoAcex/ZiC6+18LK6Fgbfiy2Wz7Fo2ZsqiXabLqLzpqArLW3O2k/KNJTxbCSV
	VmUyOWFZom+T+4REQUAE3bQNJ9c6/erNhZZUqFVoC4G3Dvsmnb9fPALxB0JwEh28mnS8Bn6RGCA
	nEFPLZZozujLIs8Kq/GIMzCY+cUI+njCNz8mzbZUS1fo0wHv0OEiar11zlCmdLLT8C2NPuekajS
	d0qU8V8+OZ9gCnqkmVB9M0rg4zyZWqZQWGi+GyYfSQg9282nWoegEWmWepXEQOiRidyMQLU1bft
	lA5seCQAgmSTGASR1vD3cEGm5+ECPBHktMM/wt9V7MJMlcrdHUoylEWHo0xCsT9hKOr+/1W91Jy
	XNSpx/LlVXYiKBaXbEm85NCsEunDPq34Y0uYanbmDKttJQNNwvyohlWYYdnMe5N2eEGuGkbX2ow
	8XqJaDzF4pmXXgQShC0S/6p6HvRJqJ3FYWGJDAyMWSU5Hsd8u63rcr6yWI0qMbJHxYw2vmPEPWS
	E7l8xOGiFkvPoS8a3E3619lIwSny8QD/XN1D9GDEd/Jy4iedojDa3gQ78jUHPxAfPhal0al/cVH
	ULWGWTnNOob+KNN44lhPkEyCl84NSHZk5nGRyXPqJg+dtLtJtZg7+EFkd/v8K8q2YrpY+AfnqJ/
X-Received: by 2002:a17:90b:2244:b0:3bb:6705:2651 with SMTP id 98e67ed59e1d1-3bbbb482bdamr4138129a91.16.1798075980046;
        Wed, 23 Dec 2026 17:33:00 -0800 (PST)
Received: from localhost.localdomain (14-201-175-51.tpgi.com.au. [14.201.175.51])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm22905370a91.10.2026.12.23.17.32.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:32:59 -0800 (PST)
From: Daniel Wade <danjwade95@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Maurizio Lombardi <mlombard@redhat.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Sujal Tuladhar <sujaltuladhar1231@gmail.com>,
	Rongen Wang <security@nitrohex.com>,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/3] scsi: target: iscsi: fix session use-after-free on non-leading login
Date: Thu, 24 Dec 2026 12:02:38 +1030
Message-Id: <cover.1798073391.git.danjwade95@gmail.com>
X-Mailer: git-send-email 2.39.0.windows.2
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

A non-leading login can attach a connection to a session that
iscsit_close_connection() is already freeing. Patch 3 checks for that
before attaching.

Patch 2 is new and fixes the leak Sashiko found in v2. It leaks without
the series too.

Rongen Wang also posted fixes for these two after v2:
https://lore.kernel.org/all/20261127-b4-lio-iscsi-session-closing-v2-0-a3ac8e88cbad@nitrohex.com/
Patch 2 does the same as 2/2 there, plus the locking for the race
Sashiko found in it.

Tested over TCP with KASAN and lockdep. iSER and cxgbit are not tested.
An AI coding assistant helped with finding the bugs and with the
patches. A reproducer is available on request.

v3:
- new patch 2
- patch 3 (was 2/3): drop the ISCSI_TF_EXPIRED check, patch 2 covers it
- patch 3: clean up with iscsi_target_login_sess_out(), don't count a
  refused login as a success
- drop the old 3/3, b30d7199af28 ("scsi: target: iscsi: Run the
  Time2Retain handler in process context") fixed that
- rebase on mainline

v2: https://lore.kernel.org/all/cover.1794739041.git.danjwade95@gmail.com/
v1: https://lore.kernel.org/linux-scsi/cover.1794732723.git.danjwade95@gmail.com/

Daniel Wade (3):
  scsi: target: iscsi: factor out iscsit_stop_kthreads()
  scsi: target: iscsi: don't expire a session that a login is joining
  scsi: target: iscsi: don't attach a connection to a closing session

 drivers/target/iscsi/iscsi_target_erl0.c  |  13 +++
 drivers/target/iscsi/iscsi_target_login.c | 105 ++++++++++++++++------
 drivers/target/iscsi/iscsi_target_login.h |   1 +
 drivers/target/iscsi/iscsi_target_nego.c  |  17 +---
 4 files changed, 92 insertions(+), 44 deletions(-)

-- 
2.39.0.windows.2

