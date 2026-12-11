Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948436;
	b=yNi5Patg0F/OtH5XURcw5aMVp985QGwqgDQa28p903hwGGnf36t0L2/+kFSRz0ifp18w
	 hUVqQLNk8bUbIjWt2b8CuvnLU7fTF/Il3MZbSc0XXURyg0tQ3h9fV7ece5Vpqub0F9RO0
	 ruXPam2sE/XTldXngHQsJQNa2XinfrfS5zTF9EV/RULoPqksRTC8oY2u8akwLCvUGwCFM
	 vjM/cATo/JBKJB20453UqM0B0+A8v/if3sdx0zFEd2EDzoheyWuZs0FbSr7dM3OC0tYKh
	 0gJdFoGklcgU7FcCIdgVPJf1RT/+WNOYe3PRlE5azWqpA8nwIlQ8YSYlb2LMNcRmdTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cXSKNU9760GAWrkRmmkvNqUHZBGSAFhfEqfuUmW3BzM=;
	b=mQF01X/AiSKV/qKnmCGzjYTYtBm101GNgxNESHv+RoHbg+KBTOa5BWe5jYQJ6qdxNpnM
	 PcKYjYSwM1oN1FhqaZdUcFDUQtXf29AxrYDcxJnRbutqy0EovSCwKfkAyXmfq9SSlIV8Q
	 GmklVTPx1RKt+X1tt1CllqwD1wVhgvQ9drf63FVrePLEk6jeLNVsL+jjzX+U2r+vH4tPA
	 F8fYK63UcnpkHwpaXMG+9hARI4GLR0lThxUWEtJXRD/9EldnW6HVplAH/2foCqXlLHwe2
	 Z/BZvAySx5X/bACJ6PoryHzUzu72JezJUOpqqGag4DjB0xwpIn+Lb7hK1uYF0fbZbYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Vwd9Aixm;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C427606A692
	for <fuse-devel@lists.linux.dev>; Fri, 11 Dec 2026 00:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C427606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Vwd9Aixm
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0b8a221acso479435ad.2
        for <fuse-devel@lists.linux.dev>; Thu, 10 Dec 2026 16:20:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796948435; x=1797553235; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cXSKNU9760GAWrkRmmkvNqUHZBGSAFhfEqfuUmW3BzM=;
        b=Vwd9AixmUIxy8ThqrBlCXBQjF2c3xity/g0ciBAPXStaI1Q7mv/BP442Ac81OUgqx7
         JSCKdFNgJPZW1jYGN1W3j0oitVlp4Db+CdHVpNmdG/VZW8cUJ+DaA5Z/PinfYdKc+dBL
         KQQU3dl+daMv7DQLzBUFvj3No5LjRhZKdoIw4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796948435; x=1797553235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cXSKNU9760GAWrkRmmkvNqUHZBGSAFhfEqfuUmW3BzM=;
        b=MNXY20zUOua5mBhrGMdRp/UxQD4hEpWoztJWGO3Oks6RxCcOHAz7sfknBcAr1UchEN
         y+hdmqLPzy71Q3bOuPoas6U1jDrDDarkEiPrOTRXx3RJxKuADe7D9u8E+8RpssWvpLw6
         LRSCWqKaqikjUGo4971LXG5hBqWQwUEec9tEDbITsk3N/Cu+ywTJWw1cXPiO2INWOG1I
         5CbZs7Qu7W1+8F5FqX3YXiI+lgiKirPj+29WvKuW/i6nYwg1ftqXhIS7XRJuR6+SmDsc
         /2iTivU6w0Z2J4tihuLK5VfhiIvsmjHndjBXvemkMQmM6k+D2q8myQKkcj+VkfYZV46M
         J0qQ==
X-Forwarded-Encrypted: i=1; AL+hErFubOB0SxZmEQhgRprD2XyJsLt10/9ijTvgoCZXe1XPHn89702qk41extTCtg8+tea54r+nLqDxulm6@lists.linux.dev
X-Gm-Message-State: AB4q+uEoqKP+gKsC0B1s4s1oE5OxxeBVHD8vF5QdBp7AjWX5/2H08KfN
	LrUd62CkZA9oqLy+Jsh91/gPvSO+hydrwFfiqBiP6jHD7nHEi6GtksVWfZg7TocMNQ==
X-Gm-Gg: AZFdTZe+Gn1lDvi7uugimpk9kot8JJ4Ce/PpqSUrgOqXkit2IcruRg9ybtXJUnTgFla
	ZFCek614+q0PAQ2jMpL/XWG+h9EQq19nAccFqHKBoBBcbUKt8KF/Fwx0hcYd+VGhb7ETyr3/GEs
	PlwDNWJHUD7zQxC8x8IjsQ+rz13EdPyS94lKummseovfK1xxUfTn0qvaKRZa/+4AyU3gNC+695q
	3fkIhhtPO1eGa50I/ovsYM4WzcatWraq0mmwJVZYFhAwETnxZOzz7pO7QviF95WX9xB3y2sLtm5
	r7oIhj83NR1ylsP+1n6XhazQgM4SnVYt2Ba/XkwwsAP8qFeUMR33SwgnCfwXxJoCaAvw5DSLqPO
	vW+PyYva+KWjubODowly9L/+aO2IFx9IlISn42AAaoq4+/TGtUTg2gaSdQ1mYCCil9+Y7yPh1d/
	WbK/P8GCyziTqrJefok7AyNRQWC4P8W0EApfPQPhw2xbHgaeVkJZk2aM0o53YDWEJQ4eV3tK/Hn
	9EzZbR71q4wNZbibc+axRvCTorUmG+ZU9E3H+wlkerGOcqXVWbuv3KeSJuI87nSInJyBoV1DrRW
	nSV6JqqLx1uqyu31gONR7PEc6HRvsMvkkR+oeQFfpRHFd8KEsYUaSjoXSBLdSlQZmbYeaRuDhD5
	mF11ofQePr4VW74w=
X-Received: by 2002:a17:903:41cb:b0:2ef:c13f:5e78 with SMTP id d9443c01a7336-2f47d28632fmr12530575ad.4.1796948435379;
        Thu, 10 Dec 2026 16:20:35 -0800 (PST)
Received: from localhost (221.247.125.34.bc.googleusercontent.com. [34.125.247.221])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f47d99247bsm3259685ad.40.2026.12.10.16.20.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:20:34 -0800 (PST)
From: Jeff Xu <jeffxu@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrey Ryabinin <ryabinin.a.a@gmail.com>
Cc: Jeff Xu <jeffxu@chromium.org>,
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
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
Date: Thu, 10 Dec 2026 16:20:26 -0800
Message-ID: <20261211002027.1385448-2-jeffxu@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211002027.1385448-1-jeffxu@chromium.org>
References: <20261211002027.1385448-1-jeffxu@chromium.org>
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

Move __GFP_SKIP_KASAN from GFP_HIGHUSER_MOVABLE to GFP_HIGHUSER so
non-movable user pages also skip tagging on allocation and poisoning on
free under CONFIG_KASAN_HW_TAGS.

Pages that userspace can map with PROT_MTE must not carry an in-kernel
KASAN tag. Otherwise, tags cleared or written for userspace mismatch
page->flags and trigger false positives when the kernel accesses the
page through page_address().

GFP_HIGHUSER_MOVABLE already sets __GFP_SKIP_KASAN, and arm64's PROT_MTE
paths rely on it. However, since commit 25c17c4b55de ("hugetlb: arm64:
add mte support"), HugeTLB pages can also be mapped with PROT_MTE while
htlb_alloc_mask() still uses GFP_HIGHUSER for non-movable hugepages
(runtime gigantic hugepages by default, or any buddy hugepage when
CONFIG_MIGRATION=n). Moving __GFP_SKIP_KASAN to GFP_HIGHUSER fixes those
false positives, as well as the same mismatch on GFP_HIGHUSER shmem
mappings.

This also speeds up non-movable user buffers such as DMA-BUF and DRM/GPU
allocations by skipping per-granule tagging and poisoning. On an
Armv9.2-A device (6.12 kernel, kasan.mode=sync), 32 MB
/dev/dma_heap/system alloc+free latency drops by ~80% (~59% alloc, ~98%
close), and an app-loading OpenGL benchmark improves by 15-23%.

Trade-off: callers that access GFP_HIGHUSER pages through
kmap_local_page() or page_address() (such as ramfs, pipe/FUSE buffers,
kexec, and RDS) lose HW_TAGS checking on those pages. None store kernel
structs there, matching the existing trade-off for GFP_HIGHUSER_MOVABLE.
Generic and SW_TAGS KASAN are unaffected.

Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
Cc: stable@vger.kernel.org
Reviewed-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Jeff Xu <jeffxu@chromium.org>
---
 include/linux/gfp_types.h | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/include/linux/gfp_types.h b/include/linux/gfp_types.h
index c1331bf0b239..f4c2a9f9cd89 100644
--- a/include/linux/gfp_types.h
+++ b/include/linux/gfp_types.h
@@ -376,8 +376,23 @@ enum {
 #define GFP_USER	(__GFP_RECLAIM | __GFP_IO | __GFP_FS | __GFP_HARDWALL)
 #define GFP_DMA		__GFP_DMA
 #define GFP_DMA32	__GFP_DMA32
-#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM)
-#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE | __GFP_SKIP_KASAN)
+/*
+ * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
+ * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
+ * free. Pages that userspace can map with PROT_MTE (such as anonymous,
+ * shmem, and HugeTLB pages) must not carry an in-kernel KASAN tag,
+ * otherwise userspace tags will mismatch page->flags and cause KASAN false
+ * positives; __GFP_SKIP_KASAN guarantees the match-all tag (0xff) for these
+ * allocations.
+ *
+ * Security impact: under CONFIG_KASAN_HW_TAGS, kernel accesses to these
+ * pages via page_address() or kmap_local_page() use the match-all tag
+ * (0xff) and lose HW_TAGS out-of-bounds and use-after-free detection.
+ * Callers that store kernel data structures in these pages should not use
+ * GFP_HIGHUSER. Generic and SW_TAGS KASAN are unaffected.
+ */
+#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM | __GFP_SKIP_KASAN)
+#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE)
 #define GFP_TRANSHUGE_LIGHT	((GFP_HIGHUSER_MOVABLE | __GFP_COMP | \
 			 __GFP_NOMEMALLOC | __GFP_NOWARN) & ~__GFP_RECLAIM)
 #define GFP_TRANSHUGE	(GFP_TRANSHUGE_LIGHT | __GFP_DIRECT_RECLAIM)

base-commit: bdfd830645466a1dce3e4e628132e6d3476bda08
-- 
2.56.1.987.g2ec0ab4260-goog

