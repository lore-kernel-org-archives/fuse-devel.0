Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.222.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796641339;
	b=BdYpv1g1wOqHWcG3ZZJIQ+QAJPJf6o8LRZ0lOYpPfnb5Cp9FXmoal3jifUcU9zle+zT4
	 67pmYvUwiRIAOO79QHTvC8z4AWCh64P7rP5Wx8X9Qj2uBwNWtg/OmwNpPO6r84hrSrZ0s
	 FM8jPSwO139DyR5BR0OcULDhl/BjDNorOIOcsVy3UfnEzVrZ0d6rFEDpmaazQslLQc60h
	 Zx0wmLrCOwlS8AwmfJM1iQ0YZKYQu3Rdzod8+9sw1cJ3ptIYR7COyYF0SDdiRvCkenNj/
	 S7s9EIAxvD71LT0f4WwdO/nrJfKBnzK3AsEwub32EQMfJ8Dpd29t+92Zugp7s/XJ/6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=gLg8kyAOmYi3yDFa2g5Sqj5+9JhJWXl1Xzic4RbP3hg=;
	b=DU0EGQepp7oNN9HTFbV0aL0M1bHyVln2xZIF39bMH20o/PTW90B2mSW9PudwaY1+UHy7
	 BzlL+Fqej2uB9752RG5HxWtCnd46yNVIAO6IIr+guQwerxYc9vLGYs6JnEWGpQYPkUvM+
	 Y7/U1cGnywMYNFvpViPxGzCUedbtgg91gHb3Ll0shd1+zJ21KV9z0mGD/+EjOlr5quP02
	 ky3okyqLvZkleMsAwAXJhJxZzFgGi1QVMgUfjRVSEAUIP616mYpSwVLgkXh+6dffPQiMb
	 abvuW00J7V8U04YE3OhHOnhKmr8OgGLEGr9mro5gjjr5Xglf0l3OZcbZOYnxHJP0adw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szeredi.hu;
	spf=pass smtp.mailfrom=szeredi.hu;
	dkim=pass header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=UhuI90HL;
	arc=fail smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA90606A322
	for <fuse-devel@lists.linux.dev>; Mon,  7 Dec 2026 11:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DA90606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=UhuI90HL
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94961b68685so285683685a.3
        for <fuse-devel@lists.linux.dev>; Mon, 07 Dec 2026 03:02:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796641337; cv=none;
        d=google.com; s=arc-20260327;
        b=GQ3yxTAtiYhFWVAiayDgXeBNutRoHEHup+ERT+Q9ua4VGUJX7cTDUV3zDnLHUUiiMN
         gB88/SI0hZXD2Gj49oWDGg8ulF9E4ifRP7EctmapnOvsxGxgRheq/wk/1H5kjaP9ABtq
         RV52RAjh/aFrNB5SVnoYfntACPMm0+p6tlvJgGGp0oQZMzIRh0Kq+jp5VRhNK7ikq2lm
         Fi9/yXwsRxI0DszA7jDeLSChFfiPEm9vNYerjTV4qrbXX4BShQQM936KqGTZI9UhLuOU
         +BdxIpkIWOJ7fZZYV1PAI2Iof7Y3xGG1M8IMRKxiy/vumPFG1N5UEBFF/MPUcpSt9fi1
         YFCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=gLg8kyAOmYi3yDFa2g5Sqj5+9JhJWXl1Xzic4RbP3hg=;
        fh=Ucv4JylwXW0r+NC1OkmIEoWcSn8N6T0HgwxHXCj/ukM=;
        b=C4WY2lZq6V/SIEJI8ohTeoCpfpLOmpIqxKrrpwU1hjl1XGTzrvSqnrYjjssMzycuuR
         VhRm+VNxlR03L715/8IxjFfr/brge20SKlrxrBpdfWf3lXj7bQ2S/ujkx7qLGUXmEzPz
         hhqM4sZYG6t8GEu3slMWJgwjTi+V80/gJTsFGSLxzcWCSGhugvtTX4O8MuOoOjspJAg5
         lyx77U/8kQVmE3lXqRb/aD16bY0rOZJ0WsO7B9IfiL0n4i/z/z/Li1L+2Sf78QyeFecQ
         Gw8xddRwmCblt32ZTAaMXOrpEVk9rX2VbBq1znDygQSDD5g2v+ybn3uOojSMNlVgz3wV
         Kv2w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1796641337; x=1797246137; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gLg8kyAOmYi3yDFa2g5Sqj5+9JhJWXl1Xzic4RbP3hg=;
        b=UhuI90HLTmqpw4cLc5fScwSZhQy+grVZQLEX0PoEZsO9N265hBE35y18qNbWfXBWIP
         bkW4za5d9hd1U89G+KA95fQYo1TwFv8K4cnR9NqWkpUBJsWaH3RJ7e5WiI7Y5i2B4HFs
         6xI+5Qn7hMmJIHA2sFV8a4ad3NXXqULaIGd4Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796641337; x=1797246137;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gLg8kyAOmYi3yDFa2g5Sqj5+9JhJWXl1Xzic4RbP3hg=;
        b=1Pjj33EvRBw34qE/fZAuGZGBVv0ccEas9BXvbiWWDLEKwnkPNWraMwYAfkDIff3h+p
         TKZK0tjVaHJzlRmyf+P+c3GgXIVG0cJsvSPATCjWwQ1yOS7+sMyRRuHoQGGspKwP+lCU
         Eh4ccuhBGRea/kx5Yen5Mk0vGrdSgkW5aBn/OfXNWCV917P6dUZIh/WzepE4ZQbGfFq2
         EUigXUsxAFujfdNQr/3tbguhJOqeGBy0O1RV8dja8GQCFl6Q10ZuJLVJr9BmRHbZBH9H
         mzb+Gh3fH03vnvTqv7Rv7i5HujyZRofztR3rDzg/pHqq7P5A8KzeRKn1b3+Xf959UJgx
         ZKmw==
X-Forwarded-Encrypted: i=1; AL+hErHzdAzBU0lxz3qe1VLVUmTmF+A/3xxoX9woFLFUugh8D1bwd4pkuzqmaHNRUDlm9lYMfmK/jl5pBUJG@lists.linux.dev
X-Gm-Message-State: APuU4Z9eGTEWLMkQHVeAvx2Ky8+PL67V7ppgbM18MLpUp0/K0loR1RJY
	3gRKAbAYxcVz7XKaElNe6Mfnf27g+dc+91HViiPWNem/JrStjVdZSHIfEl4kIGa5WB6N8KnWewP
	KM7qkvejNBOzLHh6FlyGYG8WB92Uxq2oXqSo45l7+RA==
X-Gm-Gg: AZFdTZcjAtOcWZ98gG17Lxo6BGTgn5OVu9hB30wSh5XdB8XVgObTELbatxkknIWmKCF
	iaYeM2Ge3S9irwDQN4GvD1Je/CeDdOreDxvy2oxmBRyMluVQQnn8I6buCNntBR/4hZzGWHxCdIy
	FjjX77jHygzWfYHFEgOch//FMXSNUFSAHWRsLMtpoLg0qyiVfXF8Z3LzxTPiXHYMbB/ox7hWSVz
	s3BzEhaUmTkMgXfU10aKePxf82pAUPxHPSwkxEFUwJb3b7d9sLmD9PQ1JMj+SZhToYEqF4032jn
	oXdElZVBFKzIUM4LkNdHMMeLn6kZT9PBgFRp0juOWw9ilI5YCXjPXdsc4m6H2MS7Ac68lc2aejv
	8OVUzlKR4mIiWgVLuyMTtz/2vWrpY6aIh4kYQVDraGZQzoaIM1llaF365pK9f9M+zrS5WVt+UZ+
	699mB2ugde1wf4Hg==
X-Received: by 2002:a05:620a:44d6:b0:93e:c12c:43fa with SMTP id
 af79cd13be357-94a82f4365cmr1441886185a.71.1796641337104; Mon, 07 Dec 2026
 03:02:17 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207-work-fuse-userns_sysctl-v1-0-80c8613af5f9@kernel.org>
In-Reply-To: <20261207-work-fuse-userns_sysctl-v1-0-80c8613af5f9@kernel.org>
From: Miklos Szeredi <miklos@szeredi.hu>
Date: Mon, 7 Dec 2026 12:02:05 +0100
X-Gm-Features: Aa3M54riGJxpDaxYuwbkDmxj8VFlyfxPu9jcs__MVDvZcCw2X2_-UaIBbLMkRsQ
Message-ID: <CAJfpegufBQJLKXgTMvU07jBxp8=KatmcYvF4uGWy-4kxTDOj6Q@mail.gmail.com>
Subject: Re: [PATCH 0/3] fuse: allow to refuse mounts from user namespaces
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, adrianvovk@gmail.com, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	Jeff Layton <jlayton@kernel.org>, Amir Goldstein <amir73il@gmail.com>, linux-doc@vger.kernel.org, 
	fuse-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Mon, 7 Dec 2026 at 11:17, Christian Brauner <brauner@kernel.org> wrote:

> So this adds fs.fuse.userns_mounts_disabled:
>
> 0: Mounting fuse from a non-initial user namespace is allowed. That's
>    today's behavior and stays the default.
>
> 1: Mounting fuse from a non-initial user namespace is refused. The
>    admin can switch back to 0.

Can't this be done today by "chmod o-rw /dev/fuse"?

Then it's possible to selectively allow approved fuse fs marking them
sgid-fuse.

> 2: Same as 1 but locked. Every write that would change the value fails
>    until reboot.

Not quite convinced this needs a separate kernel mechanism.

Thanks,
Miklos
