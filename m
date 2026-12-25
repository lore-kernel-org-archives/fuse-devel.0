Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798157236;
	b=B7e+BF2cfQXUNKzGf10dBJhgo+YMzm3ZtIgq10UAr8UxS4rjaQ8B8a58/kLZ8UsJrgOK
	 82YCCzVrrrZXGgSSlx+JCSC6nN+jjtgVxJTmXGOvD13p6kGtABV58ZBHGFfHf2Hr8/YV3
	 hjdEERa/dt4UrHmGy3Fjzgbihu2yPuu5ydnpo8zwOw0VVUba+RAo3LzstmuDtOFbc0dZW
	 avmhtZERypC2WETptxBNixi6dL89vRFuNEBLOmc2SMZWOpjbd1QauszHVQtPc5OoeHIm9
	 vUD/U81gCuXdbiTOpy50IE59yDbezJB9EUcBQxfsCcHPHiBj72gW5BpC9qj0b59iECA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157236;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uE1CNUHMTUEXIbIJy0+/uiy9CVQ74bOdvM1DhqOU84Q=;
	b=m8TTW8A0Vo0FYzKgri8uwaNEgbb7E5A1JfDi0w45xBBrUZ+9iAMHMuVQ4fM6Hk06wvDe
	 cR5LUs5rmuWkQxBBN/pFaYIAV16qhno7s+x0+zZT7TAOxsrg58BFEcaHI60zirsTAiFt1
	 SNXk/Ac4y+jN9nsdRxKEXEs4B9HVYhFpVr12g7DRpYTzSa/Z7Ul1iAjZ0PWj1BazLY7V+
	 vALjDt3U3qgA2pB+Q34WDXzSXjzXzOVTOVo7MjL5VBtJBfoNvZDfTpTpLjpLtLfe5zfXz
	 lR3yiCbofEdnM5XMPYOrF+T3IZQ8kx1EDidWm0CrsOqcDe9/DyqSaUXE/SyVleSKR7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bsbernd.com;
	spf=pass smtp.mailfrom=bsbernd.com;
	dkim=pass header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm3 header.b=g9MCV62r;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=U8prlcUN;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 359C6606A31F
	for <fuse-devel@lists.linux.dev>; Fri, 25 Dec 2026 00:07:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 359C6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm3 header.b=g9MCV62r;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=U8prlcUN
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id BE1B61D000BB
	for <fuse-devel@lists.linux.dev>; Thu, 24 Dec 2026 19:07:15 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Thu, 24 Dec 2026 19:07:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bsbernd.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1798157235;
	 x=1798243635; bh=uE1CNUHMTUEXIbIJy0+/uiy9CVQ74bOdvM1DhqOU84Q=; b=
	g9MCV62r2mkkkNodPY1j+G7vQDIQZha4HBCV0V3dxcQ+2XjIiTnqBg9Mo98/qAqa
	gfS0Br8bjWA0bEd50bZvEHt1MEQyHB1yHVdOQKzIhtM241fR4NdrrWf6SO4awiyz
	RVbxb6j7OAcvrlmR9Rc8MWAt2sQysidJbhYM0TffBb/J5GK0NayZ+vTOqWwSfYE0
	OcP8O5EjsC24yvbo226gd9IOL4Efym9a8JgJKeLWUWTL9H3dWtxkw2ObcpAf6KaY
	4K10A327tTSH9Y1zLTLkq6lpANoBnVS5xy4f6KQ/1td8WElzT67r508/FxPwDFOh
	AZwVjz+X2yA09g05Rfv7lQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798157235; x=
	1798243635; bh=uE1CNUHMTUEXIbIJy0+/uiy9CVQ74bOdvM1DhqOU84Q=; b=U
	8prlcUNwm2yFnEDEvioLl0aDUUAG+1PWvEUgDz7l+15PWHhEgms/A9+J45iAa2mQ
	rbow9NT8q1spvcHP4ibnogZeTRQIjYQYMIja5VokprEWO9V3NmST5ClqOQ99JhL5
	tRVXLda1QiArdMrWYPeGfWBBmMlClxDUxSjoQdf6l+W+4FPaVnf88CN7Kxrg11gm
	QBT/36VKb1RaUwwGzOD8rc/EDEfDz/XIbk56HiYy+BixZu583xRaqUgdbjcgCr/p
	hNrEvrAovAGzSGymhBtl/Z+v798ZPYgRRtYGgP5ihuq1tYzzcXobEmhBI6OqlSrR
	dW7ddiukGwBjs1xFgMOiQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bsbernd.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798157235; d=bsbernd.com;
	mf=PGJlcm5kQGJzYmVybmQuY29tPg==;
	rt=PGZ1c2UtZGV2ZWxAbGlzdHMubGludXguZGV2Pg==;
	s=fm3:rsa-sha256:lKtCC/z8y6gqVRhjZw3awaajFNlJeEH2aTnDrZCAMS7BZDT
	aF7neliQVV6TSTRRSW6WervRX0wS2yGpTwde7gYvGCuMZQY7bv7rK8IQrkTLMBiY
	SPgsUt0fJw750Cdi/5jNBfa65nw/fuTBEDIAJv9lacSyJ9XNPj6wdT4yE62U7gSg
	77rP8lngSFP9G3+W/UDdEyhHsoCXsKQYvb5fcXhvwDHV6sHojivD4xjBwxlR9Ru+
	M7J7OZRHoE2QoxJAcyJPJlSY+htZz6sZulXWyoiW1vRZjSZ230eIPf0ey/77HQjf
	mC4yctHmkCf5VOE7huxja670cIzwVYJWv4ZV8CA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:R07XewA2gAsjAzpKRz1REjYOi8QEdowT63ayXo22wk4=:7CrBwQzgq1e3OqkYYHOwzfNDMwNa16gso3EtFc32pjk=;
X-ME-Sender: <xms:srMta0e5QTH1X5weRpNEWhnldazCV478GEhnW7FpPSLyjUclGgVtug>
    <xme:srMta1SoTvMY7yGPd76sEpjs3Ukz5mTnOnt2xWf6hGyvqkRVfcJTOskH01rLBItha
    9JKlquJF0x__BUEX9p-g40Kw-k5Lp9tGyrnAcd03SSi-koLMRIjFw>
X-ME-Received: <xmr:srMta7vhtdybR2gFqhp_RIRAbAbIG-7MGjuIDsW66CoeRHzMnzJ__kS_ESGisSmTbSWAOPCcPlaUZYpWujgPEAq4P1eE7MYsRtgEHsKiZS-vwPvQBQ>
X-ME-Proxy-Cause: dmFkZTFS8p6kPseG/sz4LiiqmDHFuALmMwcSJghxsB7LN4M9wsRlspqM8u+qQ09yH7zeBa
    IspnBhS606fYaK36RC5nziSDtnzk2YGhPlDiXzh9LnIoro9Tooe3A/tp145IvXSRYq4ei7
    s+/p9e06z4jW+gBxOi6RJqR2D2kUtMyEY1q7wCPeomPOqmrinjL5/JEOd4UxSsbYfV+gBF
    sSvpliBbv1VIcZCirLiWP7UM5MBbtuYZEA9+xxVQC5iUeYcER6McrP/dqfRsOeH2vaSY2r
    JuUD/Nj7Kg/87CXArBoGVJxg6J+ZX4E0DBW/Gi5lLlp90MS9axz7vdoYj8WGfC02WExMTN
    1qc/J5HXNINrhIwYYmESMu+zpySLKhnah+1POgEe/ThA8qlrrytMMND8KHSlL4gCjx4wXj
    wJos1mcEUi5jcWGV/ckF1u6FvkgUJkg42WQTx/HfwtqNxaT+bF4cjPZ6dHEDMZulnMEuj0
    OWPedQXRuocHtQgxpnxQRDyOe3ORCwYbCuZ0twqfqRc8ZVzLofZTYbsabZznRgh9DgYE+a
    rTCIkwGMN7GJCfDT1wTcWDFwLT/9Oe68Ve5O8uLtdtVcGxYamvoI0Wk4vbDSP6PY5FyboN
    F9U9uIoO7TAR+qU7c0kD8fY9RDT+wdeMCNAZj4emN5L5IvUgigEDu10+SxfQ
X-ME-Proxy: <xmx:srMta2c8jBmHvgTQUayx3eN4cb4RLI-a6fWC37XzHBDUz8XIfIe2nA>
    <xmx:srMta1bQLAgmCpUEq9lVjfquE4MaL8RLeeZTcqJw-hzc-YkMDy_wTA>
    <xmx:srMta4b2QUJ3vagWEjiNPJVxUnCzV8npyff2xFowuH94F3Ag955edA>
    <xmx:srMta6Kr3XOobQkuo1BhbQcZa80yXjd35xssSAnKsuEbuBw16P_a-Q>
    <xmx:s7Mta5VRH5u__t8NfL6BTaZd5SYsQj0hTVq4Rf0LSnsp6U9B73wColA5>
Feedback-ID: i5c2e48a5:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 24 Dec 2026 19:07:13 -0500 (EST)
Message-ID: <ab106bd5-bc69-41cb-b25e-d628b21296f5@bsbernd.com>
Date: Fri, 25 Dec 2026 01:07:12 +0100
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] io_uring: defer request file release for task
 completions
To: Ruofan Zhu <zhuzhuzhuzai@gmail.com>, Jens Axboe <axboe@kernel.dk>,
 io-uring@vger.kernel.org
Cc: Miklos Szeredi <miklos@szeredi.hu>, fuse-devel@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <179807563564.84257.4255806979003968176@mail.gmail.com>
From: Bernd Schubert <bernd@bsbernd.com>
Content-Language: fr, en-US, de-DE, ru-RU
In-Reply-To: <179807563564.84257.4255806979003968176@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/24/26 02:27, Ruofan Zhu wrote:
> From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
> 
> __io_submit_flush_completions() holds ctx->uring_lock and calls
> io_req_put_file(req, true), which can invoke __fput_sync() and block in
> a file's ->release while still holding uring_lock.  For FUSE with
> writeback cache, fuse_release() waits for writeback and the FUSE daemon
> needs uring_lock to process the ring, creating an ABBA deadlock.
> 
> Keep the synchronous release for SQPOLL, where deferred task work would
> delay the release until after the completion is visible to userspace.
> For task submitters use deferred fput in the completion flush paths so
> ->release runs after uring_lock is dropped.

Out of interest, what is the setup you run into the issue with? Like a
daemon with two threads and one thread serves /mnt/fuse and the other
does IO to /mnt/fuse itself? And both threads have a shared io-uring?


Thanks,
Bernd

> 
> Fixes: aa001b5a2660 ("io_uring: put request files before posting the completions")
> 
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
> ---
>  io_uring/io_uring.c | 11 +++++++----
>  1 file changed, 7 insertions(+), 4 deletions(-)
> 
> diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
> index ce264b3..9e0bfad 100644
> --- a/io_uring/io_uring.c
> +++ b/io_uring/io_uring.c
> @@ -1254,6 +1254,7 @@ void __io_submit_flush_completions(struct io_ring_ctx *ctx)
>  	struct io_submit_state *state = &ctx->submit_state;
>  	struct io_wq_work_node *node;
>  	bool drain_done = false;
> +	bool sync_fput = !!(ctx->flags & IORING_SETUP_SQPOLL);
>  
>  	/*
>  	 * For a lockless CQ, nothing is visible before io_commit_cqring().
> @@ -1271,7 +1272,7 @@ void __io_submit_flush_completions(struct io_ring_ctx *ctx)
>  
>  			node = req->comp_list.next;
>  			if (!io_req_shared(req))
> -				io_req_put_file(req, true);
> +				io_req_put_file(req, sync_fput);
>  			if (!(req->flags & (REQ_F_CQE_SKIP | REQ_F_REISSUE)) &&
>  			    unlikely(!io_fill_cqe_req(ctx, req)))
>  				io_cqe_overflow(ctx, &req->cqe, &req->big_cqe);
> @@ -1283,8 +1284,10 @@ void __io_submit_flush_completions(struct io_ring_ctx *ctx)
>  	}
>  
>  	/*
> -	 * Drop the files before the CQEs are posted, so they're released by
> -	 * the time the completions are visible. Not for requests that are
> +	 * Drop the files before the CQEs are posted.  SQPOLL needs the
> +	 * release done before the completion becomes visible, but for task
> +	 * submitters defer it so a blocking ->release (e.g. FUSE writeback)
> +	 * runs after uring_lock is dropped.  Not for requests that are
>  	 * requeued or still referenced, those aren't freed below.
>  	 */
>  	__wq_list_for_each(node, &state->compl_reqs) {
> @@ -1292,7 +1295,7 @@ void __io_submit_flush_completions(struct io_ring_ctx *ctx)
>  					    comp_list);
>  
>  		if (!io_req_shared(req))
> -			io_req_put_file(req, true);
> +			io_req_put_file(req, sync_fput);
>  	}
>  
>  	__io_cq_lock(ctx);

