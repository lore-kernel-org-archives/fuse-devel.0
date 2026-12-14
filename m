Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797274578;
	b=WFULhjixHX4WFDRKzz45FaAxKeL1yGDvMwAUFU2aTSDzqMwqsPwwnNDsIJEmDJ9SxizD
	 q9bHPuQ/S7W3UCRmAbbQ4QcMvO1PcDgKcip9ZNajMtxV++7nDiyjjzro/ZN70TkkLG8pC
	 hgbo3d1UOz5O044pkNYLKRDjqW5aoQVMSQCWlyTcX87Xrhisx9tMe/JQO8S1ZZ+Jj2O5M
	 rSESDoBZeuDQfk5s7hHRrdrqr7I/JkxuvE6IbrSCbqec1iCo18jRXB/0N+/gb0fqh7J71
	 zNrLTjpVTG1ex82MmvGY+2kgx6+5QA4DoEnh5B+9foFYcDw0bxHCTCKxFHd7Wv27oMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=00DVMcBfCdgEqvJ73h4cr8yRuGLk08Fx5twNKXhdyWM=;
	b=bBwcA/0LZYYILw1PYtCL0fIbp0D30ugA3+JRFrYpj09CljcOlZmv+PV+3bgEiSfLQaSi
	 Uglm5/+4uR9LPoJQYwomzHj80kvX+2eJXD6oA0IbnnP66jgQO1hTBRdaXiEQCwbJaLdU3
	 NljLZM3yz+WbO7RgHenU3MLX8O84xIIdIGXbRMBtlR2EF7tCEuyysniBWaBeARi2WbcWi
	 VyBA47Oip+n5ab8rmq8l7I2ml4N2IYKpXmHLiCKwP0p4Oc1ZHGL4HNBMTeH8MeOh73pXo
	 BuXUAQCh71abapozAyA5ChtMp7AiWhnYyccLyzPndEI73pQBnq2k9GwIaZCBH5EKAHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N2G5da6s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B314606A33F
	for <fuse-devel@lists.linux.dev>; Mon, 14 Dec 2026 18:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B314606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N2G5da6s
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b522b07010so1249367b3.0
        for <fuse-devel@lists.linux.dev>; Mon, 14 Dec 2026 10:56:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797274576; cv=none;
        d=google.com; s=arc-20260327;
        b=WWDUMZI1tNykIGiLtecS2kEU/YQHPWbmgEcIfPlA/IodYwpk81CPFkXA2osrlVjVX0
         prOk1BhtQj89xc+CscVUDojeCRgJt01fB5ODCkYMKu6hhuRjFYNdbIxvG7eDdS3/1dv6
         kDkcAoALMaAZW/VBtZAPKEvmcNyNsgNlu6wke9uQUN2xqFci1A4YRAqQp+gJFCCII7aZ
         PPw+tKL9gAvP7m56CXvu0WsoKGaKf9157jjMJrQxYdt0LmbTgZzqLjewvYab+ykPmEfo
         xDfCUOCYy1O78WjKM90AOfSl+Kpj0jN/JmaCU6K1P+IT+NtN+Ejb4125ACWasxoQevXZ
         O4kQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=00DVMcBfCdgEqvJ73h4cr8yRuGLk08Fx5twNKXhdyWM=;
        fh=gPIkPgNonHz+TCzixTiFKpE53DoDMZNbdE4nGedPhhs=;
        b=dh+4Pni8/VsJuc21+RK1ONaPXGv2IdH1JUOWGb0CiLuTH+7Zu8E1FB9h1Dl+83hcX+
         VXns5BIlotvBG4H29tAukI3dESpJXI5k/BBejB11XFSy38AnSjAf5BEnVZ6Y6bn/sZ6Y
         f+HXRj+eyC99j3wK7iEx2F0lglVwxux99dIjDOp9LBHX1eBIg/EPSWl9BZKaxCcjMp0O
         K1B2rXz8mxgIcGm8jLF8WjUR8lpbw32KZDpvjeJPJK7e9b7ShzFmypLwO9Dg1snOHEGG
         c6nSAhum+oj5E21akmpPoXPRB8ragmJ+qu7JJFkJqbd+TE5kN695N4Hn9NxVtftT//qI
         lcvg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797274576; x=1797879376; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=00DVMcBfCdgEqvJ73h4cr8yRuGLk08Fx5twNKXhdyWM=;
        b=N2G5da6sIhuqR49zrk7aevwp0MGnZXEbYwSAqLcTvmeuasx3br2F8TX9fEtz2Zscxs
         z60WpCYKHtlWgqAGEpKEDKVbGgYFxNNkv25uFZIp/MunanyoUJqwCqOzo/BLdm48XP81
         cd3B8XY0+ZIxpX2iBmh343rlKvaJVbfsMzh4917dmJQA1h0EepRyt/ct/RkuFBzHmpy7
         7ZNybmC+KCIDA4xKFH3zsLlyCeagy0PHPwkbzE0jnjMMER1YYn7TgYJxXedGOnIS6Vai
         OU66TzTjt5aNjwhtCjNgY7TgyxphJDe5BrYy65n5+5b1gR8QaOasZRYXQPyaCkeXn+kA
         XUpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274576; x=1797879376;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=00DVMcBfCdgEqvJ73h4cr8yRuGLk08Fx5twNKXhdyWM=;
        b=JQWt9kV3LNCd5stG9e3v/90HtUlSfKX+My1e9AaSYsMFN2Pi2eGk25cnSjqMhWKrgp
         N0HGhP0Ilm9uuC1eznZyWBWnGWoEKqM2moh8vemZJrklJk8h4xWCzyzfhB9btXS4Vv9l
         9kConw7DH837bboJsh+vOqVm+7FPSz9NObHtrIetn97ebaCtA7CAeMT8rktJBNVNOJ/a
         yaG5hkd8kBa0C3etu9Cjc708ZgVvcIDaKwQHjUbF5AohRfj77wn79wmmaU8beSXsVMUw
         jUO2iVPqnYKRvd9aNrZ47BPFlqsWh5+woe8U/4QLJSwEByF+QKzFUxt9vqU5NqI/NY2u
         q4lg==
X-Forwarded-Encrypted: i=1; AL+hErGfni1kxA3p44XnaozCdrfXb2w55O1bADjuuCzGUPQezJqyGJ8ShzEfsvbSffZBqmAXyYzKQNthG4Fs@lists.linux.dev
X-Gm-Message-State: AB4q+uGI1NdfdJMa80kCYaqS56pLWjH5qcn6ckx7OmtJ9E+XWIhfnKI1
	Alkqb8aLIgX4MKGiGu0Oa1UnJhDCVONp9W7ezBrxHHrBEakQMHlhqiac0vsJefzR+uabFGDKKrT
	F2V5HlHGSpH6ixB4e3RVcoH5X/OprLTI=
X-Gm-Gg: AZFdTZekBscmdlANAhsrjjbKKiulUjm65xd63j1s9q55oGCOReMzua6DtGUz+BKDfV5
	FFpwkIVDprn7ZI9Vb8kdeirlvMUcNDXs8hb0fpn3u+oaLDC/+qPM4IpO6q4izdpcm2vI8Yw6R3O
	BVLw7hGMgUey1FNVYWA7RWd32qOdzhS/ZXwdMWK8wvlFsRAzImSM1wTzViXbdJRg15ZmPrkknNs
	g3uaq9OLQfcRx9ZzWe8YkiE3L+0duBH5swikBCH/xkfZ79Wo5IrfA+YWVGfyXHER0o3FHzPHN1v
	ZtUIJmzuhfX7i+Lvnaao9ht1swIQjCrMu/K2BxgFrUz7FhIXOVJXEcmPlfJvI694xpwtmhhk1Dd
	EaSZSPyrvKlJwGy0a5HhvpCZTQPGiux5Z/qDA4ArUUvqxD7jyM2DOZQhg
X-Received: by 2002:a05:690e:12cd:b0:67d:a798:40af with SMTP id
 956f58d0204a3-6805e8e2d7bmr7642148d50.4.1797274576460; Mon, 14 Dec 2026
 10:56:16 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 10:56:15 -0800
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261211002027.1385448-2-jeffxu@chromium.org>
References: <20261211002027.1385448-1-jeffxu@chromium.org> <20261211002027.1385448-2-jeffxu@chromium.org>
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:56:15 -0800
X-Gm-Features: Aa3M54pmmB64jaw7QtmlDkni1TNsxGezhpAc15IBuPKS9tP0HRr4SAGS6zLVZco
Message-ID: <CAPAsAGzhyOjUVRqAOCs3tB=+LKY3NVt8jD1KQ5UnKEF4jSY0Cg@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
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
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Jeff Xu <jeffxu@chromium.org> writes:

> Move __GFP_SKIP_KASAN from GFP_HIGHUSER_MOVABLE to GFP_HIGHUSER so
> non-movable user pages also skip tagging on allocation and poisoning on
> free under CONFIG_KASAN_HW_TAGS.
>
> Pages that userspace can map with PROT_MTE must not carry an in-kernel
> KASAN tag. Otherwise, tags cleared or written for userspace mismatch
> page->flags and trigger false positives when the kernel accesses the
> page through page_address().
>
> GFP_HIGHUSER_MOVABLE already sets __GFP_SKIP_KASAN, and arm64's PROT_MTE
> paths rely on it. However, since commit 25c17c4b55de ("hugetlb: arm64:
> add mte support"), HugeTLB pages can also be mapped with PROT_MTE while
> htlb_alloc_mask() still uses GFP_HIGHUSER for non-movable hugepages
> (runtime gigantic hugepages by default, or any buddy hugepage when
> CONFIG_MIGRATION=n). Moving __GFP_SKIP_KASAN to GFP_HIGHUSER fixes those
> false positives, as well as the same mismatch on GFP_HIGHUSER shmem
> mappings.
>
> This also speeds up non-movable user buffers such as DMA-BUF and DRM/GPU
> allocations by skipping per-granule tagging and poisoning. On an
> Armv9.2-A device (6.12 kernel, kasan.mode=sync), 32 MB
> /dev/dma_heap/system alloc+free latency drops by ~80% (~59% alloc, ~98%
> close), and an app-loading OpenGL benchmark improves by 15-23%.
>
> Trade-off: callers that access GFP_HIGHUSER pages through
> kmap_local_page() or page_address() (such as ramfs, pipe/FUSE buffers,
> kexec, and RDS) lose HW_TAGS checking on those pages. None store kernel
> structs there, matching the existing trade-off for GFP_HIGHUSER_MOVABLE.
> Generic and SW_TAGS KASAN are unaffected.
>
> Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
> Cc: stable@vger.kernel.org
> Reviewed-by: Ryan Roberts <ryan.roberts@arm.com>
> Signed-off-by: Jeff Xu <jeffxu@chromium.org>
> ---

Reviewed-by: Andrey Ryabinin <ryabinin.a.a@gmail.com>
