Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020499;
	b=TFQnavskPpEPqncKOgZ19KboGrcnW7qCz02Zk3T28BRG2ASHzgkrvaC3uxrdGUXaqBIn
	 FIiPF7P5cdJJciSVPdg8xOZUmx4nMgW2GTwxRqCUYLr5lQn6xERvWROdbANa6uG8r4MQ1
	 49Mshva+rgGu4LAr2QvaufLhrOBrKynJU/AeLdZw3G/VeOjofbbB4MXI2lByNf/HcFpV+
	 L2BTIF4bZZnXFMwBkh8EwrkMxn4z6RtmMz1Udslq9iWgM7zTCzuZKUkVXB09n5H8peg25
	 2jyFsXyEvbMwWdWTyy85l07qhe4QhJRk7qiWnue6CVDeGtQISQPpjKceCgpau4PgLlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YZfgBMXSU3sT8vImJE2yvnd22h6C8MTD8JMiJMwoETo=;
	b=bMQfoCp4MEmhG+IUJ0FjLfuTkwNdufY5q4L/c0krGod+4ILzD+BwlWyj3h8sPOafGa9u
	 y15lXwETCT/aBZaXnJLRKJgtwkXyaAg/f6odw5bvBUoCGCKx8XJoCO/cTySwmcqum7mQ5
	 RLuuVDeDi5kf3/odHhNNxhqVAxM2MvD5mx4t/l1fYsnpQKYY4dbCZ9BJa7szvH7z+73vc
	 +E44b4LQQy+3PZ8q1HuI62M5G2FfFw8jc/zX0DQSLe3yhKLZE0oeQne/Lx64JhlcxmqaX
	 1k3BNr4fT6bjBMXm922euozOKwi3MMktusC7kgiObh+CSC0kJyDAdQeFVYgCRAz7roQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UHhlPyJ6;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28C7E606A320
	for <target-devel@vger.kernel.org>; Mon, 30 Nov 2026 06:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28C7E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UHhlPyJ6
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5569551d19dso115288661cf.0
        for <target-devel@vger.kernel.org>; Sun, 29 Nov 2026 22:34:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796020498; x=1796625298; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YZfgBMXSU3sT8vImJE2yvnd22h6C8MTD8JMiJMwoETo=;
        b=UHhlPyJ6y4J9yp3O24RjXnRN4sUhkRGmIFPFRd7wc4CeDL5kw6cQtTptt9kHniwUWk
         hsTGncu6YiJQ+DIzFcQZokyC1Y8sIshQOEIrkhI/vgDX4H4tiC7Kwd2l0xJH0sqzWbXA
         IqfMGBUc2Bj09Bc5rJ1Mm5f2vWRClb5CWKRnqvpjVY9AmgQZvxSrT0lX+z3cUeFs20sf
         Mjxg5iRYnfNmvaorzhygp/u+HMkQcYOX5WZ92iTfdUgxeQv7+/svS+dDZPburpjeAtcD
         dAyre0Q7SrKYaNCrz2d8+F2eJeIngjvSVAS3U0XLzXD76wOnL9fC94dah/AIzn6f1oop
         D9Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020498; x=1796625298;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YZfgBMXSU3sT8vImJE2yvnd22h6C8MTD8JMiJMwoETo=;
        b=AAzNo8WBUeJz68C8L8HTxzjR0topH/Pwz/SY/eSkA2mAOENhPusbtrxXI9d5cqBLj1
         ltA+pdsp95KCGdwI/9PB5rVtIPSDsz5SQ6y2JWMpd8CiRemQnBv2mslk1va0EgrFlHeu
         fAUmRNsoYG8H+ls2VXkqFcReRk5Qhgh1n8Sx/jIkA3EjdPJkFPlUqzPYVAy4dmJZEjdu
         4ln5YWLeq/ilX4HkPDIH2XggKGdXZDTg2eWNHVkT/Px/BXbia9SRbOnm9VOKj7Ugtf/9
         1pnglVAYnT7fIs1QXjGr7a38cl/kuHqbk/DfbLpUNMLLvPHtkEysMX49NaSKTTeWfirB
         R2cw==
X-Forwarded-Encrypted: i=1; AL+hErELsuNO8sprJrvGJozJraTrsZ0MBMvL0qYQ9wgeU06LFtEBe9ul1+526LnfH+WargnCFoG9SGc38a/MWCY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+MJfSRFOkuW3Bu3q9jc8YpFQFJxJbMFYL36bcWmNDDJmX/FtYC
	D0+/r7hk5AW3BTQJgsJVWw4uQqDdc1nfc5R5ukCVd96OLpGsLgjnXOy+JXxl3mVQ8F1jwwkGIHO
	KSifxjP4=
X-Gm-Gg: AZFdTZdeB1hmHWbLJzPDhaEjbSI8SL8R9Sw5lGxj8NXtw2qZZYL7/UFRMttWZpu4/qs
	VxK1AaF/7+XmZCPuMH/MVAUmuHIafLC63U++H4cqsbpwBe3Dk6VT4pR26vyvHFjhlqIQrHFIIab
	57wGbVcCFlr+bYP7JeirhsaaiTQv9ZnzgJw/0ju/ry48E2lyME5SkGgQFPPaXU9qw81w37htKcO
	GC1bMoxLT7eM4fwF6OkwBLebGntth6m0LofnzSHIMNgazEXTbUhmb0Q+lgf6q1uphFoy+rkth7u
	bDvxTWeC3UzoJw/MlnHS1d2rQKJC9fljcncHsEQ9FPs7E994ukX6DSXeQMgOTzOR6vL4WkuY3Y+
	Hgnbvwgewl4z4emclfRAZBiQUshRwIT5aBHkXJXC3hYq9yGajyBLyq/IJczRkD5b23DURg+N9+C
	jSItRwe/KLXn/0UxoVkLSwDzRp8No+ZTjJTeLyr4htrpuktnzOnWXjbAduJAzwhCaPFVHIxp8wM
	BGFHRrzSoyQ9IcZrroLR1/9pbgCv3eY1vR0vCSKW9CenQC4nqZ2td0RkqF5RsBCHep/ygsa/4AL
	sK1MjEzVt1ksRNWwt8pOx1Pt37x/uc2Xfw06+pUiycUuqzKjqRD3E1y/kZ2QJc5lcjVapdxstyd
	LCpxNx01Qg0G7FbicRDSNQWg=
X-Received: by 2002:a05:622a:400d:b0:536:7f96:915c with SMTP id d75a77b69052e-55d6fbfc5f7mr571157141cf.5.1796020497770;
        Sun, 29 Nov 2026 22:34:57 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:c430:30ff:570a:a90e])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921347a0b6bsm283018146d6.1.2026.11.29.22.34.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 22:34:57 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH] scsi: target: iscsi: Reject SendTargets=All on Normal sessions
Date: Mon, 30 Nov 2026 01:34:56 -0500
Message-ID: <20261130063456.58615-1-bugs@stellman-greene.com>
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

RFC 7143 Appendix C says the SendTargets value All "MUST NOT be
supported on an operational session", but iscsit_process_text_cmd()
accepts it on Normal sessions. With two targets configured with
generate_node_acls=1 and authentication=0, a Normal session to one
target got both target names for SendTargets=All.

Send All on a Normal session to the existing Protocol Error Reject, as
for other invalid SendTargets values. This changes existing behaviour:
a Normal session that sends SendTargets=All no longer gets a target
list. From reading the code, the reject path also ends the connection.

Named-target requests on Normal sessions are unchanged and are not
covered by this patch. In the same setup, a Normal session asking for
the other target still got that target's name and address, in single
runs on head and with the patch.

Tested over TCP in an arm64 KASAN QEMU guest. In an earlier boot, one
Normal-session request on head got both target names for
SendTargets=All. With the patch, ten Normal-session SendTargets=All
requests returned no target name: five got the Reject (reason 0x04)
and five ended with EOF and no response. On head, ten Normal-session
SendTargets=Bogus requests, which go to the same reject label in the
code, got three Rejects and seven EOFs. In earlier boots, single runs
of Discovery All and of a request for the session's own target
returned the same responses on head and with the patch.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex) and this changelog with
Claude Sonnet 5.5, and both were reviewed by me.

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Only the TCP path was run; cxgbit calls the same function and was not
tested.

A reproducer is available on request.

 drivers/target/iscsi/iscsi_target.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 03d618cd76721..2dd6aa6ed7ee4 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -2197,6 +2197,8 @@ iscsit_process_text_cmd(struct iscsit_conn *conn, struct iscsit_cmd *cmd,
 	text_ptr = strchr(text_in, '=');
 	BUG_ON(!text_ptr);
 	if (!strncmp("=All", text_ptr, 5)) {
+		if (!conn->sess->sess_ops->SessionType)
+			goto reject;
 		cmd->cmd_flags |= ICF_SENDTARGETS_ALL;
 	} else if (!strncmp("=iqn.", text_ptr, 5) ||
 		   !strncmp("=eui.", text_ptr, 5)) {
-- 
2.53.0

