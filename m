Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796151357;
	b=4rjdQp/WBAjTLVugLrX5syuMimSfVo7I/Yl9ZOH2apslJchHhpqxlPTEoVRc2hpgm282
	 mx51USryzmK1WJZbBEbQknSNixZrbFE3x6xaPmS1316wgcGpEAqK2bUPqBNZbO5H0FL0H
	 oaGEvXFtLfHOe6FA2Luuh3SWA5LHIr4CXS5F8lIlXmM9GsOuVvJ80fFBrz0AB1eo/iART
	 JFWp+e5fEGRHzT+No4NbB/PzgGX3ojlFNxUG6wo8OHEY9paaM5HMvVCNSru7Uji4LCRyN
	 mhhbrlKgho5eygm7H6KNhgvi7TEHKEqtcLKu0zAImLThJGq5xGZ0x9ldSY1IsloWmyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=pA6ztgqIo8rs19oURrpuJ4j4LecFZWeWFtehP6FpwW4=;
	b=K2pW4tsBuZsFiso903w1MPau+tRcObaZ/hB84gBpSNAt+Pz9RDiReEpPi2cyGza4PpGR
	 uikutDaLgZ9YovHB9glHIkAI6bEY5d25qewMUfYw0Jy51hX8JTpx2k6Y3+m0MM3jVou1M
	 Sz/BpiPWk2QxBqyBab+G0eMAgIRIGuJxiA7icMUTO0XafT2sWkYsiPMk+AO6QfGHWPeks
	 rsdy5pKOmhrfv2dfOQPH/7JbIdHBfQMJbBl5q8P+j19T8HPsQ7Nu6q4O8tCADKm7QoppB
	 4DFFCVFbKt4VWhN1jBWz5sBTkO9nF3TeAElnGkTdeqrFBAExBJsz5j/gicUcqSQFj2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POI8ixE+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F06AE606A31A
	for <fuse-devel@lists.linux.dev>; Tue,  1 Dec 2026 18:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F06AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POI8ixE+
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-6dc6099b5f1so692962eaf.0
        for <fuse-devel@lists.linux.dev>; Tue, 01 Dec 2026 10:55:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796151356; cv=none;
        d=google.com; s=arc-20260327;
        b=W4Z4J9gsgZRZWDgxQX2yc6ZmjLuIAxeO4CXaMmT76LZ+Tab6uBmyh5RS2L3jyhSvcf
         D7Y39DTstntJWJn2CM0nx04GaIkW3joUJcL20nrM4iv8q/H3b+SlLDCBoFbZ+yHpB7uq
         0NtbZQbu9A5rtyKM+80YrgvDsmJi0Cf1VbjNaFe3dGFL2s1hG0ItTeAY2Eu5Oxj79KQ2
         kh4N3jxTYTYuh/aapSJfUbkPKtzSH5Eky7PhychTHvPNgQbMeyP4j+zOsR9qPvYESB5q
         trF7431w5Lw4cixrVv7NCyNwXvDg3yMVydXrzr9Os3+I/boRqAl6qyOGST7DxPXoYijg
         cLlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=pA6ztgqIo8rs19oURrpuJ4j4LecFZWeWFtehP6FpwW4=;
        fh=I6Eauw6fQdLRr+pQ8UWW1481sSwXl039s2bLlVeC5BQ=;
        b=ZuwjRrntVpuUVCv9KlBf+S5gFSXK83rTpTc00AbonSqeNIfxt9KZYTJHQfvTEp8zgq
         CVvRpf8zG93eGTv/vsI8MN3tX4vca4E1gPMu36JyJmyjl8IEQniy2qw0PmhqRLrec+Bd
         KOjtnyvXJh8KHBlSHAPxqJGH9GRqv9k9SRclQdlkKoviVlGfnxWs2jIIQ+lJpTsrnDM9
         INhKb9mXs2qTP/SLhQ6fr1mhkbzE+Iz9rcPpHKUt0D24DC6ZyZEp2SYniPnEacN8b/XA
         YR3CnfynuyILEm2AKiSdhbnrP6nLWG60c8hqwLRqfHln+KHGUJi/u/jzVs237y/UPr+J
         Vrkw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796151356; x=1796756156; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pA6ztgqIo8rs19oURrpuJ4j4LecFZWeWFtehP6FpwW4=;
        b=POI8ixE++LxpHfZ04GtoFCbuDnsFCzQ3QTec7Ks1KdkpAaiUmJXzmu8+KRYk2Ys7W6
         095cJtCjCQC1/AuWEnpxQOrky2ev3m1hxtLztj1KHLs6YxigVsC6k8/st/3pRFQ37Lln
         jJN2fi/LLZzBzw3DdJXqBgtody49AvpXqwGLGcCGXCUvlphA+/G5yl7WKL5j0p4R2nxJ
         k/T6ch2Vge3Mcwtg7Sq/RgJyvydL8ZmQ3hJSpdGY2D0IL5kJOwgp4EeM0DSVn4ujHBs0
         uyO1VGmMYZndB8wXo6Iot0VnbKVzOzwbx2uL8mGugdunnabGNWxKQCv3fMzUAGXaeVaD
         F0qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796151356; x=1796756156;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pA6ztgqIo8rs19oURrpuJ4j4LecFZWeWFtehP6FpwW4=;
        b=frNBSsoZU1pMURzV/K+bi2UVGOgzbtcDr7M3paNRBjgbWCuSeB2tAsOMHKKtCZVxnk
         OJFvT/X2W4q1WcySI/8HbkUfd2LPGVUA4q6DwgS7304xBNPYPrANGV/KSmKtFBb09LUJ
         od9RYNXyytsf5nT9S+01MJut8oxYjGk2xN3zqxFI35e72+kTSac8GVnLvstQei8cgeuG
         CLV64JHYkqKjCMAMfZeN1tYCVaIUFpyxpVKmJDFKafkkstYKfv0ehtileUomIuASgJ1k
         SXAnJxBIAUhXFf9rr8WdX8F+EwHEBUSwZiRn+Oi41zyFvAQXfyhCUR58ePRVKhzyrcuX
         6VQA==
X-Forwarded-Encrypted: i=1; AL+hErFPJmAwQhgrm5rnW9gQQ2pxVZ5Q7HE/66HfTIp0js5PXHGzqqoeLEAG27tClyVIAGUxyBSjnfLDwvjK@lists.linux.dev
X-Gm-Message-State: APuU4Z8mNpAkDjosVYnKaibkGdFVftzSk2lHMGlUJPJOrHXTp8/gpWiV
	iTDa/Zdo7YS4D14510Q+Ux0jRGUp+2RxAnq0wV+muX+Ov8JX7kU4d/XVCS4HaBEQgrhzVirdpuv
	hTKf3P2Ldx8UdCLHIS528xQQgtELCP9c=
X-Gm-Gg: AZFdTZctiyFaz8axeFCtHipRGm1pDO7xhusg8yMJIqhA+zdVsgEBF2BSjkFnYEJcpZ+
	rbeTJCrphO4IsAGpT7EtseeiVOY8MlkpCI+DIiVKGB2K7oYc/m7lKeUSfsDvCsvXjq/Wf4hNwDp
	OZNyo/NgJDum83C/CFfjoYqGiLcQQpSlSx5uA0R+p6mPkAG6/3qR/EzJ/jL2YrlKVsNbjlrXLWd
	7FfV166Qyeqa4uOxbrzFvwbEUlgYu98ZQA9mq77rjrNt3X0wYvvlVL5QLSjqzLmrC7Siek96Wt0
	mGjVFADU7RoMRt3KVG5BSEdSaYo020IQelXPMR3Bf0jvQW4+1pRqYFtcKsY5b898lMhqQ7qYkAR
	2EDGPyuNgNae02SBhqVYChZYbGrxa5p5/q+M=
X-Received: by 2002:a05:6870:390c:b0:4ad:2118:4adb with SMTP id
 586e51a60fabf-4bc82489bbdmr54971669fac.4.1796151355939; Tue, 01 Dec 2026
 10:55:55 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 12:55:54 -0600
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261124195455.164425-1-jeffxu@chromium.org>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org>
 <7ed1f755-5759-4b5b-ae00-a814f16b7903@kernel.org> <20261124195455.164425-1-jeffxu@chromium.org>
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Tue, 1 Dec 2026 12:55:53 -0600
X-Gm-Features: Aa3M54q9-3Xh4QgXuX7ZJImq0amEEH8cY-yf3T-XQ_XORccaZ2OgjpCL5nxaaO4
Message-ID: <CAPAsAGwQ7n1jDjtpfwNsphmBGs349XuQKbu+WQ2V4VUcM7ae5A@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
To: Jeff Xu <jeffxu@chromium.org>, David Hildenbrand <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Lorenzo Stoakes <ljs@kernel.org>, 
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

> On Tue, Nov 24, 2026 at 09:10:53AM +0100, David Hildenbrand (Arm) wrote:
>> On 11/23/26 04:31, Jeff Xu wrote:
>> > -#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM)
>> > -#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE | __GFP_SKIP_KASAN)
>> > +#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM | __GFP_SKIP_KASAN)
>> > +#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE)
>>
>> Can we please add a big fat comment above GFP_HIGHUSER, explaining why we use
>> __GFP_SKIP_KASAN and which security impact this has?
>
> Sure, I'll add a comment above GFP_HIGHUSER in v3:
>
> /*
>  * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
>  * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
>  * free. These pages are meant for userspace data (e.g. anonymous and page
>  * cache pages, DMA-BUF, GPU/DRM buffers) rather than kernel data structures,
>  * and tagging every granule on allocation and free is expensive.

I think the comment should say that pages which user space
can map with PROT_MTE must not have a KASAN tag, and that __GFP_SKIP_KASAN
is what guarantees it for these allocations.

>  *
>  * Security impact: under CONFIG_KASAN_HW_TAGS, these pages carry the
>  * match-all tag (0xff), so kernel accesses via page_address() or
>  * kmap_local_page() lose HW_TAGS out-of-bounds and use-after-free
>  * detection. Callers that store kernel data structures in these pages
>  * should not use GFP_HIGHUSER. Generic and SW_TAGS KASAN are unaffected.
>  */
>
> Thanks,
> Jeff
