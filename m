Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983199;
	b=pTVF+9lrBbJlvETvE+jXzPYU7uLb+AZKXyRjH+7Prs9eJXD0lytwmYmirQ3/9bm8gzYV
	 TdnLAzcQFCNgLWHrdtnpJrkeLN9hef7It6SfSN+mJH0kdM09h/6ESV6m5z5k+Q41qQO7h
	 DdXrghftZjxCrge9AGUnKT9eRgRrb1Z+krrKanOAV8Hh4/A1EjPEMfdTXGmhdbekbSNv5
	 Qe1L+Qd/vuHKP+mFTz81QvCYqwb8V9HaqBpIS63iZAeO9dAfeUce8CgnFtXC5tlNIK/QK
	 A+EMQ1ZWEkNr9s6nGDjPcNvO5gj4hUUb8Z9SrCAQucfyvMcyGVElOoe3p1ctucdoQiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GVIczIryp+o4b2JRyj3uJqqv/swWri6qwuDZ2QgW6KU=;
	b=H3IBIPHhV9ptgMmJ4MLgG0LuWJ0ulXUyTvzmUKKcsoiTuLxM6tVG5+sbBV4YftpUEASk
	 p/8GEOnKBc+2Udo7ohvoIBRBG7rL/L84Qu8houuq801Mran7EDaB8EuW3q4g2NZmS9wBS
	 k42edan8FvgDQ0hO23TfyVBDSbyfhEC1gMIsnb0pMHRUcRs/owMszGkZ120000u+cSGMB
	 xZuitCQqDpSWV566TzOaziitweslkKEL3AAHBhBKAR3bO7lIOxX0aEI6uJdIEQWqgMQTH
	 jbJqAvJcwhHHikjwiiG99NS8X7QVhisywVN+4GLihAmuIXJgcBdFiYOcAt2bGfBagOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DICU5/z9";
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16780606A33C
	for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 23:46:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16780606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DICU5/z9
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1c00498b978so941447c88.0
        for <target-devel@vger.kernel.org>; Tue, 22 Dec 2026 15:46:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983198; x=1798587998; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GVIczIryp+o4b2JRyj3uJqqv/swWri6qwuDZ2QgW6KU=;
        b=DICU5/z9ZelJgsQDZ/8W3OwKS1tOLZKUVxruxXkDflT6//D6OpkJgiKWRB+MiBIWEJ
         d36wToOzPD2+A+NFm7Hu99JFxdr6VnyizTgssTju+N89QvA7s3fs951uIYCHdBgeyotQ
         ScbKG31CJUct5Z00c4mJGX8BTAnfxvf9OcS/awflJbJFR5GWpYA5UlNOYbIwcwuFyBrj
         gAY+/9o/G//vGbVGTQY7EAAU8Gf0LbF7Br+L4123ZS61j+BNZIREr/06LUIaE/R88bK+
         k1NZMvM/3cSeOdwY7rmjBh6lcqevVG/sDniSKjyQhYL7fOsfZqtjhW7HmHlA68l8hO7S
         7qPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983198; x=1798587998;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GVIczIryp+o4b2JRyj3uJqqv/swWri6qwuDZ2QgW6KU=;
        b=Rhfm3CXt6yns46n87MkjOQAlBIHyY47gOh2BzFF9RBLD6qWMuuveohuT4tK+bsCMhJ
         tWUSsTQ833T3X7upxbMTDMz5QK71mY+uvu+fQcI6AsTRxuInvnQdP3yqlQaJ9HKltL6N
         27zUGtZupU83LTVoh9OmKOEDZouGeneL7hsHIurngHTMNRRWzu8u02pkqWxpPMafUpqp
         TuNxuMf083jBZ+spSmThZQPBHN4tAYZJ1igRMOGjgftpV9y0SrUvsd57z96jV1rJZ4Jb
         q2WOVXhUtP5waPAmVsElD1e9YE29fXeZSZ/lsT40rx3PjR/fi5hlWTW7/N+sgVa0Xgb1
         pJGQ==
X-Gm-Message-State: AB4q+uGmwlJTP6wSuby3rhXuIIcLhrgyeJVqSoj2H+6ZiwMtwyOJcZGi
	VWQvcVadiL0UEBb/tJQwQUANOQy6eESIaU9mMFvHy8Td1iG/KW6NHSKE
X-Gm-Gg: AZFdTZc6qCkxFdXd67yztuZt4ohmMki8qcPbpsco6LvRhHjEJSaNOH2eSeJISVvExQg
	s6+mbVcVwtsgOO+xIy8pVB03Zxl9SUrOouZmluUwcmKIW3+/8Cb72e8+9CRUCx1DooIYZR3c/6g
	DoM8eZiP6a1zq6JswTjm4SgqF5CcFK3TkhPmIHgD534HzYwj9z4hgrDXa0uJNsfL65epl57b4q4
	GgwXwVkJJKvZ0YtSaI1egd2lteVCFcCiG62nUQ9hK73oLkCq8X4/3avrVn7mpnTt4ZQIAUo84LY
	s6luikly0m2v4ekMdy0BL5tkB2cvGINJhEUhkb4N0JRd/vzMP08Kwc73Ni7QeEX9iiXciDKqAQQ
	s8YgOnDsJhrja4An1c2beds+GSyyTqiKaZEa7uSFIH6zEHBvydrcpsp3Nzf47E5u1o5HJlJvbVD
	MmLlLfAn14R4l69P8hGdbCakjK4e3hcv70NmiGP+o+8R2sSEg8pR53otnIbbXiRif0EoDY64F5Z
	QbeK9k7nl279iUKDtNz7OhMF3ZW2T7LHa11HWb5TbxbKOh6GrP+HdxMj4Ii9bLgWSfHeofojl7e
	qTIW5d/ATF6wF2gIb1M8JAgWbSxAaECvFJAcpj3BuxsyWDyDdrDxUythxVJzuHhG0L6RuxD31Lx
	/qx91qXuazdrNeoDaFqk=
X-Received: by 2002:a05:701a:8142:10b0:1ba:87f8:19bb with SMTP id a92af1059eb24-1c9bb0c0c2fmr3316718c88.10.1797983198108;
        Tue, 22 Dec 2026 15:46:38 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm36364257c88.1.2026.12.22.15.46.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:46:37 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] scsi: target: core: ALL_TG_PT error path and sense fixes
Date: Tue, 22 Dec 2026 20:44:53 -0300
Message-ID: <4f331d3b-273a-4320-8b5f-6a9071298826@gmail.com>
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

Three more fixes on top of the registration series sent earlier
today [1].

1/3 and 2/3 fix leaks on ALL_TG_PT error paths. When allocating or
linking a per-port registration fails, the main registration's pr_kref
(1/3), or the per-port registrations already allocated (2/3), are not
released. Removing the mapped LUN afterwards then hangs in
core_disable_device_list_for_node(). Reproduced on 6.12.113 by forcing
the failures in a debug build, with a second TPG so that ALL_TG_PT
creates a per-port registration; with the patches every mapped LUN
removes and the modules unload.

3/3 sends TCM_INCORRECT_AMOUNT_OF_DATA and TCM_SNACK_REJECTED to their
existing sense_detail_table[] entries instead of INVALID COMMAND
OPERATION CODE. It only routes them; the sense data in the table is
unchanged. The rd case was tested with a forced error, the SNACK case
is untested (no QLogic target here).

The 1/3 message of [1] calls the table sense_info_table[]; its name is
sense_detail_table[].

[1] https://lore.kernel.org/all/587aaf39-8803-4dd9-b42d-a132f4a2fae5@gmail.com/

Ciro Iriarte (3):
  scsi: target: core: Fix pr_kref leak on ALL_TG_PT registration failure
  scsi: target: core: Release ALL_TG_PT registrations on SPEC_I_PT
    failure
  scsi: target: core: Report INCORRECT AMOUNT OF DATA and SNACK REJECTED
    sense

 drivers/target/target_core_pr.c        | 13 +++++++++++++
 drivers/target/target_core_transport.c |  2 ++
 2 files changed, 15 insertions(+)

-- 
2.55.0

