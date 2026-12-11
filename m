Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948439;
	b=ANaD0l2sXVYwVIyeyETMZxc6eoNupCCgwUC8RumNf1z4rtDKr3SNibkcNytnoZkXU9nU
	 RYRrIAAb59h3J7Upv+KheCHPYwugS2/5ResTOTLwByRYSmX+7IYI5y+KzkOOQaF5IAqN0
	 pyYYQ0CERRsWivadQZaUoEIubx6uryUDByKT5qH32SVLAzoU8DYlITHp+ixhw4NEhmCw7
	 Jpf6ChO1mM2CpkkdT+Uuh7seK8tr3QwHc8eKT9TMDABzFnyCktmDj2EUYTS03Ij+jszF/
	 fhCpHWR0GdQZhgHVNuVjq/AEL20/0y2RZeaq7OmVC1vYjZ6V4fwmSPbl99ZHS9jIDOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XC86t6QIv+YhQB5tWPYTyZc/a8QGwOyuyvposE07fXY=;
	b=G6v0YR/eVAnH/sWRxTLjCK+2E18LMnRyt5kTDo94gRA7H4QuFluXqWGZeBnPuwaQhpbb
	 GfNozGffCpTtCq/YGuIcU3p+g7buVoVg8RIVZxvG2wruTWGjNOHuBw9KA9+Sg55IZZkkV
	 9ez2OBicRs8VptulCgZwnVDb9Sn1CwX9XOhySeNXlnyyBa+PkTZZLIUaaQmVJ9cRQJ8hD
	 hhGC967SaYBxB+kBcKLLkPo/y+bp3Kd72eVwarancD08c2mFFnnkYcB6cUPazY2kMcze/
	 mMgTp28F6XeXHlBq2bLk74b7I6iS93syJvWKCyP5cVM9kfT3SLyVH193VBv+TgRaifg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=GihNeb28;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF0FF606A699
	for <fuse-devel@lists.linux.dev>; Fri, 11 Dec 2026 00:20:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF0FF606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=GihNeb28
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f144da4383so308995ad.1
        for <fuse-devel@lists.linux.dev>; Thu, 10 Dec 2026 16:20:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796948438; x=1797553238; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XC86t6QIv+YhQB5tWPYTyZc/a8QGwOyuyvposE07fXY=;
        b=GihNeb28Rb7924ayfaLGJkozg4OLx4QzrKtztFVvA8mSo0+NyDMU6t9ReZtmRhpgXQ
         cIZBpe3eFXmRuIQFuWmrLAZRkodjz/GJKuzQ+wcxayY0HyqvtYMmvMX/s/7syY0N+lH2
         FZOtokQtzZrbJG9G7ALDNnEeM8hSfo+HzPnpw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796948438; x=1797553238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XC86t6QIv+YhQB5tWPYTyZc/a8QGwOyuyvposE07fXY=;
        b=fLDimW2Ko6l6J10H0P9G5IY0tF8HzHHTYHlYAmJkySDuKzUvgUjtlLkjXbjJx4eikQ
         Kx/U8ZRT9I6R9g9/GOieOxcJDqpEN5MpN5lLQlBPiZWxoFO2fnzLA7PXGAOx8THPQ6ls
         CTeltH/v4IDqk7vSzwzkvMPYpCCt/942x7Z/jEQqPWtCKiC043DetzIK/V77Xd1BMSz0
         I79zT6lPZ3bDJB/Tli9ATKrYC5uAlOV6b/2Ht35+wghNfG9CfoKqPmAKbcL41NIvgYin
         RSwWOYBu5MRVxY1IbbeZS/BG6eaRQxByQjB/wvwKywVtkJeEyFWX9gFuY/UR3CY6vM4h
         udRQ==
X-Forwarded-Encrypted: i=1; AL+hErHPyPAJrJRR729x0xj2lBCs1TzpgU4XzxEZ4ytom5kpRQiwzJ8TswP1ZxPnmYeblKeDNe+Q9qo+Ey0X@lists.linux.dev
X-Gm-Message-State: AB4q+uHkgpUBrW4TaCxV0Xw2BPk7AnzwNPeDtTq3nNJnJxQIvHti7sOV
	HgZBDoLRCMgwBwqanNzFEQG1qQL6il8A4ODBtib4iMTv+ugI7eW1CqFgltZ9FZp37A==
X-Gm-Gg: AZFdTZdo3bONaWJCe+Xlm1WsiO1QgZpTRfsYxmsSZEJzhpX1C17Gpj7RwBl1XU3PwNT
	tAcF8xlb4QKiGN5ZEepPKk2Tt/R0HGm+05AIJ/OhZiCpIOy7J/Fs/jIIt2cjFKot2mvxYF/Cc8d
	ZREhj3hDZRf/ACM8sEQfgxuTZa79oN9niSlSGWIG3tETPIUbo+FI0G08nsiLaIUVZHDuVc/bEOl
	S2Au0stfQNbinMptgDdQVBvFfaWczYSOUrLpDf46mj7UnjkQO3bvSEz3H3XjrDL+ElfubPQAdxq
	gY5QmvOTbfD8K9mZLK9RaFXW+91RMxpyksAl/eMaI0Ba9pAwVGgnBWd4AXBAJZS3rKKcs+aQzjI
	2S5hCqN8PfdP3GQ7pzjpspHy32fLHOIG/Zah4JGQc2O5TJk6r/jPNoc9MJ5y03R5nsHyjZVv02L
	OJ9RAWslj+pvK0jgzs2isnHmo+SxzDGoKRKqHnaQV8Eny8ldxFxden3int6Z5wGo+Ek2ULvbfuM
	v9ZgozVFwCk1EtSznAdCP2ELYmLCVFTS1pZXTbRyi6zBCprvu/A7dnkOtwbJuJL1yepiB2A9NMj
	dnM5UaUk118cZnOYfc97JvfkxZIhZIKrbRER9K44I24CYYB3ET+U5CWM41JxMvJ5ndeT5w==
X-Received: by 2002:a17:90b:5244:b0:3b5:29e:11bc with SMTP id 98e67ed59e1d1-3b8ba9d72afmr1035928a91.6.1796948438163;
        Thu, 10 Dec 2026 16:20:38 -0800 (PST)
Received: from localhost (221.247.125.34.bc.googleusercontent.com. [34.125.247.221])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b8bf05aa10sm345246a91.10.2026.12.10.16.20.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:20:37 -0800 (PST)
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
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/2] mm/kasan/kunit: add page_alloc_skip_kasan test
Date: Thu, 10 Dec 2026 16:20:27 -0800
Message-ID: <20261211002027.1385448-3-jeffxu@chromium.org>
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

Add a KUnit test (page_alloc_skip_kasan) to verify that multi-page
allocations using __GFP_SKIP_KASAN (GFP_KERNEL | __GFP_SKIP_KASAN,
GFP_HIGHUSER, and GFP_HIGHUSER_MOVABLE) under CONFIG_KASAN_HW_TAGS:

1. Reset page_kasan_tag() to KASAN_TAG_KERNEL (0xff) across all sub-pages,
   and
2. Return a match-all (0xff) linear-map pointer from page_address().

Tested on arm64 with CONFIG_KASAN_HW_TAGS under QEMU (virt,mte=on) with
kasan.mode=sync, async and asymm.

Signed-off-by: Jeff Xu <jeffxu@chromium.org>
---
 mm/kasan/kasan_test_c.c | 39 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/mm/kasan/kasan_test_c.c b/mm/kasan/kasan_test_c.c
index f34163e19bd6..7a19e8b82587 100644
--- a/mm/kasan/kasan_test_c.c
+++ b/mm/kasan/kasan_test_c.c
@@ -380,6 +380,44 @@ static void page_alloc_uaf(struct kunit *test)
 	KUNIT_EXPECT_KASAN_FAIL_READ(test, ((volatile char *)ptr)[0]);
 }
 
+static void page_alloc_skip_kasan_helper(struct kunit *test, gfp_t gfp)
+{
+	/*
+	 * Allocate multiple pages (order > 0) so we verify tag resets on
+	 * sub-pages as well as the head page.
+	 */
+	const unsigned int order = 2;
+	struct page *pages;
+	int i;
+
+	pages = alloc_pages(gfp, order);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, pages);
+
+	for (i = 0; i < (1 << order); i++) {
+		/*
+		 * __GFP_SKIP_KASAN allocations must carry the match-all tag
+		 * in page->flags, and so in page_address(), not a random tag.
+		 */
+		KUNIT_EXPECT_EQ(test, page_kasan_tag(pages + i), (u8)KASAN_TAG_KERNEL);
+		KUNIT_EXPECT_EQ(test, (u8)get_tag(page_address(pages + i)), (u8)KASAN_TAG_KERNEL);
+	}
+
+	__free_pages(pages, order);
+}
+
+static void page_alloc_skip_kasan(struct kunit *test)
+{
+	/*
+	 * On non-MTE hardware or with kasan=off, kasan_suite_init() aborts
+	 * the suite before any test runs because kasan_enabled() is false.
+	 */
+	KASAN_TEST_NEEDS_CONFIG_ON(test, CONFIG_KASAN_HW_TAGS);
+
+	page_alloc_skip_kasan_helper(test, GFP_KERNEL | __GFP_SKIP_KASAN);
+	page_alloc_skip_kasan_helper(test, GFP_HIGHUSER);
+	page_alloc_skip_kasan_helper(test, GFP_HIGHUSER_MOVABLE);
+}
+
 static void krealloc_more_oob_helper(struct kunit *test,
 					size_t size1, size_t size2)
 {
@@ -2369,6 +2407,7 @@ static struct kunit_case kasan_kunit_test_cases[] = {
 	KUNIT_CASE(kmalloc_large_invalid_free),
 	KUNIT_CASE(page_alloc_oob_right),
 	KUNIT_CASE(page_alloc_uaf),
+	KUNIT_CASE(page_alloc_skip_kasan),
 	KUNIT_CASE(krealloc_more_oob),
 	KUNIT_CASE(krealloc_less_oob),
 	KUNIT_CASE(krealloc_large_more_oob),
-- 
2.56.1.987.g2ec0ab4260-goog

