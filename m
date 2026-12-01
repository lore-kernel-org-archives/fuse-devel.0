Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796150039;
	b=w/6ohn0daLQaDiwZ6XE4oIuUpzxl2DEhynOBErky8yq9xB+YSuW2wrnoizVEZKW9G1fK
	 n0D9IUgepV31g6pMmhq0Den0jla4VDY08i9Pxju9jEiuNAH0O2ZTwEiEnJxhTsKHL53LJ
	 WZ5L1wjPz014xA6gi4rTu1qgLYqTx2ICwx9YQXdk+yH0tC23Gk1N6PkHv5W+GYA1x2jdD
	 AKeWfi+E+VrJDsJbeX6UGySTgYntfZCiXKh8sxJ2wsFJ+tZ8KN3v9UGUVuCWDsNkAU3Sv
	 HAihB9Uj2siixh9+y5r1Z21YecR7KJ89uc2M++9FBsR0DFQzbrARfe+PM9QDrwU47tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=eT8YVqhxDJ7DdtaZSutVEGVJKqP0StNkSN59smI1U38=;
	b=BmncisXR2BLKYLbFKJu8mW6A1BcUdEpcEP/84Hx0hhLxlEkmPTYm4N9Bi86rRT8r5uKF
	 VgQCewjdf8UId9q1NQLxPwa4qlf7W4IpOBQiK4DTVMoQlWkzuWx0afXi66v68tlbIIiu9
	 kyKWPfsT19eBuzZ5Mxuae8vO6wPvSqH+7Sw/s4LwKOOQ19o3X4b/fv3cOKoaDEq3f6NFl
	 L8gscwq6EgvfNBwjfNnj/hsRAyNfiF59AW2+6r6Y+xeHZiuaauaXKzRqp2BHpLOF7xQvG
	 dMzvIW+/IWPdsa8w4nH+cXJaEz0fDDYYaCmpksnPNGiHhIjbqL+CUAd2KOrhtE1cr+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U9b6nB6o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE3B6606A333
	for <fuse-devel@lists.linux.dev>; Tue,  1 Dec 2026 18:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE3B6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U9b6nB6o
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4c8472c01so7651897b3.2
        for <fuse-devel@lists.linux.dev>; Tue, 01 Dec 2026 10:33:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796150038; cv=none;
        d=google.com; s=arc-20260327;
        b=JaLPz1v7cIVMM4lPHyqXHN14ZpHAtOWVm7kFrrOZWuEguJqJFERq5K4nQUUhoKtE+q
         cebCOyjlUu0BPm9dPgEJBPB/unwfEoKU49vGSHmVYERQTqqcLW/8CCjiRQKAtS33PDU9
         UD/VDBusO/VsfDMVhSGM7oBkjfB6uUfKTfBSpwkBQRywJGgxRfnGLn6peSb+GEnJ4LBy
         jeP9Pa5rt5joGH1HwHdNSUsxHH8IMM+O0JwfIcuiNJMuG53xt+RTRkFLg35LONt4fm7A
         fT5+KEWiV4kuVU0D79b/kIN1D5AYQd3KC7sEGqhF+7rlvU7TxJG4y2S2bZ/CvEb5vPyL
         okiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=eT8YVqhxDJ7DdtaZSutVEGVJKqP0StNkSN59smI1U38=;
        fh=qW0zFud7bbYzwZ4epiY+/5CU2PGQ/sWXQnuclId6Fq4=;
        b=VnRL2wiHVN1mXQVs5z3gHNGTmWDNAimw1FAr15DITmZRVUfE2YWuzQwA4WZyMnC5Zd
         ATCEv0f7Od+s2lFjJKLMT2GyWcSyO+3UOVlqO2k0zNeVNv4FTrwj6nYMgvG2NE56/9At
         EtcEf5pf+wKfvk1fA3TqtgM27NbO4vWqHlRzR/10V5uqaTmfdHnoCl8VQFGU1tmwM1aq
         TLWTR22McIT9r2mBcWVNx89aZPSRIHuhPZKDGMFQN7DyLPAguxblYkaR3uSMtdpJ0KUc
         OLFyHU583JGVFH+IOTEsjlphWlRBTxLqqg0O6NQ81ME/+OoL/j+GOwkSL/wpDzHW7BZL
         38AA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796150038; x=1796754838; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eT8YVqhxDJ7DdtaZSutVEGVJKqP0StNkSN59smI1U38=;
        b=U9b6nB6oBCXguzxdQ4Fvi+WqidGFDJvhzycVPCC1j84GtlP1CEMROP8PFawH/+Sq89
         VVUoYkrmf2b8Ho/tHo4krcvjRDBE0zXnmbP0UAy7ct6kcASfOJDmUofMc1ZQQot7kCu+
         TFuKwo43ymTAve8+fNnSd+R/aby6MjEc98gG9gDAVffrDNEuEmpuJDo+Pbc8z3T1uY1C
         1a7cJcQPS1hUl211eDJLH8c83gilcfdrhdyddi+VuExth30o6fMjXNVDFWqpxoUyWMSe
         nZwnp9L/5IUoofisAdgNlQKOLMB74IGgBslEC2sU+qShANvlzULYw7e2nBe4rdd2X473
         KaVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796150038; x=1796754838;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eT8YVqhxDJ7DdtaZSutVEGVJKqP0StNkSN59smI1U38=;
        b=kwYVeGD1e7zi7eiCmajlfUQZaVAt+pfPyvYr2yXfPKO/dCJ5ddGY9wR3lUvDnLFXxB
         9tGUQuc0JoWyp5Tv8LTyWs+pYw6ivJVaAQUNg61y1MMvpO4S8/X5zNzxeWpXiPGyrIiH
         VnFxpkudb3irT8WMQfAIXXvembYXW7HnPU/3YGAXi3GLPU2E61XFBhqaxsNlqhiN1gjM
         yC3gUH3MBGhaM7rJNMrAS3ldzmkoM/V4xg5R5Lu8VfkKKX0HKXHgygAGYRD7yPA+dQ8u
         KcET6gRiKe4xKl9Mph33Pma7SuDRwIqJsHBMA92wOgX/9pguMrsOo+eJP3qfM2+EjbcL
         4stw==
X-Forwarded-Encrypted: i=1; AL+hErGoG/HdnXmrxEegr+1/ysAbiBNMmX7aMHlaoM2jzohBTigOXO8LQcguALxrpqv3VjfyHiCUWBTW5YOC@lists.linux.dev
X-Gm-Message-State: APuU4Z9gcONP7RnlJRqq7vZFpypLXpYTXz0Nq9H/3SKWcUOC7GsOw1hz
	sB04qOhGDlGu3/DNyNASUo2sAYQsp32Sa4vX64e+F/KzgzaWpv8JxEOsfhHw+JdXNYEivqEZLSE
	XIed7kWcb3/XeKGp/I2WlE1+TytX12Vg=
X-Gm-Gg: AZFdTZdLuWpZTpJwX78vSdGlgR53Zk+L1qOK8wYrMRjGgz5BVJ+gf3l+4VcM9WOFKJq
	k6rzuM/J0GEGU011GJ8g7X6ywYWZ2bwCPsMWb0E3/nrxttjpTTWwUFzbbNSNU6kypqlj1tTN+Hg
	iUjcnt82yjEFX06NQGbq+vg8Ivs/algb0RsVT9Tx7TkKi+4u/ncjMVLsXmD9WHGPsLd8yRzXnoX
	o8Ves8z0bjNkUPD8uAWDjOtiSa7ntcqTHFLtSn9G1xOkkqO1tUB/dNJ8eREC/5OLnqiYJ8PdOgK
	iSM6ioSPdPiZ86jbeh5Ez1BY5ZAo6Oikzlle8+YaA967XqCjImoC2oHIBqniujj8hw8z9tBUf5O
	blpK5iXjJ2btbXjAIUtbzeRBM7BpX3Jf4Rq0=
X-Received: by 2002:a05:690c:e1d2:10b0:8b5:35e0:62f4 with SMTP id
 00721157ae682-8b5d1dd6f08mr21146217b3.3.1796150037624; Tue, 01 Dec 2026
 10:33:57 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 12:33:56 -0600
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261123033111.2349160-2-jeffxu@chromium.org>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org>
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Tue, 1 Dec 2026 12:33:56 -0600
X-Gm-Features: Aa3M54p9br_xuffLYcZkUrnlvOgLyTJH_Cfg95cLx74BsMwT563Q-xAgLwfuMK4
Message-ID: <CAPAsAGyQ8K3vkx+zPewKguYFwFcYc=iqri9ehtHowfGiKPoyqw@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
To: Jeff Xu <jeffxu@chromium.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Alexander Potapenko <glider@google.com>, Andrey Konovalov <andreyknvl@gmail.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Marco Elver <elver@google.com>, Boris Brezillon <boris.brezillon@collabora.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Chia-I Wu <olvaffe@gmail.com>, Dev Jain <dev.jain@arm.com>, 
	Ian Rickards <ian.rickards@arm.com>, Jann Horn <jannh@google.com>, 
	Jeff Vander Stoep <jeffv@google.com>, Jeff Xu <jeffxu@google.com>, Kees Cook <kees@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Collingbourne <peter@pcc.me.uk>, 
	=?UTF-8?Q?Pierre=2DCl=C3=A9ment_Tosi?= <ptosi@google.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, Tomasz Figa <tfiga@chromium.org>, Will Deacon <will@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	Miklos Szeredi <miklos@szeredi.hu>, Baoquan He <baoquan.he@linux.dev>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Allison Henderson <achender@kernel.org>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, linux-mm@kvack.org, kasan-dev@googlegroups.com, 
	linux-arm-kernel@lists.infradead.org, linux-fsdevel@vger.kernel.org, 
	fuse-devel@lists.linux.dev, kexec@lists.infradead.org, netdev@vger.kernel.org, 
	linux-rdma@vger.kernel.org, rds-devel@oss.oracle.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Jeff Xu <jeffxu@chromium.org> writes:

> Move __GFP_SKIP_KASAN from GFP_HIGHUSER_MOVABLE to GFP_HIGHUSER so
> non-movable userspace page allocations also skip KASAN tagging on
> allocation and poisoning on free under CONFIG_KASAN_HW_TAGS.
>
> GFP_HIGHUSER_MOVABLE already skips KASAN because user pages do not hold
> kernel data structures and tagging every 16-byte MTE granule on
> allocation and free is expensive. GFP_HIGHUSER has the same contract and
> differs only in being non-movable, used mainly by DMA-BUF, DRM/GPU
> buffers, and non-movable HugeTLB.
>
> On an Armv9.2-A device (6.12 kernel, kasan.mode=sync), this reduces
> 32 MB /dev/dma_heap/system alloc+free latency by ~80% (~59% alloc, ~98%
> close) and improves an app-loading OpenGL benchmark by 15-23%.
>

The changelog describes this as a performance change, however for at least the
HugeTLB allocated with GFP_HIGHUSER case this looks like a fix for a
false positive.

Since the 25c17c4b55de ("hugetlb: arm64: add mte support") can be
mapped with PROT_MTE.
Anything that can be mapped with userspace tags shouldn't have
in-kernel KASAN tags,
otherwise it would lead to false positive.


> Callers that access GFP_HIGHUSER pages through kmap_local_page() or
> page_address() (such as ramfs, pipe/FUSE buffers, kexec, and RDS) lose
> HW_TAGS checking on those pages. None of them store kernel structs
> there; this matches the trade-off already made for GFP_HIGHUSER_MOVABLE.

I think the main reason GFP_HIGHUSER_MOVABLE skips KASAN tags today is that is
because userspace might use tags and has nothing to do with not storing kernel
structs there.

> Generic and SW_TAGS KASAN are unaffected.
>
> Signed-off-by: Jeff Xu <jeffxu@chromium.org>
> ---
>  include/linux/gfp_types.h | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/include/linux/gfp_types.h b/include/linux/gfp_types.h
> index c1331bf0b239..bb54c7abfb02 100644
> --- a/include/linux/gfp_types.h
> +++ b/include/linux/gfp_types.h
> @@ -376,8 +376,8 @@ enum {
>  #define GFP_USER	(__GFP_RECLAIM | __GFP_IO | __GFP_FS | __GFP_HARDWALL)
>  #define GFP_DMA		__GFP_DMA
>  #define GFP_DMA32	__GFP_DMA32
> -#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM)
> -#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE | __GFP_SKIP_KASAN)
> +#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM | __GFP_SKIP_KASAN)
> +#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE)
>  #define GFP_TRANSHUGE_LIGHT	((GFP_HIGHUSER_MOVABLE | __GFP_COMP | \
>  			 __GFP_NOMEMALLOC | __GFP_NOWARN) & ~__GFP_RECLAIM)
>  #define GFP_TRANSHUGE	(GFP_TRANSHUGE_LIGHT | __GFP_DIRECT_RECLAIM)
>
> base-commit: d12eccbcb79a4fa35c3aa588eb79056af62eb859
> --
> 2.56.1.750.gf70dc682cf-goog
