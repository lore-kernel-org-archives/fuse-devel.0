Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798051486;
	b=Y9TofnT6RnXxUvLoNMYCOS9VYR6gyV/Q+kzhneWbIbA7MLoR3agDQnNhCqVYpcMN3ivv
	 k+BHFIDmrZ4tz2ZP8c/MPY0Nl46omOmgutRqHRcO1vq4hRz343MALVs25abel7N5DyrIj
	 Rxu0Ccbwqpjx0A2CAcBVX6aVqFj3okAkwLDxNJuyPDzku8Vclhi3viCPNl3saL0LJUviP
	 Jgl8HQ0y0cfWLe3vxqTPSJlm5BVM8+H98Fl+jyhDbOBXnTllKkXnrMzMAgEUgNQTpv+VW
	 kn257ztDcJLY9KG3WVls60ouCE76HAXjdi45aq96n5g/JDTAtHGwwprF8o8uul86jig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798051486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=KxoNDmHAhZjbTx7q4NfDKwgsjDcl4Od12jON7gsSp9E=;
	b=H/nwua23G7+LVZApfoMapGTohpJxkH011Aoz4AhlXDjbnDhpdpm+4w3nch46/3RcSRO6
	 C512ipUCNF+uA2jZTG3kYL9CD/fO9MWxx7OGo6cc+TD5SxHpJR3ggBqiBJbWYp+ZM46kQ
	 /MyOqVe5ia6QumTVtSYUYbFi1UXUme2yM3ciMXaQEtO2udcvOj6FBwQa2oV13nJuvVpSR
	 ISFSqIALP0+obXWs6nLKsQuidDdDTHO396g+aq7A0ICJjUnGgYYwkA/XTGDPcPgrTEcgD
	 rPxWulrLbijQgEiJnvneHp0YeV8V07/soiB7T7ddzdTqgjVDcVl8bFHPr0u+ne+dXcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JG2ePSMs;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B435E606A31F
	for <fuse-devel@lists.linux.dev>; Wed, 23 Dec 2026 18:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B435E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JG2ePSMs
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a2a394335so2946449eec.1
        for <fuse-devel@lists.linux.dev>; Wed, 23 Dec 2026 10:44:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798051485; x=1798656285; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KxoNDmHAhZjbTx7q4NfDKwgsjDcl4Od12jON7gsSp9E=;
        b=JG2ePSMshfNZcj48vu+3GysgcRo44DoY9pTQk0fJ5rMRIjx9PXcAb1Fbs+xjJYffMm
         e+BgyX3RalOZKRpyjoNbYLQNbUii6ffgzVBxMB50R1FYnWJ7yOWQxIgv4DzvEDdtJ6L5
         /6LWxjraUcQobGFPpazdyURpWf05OJ1am0E78CNQL6dyC2sHt+Sz9XHc2+AvXLIyAwvV
         mro31tr+bbV/NPyV5BJFGPYnkF/Bo4vMG/bZ+qIof+aegaYssS2wCFamAKSpmNiYuo2T
         7xwrrFDPwR2/SimI0IfU7eOslF6PEChZ1oZ5s59+f0ii4nnznoIQ69mNTZWJ1cDT8O2C
         ff/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798051485; x=1798656285;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KxoNDmHAhZjbTx7q4NfDKwgsjDcl4Od12jON7gsSp9E=;
        b=H7XVBD4qbmPqNWVbx9IvetfvRa98z6ZxgikZnBLGOc9WODnHeqdR90Kjg6lGr9F8vZ
         wErsEF98PJGkj9lw9vHPK11Bf48il7xvIm0xbbmuaP0DGrumQwvlIz/cuG4etWw3hqp2
         y4/Cm4jRvO9+6BnHpzL/vntUvtRLiFgGbS5URM1ZzFjkN8NJ6dMIjW3hkkWTQCdQxv89
         gEQsLyN3d7yge4n7av1/8R9nNCKyWWGvQJooFVl3wFIrMcZNk2xY/YCkeJCFkfQolWhe
         O2pSqXT0g718GueIW/cX4QyNDCXWy0BRmfZV/Bct6AbS60pqjdIrz1NffjiXXSe4DxYz
         6m1g==
X-Forwarded-Encrypted: i=1; AL+hErFHfiaEiEhsTl6woemzSGC763LzRtBT6M/gyeHHej2RNLx3aSfaS2nefUKsUmtAF3/BQHACJWQprz62@lists.linux.dev
X-Gm-Message-State: AB4q+uGLX23Z2S4cSwJ7xDvO9gDkSlf+1Y9ziWQXt/DTzlP8KAuNlomw
	5M2LDEzksvGricbMvdN+nvxQnieq2haF7++8a0qGOZk/v4g5VOCVXhZhPeZ7dOf98XU=
X-Gm-Gg: AZFdTZeu7ivSLkXcoWkPw8jG/j4gtz3izpy8Cq85VTUjfZitdUbOCt0DE88+dexfwc1
	Ek1IQr+1JyduvwFd6XXyxvMWrMDe0WC5GBLfbH2jj9ICL7AByFFI3gsTp6VfPpZtfrnSPv6/HW+
	/P90GT5GsxaD+1sc1S+KPlibb/6ows1BsAEu1C5MWcT2lrshCaSJjS9EoDXtAEqnODJgXYb/njF
	dlKOHLrSao9mdyW1IFQM2LolSWv2GDCdkDD39CjX24++wlD3093gINkEnYvQGBjUcchBMqyQ694
	HKeGFg+sLYuJcaimzjZEWkeWP6WnDFPI+DHXAWzUCngjzmB6yfuWeDc8uYGEBpWtloz4KZRdqts
	EKiVeNEmdKDFmzJkleNvwWoGGL6FGzrvVtv3lAnXJ3e+l5InAT9xv7SqSidZjSE+h//ceOhryMV
	zntWYMDw+SD3k4BfTPq/fsImRz6Vp/01I+qsbnTglBKjQcB2s/48N1xDLp/MHS6qB6oti2gcCFj
	tgHdf/UAgTpJlbSfOKI3HJRIDY3NNCbEkhlDNqw6M2dTfP51lg/caG5vPLV9AtnSMkXpN+fq+8C
	qElNgFSMeTDclE0oGk4Mf1Pzi08zEuBYmen1GnbcMsHREhSNJgD5VZZJ3XdsnVU3kL2x0nzGySW
	+ExCmBP7yXJbKBYKixS+Co0qDYhVSwIYrY0YRCR2lTQWWyYkybR0hl4QGPWl0xVxo/OHCSKWY
X-Received: by 2002:a05:7300:238f:b0:38a:5ce0:3919 with SMTP id 5a478bee46e88-38b1822abadmr8746528eec.7.1798051484771;
        Wed, 23 Dec 2026 10:44:44 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm18299837eec.3.2026.12.23.10.44.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 10:44:44 -0800 (PST)
Message-ID: <7d3e0b20-f455-4f3b-af16-6d11f85ffcbf@kernel.dk>
Date: Wed, 23 Dec 2026 11:44:43 -0700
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
From: Jens Axboe <axboe@kernel.dk>
To: Ruofan Zhu <zhuzhuzhuzai@gmail.com>, io-uring@vger.kernel.org
Cc: Miklos Szeredi <miklos@szeredi.hu>, fuse-devel@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261223170200.76021-1-zhuruofan.zrf@alibaba-inc.com>
 <e953b382-d6c2-4f3f-b55b-b81b3f43971f@kernel.dk>
Content-Language: en-US
In-Reply-To: <e953b382-d6c2-4f3f-b55b-b81b3f43971f@kernel.dk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 11:43 AM, Jens Axboe wrote:
> On 12/23/26 10:02 AM, Ruofan Zhu wrote:
>> __io_submit_flush_completions() holds ctx->uring_lock and calls
>> io_req_put_file(req, true), which can invoke __fput_sync() and block in
>> a file's ->release while still holding uring_lock.  For FUSE with
>> writeback cache, fuse_release() waits for writeback and the FUSE daemon
>> needs uring_lock to process the ring, creating an ABBA deadlock.
>>
>> Use deferred fput in the completion flush loop so ->release runs after
>> uring_lock is dropped.  Task work still runs before returning to
>> userspace.
>>
>> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
>> ---
>>  io_uring/io_uring.c | 12 ++++++++----
>>  1 file changed, 8 insertions(+), 4 deletions(-)
>>
>> diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
>> index e04c869..43e2353 100644
>> --- a/io_uring/io_uring.c
>> +++ b/io_uring/io_uring.c
>> @@ -1249,16 +1249,20 @@ void __io_submit_flush_completions(struct io_ring_ctx *ctx)
>>  	bool drain_done = false;
>>  
>>  	/*
>> -	 * Drop the files before the CQEs are posted, so they're released by
>> -	 * the time the completions are visible. Not for requests that are
>> -	 * requeued or still referenced, those aren't freed below.
>> +	 * Drop the request file references before posting CQEs, but use
>> +	 * deferred fput here: this runs with uring_lock held and a
>> +	 * synchronous __fput_sync can block in ->release (e.g. FUSE
>> +	 * writeback) while the FUSE daemon needs uring_lock to make
>> +	 * progress.  fput() task work runs before returning to userspace.
>> +	 * Not for requests that are requeued or still referenced, those
>> +	 * aren't freed below.
>>  	 */
>>  	__wq_list_for_each(node, &state->compl_reqs) {
>>  		struct io_kiocb *req = container_of(node, struct io_kiocb,
>>  					    comp_list);
>>  
>>  		if (!io_req_shared(req))
>> -			io_req_put_file(req, true);
>> +			io_req_put_file(req, false);
>>  	}
>>  
>>  	__io_cq_lock(ctx);
> 
> As far as I can tell, this regresses what aa001b5a2660 fixed. This patch
> also doesn't apply to any current tree, fwiw. I think the best way to
> make this work is by passing in ctx->clags & IORING_SETUP_SQPOLL,
> potentially mirrored in ->int_flags.
> 
> And please generate this against for-7.5/io_uring.

Forgot, and you can't have your email From be a different identity than
your Signed-off-by line. Either have them be consistent, or add a From:
line as the first thing in your patch that is the same as the SOB line.

-- 
Jens Axboe
