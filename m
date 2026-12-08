Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796771464;
	b=h9AdyzbRm7jIPl7WC+T5+OT9nkYOJUin3Pr8TPfhtWUfsxq7UzQOo+qV8ZmcOtMLqJZI
	 pN+pH/UruhrhuurQ2K8Xq8M26Z5cyfSQ7R4q5Qg75FkJGgn/lRn0rd7XHjnfrguretMoQ
	 vYsICgE364wOHEp8ER7SVzJDs+PkRFLdq1XNiqdq6nmwLMOwj8NvvimeUHGYJMo9tlAbf
	 bUVW4KNlxpuiF5zvegpEsfA4foZVIWvGqbqDP7URsu0dpEJXToT7jMu8r7YY7cDFPslUv
	 fr2SY7RldIPHefgFemMiw6uPRE9xNkSeTagH5EKuF+Sc5nNUF1GgJnrR5fzqemi7Jpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=8mxNkO+ehNvCl7W9ibxX0iFluDU11pP6GoTDdjydIfI=;
	b=ahkELhv5zFcNdGPYUHajgNwPcGAKLuqNMfB2jwMfmlbcaRGKJ3MbjPAyDNP0c8FSa8Ip
	 FAMQcPIDgp8qkzRq76nWp6j6Hvir4TSfb2a0bQy3jRH164kUo0cHG6Xj2kuaIcmuaxnN2
	 u0RmycPQC/vlkQ+0+xOCSGN3A8a9Ke/iihB0BenXe3g90BMwdo3J/YX2tk5ipTNBouJSc
	 3TEtrVOl4ZGLFOJKvuiyBwdmd4nkUN4nRQhOo84OTJBkhwTPq51dEdb5C1K5iH4hXgI5S
	 u5zDbXgd4eY6YZA808phLIJhbnPovDMHFWmFJgtPxc7xMDqjxVYoldajHxfaXFBd8Bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R7EznsBh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 149D2606A334
	for <fuse-devel@lists.linux.dev>; Tue,  8 Dec 2026 23:11:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 149D2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R7EznsBh
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-677d9c68d09so54292d50.1
        for <fuse-devel@lists.linux.dev>; Tue, 08 Dec 2026 15:11:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796771463; cv=none;
        d=google.com; s=arc-20260327;
        b=oWbwZUjFSuUvNpYlTr1nUtoag2EhyowzKV9He7X7x9YtWrdEjYP1hrt4Z0C6Q4hM3q
         xMJQYFwYmO3a+HKui7WoPPr6h6dFO6m2cmjY4UeGMyBoVzQ3pBqS2j81jESxkwDojfcw
         OZBtbjUTE5CSLtXXVYH6Rxdk8m5F+YQQnv6ZRW0i8eQalkPq7Wcwy8g7n4lLIM7AmaX8
         G0Q3wfECylqUTj3QnVfEB63E9DMyu9nHLqjwUzs3vlfHZbCv3G0KeRs0UHFXPKVgyh3d
         6vYraEPXZrgVZwMvu5C+obOPVrLZas1M/TKC/87pvwCzDsDNQPzvhx279colJh8eG6Ek
         6Hcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=8mxNkO+ehNvCl7W9ibxX0iFluDU11pP6GoTDdjydIfI=;
        fh=LsB4OEVfBPzgojlf38Z4RFflb5+1I0BCkB28gcblFD4=;
        b=bKenT10n0PXldLHuk4Kj0c5jVwu2ZG1mn3pjfjA5gSXmAwPbeoOv3j6Iuvuz0W3ldF
         VP4S8MMaaKUSbb8ygnDvnQOzoRUMpds3mUp3tG5iDGR79evPWVckgh1mF3Vr9JNLg3tF
         oHrCE8StdB8Wdlhw5toWYHTW+m41apHryh90zMYOi/XFfoEyKU6d6M4pvvXZS2mP9w3V
         nAMkimAh/PHTgfWzTzB8FsyGpnAVBTpvPf9DQfKr6q+8XIdbWicgBQ6+Ag/4VnD6VLMa
         l1qBCGibZ9JeO4C3tYV0gEnC32wHV2h8ri+OnTlQbgrGiYq6hzSjQDOcKCYIH6WTfADz
         AuKg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796771463; x=1797376263; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8mxNkO+ehNvCl7W9ibxX0iFluDU11pP6GoTDdjydIfI=;
        b=R7EznsBhtF3KscQ0MHtKxn4hgPa0bkSTfWtFU7s+5Q3dWnF4QWAhjUgaUiSfZ7RVWi
         gm19R8hPVLxE2olDoqFKu6X2Oj0ZFnhdpRZjGXnwN7wBbCMoHnvW5e2ZyauF8vZTKQ5v
         zmQrJ7OMHG56vSHG8gL8tDFcQW58dFjMDJb3x6uBY8FiiW0kSMIy/GITZnA7iUo2Pcz2
         jVZqrxoFkESK0ADLd9ujChjVjLns05TTJh7TJlSTd6mrEP9z3WJRw5iIxxDNvDl9v2f9
         p2nh/tJHIIBj2qwOASYW8KX3I9reo9vsV1wEKcDNtf7VFUiLUam05C5gw7wjaLaiTqPU
         KpiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771463; x=1797376263;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8mxNkO+ehNvCl7W9ibxX0iFluDU11pP6GoTDdjydIfI=;
        b=G+pIUJCSta18DTBU+YixFt2pJMr8cqzpYJz5E9UX4S6kGS/itiPFCfZpGJVrvzGMMt
         aacvetAiI9tblSA3IbBVmTj42G0Nc/Xxtl3+8ehwQRoJXEH+JSxp/Dqe8ipklmAoijaY
         NoIe0/qSHt48ayc+DZje423BYdUnyGdjDvrFmUtWq9WBBppjgJbDRO6N8kbyDzDGoL4c
         oGAw9movX0HMwt6XHf8Wt3uCtz3FHqKOAULghdL78xlOhkovFM158ikWn8jduguDIqLs
         11DX6jfYeA64vNcvq6At+fNTShMgOqEGAvoUHTUPC+YIsWqlkQnshcz0NpJ5HhhJgdPz
         D1uA==
X-Forwarded-Encrypted: i=1; AL+hErEBOKzszh6/euzJMhKlB/5M1lBERYBo15zDUTJtiNxurvlqDOgoXAQiIZ2MIDR9cGKuL9zVXZGETb2w@lists.linux.dev
X-Gm-Message-State: AB4q+uFRXLLj3Y6DP8BRZOvDYUIPxT16elVWhxEGwx7pMXkm8llSdiUu
	IC8FyNdtkVyPqwJW3o0/iV0NcDzdTN1L+4mgsvtLPlhcnNg0lgT4fPKZzKh7i1mgCrBzFKjU3W1
	6nbomqZrJM1rvmo+VnyBOg7sYSNe7SSs=
X-Gm-Gg: AZFdTZe/dlykP5aMhpAu714TBLiiRrC/aASjyId01yVyCOGi1IjE9XrzXHBIgXlQ/Br
	OMCNwcprGgyPtXoPLG4KirPzrMFp0O0L1UfAZZpH1TX/4Tx67cS2DXpJZUSCmLDd5fcLkLC/N89
	cdAFWiYa+Rs9H4M8WGXGdukYha9J4H0qB0YUOBCX8Xm0czdXr4rgKtV5888IN6XM3erhwxENs2W
	z/uVXkwik0DY9SzUOukQ6Zs2d/DFdJwgzjdlFkI62LznJDQkJHeWpxjukGXYQq6yF7y/CxHxEM8
	FA/L3FFHDKZkOs2GZalSaD+B+5f4R/Dp+Es1oFR1LbPmmCIVhaWKSANfALCmsG/P3dSB4LS2ulG
	mrTOT7g+lesGZzSj5mA6PJ/xbaLC7FBYxf4f8
X-Received: by 2002:a05:690e:1389:b0:67d:b1bf:c41a with SMTP id
 956f58d0204a3-6802da88a6fmr652754d50.3.1796771462871; Tue, 08 Dec 2026
 15:11:02 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 15:11:01 -0800
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261203191131.329097-1-jeffxu@chromium.org>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org>
 <CAPAsAGyQ8K3vkx+zPewKguYFwFcYc=iqri9ehtHowfGiKPoyqw@mail.gmail.com> <20261203191131.329097-1-jeffxu@chromium.org>
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Tue, 8 Dec 2026 15:11:01 -0800
X-Gm-Features: Aa3M54rfVO0mWUrlSnRprW3KC0qCsK2Vg0fBzCWBJxV3znL3p5bdPwnKkgTBaho
Message-ID: <CAPAsAGy_yvpv2+qZw6ezV4f95b-JdrcbW51=hHRe17+UBTOq5g@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
To: Jeff Xu <jeffxu@chromium.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, 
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

> On Tue, Dec 01, 2026 at 12:33:56PM -0600, Andrey Ryabinin wrote:
>> Jeff Xu <jeffxu@chromium.org> writes:
>>
>> > On an Armv9.2-A device (6.12 kernel, kasan.mode=sync), this reduces
>> > 32 MB /dev/dma_heap/system alloc+free latency by ~80% (~59% alloc, ~98%
>> > close) and improves an app-loading OpenGL benchmark by 15-23%.
>> >
>>
>> The changelog describes this as a performance change, however for at least the
>> HugeTLB allocated with GFP_HIGHUSER case this looks like a fix for a
>> false positive.
>>
>> Since the 25c17c4b55de ("hugetlb: arm64: add mte support") can be
>> mapped with PROT_MTE.
>> Anything that can be mapped with userspace tags shouldn't have
>> in-kernel KASAN tags,
>> otherwise it would lead to false positive.
>
> Good catch, I agree with you. I'll update the commit message in v3 to
> describe this PROT_MTE false positive fix (referencing 25c17c4b55de)
> alongside the DMA-BUF/GPU performance numbers.
>
> Should I also add Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
> for stable backporting?
>

Yes please, add CC stable and add Fixes tag.

>> > Callers that access GFP_HIGHUSER pages through kmap_local_page() or
>> > page_address() (such as ramfs, pipe/FUSE buffers, kexec, and RDS) lose
>> > HW_TAGS checking on those pages. None of them store kernel structs
>> > there; this matches the trade-off already made for GFP_HIGHUSER_MOVABLE.
>>
>> I think the main reason GFP_HIGHUSER_MOVABLE skips KASAN tags today is that is
>> because userspace might use tags and has nothing to do with not storing kernel
>> structs there.
>
> Fair point. I'll reword the commit message in v3 so the PROT_MTE
> requirement is stated as the main reason, with the per-granule tagging
> overhead as the additional performance benefit.
>
> Thanks,
> Jeff
