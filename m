Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798051399;
	b=s8PbE7yvl7TvyvMelSgZgKOQzA9AspwVWKBCaX2fMbMAK+/zcBaHmKdCuF5RdJTwFjF8
	 ICc2KWIVNY8IvvSWRtrQRRdykb0u8J9V8CygtI+k9wcRzsVr7nuL5K9ho1wfrfheJtlzv
	 MmdMxwnjiUCljXZ1DTCxCur3cDU6SALZvfHCsr35s3Lfgs0wfDbBIAbtK+GIhwHUeT3C+
	 ZFGj0Yy3+J1FB+gbm8n3ZYtTTcNyCzjhosYp16JPBCRP1l02rpQASWuTkeYIzC3kCcdH5
	 kP5/l3lkzWEkspbR5gSoCKxGEdY1XhEpz1lyx9NK8ViHwAUlWePFlN8sNqMMqoDf3JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798051399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HB7xXZsOQPIRAADE/f1G3R37f+VFPJ7EhnrtYosQxFU=;
	b=0r4Lj7sAPKMS8VoUbK3PUW65V5AmNA2mqVGb9rsq14OuB0NRa8RzxgbCKYl3vRTRTdMS
	 KlRaYl6Isst3Z3aGwEXZA6ELHJzPJ95rVFOjosYCa2X+NgGR4xKy/Vrk2gxQD/p2LvqTW
	 /A/wY1ZAqKvU1LtWMu5YjSdsm71t7RoM+hTcEtTu1hRy+gwoTtN0WYR9GQEScndND+l4J
	 LoNlzwjpir1BXrPX6z0Liz08D6UlOFUfcPi6z0tB0zhuH0XXrW2Am8NaBahQXOlB8XMJX
	 4ZQOwIQT3MsOTmMv5IIKqzLaZbEOA1fZoU2QtDp/mrg3MbJAszoInKquack1DUZKSxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=bDJWWdle;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F10606A338
	for <fuse-devel@lists.linux.dev>; Wed, 23 Dec 2026 18:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48F10606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=bDJWWdle
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a2761c69fbso3742900c88.0
        for <fuse-devel@lists.linux.dev>; Wed, 23 Dec 2026 10:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798051397; x=1798656197; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HB7xXZsOQPIRAADE/f1G3R37f+VFPJ7EhnrtYosQxFU=;
        b=bDJWWdleelzIKnQOFpAn63KXh4GPruRrWos7rdvndIUKI+vgsXtnnAwRgYm/ZOneHS
         2VlZgfFlEAb4qrh4MQNOoxoy0jP1OImrWe6HkNwDLstiYDCHn8lu0PHcQT9soUFCGToL
         CAc+uQEGwzpV1vHPyimbh+q3aB1dVP+KlgDmaBm8Qj29D1dT7Ng22hg7Skw1Dgad3nkO
         4FmixVf01arymf91CrwP4e1k45OfFvUKd/c7EfRZwv3KLDfu/+5UX5THavIXC/Vb2FNQ
         k8Z8Vsz/ULm1Cqh9h+EQ6yl5mAPRxRY66U1ueSwN9fZyYVcuF4XYE/YH8U6O1/TLURGQ
         E8Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798051397; x=1798656197;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HB7xXZsOQPIRAADE/f1G3R37f+VFPJ7EhnrtYosQxFU=;
        b=rRUNa4o6PPUhJj7wGVfhhHaKG1ZH7vwcl7/tXzOn4ePWcZMMzqB6W7SHlXzZYFKt6K
         EM9jMXm3jNY1LifFns+kmzeaHXIW3S8N8e29NJybgAjwfUXMukV3fEThKfa6mtERnH2h
         UnpMK8e9aXsUssScBngLWC7n30ok8xBtCtFjESQAGC1hICwWVctim67V1G/ydT+1d8Gj
         mJCaYKZlI9oayXR1YX461n/6JhteWv2+g4uYb7Qg6VeBQrUZVi1zNdrR5J4HJ6V26DWj
         cmmgMcHpHe5+lJYW7ZRKv1uojr8inPLI7OY75rn7D/KOusM3QR1CloboSMSv7ViCE6Cs
         swCQ==
X-Forwarded-Encrypted: i=1; AL+hErHA68EN6tmrdwspf1U5xgXcZXrd/yOXIXnZ15v9AvKcoR4Bnl8UNgr7uruBTJmZExiaa1+T7ZzkJDHY@lists.linux.dev
X-Gm-Message-State: AB4q+uEqus1mrHA2URzZ/wuD6dZEvc9lajkTxuJJteIcxNvhUHeL4ply
	N2wA8x6YraeOJIElPR74o5mfuCWCQmYbr9+TmvYqNCvbLn4jes/zd+4dSYRWAP4vQhiWjk2dtrt
	NhwJFzMU=
X-Gm-Gg: AZFdTZcdKrnMkd+/yMfXhRDJ8UOp8cnzinHjX7xU4vwDDiA6iaGKue6CJNJ7AkHCy0s
	YzFpKstBGE0dazis/3IaAqh8Mzm4n6UEYVeuVQ88VOGWa+G0Bi77+VXC1Wb6ona33fWdV+iElzV
	uM/zrX1BnztU6Cs+RU0ggM4UV6WgfT4DtN7MFNYZBk/uu9lZrnE1PbX4AxzdX+6edXCdhxsJkoG
	Cyi2LjtETSR5UljCR5RUs9dzNlSpn3N7sj3u3+kbUiKcIDs+S2ewN+YbNg0Z5IpiALZCOMOE+mD
	vPuZ59JZEszjF15BaPauOjgo9aYtOuVnbYgN1REOuwmPDqwfk2+Xh+x9sV9ZHKi2Hu4s4XhUueP
	00BQMbr33zNeqS0vtqBemTLwtoIfVNKpn2GMPaosy2CqgGkPN4p4kTMwW8pGbkcNlS9euXNoKIe
	QW9rtnfSHLc+yepNiHJA3DGN1TreRayAZJrKMrEaEA2rRuvOqfdlOgVRWrVF0P13dCwaQDdRD+K
	MHdkXV7u0pTSmaCJ0MsfZqXgdSZXPZaG0N+uGOE2qSCULpgmO9MwveHrE+e5JshpSdOWhNjH8si
	9ufS9KS5cX/7sa+HgNVkwefVOciMZEiF8+UAxHM7A2GSw9LYLS9FSZepeeVGNECEODCJjQplxJq
	Jl7fhfEpzqqYZ7EKrCltVhmMJIoz0e0FmVuAu+K2jU+VWrA8V0LBKWS9eHTOcy0zKePq/cQ6n
X-Received: by 2002:a05:701a:69a1:10b0:1b2:48db:23dd with SMTP id a92af1059eb24-1c9b731b8dcmr5995969c88.16.1798051397356;
        Wed, 23 Dec 2026 10:43:17 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm32813336c88.4.2026.12.23.10.43.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 10:43:16 -0800 (PST)
Message-ID: <e953b382-d6c2-4f3f-b55b-b81b3f43971f@kernel.dk>
Date: Wed, 23 Dec 2026 11:43:15 -0700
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
Subject: Re: [PATCH] io_uring: defer request file release in completion flush
To: Ruofan Zhu <zhuzhuzhuzai@gmail.com>, io-uring@vger.kernel.org
Cc: Miklos Szeredi <miklos@szeredi.hu>, fuse-devel@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261223170200.76021-1-zhuruofan.zrf@alibaba-inc.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261223170200.76021-1-zhuruofan.zrf@alibaba-inc.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 10:02 AM, Ruofan Zhu wrote:
> __io_submit_flush_completions() holds ctx->uring_lock and calls
> io_req_put_file(req, true), which can invoke __fput_sync() and block in
> a file's ->release while still holding uring_lock.  For FUSE with
> writeback cache, fuse_release() waits for writeback and the FUSE daemon
> needs uring_lock to process the ring, creating an ABBA deadlock.
> 
> Use deferred fput in the completion flush loop so ->release runs after
> uring_lock is dropped.  Task work still runs before returning to
> userspace.
> 
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
> ---
>  io_uring/io_uring.c | 12 ++++++++----
>  1 file changed, 8 insertions(+), 4 deletions(-)
> 
> diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
> index e04c869..43e2353 100644
> --- a/io_uring/io_uring.c
> +++ b/io_uring/io_uring.c
> @@ -1249,16 +1249,20 @@ void __io_submit_flush_completions(struct io_ring_ctx *ctx)
>  	bool drain_done = false;
>  
>  	/*
> -	 * Drop the files before the CQEs are posted, so they're released by
> -	 * the time the completions are visible. Not for requests that are
> -	 * requeued or still referenced, those aren't freed below.
> +	 * Drop the request file references before posting CQEs, but use
> +	 * deferred fput here: this runs with uring_lock held and a
> +	 * synchronous __fput_sync can block in ->release (e.g. FUSE
> +	 * writeback) while the FUSE daemon needs uring_lock to make
> +	 * progress.  fput() task work runs before returning to userspace.
> +	 * Not for requests that are requeued or still referenced, those
> +	 * aren't freed below.
>  	 */
>  	__wq_list_for_each(node, &state->compl_reqs) {
>  		struct io_kiocb *req = container_of(node, struct io_kiocb,
>  					    comp_list);
>  
>  		if (!io_req_shared(req))
> -			io_req_put_file(req, true);
> +			io_req_put_file(req, false);
>  	}
>  
>  	__io_cq_lock(ctx);

As far as I can tell, this regresses what aa001b5a2660 fixed. This patch
also doesn't apply to any current tree, fwiw. I think the best way to
make this work is by passing in ctx->clags & IORING_SETUP_SQPOLL,
potentially mirrored in ->int_flags.

And please generate this against for-7.5/io_uring.

-- 
Jens Axboe
