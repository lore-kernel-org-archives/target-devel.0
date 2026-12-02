Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796211467;
	b=m4T03NmEBTq8N8Ht6wEdF5oudCU4KqmLdYcguLW/uhUxY7YJEwbAeIfIbMz2j5p9krFu
	 cbPCq6kb1l0RCT/q5psY5y9y9cnf2STJruaBznWSgHiG+EbRY+UheVwQJvwbTVrRH/Uu0
	 o2tE7Ze4f92M+Br41vi1/VieBGxqJs3KFIufBOzYiF8fm1jc/Lbg6vSQED/7XfaKzyZmW
	 2J7W/zhxk2PKAf3pprQh6n4Gm52xk5c9pbRf9cTdswNg3Za9db4VLUitrg+wJT/iNrpJ7
	 QmAjuMgyVqkP1TycA+OdIgDOq6zbQk5ZSZ9oDNjJFtFASfhK7QR6hBWP4RPQOj9XjBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/+qt4TQuRk5mNNWePNiK6MwGTDdTkYsH2Hn11cyRK/8=;
	b=2qRzDvEM/CGC3nphG/8MH4PiSdN4mT/vOf+k+ZWt4BYxj9ms1zkL6MxEDtvzazXehwhB
	 gQBl+/YncBAD5PvCQbWGlosrNuqhTN5vh1ljbNq1zYtHt5CJUs1rVFEQeG/VsqOuBEWrn
	 1LHFDlcqxWfFrilEl03wG1s1XkdmYS+vq9sX3fd0enWCaDAG8eCURgadXQ368xjs3DKzw
	 rSZcAvoKJCnQGuCinj7hEO9MYrOV4i1RdFcbbOvflHRXL8XAR3WVJOvvo8oe7rFMksqWf
	 idf4zmVbEYbd+IuT1rdLpjaItn+sMZHAzJ3W7afGxldpGuxUk6uCdGieBXWFsxMQ3pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=txGO8ybc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A3A7606A31A
	for <target-devel@vger.kernel.org>; Wed,  2 Dec 2026 11:37:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A3A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=txGO8ybc
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3afa1c39d76so74009061fa.0
        for <target-devel@vger.kernel.org>; Wed, 02 Dec 2026 03:37:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796211465; cv=none;
        d=google.com; s=arc-20260327;
        b=TMJLZjxIzZecp2ZyMJ6VU0i3ZuXoZmSraZDbjW4k0LD2w2EcYMU5WYA097o4b3Kf6H
         ykDcNWkQDNvaUUGcmikh2ap2i1H/wZl6VZlbkqZRiF95sl39jckewbfx5VGvTT2ONbpC
         gdu6eli8wTRFNqO/T2ibleoG7DHRzmpdbi7NEXrMTbzxt0JThIgeW9UAmA6L1GaNP+be
         gr71YQyLtp2ZvsfuN9TnN2Tp/ypOw9l7hQO+6/8qoaaDfDebkqnNfOHNspD+95BrtA3l
         4eVkMPU1HwP8fiunHFgNNrxIbnS7Jfjjdz8CTgN5wdLdNA5snA5weQbqXJFhTrAWUhUR
         MOiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :references:in-reply-to:mime-version:dkim-signature;
        bh=/+qt4TQuRk5mNNWePNiK6MwGTDdTkYsH2Hn11cyRK/8=;
        fh=B+izIMTqkiDlnGjooQrZ5KBOBR94hdQ77wVqE+TRLCw=;
        b=AvBEFv8ebUt4jPQuPviw3zvOKEqKn8J7W2VdXu2tXnP+11stLxmfiUllDKH9bwtBZH
         /wLaMRQzIfIFqpFP9CutFXDboR9M+DTeIIMJlEVVSOSk8MWCPxv77Szoo7tOg3skaG4W
         D0eI02MoBQORhDzBLYBeEO5sVwrDxMWK4IP4bIjwyVouj5vLzwYoiY3axCUxTXPuz1/k
         befDDsC+BSCSHKV5Yp6Nr1RUQe+XSRp+ScIozhC0b8yXZjdwzr2Uqr9emLMv0L4onq00
         kJFoBk9dPs9wrPl/pLePXuecRpodUim11LozPZzOXEr3qPuSwSNI4PN+rnPuLSFx7DPC
         BZPw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796211465; x=1796816265; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:references:in-reply-to:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/+qt4TQuRk5mNNWePNiK6MwGTDdTkYsH2Hn11cyRK/8=;
        b=txGO8ybcE7hnv/ClFOqU6aBSab7NKHZNtkVKfrBibCelQWTIxPsnAGBhMaWkszaxN7
         +6n/Afm87UPrc17XnJJT8a2iokKVbjRlGO7d9FrIvuN3yjpyC2akQ4k2iBiNUijVTAxl
         zKHkiTzgn+Ahg2BHnKuz0ZRD4G6790uE2wSvsP0er+EXhlrYoId6oNSd1m3ygXCENYj9
         q+ls5RSztvt2IA9/rJfqjzqrMxdAc+RV4wooXtXh9zJ6eXmTMcMTUsqaw6rW7fOIi1Tg
         SpHh9AuSfTSrQ9kOMCZ28YZyvQ2QWQicK7BwH2nUDi4J3Nam+9dgvz8hpc2mGE50Xb3E
         7yHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211465; x=1796816265;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:references:in-reply-to:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/+qt4TQuRk5mNNWePNiK6MwGTDdTkYsH2Hn11cyRK/8=;
        b=nDOTiek9xu/nZsP2e4HhtbpCGbz6c6Xj0bHtLZpnSScohWgKyCPqL2nDnZk+fkE1pk
         Psb/NFLWumSMLvF+ux95i9FeLvT7zYGNMhJQjsgDY9liWs8PYTCnUuHNPs0WZVmWfIEF
         T83P+bhnrwF898Gs/Y50Gof/B9fQweDG+djeB0D07xUdCwEllFuOeUn/ga62f4B3kI4t
         kg/qZxJvG5NT+VZDyiwCJvlbitEWfNGcAlF88BUUzoZZyNMMq1Z7fszYWmhMbVet3qza
         2f2i2y7Lxs+0tylnGIvr83kHG7E60XT2bEMBT65JxuPtglgEWIJQdQKNTK/NOzce4SMy
         +oZw==
X-Forwarded-Encrypted: i=1; AL+hErENPj4OIjT1u9S6vDU2wz8mf9p+/dC1ZSuNL/cMksxi9bLn0Hs3NT/7Ki0l7onpQSb8j0a7aNR7afpRAm4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Y80r60/1FyeEmrJy+RA1pVFJtHZoPs6WyiOXVjAzdgxfhnFfV
	xFD3P4STJWDvgGt8hRhxdrYbh72xOJmCykE446ixpGVna5qKYCVsr6+k4XGqcXut+2PVGrPykIr
	khjtcVG2uEYKazAdacDt0cxYp4v3XldM=
X-Gm-Gg: AZFdTZcaYxPfTfW9NWOwYc4dMUMp07TrWzyg1+rXLcd1sXbcaI6T3Cj3hFraHao3TcZ
	K0vOBZtqvB2eoA7SF38ZXdorOAf1Kz6rw3Yd2KYd0fY/gunn6VW7q0rq69wEKONoP7Gcgrq6uWk
	vB6s0rR8GBjo0knarggbSV0z4lhxV6++PQQ/NkkSVraX9cveeVjXBC0StygQc55WdNK6azzF355
	pcb3UNkTNKHxEGQDZ+Ih52uSLA54Y+8Jd9qAEHS5gzBVG6GG6LJeInv9Bp5xWUfHHefqKE0SSf9
	lQatQXmKsEEDD9fMKonDVqNtOxjCKwcEzOaYqMPzjkE6/22EnoaBH5UjVBEaPWGwvHUeq519og9
	esHmoRfMh2cbwGBcEhineak0vocMHn+p46yU+Jq0Vi4KcuvISNfygAaV7VpkLuUhe3mAzeJBjjT
	vPAmM0uVzUkkY/3NEBXJGbvldb/rWyu8bvQe9Wt12dv/Ht3JXcKvKfVDZhzZzPb0VoLVIhYauk1
	3QfyfRwdYajnRuoqfcdoWvSrkV056tQeXdd9XuOM/cxzLYpO2unwAxLOZpoG9EdhepTi5YhzfjJ
	a34jFKd6
X-Received: by 2002:a05:6512:318d:b0:5c1:4e30:7632 with SMTP id
 2adb3069b0e04-5c1bc864f53mr12210988e87.26.1796211465135; Wed, 02 Dec 2026
 03:37:45 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 2 Dec 2026 06:37:44 -0500
X-Mailing-List: target-devel@vger.kernel.org
List-Id: <target-devel.vger.kernel.org>
List-Post: <mailto:target-devel@vger.kernel.org>
List-Help: <mailto:target-devel+help@vger.kernel.org>
List-Subscribe: <mailto:target-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:target-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:target-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <sashiko-outbox-215433@kernel.org>
References: <cover.1794739041.git.danjwade95@gmail.com> <35c3a401f78f153f5f36cec7072c83da11902664.1794739041.git.danjwade95@gmail.com>
 <sashiko-outbox-215433@kernel.org>
From: Daniel Wade <danjwade95@gmail.com>
Date: Wed, 2 Dec 2026 06:37:44 -0500
X-Gm-Features: Aa3M54pse25CwexZGUQPQdMQ_mmvVdDgv3ieOAo94VFpNyjbQCRThgf6W3cdvUk
Message-ID: <CAMn7ay9TYHNhxOoGHSYS5dJwXiMZ7zhgx10g+ozv+Ocff2neJg@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] scsi: target: iscsi: don't attach a connection to
 a closing session
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Ended up checking this. Both leak the session. I was wrong about the
timer, it doesn't re-arm in this case.

On Sun, 15 Nov 2026 10:59:24 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] scsi: target: iscsi: session leak when login fails on
>   ISCSI_TF_EXPIRED
> --
>
> commit 2ec69a848adc6f1dace5f53e352fe2730d42d6f2
> Author: Daniel Wade <danjwade95@gmail.com>
>
> scsi: target: iscsi: don't attach a connection to a closing session
>
> This commit prevents a non-leading iSCSI login from attaching a connectio=
n
> to a session that began closing while the login was negotiating.
>
> > diff --git a/drivers/target/iscsi/iscsi_target_login.c b/drivers/target=
/iscsi/iscsi_target_login.c
> > index f4df551817116..556ae5d2d501b 100644
> > --- a/drivers/target/iscsi/iscsi_target_login.c
> > +++ b/drivers/target/iscsi/iscsi_target_login.c
>
> [ ... ]
>
> > @@ -689,7 +713,28 @@ void iscsi_post_login_handler(
> >  		iscsi_release_param_list(conn->param_list);
> >  		conn->param_list =3D NULL;
> >
> > +		spin_lock_bh(&se_tpg->session_lock);
> >  		spin_lock_bh(&sess->conn_lock);
> > +		/*
> > +		 * iscsi_login_non_zero_tsih_s2() sampled these before the
> > +		 * negotiation and never looked again.  Re-test all of them under
> > +		 * the lock that serialises against the ->nconn test in
> > +		 * iscsit_close_connection(), and before this connection reaches
> > +		 * sess_conn_list or TARG_CONN_STATE_LOGGED_IN.
> > +		 */
> > +		if (atomic_read(&sess->session_close) ||
> > +		    atomic_read(&sess->session_fall_back_to_erl0) ||
> > +		    atomic_read(&sess->session_logout) ||
> > +		    (sess->time2retain_timer_flags & ISCSI_TF_EXPIRED)) {
> > +			spin_unlock_bh(&sess->conn_lock);
> > +			spin_unlock_bh(&se_tpg->session_lock);
> > +			pr_err("iSCSI session is closing, failing login on CID: %u\n",
> > +			       conn->cid);
> > +			iscsi_post_login_fail_conn(conn);
> > +			/* Last access to @sess: this lets close_session() free it. */
> > +			iscsit_dec_session_usage_count(sess);
> > +			return;
> > +		}
>
> [Severity: Medium]
> Does this leak sess when the login is refused because ISCSI_TF_EXPIRED is
> set?
>
> When the Time2Retain timer expires while the negotiating login holds
> sess->session_usage_count, iscsit_handle_time2retain_timeout() sets
> ISCSI_TF_EXPIRED without clearing ISCSI_TF_RUNNING and calls
> iscsit_close_session(sess, false) in timer context.  Because can_sleep is
> false, iscsit_check_session_usage_count() does not wait for the login to
> drop its reference:
>
> drivers/target/iscsi/iscsi_target.c:iscsit_close_session() {
>     ...
> 	if (iscsit_check_session_usage_count(sess, can_sleep)) {
> 		atomic_set(&sess->session_logout, 0);
> 		iscsit_start_time2retain_handler(sess);
> 		return 0;
> 	}
>     ...
> }
>
> iscsit_start_time2retain_handler() then returns early without re-arming
> the timer because ISCSI_TF_RUNNING is still set
> (iscsit_stop_time2retain_timer() bails out when ISCSI_TF_EXPIRED is set),
> and sess->session_reinstatement also remains set.  When
> iscsi_post_login_handler() later sees ISCSI_TF_EXPIRED and drops
> sess->session_usage_count, iscsit_close_session() has already returned an=
d
> nothing ever closes or frees sess.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1794739041.=
git.danjwade95@gmail.com?part=3D2
