Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764145;
	b=5mwcwcN8W1YEJOJKSVokeTuWb/zIg2SpFvZ5DTM1N+oQgOeKPaFZwph2yJj+VRA8e8/d
	 8dA3oSO8kscijsTWT3E5KU/bO0wO5aV2SJ9/6MkGP7rUSTVpX8x2ruxn1KtFS1OV1xG78
	 laidDe86p/otvwT7qPL0eKxvNoWNWX3hr8FN1ALluyo3BmytfOiEA7Pw4Civj+kjtqfLD
	 vhCF2ZwHKlKKHwkYStqoOPu5u5aYK2pCfAH+qCyH2mhRKmkOTbKl06izHL1W0ZJh5+Liw
	 ffpi1h69VWpqnMGrwDcDxDyywKpf2sxBjywfC9rlnyrG3EYJ5T4T6Ge7TWp7LJagw/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764145;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=t0QgFe8eR6SYgL8TRU8g+9/6iv7FwdFqDlmCSp9pFnk=;
	b=1h8wtLBlE8QWfsajb/zalEUCA8fYC9laGfqx4Hf23j+dEvhA3FArJwRMpRASwkQiLsy5
	 UT276o4naF5ViLosYVBZaoxAs3k6lFPH1/J/gnZ+s0U3m2z9Y5mMghTWSnOLiN59P/nq9
	 b9kLyZdKwSBu4KuxFRmzPF/thhEna7KLyJ8gh0dLcBuM/EsT1inSSH9lQlgFcbl6fhUbk
	 6juY9gKCOdMT6bremjIAcyBE4XvNxYhfSIhKVK0bk4pvckoFXrM9D1K7edKVymCvTIoJu
	 AN+ogL9RuOLGZUOSJy2jnyN8++vLOCZqdCosGZR+dAkkUix1fPQ2D1G4THRWf1FdoIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dwwQjnjJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3296606A31F;
	Fri,  1 Jan 2027 00:42:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dwwQjnjJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B9311F000C4;
	Fri,  1 Jan 2027 00:42:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798764144;
	bh=t0QgFe8eR6SYgL8TRU8g+9/6iv7FwdFqDlmCSp9pFnk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dwwQjnjJBOfZbAKgOyL/i/dfNTzY2+ZnOq81Dk5nWIchxZMe+jGeoR6dg0L7N8qj4
	 XvkUYdUULxrwNTbDhLjK6StDidViK7fIkvz8gE1G7Mbm2ssyp2OL3bBS4yjNGDuFjS
	 z1FHih+vKhjib5VzFM7R6YMUTlGkdV0qmrUxDRaMeI6eGKuWwUJS9sIB3YDng9b1UA
	 dqeHiputb28jA+AiL9YYK/T4marsj3uveDnxfxILYmEQM/OUDqdH3HEBnyE4VkNAYD
	 dqDcsWzOlrdAAa2NK7fiTiNhsX8MIlA8RbkkUTh0PTDYvJCOvyjyCEJ9Pn2JyNFzVB
	 Ebfv2qHx8uJ2Q==
Message-ID: <sashiko-outbox-294399@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: f_tcm: check the command IU length against
 the transfer
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?T3JrdW4gRW1pbiBTYXLEsQ==?= <sariorkunemin@gmail.com>
Cc: linux-usb@vger.kernel.org, target-devel@vger.kernel.org
In-Reply-To: <20270101-f-tcm-cmd-iu-len-v1-1-ae0d004af197@gmail.com>
References: <20270101-f-tcm-cmd-iu-len-v1-1-ae0d004af197@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: target-devel@vger.kernel.org
List-Id: <target-devel.vger.kernel.org>
List-Post: <mailto:target-devel@vger.kernel.org>
List-Help: <mailto:target-devel+help@vger.kernel.org>
List-Subscribe: <mailto:target-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:target-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:target-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 00:42:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usb: gadget: f_tcm: short IU path leaves unsubmitted cmd in
  stream_hash
- [Medium] usb: gadget: f_tcm: req->actual check runs after reading
  cmd_iu->len
--

commit 2e59628f7fbd93590f024c5c3dfff9087fc7837a
Author: Orkun Emin Sar=C4=B1 <sariorkunemin@gmail.com>

usb: gadget: f_tcm: check the command IU length against the transfer

This commit checks req->actual against the CDB length claimed by a UAS
command IU in usbg_submit_command(), responding with RC_INVALID_INFO_UNIT
instead of copying past the received bytes.

> diff --git a/drivers/usb/gadget/function/f_tcm.c b/drivers/usb/gadget/fun=
ction/f_tcm.c
> index 5b358acb4a64c..947edaca06d29 100644
> --- a/drivers/usb/gadget/function/f_tcm.c
> +++ b/drivers/usb/gadget/function/f_tcm.c
> @@ -1458,6 +1458,10 @@ static int usbg_submit_command(struct f_uas *fu, s=
truct usb_request *req)
>  		hash_del(&stream->node);
>  		return -EINVAL;
>  	}
> +	if (req->actual < offsetof(struct command_iu, cdb) + cmd_len) {
> +		cmd->tmr_rsp =3D RC_INVALID_INFO_UNIT;
> +		goto skip;
> +	}

[Severity: High]
Does jumping to skip here leave stream->node hashed in fu->stream_hash
for an unsubmitted se_cmd?

Unlike the unknown IU check earlier in usbg_submit_command(), this check
runs after hash_add(fu->stream_hash, &stream->node, scsi_tag).
usbg_cmd_work() then sends the RC_INVALID_INFO_UNIT response without
submitting cmd->se_cmd, leaving cmd->se_cmd zero-initialized.

If a second command arrives with the same scsi_tag before status
completion, the overlapped-tag path in usbg_cmd_work() finds this entry
and overwrites active_cmd->tmr_rsp with RC_OVERLAPPED_TAG.

uasp_status_data_cmpl() then takes the else branch and calls
transport_generic_free_cmd() -> target_put_sess_cmd() on cmd_kref =3D=3D 0,
triggering a refcount_t underflow warning and leaking the sess_tag_pool
slot.

If the two work items race, the freed slot can also remain hashed in
fu->stream_hash and corrupt the hash list on reuse.

Moving this check before hash_add() (or calling hash_del(&stream->node)
before goto skip) would match the unknown IU path.

[Severity: Medium]
Can a short command IU still read uninitialized or stale cmd_iu->len
before reaching this check?

uasp_alloc_cmd() allocates command buffers unzeroed with kmalloc(), and
usbg_submit_command() checks cmd_len > USBG_MAX_CMD before req->actual.
On a transfer shorter than 7 bytes, a stale or uninitialized cmd_iu->len
above 51 returns -EINVAL, which uasp_cmd_complete() ignores, leaking req.

On a 1 to 3 byte command IU that does reach this path, cmd->tag is also
read from uninitialized bytes of req->buf and echoed in rsp_iu->tag as
well as programmed into stream->req_status->stream_id by
uasp_prepare_response().

Checking req->actual against sizeof(struct iu) before reading iu->tag and
against offsetof(struct command_iu, cdb) before reading cmd_iu->len would
avoid both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-f-tcm-cmd-=
iu-len-v1-1-ae0d004af197@gmail.com?part=3D1
