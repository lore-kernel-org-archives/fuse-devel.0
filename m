Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325114;
	b=GwHQ8ylV2Q/9JASeBGStCopQNbeFAYbTTIr69UrmRHN8oRPqPsbgfb8AvPk+ATm6Yzwc
	 M9Ooiuztww1C4WeovD3OlTyRr1aCfLM7s6wwEhaaLNZnBVz8NGlH9OkHxMjd0z7NIzrxI
	 eDURp2Nyw6eYRBif+xugGR0f/8DOV5RDX2kgWYMwyp8GPnX/bQo2cGHfj5qn64d7WLUZV
	 c8ZLoT+53eYwu8c5aHrPUWWtqKPd5z7UZJh0FB/iBHxdjQgvSlmTz6hMWihkGVCwuKFDz
	 EXDnXXUfls4gwW5ZVSBpFlOkDRelble9HAf93AVc26ytq8xSl6+D5NMS35L+NCcSNrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZD07EgU87As+7tVLAb9lW3MtuxDT2jefkJ3sVMb7YLM=;
	b=kiNsAmoBxfm0cFdlFGi90gbhVR6KWIt+bPiT3G8rU4D+Wm/xdgntvQEqETrLD1BN9Hog
	 BjEtwVkp9bgOrDjlEgHS9j0aBX1QHKsKYg2gWfp77zxZHLanTbfKnnNs3RmM85rJ3yN/o
	 IqMpmsFT7x4k3PPWKyRHDpNpWof2+xaXxbmBB4pqaIbKu7nMRfE5FfMHlWvVeDBJUgrL3
	 Pf1fufIqF3WDWbNgu8MGqQ8RGYcgbJ4cUXz4ZspOtYqKBk1gnDpzmQT5QJuQ4hZQGtH6i
	 IPNRVs/Sqh99OLzuE5xiGZYu5EA641jZXtktvWdhSKMzG5vBIk2YLOwhJrVQBJgevYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=RNrmwIwA;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCC9A60A2617
	for <fuse-devel@lists.linux.dev>; Thu,  3 Dec 2026 19:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCC9A60A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=RNrmwIwA
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b43d6c3485so17591a91.1
        for <fuse-devel@lists.linux.dev>; Thu, 03 Dec 2026 11:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796325113; x=1796929913; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZD07EgU87As+7tVLAb9lW3MtuxDT2jefkJ3sVMb7YLM=;
        b=RNrmwIwAwYo7EkT94gVWatUeqT65nCAc/qGZsoE/vN+J3qjy/fF7ZL/0F7aX1Iw5fs
         +Fy9dKjKL+QwJPXK+JnODxGY5N2FgiJPg9fzqsOWV/S2oGKN+dUfMgTgOiQ5PMdBKO4w
         0qQpxdlHXFyBxGggpOKwKG6gWTqFdfWLrRI9Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325113; x=1796929913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZD07EgU87As+7tVLAb9lW3MtuxDT2jefkJ3sVMb7YLM=;
        b=LHAbvHa3QxTK/8fbBP3wyc4CS0bLQWjQohe1EcZ0iegDmNc9W58OhPq3LfdPhSm3B+
         sLaGgM72z8DU7MslJ0oN1bV4dsYsgkZhNWkMu6h239AMm/WUTi6wHmDQtkHLvI0stj2D
         Rux3FtLypyxWJA7wytWGkXE9rWGPtUXnc9Tb97ttERqdVJpMH4trjkeovFyw+LgILsvk
         6dB88gwiDlNWouu/qJG9ocQ7ys5d+SZ3gYxYWqAZOVpQcnleoQZe6U/BiUU1XhDQ55Bh
         merHn64NpTui2ZonUPS0+F/Nu1kglfrJOOVLQBaFukz07bgOwKDEjUbNtP8SITupS7H+
         h0vQ==
X-Forwarded-Encrypted: i=1; AL+hErGfhThgKn93IrOimpzBnPab+LLIO3I7eIkDXEhnFnmnwjvUqZpPICve7P5iYplHM6faSzXGGu1zFDaD@lists.linux.dev
X-Gm-Message-State: APuU4Z/1KJZjc4gGz7AN6Ji+7i0jkcKHeleKQy3ygOQq5trdaneRUZ6n
	UJwJBP3/4uMrJizGP6MzPcJ7hS29IdkcTVmSaAK0zKcVKccDSTKCo9wGIgPJXDXI9Q==
X-Gm-Gg: AZFdTZeOvz2dHWXkyqD3/9d9Bc3w+lkpyKHRIEPee8VDT+7zbIqxva2WeW3qgNJH2Va
	Z1W0a/kYpqLVhxREqd1ps0UgqYpNGftlxdXGDjljqIZfyY4jVu+hIF1R0d/JIYPl12qCqV0P1ei
	rJ1KJB9kpV/BBlnvdxEHmM7yvM5Yt8MVGF7r/s69M3S2fO1OwQ0b3IkFZQkQP6yswlgvvYeiW5K
	7Khw7NVlgPd8/FnTTCKq5GyiXCtmU7YME561A+4irqDNdbiWv9YM5Hes6LuSu3VhtSOBDwb3w2D
	0okOZ7pjQaRIJxs1aJYqS+D6saKmD1sb2PiQoVzz6yR0VowArsFTdVsso/mTFaa/Mo+w15cnPtk
	cKgJ6bzBj/EOZVgJwCHS3Y2a1UMgdF1YicnN2Nr/aUqxKNtDditeuZ3zvx4GYL3JyN+PYt3iV7L
	UpMzPK05CAnmvyGTxkmTi11k/myuXvZfG/xNbq/lVdekvSe0vzNtaC8tG8632hFzH6CaO71SHn1
	PT995HF6DIXdDFWBJ6htPbiI2oj/ZW/5s5xe3bGBRVVCGCf0AzGrPdXlJy9N3/QJ6YWSkTChvNc
	LL8bsWTY6JrT6o8cUpkE96spYaHJJ4dENXfIDuOV4OhFVNYu7RhN/Qu3jajTKqxhoAHE/Q==
X-Received: by 2002:a17:90b:1b02:b0:3b3:cb03:8740 with SMTP id 98e67ed59e1d1-3b5ce2acb97mr3990474a91.5.1796325112897;
        Thu, 03 Dec 2026 11:11:52 -0800 (PST)
Received: from localhost (221.247.125.34.bc.googleusercontent.com. [34.125.247.221])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b5ddc732b1sm92256a91.16.2026.12.03.11.11.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:11:52 -0800 (PST)
From: Jeff Xu <jeffxu@chromium.org>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>
Cc: Jeff Xu <jeffxu@chromium.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Marco Elver <elver@google.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Chia-I Wu <olvaffe@gmail.com>,
	Dev Jain <dev.jain@arm.com>,
	Ian Rickards <ian.rickards@arm.com>,
	Jann Horn <jannh@google.com>,
	Jeff Vander Stoep <jeffv@google.com>,
	Jeff Xu <jeffxu@google.com>,
	Kees Cook <kees@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Peter Collingbourne <peter@pcc.me.uk>,
	=?UTF-8?q?Pierre-Cl=C3=A9ment=20Tosi?= <ptosi@google.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Tomasz Figa <tfiga@chromium.org>,
	Will Deacon <will@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Baoquan He <baoquan.he@linux.dev>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Allison Henderson <achender@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	linux-mm@kvack.org,
	kasan-dev@googlegroups.com,
	linux-arm-kernel@lists.infradead.org,
	linux-fsdevel@vger.kernel.org,
	fuse-devel@lists.linux.dev,
	kexec@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	rds-devel@oss.oracle.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
Date: Thu,  3 Dec 2026 11:11:48 -0800
Message-ID: <20261203191148.331955-1-jeffxu@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <CAPAsAGwQ7n1jDjtpfwNsphmBGs349XuQKbu+WQ2V4VUcM7ae5A@mail.gmail.com>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org> <7ed1f755-5759-4b5b-ae00-a814f16b7903@kernel.org> <20261124195455.164425-1-jeffxu@chromium.org> <CAPAsAGwQ7n1jDjtpfwNsphmBGs349XuQKbu+WQ2V4VUcM7ae5A@mail.gmail.com>
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Dec 01, 2026 at 12:55:53PM -0600, Andrey Ryabinin wrote:
> Jeff Xu <jeffxu@chromium.org> writes:
>
> > /*
> >  * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
> >  * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
> >  * free. These pages are meant for userspace data (e.g. anonymous and page
> >  * cache pages, DMA-BUF, GPU/DRM buffers) rather than kernel data structures,
> >  * and tagging every granule on allocation and free is expensive.
>
> I think the comment should say that pages which user space
> can map with PROT_MTE must not have a KASAN tag, and that __GFP_SKIP_KASAN
> is what guarantees it for these allocations.

Makes sense. How does this updated comment look for v3?

/*
 * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
 * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
 * free. Pages that userspace can map with PROT_MTE (such as anonymous,
 * shmem, and HugeTLB pages) must not carry an in-kernel KASAN tag,
 * otherwise userspace tags will mismatch page->flags and cause KASAN false
 * positives; __GFP_SKIP_KASAN guarantees the match-all tag (0xff) for these
 * allocations. Skipping tagging also avoids expensive per-granule MTE
 * tagging on large userspace buffers (e.g. DMA-BUF and GPU/DRM buffers).
 *
 * Security impact: under CONFIG_KASAN_HW_TAGS, kernel accesses to these
 * pages via page_address() or kmap_local_page() use the match-all tag
 * (0xff) and lose HW_TAGS out-of-bounds and use-after-free detection.
 * Callers that store kernel data structures in these pages should not use
 * GFP_HIGHUSER. Generic and SW_TAGS KASAN are unaffected.
 */

Thanks,
Jeff
