Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075640;
	b=XrsHYJ1pn3KqqspTdKQnQayCmCm+K6RlzMd8GOl/RsIz479N+I3Owhctn3Rv5obWpzzo
	 JDzSYUNu2DHGqGm3VbSYB2LXjRdtRFdTKeNBtqDxaN+VD17Y3zOUUiJJ7+le05S+9qKV4
	 bPJba5q1E/4qw4wt4f9tt76J+9yxuUHohA1pNMB+VsnbtMefffXH0/jtN3HKLjgkZGayY
	 ANy2AIxUEL0VBpdEJOihY7Ok7gsVsD3oSq6Y/x5EK69MRpPT0FfQCExtPgZI9xxeKZtuP
	 pV1L7DbWmPwCs2Z16Wh8qqzrfqzOA3wDXMy1g0b9baCK1vuEro0t7lZlPM+xWFMl0Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=vmria6VU44B+ggSc6cTG39tYw16YADBxRkfw3gfp8sE=;
	b=ahOjrbNVXOtJffY8KqcqSI9FNTDINuqmyEcZtakJ6lMitCFanyLAJaehHVos1BiYdnDs
	 tdwdECjLPu+595aXR8EdbJUTHhwX2RFznje7E7AXEhe2mOgCL392lp2IUW9npn3bGuybM
	 tUVldaO2C/O2WVkFV7l8Eune7I8/VkA4oJa1DTxM5F7gr72ekqk6qGzNugTMu7WUk8Rpn
	 Wj5mPrF2HzWCiG5pQTPK/Neve9ytb+W0hgWqCBU7EgUlblUOugX4BGFnsU8/G2xZSwT6X
	 3LLg75ckdr6XdvIuWYH63sJH3yyXz8Ob/5il6H9MgjPoNk5bhdKr03WAZHyEore7Yag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r6pv3WR1;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3841606A33F
	for <fuse-devel@lists.linux.dev>; Thu, 24 Dec 2026 01:27:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3841606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r6pv3WR1
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38acbc73b74so2522313eec.0
        for <fuse-devel@lists.linux.dev>; Wed, 23 Dec 2026 17:27:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075639; x=1798680439; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vmria6VU44B+ggSc6cTG39tYw16YADBxRkfw3gfp8sE=;
        b=r6pv3WR1VJIK+jRc5Yw6p7kHokZwyQq2efhDyXvW4Rm9TYEQRofwWrLYjk06WO3hZD
         UkIgJBq+cg8DXw3rumbuNoPXe0R7hG0CgxymF5C0ffHP14SLXK+t19ZZVj7/4p2VUNh4
         ep/1fCeGbIj2LNvITVFN3xV+EFcOVHXEtAevd5nj0YuM1gPCwLpKIWVy5P8XUDV/bQ8j
         caTESIFi1Y0PztMismds87lrkMaQv7GqCCQ9ddpEnEgmHhkZkg99DEzS4/YwLzFhKI6V
         ungvirv6alUnK9F/NyNfdMq2YSjZgQ1s+UJ+/Zqw//BHvWtV62nc4Yf0qAviGGppGgKq
         L3gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075639; x=1798680439;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vmria6VU44B+ggSc6cTG39tYw16YADBxRkfw3gfp8sE=;
        b=YxuNVSBy8AEUXEohMrsv0SpHz+fUfTlrza3plDFVxVGd/qzj8LepI25edteZiaqOqM
         pJBAns9i13+eCzWaN22OO/DZEM/AESXFNCgmP4RXJKwc5N5SJYTXZ4faJUh6nWrR97Rp
         6EwS0mi/at7hl2di++e3N7Gy76RlibQ0/iEy1hc3xIDLtASli+2u/AKNOs6QqeZ2wRpP
         aPgW6YeatwM6tuuj+NOHIRQpiv6LxEtnLAbor7Zp/JSlNgh5R+XzxfbvMmIB1rztMbHB
         qZlP/5mjzX/ztHywQKBDfA1Z/lEsZTRMReFlaUXfxFI8517yGjCY4p6tp54XWNilDngZ
         NHbQ==
X-Forwarded-Encrypted: i=1; AL+hErFPCemFbkjJnKReVu5uBDnEuv0LQ6Dufe5uMS560ZeJSwhdLbdNH30SfVtDxkxYrMvAlSPdupendNy7@lists.linux.dev
X-Gm-Message-State: AB4q+uF++tnt6bi0Djm3pJLVAIvqIRzr4cCFczQxlCE4wpBlP4giPb7T
	tZUIG3HQla1KWb2TcJwojTguqZUYvxmkibinecFnhclBPdDTjzFMsKOr
X-Gm-Gg: AZFdTZfaThUtRekuDAGbGrUR3+ODV4yvpARrNAm+6P4zXr7bMTEIaITJnElT8iaW6QH
	YrbUfpx2qVhJEALTC+A23dKCk4xl2drNbEA8REyGTwhwvH8R5jbDQWxY3kpdF0PffhH9chWGnDY
	QXtQrP//wXWU0fKnv0KRCFf201oN+JyGRwCLSHEo+kAoz2l5+7Dv7LAQNV7Kr8igqMiGjnSD3fl
	xS5eLHGKNczDLYjJFVi/5e/tuQggusg/IGrmqYjFsA4hyW3WGyhAxNin1c1srUbj6hflyqfkFTh
	DExtPSECxAQW0/eLaWWUt0uCwFuI06+3XfTF+vMRjUvyjItdTkCPD5b1T1HdPosO9ZvjA+QiOd7
	S0++sbpKAJWUKFvWxOhLTtAIveRTgpG7gwob08yUyPlMZy/Y6gHfiWMHs8YpQolomX+HqTx8cEu
	Qkpc0KECTD/b6vwgDk+2VZ2xIgeLqSlnUsgdIPUhLd2bzpz3EBHcPMfsE/b3yGGRYTzfSOLu0lS
	RRhSQymFh9Argh7kmNwAz+00+bheJRny8dPC3qbM02YjKq7XbMugvCbh6coXGog3G8IeWtnlTUM
	BsCl72rZ0lZRcAmpBVX7SQlUlaA2pFNXcjD6WtK/XKfq0s7V+tD0+5OpwO6OWSZyMc/jXFZNRTn
	PGD/T4Q==
X-Received: by 2002:a05:7300:6d22:b0:38a:cb9a:8a8a with SMTP id 5a478bee46e88-38b278ae65fmr10922436eec.3.1798075638669;
        Wed, 23 Dec 2026 17:27:18 -0800 (PST)
Received: from U-209MVH74-1929.local ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm49228989eec.13.2026.12.23.17.27.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:27:18 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
To: Jens Axboe <axboe@kernel.dk>, io-uring@vger.kernel.org
Cc: Miklos Szeredi <miklos@szeredi.hu>, fuse-devel@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] io_uring: defer request file release for task completions
Date: Thu, 24 Dec 2026 09:27:15 +0800
Message-ID: <179807563564.84257.4255806979003968176@mail.gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>

__io_submit_flush_completions() holds ctx->uring_lock and calls
io_req_put_file(req, true), which can invoke __fput_sync() and block in
a file's ->release while still holding uring_lock.  For FUSE with
writeback cache, fuse_release() waits for writeback and the FUSE daemon
needs uring_lock to process the ring, creating an ABBA deadlock.

Keep the synchronous release for SQPOLL, where deferred task work would
delay the release until after the completion is visible to userspace.
For task submitters use deferred fput in the completion flush paths so
->release runs after uring_lock is dropped.

Fixes: aa001b5a2660 ("io_uring: put request files before posting the completi=
ons")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 io_uring/io_uring.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index ce264b3..9e0bfad 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1254,6 +1254,7 @@ void __io_submit_flush_completions(struct io_ring_ctx *=
ctx)
 	struct io_submit_state *state =3D &ctx->submit_state;
 	struct io_wq_work_node *node;
 	bool drain_done =3D false;
+	bool sync_fput =3D !!(ctx->flags & IORING_SETUP_SQPOLL);
=20
 	/*
 	 * For a lockless CQ, nothing is visible before io_commit_cqring().
@@ -1271,7 +1272,7 @@ void __io_submit_flush_completions(struct io_ring_ctx *=
ctx)
=20
 			node =3D req->comp_list.next;
 			if (!io_req_shared(req))
-				io_req_put_file(req, true);
+				io_req_put_file(req, sync_fput);
 			if (!(req->flags & (REQ_F_CQE_SKIP | REQ_F_REISSUE)) &&
 			    unlikely(!io_fill_cqe_req(ctx, req)))
 				io_cqe_overflow(ctx, &req->cqe, &req->big_cqe);
@@ -1283,8 +1284,10 @@ void __io_submit_flush_completions(struct io_ring_ctx =
*ctx)
 	}
=20
 	/*
-	 * Drop the files before the CQEs are posted, so they're released by
-	 * the time the completions are visible. Not for requests that are
+	 * Drop the files before the CQEs are posted.  SQPOLL needs the
+	 * release done before the completion becomes visible, but for task
+	 * submitters defer it so a blocking ->release (e.g. FUSE writeback)
+	 * runs after uring_lock is dropped.  Not for requests that are
 	 * requeued or still referenced, those aren't freed below.
 	 */
 	__wq_list_for_each(node, &state->compl_reqs) {
@@ -1292,7 +1295,7 @@ void __io_submit_flush_completions(struct io_ring_ctx *=
ctx)
 					    comp_list);
=20
 		if (!io_req_shared(req))
-			io_req_put_file(req, true);
+			io_req_put_file(req, sync_fput);
 	}
=20
 	__io_cq_lock(ctx);
--=20
2.50.1 (Apple Git-155)

