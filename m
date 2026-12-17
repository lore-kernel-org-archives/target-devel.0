Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491279;
	b=eYYvSc7Mx6VO0gj4jO0KFd9eqnzpEWSDzilKuQDq88jSMX8GiJ0es8aaKbYi51ZqXba2
	 HuwakGPpF4wMjTIJZKLzOaimwA7Q2J9ky955w0lpNN6S2elHokePZI32bUEEn90Ju6AfZ
	 Anr+u0LWnOzHwGfBmbCIa6Z4gj5sWiS/p04+RaUR/QB4/X4KQwXdH38Xv5corE1FSLBct
	 2E5ayGAOjlJ8VaC8ynS2xVMJCQVLjl7dM9yq7veq6t37uPKo/FJRik2FutrOR9YiBSduK
	 r7Zhc0soZtxr0KeaXu8S90/SfdZ4N3z2mnNKPv6Ur/Qlayff+NYS7NkaED5levnspvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gYCu8/kRPk8HeDsVt9OqEZhijDqFWkwZ21f/zWU2Wcc=;
	b=GdC9iV+mHtlOsnlMBWgZDi4CPXQShAEpFQdiTIKDq5Y+hiWpnbnbwuxZVgb8TkEZbnDC
	 nlueIpknQL8KGAeLczd3sEUc6zn3nGOdxbvKofr1qaDJxcvo2Vp0mE5MYlutZdHxYH9cb
	 SwrtsXdED5QwMHtveD2F3TjM9SbOMNnpIezSVIxFGOMEiyIiHKntkFQqU/jE40wwHrpvg
	 q/33xdccUraeQ2mSGv19EDYlgh8mGGTUf8seI0KoBMqymOC+9ApgZvnu9P0SPE/L40sRL
	 4vrYjFNuClgLT6wuwG+X7ECyJIYTuok9Dk8GMQ2Co50Tdq3Kt6UXKLFtX+aQ/JQ4Llw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RG6nSgXQ;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 254F3606A32C
	for <target-devel@vger.kernel.org>; Thu, 17 Dec 2026 07:07:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 254F3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RG6nSgXQ
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce12248de51so193032a12.0
        for <target-devel@vger.kernel.org>; Wed, 16 Dec 2026 23:07:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797491278; x=1798096078; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gYCu8/kRPk8HeDsVt9OqEZhijDqFWkwZ21f/zWU2Wcc=;
        b=RG6nSgXQW2jL7e5CQJ0fe+/l7AtF+O1ppwjdGlW4oj4y1eFFZuA0cElgZhmtXP0JpU
         7d/F8s+Xne5rZnfzhhxl/PvLyPTsRCCUHtijhTN5V6laQ+/aBFT82TugYdOTZCZqXn6+
         ZQmO1YiFkrsHK+AqMy6R8GnOgTsLwmeUORbt0U8UhipZSgD48R1cAdmIB3tN5AMENt6s
         OYfph01lc3QgbkCsdZkehpiybxR+qUzAFdYzkIvd8ld721/64l/FAKPwvF3cacq1vSOh
         cnWf8F9t42BhTC1P+lsGsWZL2t/0tbMuXNYeYFs0lIIDLkX7yO3DuJ+mlr3J8UBkA5HX
         YI2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797491278; x=1798096078;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gYCu8/kRPk8HeDsVt9OqEZhijDqFWkwZ21f/zWU2Wcc=;
        b=AVm+dAMf2Jv4ehZMsInZjd024CwXJg4rbsM31+HpkEYx1XtYEyTPeCh8SoubgYopl6
         DJMmpuHKoYB99RZ/CtvPD1NHVAipvo6Nw/ZPlatY7tD3leEXXwj2AnV8jpMeikKjvdQW
         9zIR+HrkyiY9CB81BCorCQHwvOK0Lkj8L9zjuvsx2NPp1A8gc0z2QHOrPsTM0FKMsk2b
         4aOVQyDwJPNQEksxl/9qflNEYTeAO6ud1tcNzpXDzhAZnwwm66iKBl1My9APR+GkILzS
         zDkAFXZpwvuDROgCZtsFKBYEiWtVjO4l1PKXItnJvbFkav311fX1UdfeTKynPbkxAFbz
         mKiw==
X-Forwarded-Encrypted: i=1; AL+hErGPsT++6xtqQQl+1omZK15tpCsxffJB8ssY1WXWOQxTd4FBbwi2eZ0Km1wCc6FrlctgACmJUiek+t7GZaM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqBVjJADDeG0/NXFV89eNDjgopTv/4Dwz7RczxBENqY3H7XyJB
	+RjYuhws6bzvU1xARukogouaVjOGzf0zAdxTOzMeF5HPTpOesXhwTK0QXP24A+iDqJ8=
X-Gm-Gg: AZFdTZdqc5bqRA3oaNQ+Qi/BBpzTLfl0WLHf5Ds/DYKrYsLWYlALkOMoWIPnxZxwtJW
	qWgerZUupztoIp4ILVuuRovYNnFPHqWuRIwAQ2unh1ZKbZZSnpujHY9ejsMHtQEQGOz/+qxZti/
	9nNfLFhOLoFd56UfMNCnfx1SyrefHkekaRjxu0WdMGDZFmF6Fre+bBN3r64MEbbjys/tIbIJ/G/
	9FWaqRHSXFosZ0Ve1SrTp9G7/gcFZc3KVLGCch/CoSLuOS+roDWjLI2VarFTMoqLcJAPEdv6am8
	c4k37e+STsWZDXwppvY19WUsdB5GH8Rgp9QcILmHT3oimB4FefI7Gy375UMI3sOIVSkgofnhLvl
	m6gn98ZPgHL2IVSIIgC2GZlEamBrMwYgVf4aTlwMy0OZcEAvxfe5RLSqWPXiakwY4q/2Nwc/5D+
	/qrd+nmt9Qb1AQmT9GHb5PktjonvKAvQn65lYuHVJ1Qw8kpFfHxS4TRYQkRmW0AxCLc9NjGNfvE
	Mu57+cF61XW6+VVuKIyEt1653bA3RURNEhqJkN0JjjtEcoAiw59xB5aR6iFn8oZb2Cr8OaG+V2f
	Ea75BRK1LV5PUK6kRaaMskq9O0i7xbmKvSwSbjE4cNczJvrPK7s7DICa9ZU2TJRi2qh/Kud+Sqe
	G3E4vxUBsg9M7hfxxrQESaduf5vfP+BMpfCRWLxInt2F5NDIbYt/ggnyMJd0trHScOKO/zq9Ovk
	eiwGcFFvrcGP4QbeX2ZmIg+1cQmk3zJHFOT46sQwsnEjerNEEy8wTcPsarCsMMXRH9Gid5OQq8n
	n+q334r8Xvdp4wFKqEvkzSus/CS2FaPk6FQ+bvsZh30FZdKBCbS1b4w
X-Received: by 2002:a05:6a20:734a:b0:426:15aa:86dd with SMTP id adf61e73a8af0-429e85a85f5mr1232875637.20.1797491278339;
        Wed, 16 Dec 2026 23:07:58 -0800 (PST)
Received: from end (ec2-13-237-147-153.ap-southeast-2.compute.amazonaws.com. [13.237.147.153])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf6be83sm4817820a12.16.2026.12.16.23.07.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 23:07:57 -0800 (PST)
From: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH] scsi: target: iscsi: Fix reference leak of a non-immediate TMF with an early response
Date: Thu, 17 Dec 2026 18:07:47 +1100
Message-ID: <20261217070747.99917-1-sujaltuladhar1231@gmail.com>
X-Mailer: git-send-email 2.54.0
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

iscsit_handle_task_mgt_cmd() takes two references on a task management
command: the initial one, and one that is dropped when the initiator
acknowledges the response. If the request can be answered without the
target core, for example a LOGICAL UNIT RESET to a LUN that does not
exist, it sets the response itself. For an immediate request it then
queues the response and drops the initial reference.

A non-immediate request is executed later by iscsit_execute_cmd(), also
when it arrives out of CmdSN order. That path queues the response but
keeps the initial reference, so after the initiator acknowledges the
response the command is never released. When the connection goes away,
iscsit_close_connection() waits for it in target_wait_for_cmds() and
never returns. The session cannot be removed, and disabling the TPG
hangs as well.

If the initiator then logs in again with the same name and ISID,
session reinstatement waits for the old session while holding the
TPG's np_login_sem, and every later login to that TPG fails, from any
initiator, until the system is rebooted.

Initiators usually send task management requests as immediate commands,
but they do not have to, so any initiator that can log in can do this.

Drop the reference after queueing the response, as the immediate path
does. Commit 3fc9fb13a4b2 ("iscsi-target: Fix non-immediate TMR
reference leak") fixed the same leak for a request whose CmdSN is lower
than expected.

The problem was found with Claude, an AI coding assistant, while
reviewing the task management code. It also helped write the fix and
this changelog.

Fixes: 186a96470195 ("iscsi-target: Fix ISCSI_OP_SCSI_TMFUNC handling for iser")
Cc: stable@vger.kernel.org
Signed-off-by: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
---
Tested on v7.4-rc7 (arm64, KASAN) with a raw iSCSI initiator, on
fileio and iblock LUNs. Without this patch, one non-immediate LOGICAL
UNIT RESET to a LUN that does not exist, or ABORT TASK for an unknown
task, or TARGET WARM RESET (refused by default), left the connection's
thread blocked in target_wait_for_cmds() once the response was
acknowledged and the connection closed. A new login with the same name
and ISID then hung, and logins from other initiators to that TPG failed
after that; logins to other targets kept working. With the patch none
of this happens. Immediate requests, non-immediate requests that reach
the target core, requests received out of CmdSN order, requests with a
CmdSN lower than expected, and connections closed while the response
was still queued all work, without refcount or KASAN reports. Normal
I/O, EXTENDED COPY and LUN resets still work. I can send the
reproducer off-list.

 drivers/target/iscsi/iscsi_target_erl1.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/target/iscsi/iscsi_target_erl1.c b/drivers/target/iscsi/iscsi_target_erl1.c
index 44b851e4a602..c56054570c54 100644
--- a/drivers/target/iscsi/iscsi_target_erl1.c
+++ b/drivers/target/iscsi/iscsi_target_erl1.c
@@ -951,6 +951,7 @@ int iscsit_execute_cmd(struct iscsit_cmd *cmd, int ooo)
 			spin_unlock_bh(&cmd->istate_lock);
 			iscsit_add_cmd_to_response_queue(cmd, cmd->conn,
 					cmd->i_state);
+			target_put_sess_cmd(&cmd->se_cmd);
 			return 0;
 		}
 		spin_unlock_bh(&cmd->istate_lock);
-- 
2.54.0 (Apple Git-157)

