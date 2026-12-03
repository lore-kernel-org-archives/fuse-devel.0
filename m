Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325100;
	b=Ytc3WaCQdO3KwwazA0KdKuq8DlerIgKeyiejoEDszffQLHku9jzYnLpIhOEQv15n2ppo
	 Il/Jg35Wi29Ck8O5K5NyEAJsU5uN4y0Qm0aC1BWUkvCq2NSBL1gb0rsW7rpr9cKdqV+VE
	 1MEkJ4KvgQgh/65lq2G6PxjThP/JWfAGgJTyawRnxymPKTrxopmhT0nLv2HbUQn4EUI9G
	 a0YvuWA1SEGt77znBze4A/3JIEAJ+Tr5o/ZsHMY00Ubh247jhmKZEK9JUmJhPrV+qs/KM
	 jggBdZUx5IbM0kkPVOxmaY6TvYgVYEfvHAKpat5eCCy8WT+Oik6b1VZScTcXzY3f6lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n3XsyWxBrC4QRIgRsjxK0mxa6iYV8x+WdpJHqHxwlJ4=;
	b=xyMkR8RVA3XWJ4TPUw916SmpXLrnYtcggdLMywWbwv7DGsdLWbL7IRNBv311rHiM+p1F
	 7PwI0+giihcqAYkrrg9LjmFCxX1pBtiRycCDmYOCnLTtgYFnzsQeBq6q7FjW03+gJjYq7
	 uofLua9zvJYQIx+4jQRw1WvDawu5D3Fg3iLr+UCPYm+YmzyVt9mwfOuoD/Sj7plp2awaL
	 SDV2Y1bsBuHFgRpoozG1UCdUFXh+vMLW6vfX3jyoSdi7VkO5eMdlRWMNubsE/8x0zGrFZ
	 UbeUIoqhSCR1E5RZIbsKB2/ihOXerQs8/CLBHKBaoQuFkVT1sFKqNVOINigskG5rOAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WZi5I5Uh;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B869E60A2613
	for <fuse-devel@lists.linux.dev>; Thu,  3 Dec 2026 19:11:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B869E60A2613
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WZi5I5Uh
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b40b3772f0so24062a91.0
        for <fuse-devel@lists.linux.dev>; Thu, 03 Dec 2026 11:11:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796325099; x=1796929899; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n3XsyWxBrC4QRIgRsjxK0mxa6iYV8x+WdpJHqHxwlJ4=;
        b=WZi5I5UhuYFaWeAger5k3DL2IPQDqaZvlWXul0U73OEjAgQUjShtxnO2nXPKEclDrA
         bf2MF3mO9nR36Wrlwf8lvbIL6AonIr9sE7LiE9y+kvcPpXGcRcSZbMnCmP8RpY2bWC6c
         ke1MFqjP7sq4TDqyYEEEowbR6LY3AEIZuUdg0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325099; x=1796929899;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n3XsyWxBrC4QRIgRsjxK0mxa6iYV8x+WdpJHqHxwlJ4=;
        b=Yoy4tQ/MMaFiHA+YqSWyjzaOtp53MlqJdGpxJjCYEKxOyLKMCrbSVsH1P4WTt3LQU9
         kjaz5jXYxwRFgNHyjOl7G4oZeKr3Ov8SI0Nv6vlp/xVuQQHIPepzjGtaaYYLc+RHXJ+w
         C8gqf9EJA7Mh+NztB6lGGkdW5fCTjY/cHmGyICGeH4BFlKWZp+k55pV4m1lchoPpUQz1
         VWDG0tcapSzIw2cLCbK7PCLfhCSZRGm6AYlRjpiXx2N7/XLi+QiPJ/MvKFIu5g/Diozi
         zoZeyccJFc5LVQ01qGgelaS+IWaLPZS/+81jXWedq+v3FSPII6IYoVAQpLECcRGh2Id7
         Bq7Q==
X-Forwarded-Encrypted: i=1; AL+hErFA5SuKDivc4FGZmngQqvfGeT0t6zONqOKZuec7B8y6mGa97GvGso2/U8iE/W/eT8n1ram14kEmGjgI@lists.linux.dev
X-Gm-Message-State: APuU4Z8w7IQunvhlOigvUuX59vRzQzF3lYbJ/UFYghlS6sxCX1fP8IPE
	3wAMECQzco4luezeks5aHy/ZN+jZJntSZIh/ydWeLMKU3sP40FBe7fIc/g6WcROpOQ==
X-Gm-Gg: AZFdTZcH123WcTtz+i1jGBfVu3zduueZ3EjqTdmD+2ZGUTIsvRkcc6WjRzOLdOr/nRk
	qUfJgCG3+XcC5zrKnSK6/WNuKi1OS1f6m2CLSRu7ZaTqcSIQIy3rHqWP3QF6TgVQ7IhPveOwWMh
	Nww68SLCvpX64We75bkVw0WG/12hTK0+fLc8MYvVKFo9T7JFVD0hqPi8RfdCQ5doN4HBzEn5e4u
	xBbzEJATAi/JwQTCANYQSYxVHP8CnxK/ziMvA9Vp38kTqQR+nXKJeiZ/mxbMn2D/yH3fj3VR370
	gcamhe+vWA45ot5Ol+1XFU+DO1H8xKQDjf2ZX1k0/fkhMCH4JWMLXo861hzWUpecwySmFvEBI3X
	wcRigWUh2ilDjlHGvJygivGi4CwVEXqQfryzURDUSOLmGEa5XqkoURbXCAv9Rc1iaTWKr8b+O4b
	r0Zb1RT3+9CARroFfIdvk2lOQS9+1u+Sea+WVXkEfTpvupmPrk1olBrymAayelzOQpa2i4YB7MN
	lW4kPNVjvlDHzU4ttWXmRSrCzZFQ7JvWfFifTR9Ipm4wm4F8jw+OM+c4a/bvjnDCt719YHPpto2
	OPHllv1q71nQmvk9IVa7T9Zh8U0GRkNQRl6vJhHpXSJuANTYehSUuJlqvyJhy+gMm0ln/A==
X-Received: by 2002:a17:90a:dfc7:b0:3ac:9c37:9422 with SMTP id 98e67ed59e1d1-3b5ce128adcmr4517988a91.2.1796325098852;
        Thu, 03 Dec 2026 11:11:38 -0800 (PST)
Received: from localhost (221.247.125.34.bc.googleusercontent.com. [34.125.247.221])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b44b73b2b3sm34571305a91.2.2026.12.03.11.11.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:11:37 -0800 (PST)
From: Jeff Xu <jeffxu@chromium.org>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>
Cc: Jeff Xu <jeffxu@chromium.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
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
Date: Thu,  3 Dec 2026 11:11:31 -0800
Message-ID: <20261203191131.329097-1-jeffxu@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <CAPAsAGyQ8K3vkx+zPewKguYFwFcYc=iqri9ehtHowfGiKPoyqw@mail.gmail.com>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org> <CAPAsAGyQ8K3vkx+zPewKguYFwFcYc=iqri9ehtHowfGiKPoyqw@mail.gmail.com>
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

On Tue, Dec 01, 2026 at 12:33:56PM -0600, Andrey Ryabinin wrote:
> Jeff Xu <jeffxu@chromium.org> writes:
>
> > On an Armv9.2-A device (6.12 kernel, kasan.mode=sync), this reduces
> > 32 MB /dev/dma_heap/system alloc+free latency by ~80% (~59% alloc, ~98%
> > close) and improves an app-loading OpenGL benchmark by 15-23%.
> >
>
> The changelog describes this as a performance change, however for at least the
> HugeTLB allocated with GFP_HIGHUSER case this looks like a fix for a
> false positive.
>
> Since the 25c17c4b55de ("hugetlb: arm64: add mte support") can be
> mapped with PROT_MTE.
> Anything that can be mapped with userspace tags shouldn't have
> in-kernel KASAN tags,
> otherwise it would lead to false positive.

Good catch, I agree with you. I'll update the commit message in v3 to
describe this PROT_MTE false positive fix (referencing 25c17c4b55de)
alongside the DMA-BUF/GPU performance numbers.

Should I also add Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
for stable backporting?

> > Callers that access GFP_HIGHUSER pages through kmap_local_page() or
> > page_address() (such as ramfs, pipe/FUSE buffers, kexec, and RDS) lose
> > HW_TAGS checking on those pages. None of them store kernel structs
> > there; this matches the trade-off already made for GFP_HIGHUSER_MOVABLE.
>
> I think the main reason GFP_HIGHUSER_MOVABLE skips KASAN tags today is that is
> because userspace might use tags and has nothing to do with not storing kernel
> structs there.

Fair point. I'll reword the commit message in v3 so the PROT_MTE
requirement is stated as the main reason, with the per-granule tagging
overhead as the additional performance benefit.

Thanks,
Jeff
