Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749088;
	b=fMvLT6D8NhkyTzpeT+9eBBPrENa5W6xCk/Sglyf36dtTsayyFEl+owDlMNU8IzE7OjYI
	 D5hpKqMfA9Crdj6gcQym+FPveFJx6AFBdtqBEqLL560IQ8KtV1+Vsf82ePg3K3evzL07Z
	 0Ictcc6szoelhFT5vJ7kElRtCGLcJ2JRTDvCnN1L5lhWNXfOSp2eKwQrJVe0+TAs4vPJ6
	 1sdVFpA1W6oO+4YWQ0+BuNwrEohJJy4raSVwtwcUWmIKbcX9VksiVeqqoX34JwLtMtvIl
	 EJA+uWDrTMFimSbUZkNX0UgZ+zq6G3NgRCFMW2ji/VoTAYw+kN2R4Uz5K+NdfUDu/Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tscOoJl7+wJaz8U4Dlqt2MCEB5eZI/X5BKK0e5g34Uw=;
	b=MF4U2ZdTaBchXvvMeCOWBoqZDVk7Z4G+9DCtCIjYNNEV0IO8CVDxgJKl8h4g7CQ1HKsE
	 +HWzxbKc6RqqliwyJiICmJB2Lv+PLr3PVirEMWH8nRZryVqc5nEmr/NE2+qWbJ3lFhRNd
	 nyrTfX38p/OFINbwJ4Y6qenYg3NtRu1meD+QyYEt+NnxTa9QdsGnZBt+eEf4FThDWOPwh
	 UHTPvK5S+D/5qx5Nk/68/+WWD4IJqjzMp/N7DIU0qGWOEFmfIYd96u+m298BNv/IUKwIp
	 DSFuPr6+9gSJp7AAt8Btus8TvhujYtAWfYAeVcmw2XgVcdoyL6zPUYxVdrc8xolrkQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y5nDqlFj;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31622606A685
	for <target-devel@vger.kernel.org>; Thu, 31 Dec 2026 20:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31622606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y5nDqlFj
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38ab58f2d41so19531658eec.0
        for <target-devel@vger.kernel.org>; Thu, 31 Dec 2026 12:31:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749087; x=1799353887; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tscOoJl7+wJaz8U4Dlqt2MCEB5eZI/X5BKK0e5g34Uw=;
        b=Y5nDqlFjr9XpOsDA1c1J9xAmYRWSXL9PnUwAGkGoJJJmM21jlJfSj4FChMjBcdqbhO
         iAZ5moNNdERTYb+zzkOV68M+/DqEZJNh2/sOdQ5oOVC9M24OE8nPmltQziec0utr8qZ5
         HYPqIYzgQZZPl2i1aLQh0ELQQ5hHTZjNfoCEZUU7C7dm7ybb2tQyO98/W39nKcQmw09J
         XJtChDFQHpo94noGixzdr3ByctgFyv7WSO4/GrAhoF5OvIK+B49xmnfF+dovaDfsl52l
         f2eGR8ZgWnvFno3s7tmbOFqj9oI1ocydeWShQmoG5NfSKO1qGNdAcIcdvecJIRV6FKpv
         xOJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749087; x=1799353887;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tscOoJl7+wJaz8U4Dlqt2MCEB5eZI/X5BKK0e5g34Uw=;
        b=EBQPCmVwjNNrGCKs+zg3x5z208s6v47BEMdBCkn2YVOGIflNqd9wfxjiRILCgyovyc
         PZ8Qt1MR9ZpjDyAIon5Bbsmtjfylf9sCWAZ08UybN7TcNnxemeJ49MbzgRJUPvXxI8TR
         BKnK8FRX/AzK6KkXv1D+lT4ZtkuONE9wzkdJXPJKl1BzXcnbKInpp0uPZpW6ClvRW++D
         8g72+u6/7f5pL+ZQAH0boBpAuIJL1cTVhJdGmJ5ZtRcAxAIeshP70pd5mJUzrLGwFCzA
         E01cK+36Be8dEQHTNDPIKpaJI1Nv5zZ6P6LtpUtp4h6wk06L7Jx8DZjop6UXeXB18yAw
         rnUw==
X-Forwarded-Encrypted: i=1; AL+hErEkyXXmkVAeF1RTPiY+7fSx+5O5XVk2qt/xliib8m9T+ux5M1UVgyPLYtAF6JiUEjwyjR1SInCTqGzmCZM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGt0J4lixx7b1oXQD64zmr1mHMHcX4uuwWdZ51zsmdHxPkYv4/S
	JR2W41jCeeED5dtb2JnBql5JAMsy+VtkICZW1l0zm4BLiB89YheBIznd
X-Gm-Gg: AZFdTZdRBbpRbtfc+u66U9iQnn/bt5qJaquSVIrU0Cz8cYjavMRPon65k+TqbaSIcXt
	mJ0LhuZ6Dx69IAcsv6nmZT4m0MohdylOhHAQkXJ5VMoNw4GNnhUV+b9/I+PeLwaIjBRmeczt5KK
	v2GNJlYIY5aO1PKFax35WaJ/noWQ/4XYndBEDKw1V9c2kQnQC+maMXl2kquyy4GS2OTJ9XR4Xx1
	8otA+yiNZb+K7aOLUupCBz/GvQQfqOvoRpzZ0xoLVNB61P50/6LgjeAdAHBFLOHQCa3OXq139Gz
	O04MqNRiIb1QTujOqU4aeXFMj4m54QPnplnbhP+XjN7Il6UgRnvJK8mRR6lB75yEqjn24ElA99L
	TwTC6pV2gXeZIBA8tJFjWvPmfS3II7FhHrbChOzpZRXdIKMFOEf4D2O6hPvbZLkQos6it+6mJOK
	xF8GTAzfIgIxag3znVF71EpFvowBYX8ckxN24xjA71XycLVarUJIlalk6yKmgo6c94FidrdJz38
	1kZ8RAgnuxtgQkChhatoAAlNDBkeBUnYJqYWRciiafHBzUem7lFm946VYrGiAJOXpwiqPlLt/i7
	E9IhQVb6ASc3PTJ8G/dAntmEyA22ZSmN+Th1
X-Received: by 2002:a05:7301:2f98:b0:36a:15cb:30bf with SMTP id 5a478bee46e88-38b278cfbf5mr43477420eec.13.1798749087292;
        Thu, 31 Dec 2026 12:31:27 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm118949161eec.4.2026.12.31.12.31.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:31:27 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Bodo Stroesser <bostroesser@gmail.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] scsi: target: tcmu: hold a reference while on timedout list
Date: Fri,  1 Jan 2027 04:31:22 +0800
Message-ID: <20261231203122.3228400-1-0xbeac@gmail.com>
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

check_timedout_devices() removes a device from timed_out_udevs and drops
the list lock before taking udev->cmdr_lock.  A concurrent
tcmu_dev_kref_release() can see an empty timedout_entry and free udev
before check_timedout_devices() locks cmdr_lock.

Take a reference when adding udev to the timedout list and drop it after
check_timedout_devices() is done with the device.

Fixes: 488ebe4c355f ("tcmu: move expired command completion to unmap thread")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/target/target_core_user.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/target/target_core_user.c b/drivers/target/target_core_user.c
index 481b16f..71f0fdc 100644
--- a/drivers/target/target_core_user.c
+++ b/drivers/target/target_core_user.c
@@ -1554,8 +1554,10 @@ static void tcmu_check_expired_queue_cmd(struct tcmu_cmd *cmd)
 static void tcmu_device_timedout(struct tcmu_dev *udev)
 {
 	spin_lock(&timed_out_udevs_lock);
-	if (list_empty(&udev->timedout_entry))
+	if (list_empty(&udev->timedout_entry)) {
+		kref_get(&udev->kref);
 		list_add_tail(&udev->timedout_entry, &timed_out_udevs);
+	}
 	spin_unlock(&timed_out_udevs_lock);
 
 	schedule_delayed_work(&tcmu_unmap_work, 0);
@@ -3312,6 +3314,8 @@ static void check_timedout_devices(void)
 
 		mutex_unlock(&udev->cmdr_lock);
 
+		kref_put(&udev->kref, tcmu_dev_kref_release);
+
 		spin_lock_bh(&timed_out_udevs_lock);
 	}
 
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

