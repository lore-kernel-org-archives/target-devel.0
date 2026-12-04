Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409804;
	b=i1emmP96A7O5iEet3/ykdb2KaOpBZg1bRAjpF83TkpfpIg2/jFkWFD6oQbItvYIcKxxj
	 eTc/9Eax1S4tqjWqBIEh+3Oo8CIYX2TGsnx+kFW7OHS4ZlDh4I3GUthHdulhg3lk6uXGj
	 UfRXs5Xr9fnOnaMlxBO3qraIEUEtDsCklTIuNegdgUpT5btQ01PxhsAkGLlkNP/DUm4Lu
	 PEQswYEGZTTVTOdGPdaWdGqGBlzdcM+TrUhoVIXZ7H5GUkec8tsEvWubr3kFvVAC2tK1+
	 88AgpimCzOJYUbY5uVy8J5vSA0I6YDrA1IwaUCXzDH90Y2YJXuDJe/3APsNSQj6/Udg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a9Cv8Yc/4sBBUXkOOdjP4bVE+Zh5UgQNETojJSnMCRc=;
	b=dZF56x5GaFQ/f6I0Df16VRHJlnDhYfW6IGt30JZ1DSwyngojA4Zh4l1gEw7O5xrW0jlI
	 EFA7u+cXDWPv9KD+hRYphDtGU5COTJaO2mAssMqBGqadfbC54w+CukKZ45hdySojrIetQ
	 yhpeLfI3Wl0EX8+cFhgn8aBwz7LPtNmuPKNKxxlAsUfh/v+mmRsiOTvZxN/3SvW+q362j
	 H3q6JfFJ3uDMCpAoT8ihRGN2pdddPscLlv4BInpV7Xh0tl/bhu1lAn45mECE0/Y/HtkvE
	 NmbDStchfZQ4Cw/8zh4fjrXf/McN7ueKadkLkpPuxwD87Yn6g4IrvNbefCo9A6wsTBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=uDA70b5+;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDCE3606A680
	for <target-devel@vger.kernel.org>; Fri,  4 Dec 2026 18:43:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDCE3606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=uDA70b5+
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55d3563e50eso18695121cf.0
        for <target-devel@vger.kernel.org>; Fri, 04 Dec 2026 10:43:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796409803; x=1797014603; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a9Cv8Yc/4sBBUXkOOdjP4bVE+Zh5UgQNETojJSnMCRc=;
        b=uDA70b5+UddRj2Y3ELlajeVHKEq7qFUPd717nmN3B5az5vx3YxRlsuS4Lxx33nIVd7
         7rAQCPNBSKb5qT/1BSX2d/48xn7opFOAZzX2KnjM1MTY4RM7zAJobs2B1e7El2D//nXR
         H0l8Kqt4DDszLQyyiL3zzRisc7sv0fnwYp4Epoz01vmXRkSE2N2Iojzbq128UdxmMbLi
         d1RrnUgAm3FRKbtmhZPfQ8sXREN1FlxSg3yoBLRCrXsirGPeudf+4hpDfTggZ2jJdKJe
         1A/KUgD2zo/JV/XgbM7HRwmcTlzoO892RQuaxpwlrUC4JV/g+H6gk8ekz+2FhXnUOyXM
         XGKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409803; x=1797014603;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a9Cv8Yc/4sBBUXkOOdjP4bVE+Zh5UgQNETojJSnMCRc=;
        b=O6+wiTr4iixWZPCIB548xAc+x3NTyjEWCekbx5E0+tfKuBr+C0hQV7v9eKg8GAVPi+
         /iBwETGErCXElN1ciqUte/KfooQg5Tb7Vx0zS4FoOxt/l0mcb1sAUjrXaVzRBsFLgbdV
         akhAdqnTzwliEijqoOD9Yuu/p/PC4H1Y0TTJtTmRUzxDainFp+HSwSK/b7VU9Lkq4vkZ
         mq4T9fDFycP07iRFfQFOoHtktAQxaGxKIDC0bDUwf1TCy8yDToQ3xd0MFRcK3B0kHzUs
         i9Ed5UKFRxyolLOHfRiSF3Q+Wvbjd2jSnYF0voTTGa1hDKx1W5c0/l0rnvkwui+asMvX
         cUcw==
X-Forwarded-Encrypted: i=1; AL+hErHqao5SjWKy9Q95jq3F0y8Xjy4nB/a1tpD4+3GSqAWpPWsr5VL2FWFlvTVCwz9Q8d25BkRrzq1hSMSCOzg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/70AL9ptX/0HGEAKNFzbcV2MHAFEhdr9eArteX8LUOHpHD8IT
	DQ8Pw3vT28g2SgkJ1GOo/1gcTQ/9cZ5lsHZVzfUq59ZxWQAYJZui84VFImV9oObtIOQ=
X-Gm-Gg: AZFdTZc1FeMaURi+938u7bEEccWWMORmeXZE+th2zuRIWdDE7PQFG/w+fXe50OFELXe
	i12XjdDbWOIJ+VtCH6Gp8HF2sm9LRXFPUCduW29UQ2n+WRkhgtvHTNxQeQeEVTpGiXf0wkm7kNw
	IYiRiNxfo3gyimULexceSTNJQx+lkBvr2C6M9jBbRZEX2ZxM9OMY/7REqpWOr+O6yifp+HhNOxN
	X6hnVpbhqlaIGnVCEzLC4Hw+oarkkMgfxHLammP4e8bP5zKHRPHZ77fxCW8mgTirqTn7GBpE1Au
	jAXQUPlyXh5XNhp/OEC6qHoyCIcB27lfXyj+gbolUjAx3eUh+ZTxpfwbshH6xR3/gm1xUnUx61H
	RgSkMcYmwRaZgeRXYT/30NuZ9cqaj7DM5uSeAY0ImJQdufROedSB1eULVR1ipsnlAZw4xNCWgVB
	qcaDbfxltR+1I2DbNUcf4t+yX/CWsxV70Rs2+Rmj5N4LjkB8yxqcCgZeSViYGZsAwxqv6AxY9VJ
	0EdA5PMipCefQLJF4hX7kdLL5rYwPbyF8V/hUNskoCNSpK6qbDpvF8Fe0VCfuVyFP4KAKgAEOmC
	cl/ftfUlYe4jJ+tfYjkSo2HSDswYw2k2rUzLtZVF6DRPu2hEx8S7WR/hCB9Vf9b/lA/sg+IW7IQ
	=
X-Received: by 2002:a05:622a:3d0:b0:535:2314:6280 with SMTP id d75a77b69052e-55e3897712fmr48918651cf.17.1796409802722;
        Fri, 04 Dec 2026 10:43:22 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:62:766c:1c4a:276e])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e3662391dsm26838331cf.4.2026.12.04.10.43.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 10:43:22 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Ziheng Wei <zihengw03@163.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v4 scsi-fixes 2/3] scsi: target: iscsi: Check Data and R2T SNACK ranges without wrap
Date: Fri,  4 Dec 2026 13:43:19 -0500
Message-ID: <20261204184320.71059-3-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204184320.71059-1-bugs@stellman-greene.com>
References: <20261204184320.71059-1-bugs@stellman-greene.com>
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

In iscsit_handle_recovery_datain() and iscsit_handle_r2t_snack(),
BegRun + RunLength wraps in u32, letting a huge range pass the check
against the last DataSN or R2TSN sent. Check the sum in u64 and close
the connection on an invalid range.

The issue was found by Claude Opus 5.5, Claude Sonnet 5.5 and Claude
Haiku 5.5 running Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix and this changelog were drafted with OpenAI GPT-6 (Codex) and
reviewed by me.

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v4: Use the connection-close path from 1/3.
v3: https://lore.kernel.org/r/20261204054748.45560-3-bugs@stellman-greene.com
v2: https://lore.kernel.org/r/20261202165734.51018-3-bugs@stellman-greene.com
v1: https://lore.kernel.org/r/20261130062812.56660-3-bugs@stellman-greene.com

Tested on Linux 7.4-rc5 plus the two prerequisites in arm64 QEMU with
KASAN and ERL=1: before this change a wrapping Data SNACK got Data-In
and a wrapping R2T SNACK got no reply; with it, both closed the
connection, the R2T case after a Reject with reason 0x09.
A reproducer is available on request.

 drivers/target/iscsi/iscsi_target_erl1.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/target/iscsi/iscsi_target_erl1.c b/drivers/target/iscsi/iscsi_target_erl1.c
index 20eef05400e6..5d59f409b225 100644
--- a/drivers/target/iscsi/iscsi_target_erl1.c
+++ b/drivers/target/iscsi/iscsi_target_erl1.c
@@ -134,7 +134,7 @@ static int iscsit_handle_r2t_snack(
 	}
 
 	if (runlength) {
-		if ((begrun + runlength) > cmd->r2t_sn) {
+		if ((u64)begrun + runlength > cmd->r2t_sn) {
 			pr_err("Command ITT: 0x%08x received R2T SNACK"
 			" with BegRun: 0x%08x, RunLength: 0x%08x, exceeds"
 			" current R2TSN: 0x%08x, protocol error.\n",
@@ -407,7 +407,7 @@ static int iscsit_handle_recovery_datain(
 	 * Make sure BegRun and RunLength in the Data SNACK are sane.
 	 * Note: (cmd->data_sn - 1) will carry the maximum DataSN sent.
 	 */
-	if ((begrun + runlength) > (cmd->data_sn - 1)) {
+	if ((u64)begrun + runlength > (cmd->data_sn - 1)) {
 		pr_err("Initiator requesting BegRun: 0x%08x, RunLength"
 			": 0x%08x greater than maximum DataSN: 0x%08x.\n",
 				begrun, runlength, (cmd->data_sn - 1));
