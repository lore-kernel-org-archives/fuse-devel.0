Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126682;
	b=PY1oXgZ+KfAPh7AKY+iPGkCuWmbhf7KLwSOe4QM5igaFRfEgdI1hib5kCf01o3fnykLF
	 DercKXX6TO9N7KR9s7q9IITVBTPKlTmlqmU9I3l/XldrtMK9U386QDn75x3W2JugIAxpP
	 vQnTbGsIh4dw+3MKFGln+tE5xwlAX3flkEdWdHYFC/yfjm+kP9JF8ImxZqeInWDXMKd2c
	 dSQ3NSfdMWob2Ix3jbHi0JoZow2J5r9shvN0ke4sMjMof8aSzzJUsiYUSX4Snlbi9O4zh
	 oKzsakitkkdJg+G9sE2ZZMVIxNECmVIaBMT7nsrxvyoxjEEqAbo9ee955PgguJ93mSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=NsrpxTxlFj5SJmlDna2Z06fXkc40AujstmK7bxQap98=;
	b=4O9ACZew92TmYCOgkbDq1lzA9ux59i3tT/0Qs6QUJ/AjM2ghjcoF8tKODqCO/M2QPvnK
	 2V4YJhM+ukuy05aDYws/CQnSxIA9+YrNdcla7pSEvG+XrSiePnEa1CHRBznmY7S0d11gD
	 rx6ExM5NDeb/0ZtxJefCEEO4/c2/b94brI7TXTAWxiiY0+ccdj/t24vv0x/aO668bz91A
	 S+DMdqtOq+83Pks+6VJXKGnPs0R9n+qfsya2vqnmaeVygfcVk8qOEbtuG1q/pH3823fry
	 fgj2/8tsEuyhpKYEyMRMYAPraRgbvS4kwzrOe03meUucxMpIXa2rkjLNbX62Ws+NRuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=IjWjAzda;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71692606A31F
	for <fuse-devel@lists.linux.dev>; Thu, 24 Dec 2026 15:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71692606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=IjWjAzda
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5ffcf1681so3905739c88.1
        for <fuse-devel@lists.linux.dev>; Thu, 24 Dec 2026 07:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798126680; x=1798731480; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NsrpxTxlFj5SJmlDna2Z06fXkc40AujstmK7bxQap98=;
        b=IjWjAzdavDfaIwd4Dh783j9uBbTRF3FZlBZKp9CVnV2Y+apbxJWC77jlz5Q7Z7tLvh
         LrS5FTgDdMfP04H7YLsYB4ct57dBvEAw6xc6H7cdxQXtKtOb+4wMdgukSkMG4eXjlirk
         psiM09A+T99bgbH7GCROQYtaFrNSHZtlCHq9QWlvJErhNK/EUFwZjcNdBtIUhgMD12Bw
         yBtAdawpNGMmnCmFAXKYGkRvGEJrOIEfP+PWTxahue/vSOcE+ydEVOtgfCxoC5cUJbSI
         9wsjJWAas9QoMHXTOHdeurOj7lY8exHC5Y1mL5tEniu5K9vj8nFTYsIcnZ8IK8+8Jt5f
         4Bng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126680; x=1798731480;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NsrpxTxlFj5SJmlDna2Z06fXkc40AujstmK7bxQap98=;
        b=e52x98b3oigL0Kz+YbXo+2SKVKOkipw6yt0WWmii9NCbLMUbyK5/X20VGHpBoAFruA
         BpT328xOO3ihPSA1Ps8rTAmG8AjWBBtxmtX33hkdmMSdke1mImZgCE4OAj7+7l5c3S07
         PMTmRMiCVCKAswE+sGzAMms0NLJn2wP8TFzrfQLeAOTuqkbEE8pFc4ES65NhJiPGbSh9
         h4SoI52lMlFf6Cvi6BoVr0CrTA6XxsHV3d4quIm3ss9NN9FL/WA2tZHhzTg+eRCOOrBL
         lk9s675BZgx8oPpSGE9iKafaQfP4FKrhzFC54/KMY1BYrrzvGYNwqPbatTQviOPx4nLg
         Vx8g==
X-Forwarded-Encrypted: i=1; AL+hErEeyvlOuk9/BaQOGvbCPNBTOpCLaMrbsbnqlB3OLs8KYVp4tEKrCW3VCtk6pBCIaXIibqVSNFlxbltg@lists.linux.dev
X-Gm-Message-State: AB4q+uGlSNo0gITPBBOisROncqaZqjjYSXzRbCeIGNFVCo308Neeeg8k
	ouIKyAjNko/xPC8RJUDcWuDS0yo1bBhILmrzn5PWQsz1qTz/IFa+yVeQMFCcWqT0YZc=
X-Gm-Gg: AZFdTZfh8YmNTLNHYsVMBcc14A1QKinWLdsBqP2XaSanCUKEKm47MtPuJKzcEajGfuX
	Rwiv0JoxO3TGw5F8vklxELIrwP1Vk5/eKZ+MSj/yzrcothI/ymNhgphMb41v1qn8dEGEefnpuhn
	lRqlNjqc5FO2cR7l/fXgQrdcLOY2Qo0dOMS8NdreZP0oS1I1GK6p3tfZAk+K/mLTbeZWvQtCoVS
	orRjy9r3jwwcwD2kcHRvBliTxyYSE+gc4ALVrLEzy4uaQSEb4mCB3vLnV94VJSs3E5mCravL9K9
	lsBZ+SW9HCcLrLR4magPzPFZNC9m5HjXRdHgxOydHwpN0CGUkyYoiaHpjEiv3RA1ZTSjnx+nzlO
	PCTweEZNoq//Df3fw8jzhzZ2c4XCMAl2jpzuOyA7j7i7ZzNOQ9/1GNUytC+KIIaHOlEshFxGakK
	/byIjAcgpXQ+U6skgdz3kv5dkgdnp4yA7GxTYV9ZDVhuTwgcAhaf1+1ogJlPd1QDJs8T1Th7rVB
	JBjNHqYRT0fO/u+ElKUZ3oR8ClWdjG0cN9geAfJxGmKYB2bvIgqyqX+Rb0Cp8NaVPrW/6glCi3u
	upv80jX++rD7jy4KyZm219wPAlzpCNJ7zBBjU5XIRJnAEe1aDJ1Twte4UrYPD9Ed9dqNtu/oPbn
	+zsIE+7w29TtYaIr+j2TmKS6pzDJoqPvLA4bbwhqcOA9TYo9F2wjdO1Q0UUgQY9aTWXymJrBU
X-Received: by 2002:a05:7301:e8e:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38b277e6468mr14813650eec.14.1798126680312;
        Thu, 24 Dec 2026 07:38:00 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm49752770c88.13.2026.12.24.07.37.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:37:59 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: io-uring@vger.kernel.org, Ruofan Zhu <zhuzhuzhuzai@gmail.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>, fuse-devel@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <179807563564.84257.4255806979003968176@mail.gmail.com>
References: <179807563564.84257.4255806979003968176@mail.gmail.com>
Subject: Re: [PATCH v2] io_uring: defer request file release for task
 completions
Message-Id: <179812667938.142867.4495705420720438585.b4-ty@b4>
Date: Thu, 24 Dec 2026 08:37:59 -0700
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Thu, 24 Dec 2026 09:27:15 +0800, Ruofan Zhu wrote:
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
> 
> [...]

Applied to io_uring-7.5, thanks!

[1/1] io_uring: defer request file release for task completions
      commit: d8d90e5c1d36b6f92921781642adf3e9986d152a

Best regards,
-- 
Jens Axboe



