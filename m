Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181647;
	b=xOEFM46tAOLQ84k2rJTvD1DvOmp3nMMBrP8O5Icmu0oIDd6thgmSMjYheOJ/gwB3gRq0
	 Cnxfp/x4d3BJTHY2MiRC6xCE68UiGaGMamRpQ1Oqn16o/LEWHd4W/QUgI7pp13Gb0Q3Wp
	 XH5UejI8bAg1Ja+EpBaby+h6Zwx8zlLMnWhswWDrXY+w4pCIxCJfgspk8PcmJbpShEU1C
	 sManVh8dTeX01pnJJi0R0bJmL4xFolxnk9I32MpFZuJAQjOAlHRZ+HGiNAf+2Ervuz/WB
	 4UWYNdwSAaJETte+y7AjN2u4wvFUq5hKOD1hQtdLh5ljlrCqzFoHtqDm164fZ9YenXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NVFhbsArubBqYyL1Zq4a/CDxpgVnU1iQ4Nu0+QThyjU=;
	b=ymf6nqZS9OAY01a9PSN8PrDaMHLDIwVKsP8c/NyLFMC2YT2Zgl7X0+CYMTnSlpX+qe5P
	 pmhKxfZ4YrPx41Ity+7mOBXc+mP6uSHqChSjspcpMVOwzvW5rI5ftmk0QZiBKebTGpX8z
	 zwLNOrg9CbjlPn36AJyId/FNBxhiUPRMQbtoxJpCZmk9J78pTr4vm+bLqmNbuwlvgv5yG
	 WKUTDQZcfkvECo3kxQAMloEk+xMm8s69xWIDr8Neum1Yt+f5jWVunOxGzxJpmjVzyxama
	 eTF4bfEi+4wKrOPzcK32G2n0QeD+DCRcNA0zJvwaPh0YgmnIIs3oThwKbhF/a/C3miw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HMdLK4wI;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE0DA606A31D
	for <target-devel@vger.kernel.org>; Sun, 13 Dec 2026 17:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE0DA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HMdLK4wI
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4563610c88.1
        for <target-devel@vger.kernel.org>; Sun, 13 Dec 2026 09:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797181646; x=1797786446; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NVFhbsArubBqYyL1Zq4a/CDxpgVnU1iQ4Nu0+QThyjU=;
        b=HMdLK4wIJTwjLUtCLZhqsVKmQoSfWPF6xgdwCwdfOq/nOYqAyC6bSyaLARYqeeR9zX
         tOCaUM7Xti1hyFuWOnGwxqZkYHrA/JW6mUfRIY3dBvW33y4VE4kL+HI5EdQHM5NUUqRu
         Yhm3Wa0X3dQmj1OrtXNXYRy6qKvrijjLKUW6RvEwf1cIRb78HzBuRvSFKAYZOu/inzc7
         E/gYTVDjd7zmKqdu3cgJqXQYgCGCJcji6JIyX1zJQSXvQLzuI53KB8sdNVRhZh2kAf/g
         ioQrLtJhYYGBbBLgWcplgz1Lh5CONpY7rponuYcDjsZTnv5Gc2mg1zPo01yDpIoHL2Ie
         TiqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797181646; x=1797786446;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NVFhbsArubBqYyL1Zq4a/CDxpgVnU1iQ4Nu0+QThyjU=;
        b=ae1b2QT9Akzoz9CtAD/UD2zwsjBYhjeNDS2S6TvxGgi5ZYxLLGeJtq6gn2lycubsal
         yAVfrvtAUmp9nkI8hv7yfpN6xYLBhYmLwV28v3rMInwh/ZSZuAU5Sv4MDJxH3iB2OERP
         mUtD6I4q0MmJdf1z94EyM11jiw5LDY9nKrRzPTLVTpOwvFs/LyP0+YYMxm7t/1eW66s5
         Sq6NP2FRrfw4UK3TEn4IXeVvu58OMosEJvHo9hFh1MYdfRIu+/gunEtuKK8TNVNRNtzM
         IVRunFrMllhfDCHsfrx41SaJRszj3RyXVPXH8HoW4CPmMHZmPTk8JUAqfFd0cm1ZZ1IR
         Afdg==
X-Forwarded-Encrypted: i=1; AL+hErG0iZ998i4OQJo24BdzVeQURiKfVNZeT7Xjn8mVDWIXUuSuKSWSR+bIGoMDDJCzOCGzgj+CAhBDiGCQ5G0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcPVxusXUJohzL6x5+wpGm31stPmBjygN5vVypsJ8BNDud1Pte
	brdv12/TcOUWzvRgQcT4bZzV4BqhyP1IBA0YiQZbZGG6dX9SH1/V/a2IxKRmeFzU
X-Gm-Gg: AZFdTZchnZsO7vMom+ZQLpsAS7yMQ812fBPqKzlhV08cd5mrDc55ReBjvVt/dKSg0CT
	9Kgz4VBbfFrO1yc/0S/ninRW5jgwE0kZQXtFpRk1mh2wQG4frRESXMyRWkv7qiWcT0jlz55uPQB
	GDOqsbdmgIAn48JYpK8yST5ndUNGIZvT10QxhYYoKhvtyfOrr0jjuJWvYXVjJ4Ngbj4QaNdR63m
	6It4ovJS+el1+71hlrQ80fAfC6G9sk/7f736URXh7NNr9vXnc4TpI6EzgZPYG3qkAs8XmliE2qU
	OeiBPNVnrHgMihCbk9JkQBJAzHJ+ZnCGeJ8xBmX2xIbK67EFLP2B7D6NAjQEqY4GaIr7LBsGzdZ
	6C9w2mcJGYNmIF3acdaq9Y4X+vrTSwGCRudvWmB3aPc9+O9sNLaJOmZoFXisofCpSf+wNeqfeDq
	Uwlnv05+EBI3juvgvN+Tk7ODI2dqYpuAyHzywPp6qhHc5JsGys3nv99URnF0jSgBURcdvezP1oS
	LTRRO5DKXR1kIaJN5ZhTqXHGpVB/CY6QzL0aLGnLl94mAGkXyHudNdsVEErPbpM1kcpo3bwcUX/
	zbtzfqN8vC/kB1kxaNsjRNthZCzE3OaUTsvkNVR14w6zyW8825L9eI6alWjjbH31aNjxUmjtHFS
	BQaDD+EpVMIGHHxQ/
X-Received: by 2002:a05:7300:231c:b0:385:3595:5e87 with SMTP id 5a478bee46e88-389fc944554mr4616997eec.16.1797181645652;
        Sun, 13 Dec 2026 09:07:25 -0800 (PST)
Received: from nb-x1-03 ([181.94.226.15])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm21710272eec.3.2026.12.13.09.07.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 09:07:25 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Ram Vegesna <ram.vegesna@broadcom.com>
Cc: "Martin K. Petersen" <mkp@kernel.org>, "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
Subject: [PATCH 0/2] scsi: elx: efct: Fix point-to-point login and short Data-In
Date: Sun, 13 Dec 2026 14:07:22 -0300
Message-ID: <2e2c18bf-6600-487c-a96e-f592340d3af1@gmail.com>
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

Two efct target fixes found while exporting an mhVTL tape library over
FC with direct-cabled (point-to-point) links. Both reproduce on
hardware: an LPe31004 (efct, target) cabled to an LPe16002 (lpfc,
initiator) and to a QLE2662.

1/2: efct compares the peer's WWNN with its own WWPN when deciding who
     sends PLOGI on a point-to-point link. When the peer's WWPN is
     lower than efct's but its WWNN is higher, each side waits for the
     other and no session ever forms.

2/2: Data-In passes the count of mapped segments instead of the SGEs
     it filled. A short Data-In can fail when its final phase leaves
     mapped entries unused; seen with READ ELEMENT STATUS and
     PERSISTENT RESERVE IN, which fail with 08/00.

A separate, untested concern found by reading: efct_lio_write_pending()
sets seg_cnt from t_data_nents but advances cur_seg over seg_map_cnt.
If DMA mapping merges entries, cur_seg may never reach seg_cnt, so the
last write phase would not be marked EFCT_SCSI_LAST_DATAPHASE and
efct_lio_datamove_done() could call write_pending() again with nothing
left to send. I could not trigger a merge on my systems, so I have not
confirmed the failure or tested a fix.

Ciro Iriarte (2):
  scsi: elx: libefc: Compare WWPNs when picking the point-to-point
    winner
  scsi: elx: efct: Pass the filled SGE count for Data-In

 drivers/scsi/elx/efct/efct_lio.c     | 2 +-
 drivers/scsi/elx/libefc/efc_fabric.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

-- 
2.55.0

