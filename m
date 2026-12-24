Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075985;
	b=dDnzZtEA18d2JUtvuEery8fR7aJ0U+zr8sHlaLWkWPWbVi+YmT7e/DtqIb7K67hB5x21
	 4T7YPM3r9PPG4BOt0EZJAaT1syHko7pCMI8l4gFq9KeKF/m4oMVtc74lfAt22d1pC3LBY
	 VLjMu/1HTLdNs4V5Fjb86t6OCnk4vc1RGifIKx7SKZxt/cbkSgsVr8EjN02zgg2lqHPli
	 JNyw0rOdzHeQxvFM2+ntgJy3Cw/YGJnwIB1y1OCpcb2l3Fgq6lzIIJM9ZSM/RECE/5MzA
	 zIM8OFnFt624wzGLcgiJMirjmD7ciH/59Kz++0fhwmd3NXVuMmPV8Z6UChwGRXHs6lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gi/SCZ/8Th6BKN72PTFDoCEW8lZ86RyT1UDSl8itT1c=;
	b=VMdtxAAJCqsY2/W2a8y8thqp+59R17kD6Veizu8ZsVdwFZ4aIdFVgJBo/+Wj3PUYBJ1e
	 A0LZagI4LuZmBH5fO7Okw+P18pXpJnstX7e+6digIG1U7Sz3iSrSD7cr3m3NRfOOBAtGZ
	 1TiSTLyNekf20KdldSrBFzY+yE2WVKEM5vb366cAju+DCERuMZfQDdaYTlQKPRYC7peFt
	 CDpb4YoKTtSXbLge2/QALMSmgghFoth7nNriKEw/kHayNJMDXI7ETaqZJ4Zh7/5L9ndHX
	 v8RVrrJl18N8yqgcKL/uBu5xP/TMYEUAwNPx1aPiFK63XUh1/45XqBVMB2/EN0Lp8SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qkyLpb+W;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95A2B606A333
	for <target-devel@vger.kernel.org>; Thu, 24 Dec 2026 01:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95A2B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qkyLpb+W
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f7763c26e0so9874915ad.0
        for <target-devel@vger.kernel.org>; Wed, 23 Dec 2026 17:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075984; x=1798680784; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gi/SCZ/8Th6BKN72PTFDoCEW8lZ86RyT1UDSl8itT1c=;
        b=qkyLpb+WSfZ7oXhftiFKwRgUnE3X8zNgXoYt+8gM3QWE8+MkxlFRcXv9vdjuQew2Ic
         XPOaDUkpafsWq6Y2yGEl2SRtTKVTHAO8n/B0W09NgcFvOHClNJTRSskmLGuYKz7gI+ay
         3AsoimyxIZ88D07dt904vljeE6v6AxRvfJzr/FmIdnD/ve2SpVpGmiM+Cu+2wxQcpjo3
         SBONsRrQDYC/+gKmdp5BKF+exKuKmdaDhKOS3O05b2XVm8erE5LkQl1Hf/jgprQivwAp
         Nav8R1GKHCYpIhcnmhNNt4OWzJ+5qurcele0TFsSvx9nVVgoJm+6Ogmq3QTIL52YsRIz
         l6Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075984; x=1798680784;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gi/SCZ/8Th6BKN72PTFDoCEW8lZ86RyT1UDSl8itT1c=;
        b=eZkZ4VJ7IcthgwtLskpCFzFkRVQ/4mjFQtOc/grTt5tS3dpvd8vkmfoB9Ff5+Fbxke
         qK/3+Pb3JRXvq9Hrh4YQ7C2dg62bFV4G+xkrdshV9miGOrD60Gl/20Nj2sLuSN1Dewr2
         3jwc4697MII9fexibSXtMM0OEQoF0qdWp02FUgX2iXsox66m5Y5FV/Y0fFul+Ab9ElIw
         8GFr+8mKWWM9UrRVMGj/CsIf75Z/EPx/INrE0fS8JVtyR4fA75dxDO8Oi8aKYKJW7Dfb
         ICNnyruc9asF99BaH6EBLSfZDnaRrXBUGiR4o92zAzTfB0QW4nKQWu0tzh8fWJOGxDAn
         wboQ==
X-Forwarded-Encrypted: i=1; AL+hErHz/eevcyEIZszMB8Az6CONgosZO7jigw11r9L0iuOJntI2U0R4Q+4SMskR2KtWXiTaPDUUA0Jclw12eHg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqDud7j9WQGxiKlTVe/VsxrZrhdfiHPKabZ12xw64D/OhQy1eQ
	xeq6NjeIhpBNMg0aGbS2shkSQQtyYRkLvwrxIvH5zcaZ6h42m172FY4hcVMHaQxrTVtuW8A7
X-Gm-Gg: AZFdTZf1+KlQc8ysFzQge7t7MtwuxZdqRpNLvC0vWB1s7OwwkYQ1j4JjyNeCvJH7qz2
	XQR1FOr/xkzAwk8EME9We25V3cOAsAFRU63/7+3tQ6X/kWFqKgmEKn5417KYhv2CK/DsBCYu0hq
	lrkp2oWcU3tCcKxYpYRKRD2/NX8BId5dWnD8rPqLLGdDA0tAuCPNoZ3Gx4iHgXmo/4EkwaqKUal
	u8JehcE/eVCPT+7Tt/6EGpGNYMTZEoB4WVyBRqYDcv0EwAGeVegYt6AePcHKNKxbS6TcE5oy4zE
	8SGiWRpyM3+h9Nt4olWTVaegogPjZ90KqY5XoKH6B4oHBtSMkJU5vydfJ/8lnoAPV98FnT0D/OT
	f1KlDPnnQoQnWNWBNJ6HRfvBkTUmIQufaOq0eYnzToJZk0nHihHBqOMePo65SGGKBwkxJVenp2U
	+l0yv7HgktshKz67ikkGQeCRy9hrhDIFSJSkgWfbPCDXG23Vn47BD9otfT8oNFomU1+kPYvZwlx
	IXVfjQrmYI598NHv/62LpycfE6OicyC8KfRLEC8jNgQ1Rb96pX04HMAVsM45ZqLV03eCLral3tw
	mplUkC6Rm468cx8YHPcyzkuifsE2pZffncuNkvuA0iy6uptDvsm40yV23CTD8OnuW1vghSbUjiq
	z+hQaLs5ocZgTUG+k0Qi8QACYbIVBiw6l3RqrOHQSeXdnN35LNHhFWLNWjXEjpnnpOY/r1u2Hxh
	IkeXU2FttCm5gGsMNibAQDrfid54qQ3myQ4FVeLBfvhLxStpV8w6pOVcDjWM5VbvH3bESnAE8A6
	BcChzKQ4Nsuf48WAKwaITjm+/5Q9ASpCThRF/uFdY6aQqat175Tf1MULRcMfmPzEe7RdS7XC6NT
X-Received: by 2002:a17:90b:4c45:b0:3b9:d165:97e8 with SMTP id 98e67ed59e1d1-3bbbb4a13d9mr6794075a91.10.1798075983866;
        Wed, 23 Dec 2026 17:33:03 -0800 (PST)
Received: from localhost.localdomain (14-201-175-51.tpgi.com.au. [14.201.175.51])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm22905370a91.10.2026.12.23.17.33.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:33:03 -0800 (PST)
From: Daniel Wade <danjwade95@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Maurizio Lombardi <mlombard@redhat.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Sujal Tuladhar <sujaltuladhar1231@gmail.com>,
	Rongen Wang <security@nitrohex.com>,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/3] scsi: target: iscsi: factor out iscsit_stop_kthreads()
Date: Thu, 24 Dec 2026 12:02:39 +1030
Message-Id: <43f05f8ba2ac0e5cdef5e10f7420e5312b047020.1798073391.git.danjwade95@gmail.com>
X-Mailer: git-send-email 2.39.0.windows.2
In-Reply-To: <cover.1798073391.git.danjwade95@gmail.com>
References: <cover.1798073391.git.danjwade95@gmail.com>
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

iscsi_target_do_tx_login_io() stops the RX and TX kthreads and releases
the bitmap slot inline on its error path. A later patch needs the same
in iscsi_post_login_handler(), so move it to a helper next to
iscsit_start_kthreads().

No functional change.

Cc: stable@vger.kernel.org
Signed-off-by: Daniel Wade <danjwade95@gmail.com>
---
 drivers/target/iscsi/iscsi_target_login.c | 17 +++++++++++++++++
 drivers/target/iscsi/iscsi_target_login.h |  1 +
 drivers/target/iscsi/iscsi_target_nego.c  | 17 ++---------------
 3 files changed, 20 insertions(+), 15 deletions(-)

diff --git a/drivers/target/iscsi/iscsi_target_login.c b/drivers/target/iscsi/iscsi_target_login.c
index fda04eb..77d4d0e 100644
--- a/drivers/target/iscsi/iscsi_target_login.c
+++ b/drivers/target/iscsi/iscsi_target_login.c
@@ -644,6 +644,23 @@ out_bitmap:
 	return ret;
 }
 
+void iscsit_stop_kthreads(struct iscsit_conn *conn)
+{
+	if (conn->rx_thread && conn->rx_thread_active) {
+		send_sig(SIGINT, conn->rx_thread, 1);
+		complete(&conn->rx_login_comp);
+		kthread_stop(conn->rx_thread);
+	}
+	if (conn->tx_thread && conn->tx_thread_active) {
+		send_sig(SIGINT, conn->tx_thread, 1);
+		kthread_stop(conn->tx_thread);
+	}
+	spin_lock(&iscsit_global->ts_bitmap_lock);
+	bitmap_release_region(iscsit_global->ts_bitmap, conn->bitmap_id,
+			      get_order(1));
+	spin_unlock(&iscsit_global->ts_bitmap_lock);
+}
+
 void iscsi_post_login_handler(
 	struct iscsi_np *np,
 	struct iscsit_conn *conn,
diff --git a/drivers/target/iscsi/iscsi_target_login.h b/drivers/target/iscsi/iscsi_target_login.h
index 03c7d69..02c5f6e 100644
--- a/drivers/target/iscsi/iscsi_target_login.h
+++ b/drivers/target/iscsi/iscsi_target_login.h
@@ -20,6 +20,7 @@ extern int iscsit_get_login_rx(struct iscsit_conn *, struct iscsi_login *);
 extern int iscsit_put_login_tx(struct iscsit_conn *, struct iscsi_login *, u32);
 extern void iscsit_free_conn(struct iscsit_conn *);
 extern int iscsit_start_kthreads(struct iscsit_conn *);
+extern void iscsit_stop_kthreads(struct iscsit_conn *);
 extern void iscsi_post_login_handler(struct iscsi_np *, struct iscsit_conn *, u8);
 extern void iscsi_target_login_sess_out(struct iscsit_conn *, bool, bool);
 extern int iscsi_target_login_thread(void *);
diff --git a/drivers/target/iscsi/iscsi_target_nego.c b/drivers/target/iscsi/iscsi_target_nego.c
index 9bd4a6a..cf81620 100644
--- a/drivers/target/iscsi/iscsi_target_nego.c
+++ b/drivers/target/iscsi/iscsi_target_nego.c
@@ -362,21 +362,8 @@ static int iscsi_target_do_tx_login_io(struct iscsit_conn *conn, struct iscsi_lo
 	return 0;
 
 err:
-	if (login->login_complete) {
-		if (conn->rx_thread && conn->rx_thread_active) {
-			send_sig(SIGINT, conn->rx_thread, 1);
-			complete(&conn->rx_login_comp);
-			kthread_stop(conn->rx_thread);
-		}
-		if (conn->tx_thread && conn->tx_thread_active) {
-			send_sig(SIGINT, conn->tx_thread, 1);
-			kthread_stop(conn->tx_thread);
-		}
-		spin_lock(&iscsit_global->ts_bitmap_lock);
-		bitmap_release_region(iscsit_global->ts_bitmap, conn->bitmap_id,
-				      get_order(1));
-		spin_unlock(&iscsit_global->ts_bitmap_lock);
-	}
+	if (login->login_complete)
+		iscsit_stop_kthreads(conn);
 	return -1;
 }
 
-- 
2.39.0.windows.2

