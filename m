Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363258;
	b=R8AZfK9XfJfsNa8JQ7A9taRYo9NZYaKAifNm8wGfn8vjvzM3SEUsS4BPnHr33/JXb1dL
	 2BNbBBSRi7Bvrd6r/o/xhWJAElvxAt49fFShddyTGcjLMZoTUk/PqziL83wmaVyCgbPVV
	 OqnZJaCorQmigOjpoNGw83f4ha9V+VhYgNbdTWBphfkAmBLrxI10VqO8KsURNkaMREE4L
	 68yqTxz0AB3Q8AzyQtNH4Aa1RYVw7bymkWuf37R9nPZkQtBFOcux8LEbOFSS8vIhiGNQC
	 oQvcthxbm16cZLGLJJM+2vCk0zudcxZDJOPkyRHRie+fukau6DnZLrVyu0rJMFxTpxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=800osNx3yCE6zYajgX5+6qgY6lto58kn77yKJglh1m4=;
	b=IYHz+cS+rw5Nnakm4cjr2ZWrmqMtX00Sv5gzfE652uoaKVPmdHdDawwa2d/r+y3IZC/D
	 qiANOs/38RjOwPi9/sfqxgzO7CpFLNM81pl+RzqQoUB5C+3X+WkO8aKB5LD581GXf8Td6
	 G7ic09863gA2qjHT/Blvtw6mjrP9Y6DEI+9TRPRU40P8xjPZDtwAEhNq7vuH19FhItaus
	 271ESbPX7mMsfCORbPOiy6xcF8lFIGA9aZ2O9hjUhbB2fKgzLW/Tj5gdQpO1X4T9gOxHG
	 xccWAVBZtMB7uxlSawOnXbz8iECKXe6iuhzhlJiR04Md7UYRd0sJY1BQsmSY0gd6tNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sXBvyUG4;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93D57606A32D
	for <target-devel@vger.kernel.org>; Fri,  4 Dec 2026 05:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93D57606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sXBvyUG4
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55d360ca878so2637031cf.2
        for <target-devel@vger.kernel.org>; Thu, 03 Dec 2026 21:47:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796363256; x=1796968056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=800osNx3yCE6zYajgX5+6qgY6lto58kn77yKJglh1m4=;
        b=sXBvyUG4orv/V5aAGCuCZs/NYzW4VnK3pqQalEpplxKj6CzO/N8Sxe0z9oy30s2CoK
         52f+H9ZhGjUV+Tam4LgBDnunYsJbvSYwQ7VDO3pW9Xef3yQFP6tQYxmUaZcOZrnfCfxp
         KQoS3rV0tFdQZgbekjFaEVBWxUVImxzIDuBvGqhnpSYGi8Kq7IH67lu8q5mWMaSAdBFs
         eaOtq8sNRClM2yRH70PI1h4Vso2rPZIfWgaOj7n/MQt+iUqLuiHPc4fer4RBYPOkxGo4
         hJhANGoRusYmCYywR0ar2Qpfr3XDFdEkGSh5eAhPDb63vdGZRrRHtj7tuwsHxUsD3itV
         QDFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363256; x=1796968056;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=800osNx3yCE6zYajgX5+6qgY6lto58kn77yKJglh1m4=;
        b=t1NCBq+NY5Z1O7qc0aPmNT0qkugMnR5sWgK5dr+GTbmW8Z3JmYGOI/2ONR69JF/AN9
         ABxiekJYKQvY1TOnJGbjYZao2HiXnU8BCYt4iwC6k48vExcuCKwNP2/iSG5DOGcP/eyl
         6gW3TXB8sUU3b/U8i2KFlSr5AhmYUSLpVye6Y2hlnpOT4xk57+o1k9BnZlNOmiQD6RZa
         Pdt1HGn9iB9egsQKZl2d1FjfWJGFi0I5/1hnjn12JFR+ypah6dsK4sPlWSXxDFe7hzhR
         yPJ559HC1W2IsxMQEC/vYxzXFj7shThqMugeyHDO/EZGiXp0rpj5xRlp6Ub0DDBAlVcC
         ln0Q==
X-Forwarded-Encrypted: i=1; AL+hErEDUAPPUtwUEGstOHI8o34bzfg/QOaiR6tldkvgHLxZ5tZ/K4YvODTNgrb7jDQ1puwT+uCnBJBMg8M4YOA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8D7WOFTqG83iK553K6TfQKLe6Wh73XbrDNx/jTGOjsj9KvoD9L
	E0oOg9EwvIObvgOYGlnV2KcCmwi+2EnL1YwFV1nfkpH8EqgNfLHGdLmwPXia8bklCDc=
X-Gm-Gg: AZFdTZe74GxzBq6K2JSO2/uwR3c1DKwVUNTdspI+YEdbNUv+sabhvIQWYNfQJspd5eX
	qZ42zF+7medhpK0Fe0k/aYbvxLtyI8CQDyPip6WDFH2sKCAzu3mbACU02MjilDA8d/1Q5yEji6Z
	F/b38NCe/UjF1Y+1gOfyGwPpeAYHBEy1bcX8oy77SoKb6I3mjwjbrruRJNUhEizLqBWfMgFriN/
	aEsgo0xRhCnutx+HuHTE/ZhUvjerTsh7foAnp3cLauyQipsKZIT3atf3qdIhXLG/kH9yzq4cgOp
	6RyvMROKsBEttpml8o+ej/VRhTuLkjeBk6cluLQXLuxDJvX1B6noxSnds46JAB5aKQ0dTYnqTMy
	hJ+edBmZhL2y8Feb9ATb29edVYkJxEtCEgYZssNXyCcY0aD0rqITE1i9azQbludwdbM5FvGR1sH
	4I5ZyQ5ji9u++wzMoseuBHgvq8YyhlJyKzSNRCya9PrSJDjTGVBkXpMycaT6JRiK8t62AwnfmUw
	qdjm+PA5leJJpm5K8hbHA4HnEIY14ZcTqiGp2Q7TqLGv+KJ4gd3n988Htx7uDVRDPnekr8H4ya1
	f38vL+a+2aZ+f/DeJZPistMitAKFukkxZ4WpJILfRKYObTKv7XTaemoiq/nSFA/OjMUm/Yuq7VP
	M37neAqru/rjW1GWzvBiJzQ==
X-Received: by 2002:ac8:5716:0:b0:55d:6e81:2034 with SMTP id d75a77b69052e-55e38d7c767mr12236991cf.44.1796363256455;
        Thu, 03 Dec 2026 21:47:36 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:62:766c:1c4a:276e])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e3666ee05sm12414581cf.20.2026.12.03.21.47.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 21:47:36 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v2 0/2] scsi: target: iscsi: SendTargets reject fixes
Date: Fri,  4 Dec 2026 00:47:33 -0500
Message-ID: <20261204054735.45435-1-bugs@stellman-greene.com>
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

Patch 1 fixes the leak that the Sashiko review of v1 found, without
changing when the connection closes. Patch 2 is v1's change, rejecting
SendTargets=All on Normal sessions, which now closes the connection.

Andrew Stellman (2):
  scsi: target: iscsi: Fix leak of a Text command rejected for invalid
    SendTargets
  scsi: target: iscsi: Reject SendTargets=All on Normal sessions

---
v1: https://lore.kernel.org/r/20261130063456.58615-1-bugs@stellman-greene.com/
Applies to v7.4-rc5 and on top of the SNACK v2 series:
https://lore.kernel.org/r/20261202165734.51018-1-bugs@stellman-greene.com/

 drivers/target/iscsi/iscsi_target.c | 5 +++++
 1 file changed, 5 insertions(+)

-- 
2.53.0

