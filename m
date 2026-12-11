Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948433;
	b=3fTsUuFwyV+MPUA3OA29aKIXS1zseK759XsCDgaPKaWQBWJm6X5e51oa9iSwrl4c1QSj
	 n0o5h+LIb0szGRG88EIqbAKlkW+fTp/0TY9PZPnG8vxa3GbkPGga5TErO1lkysi71GS92
	 hHL475axxDvaJ4vRxtXKQ3bM54KOIIFHeEWEyupxK6blVeau0qqJbThwkX3ok7quNifeD
	 yWX0TmOMxzxzNfdHRwacA5nRJkW8+lhPNcLbzbNAWElmv8B7DNOBFieP2iBfHXIoJAYPj
	 QxxtMvR1TWPR2FGnQAeBGtnfy0NYlYTX+6B9pt/byKOugUh2azgpnkn8xkVILw/5eBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7kFn8BmdR3l37HbvdvWvbt8fDz4pT5FIcgANP4T7B6Y=;
	b=hXRjbDOQVLe8RiMsX3tQA5Mj12PmCpjNWwz0phz1RmNXh1LNjbX0kbY7bIg+fdCRSQaF
	 rBHsgIG5s6TRbrD9VuE8dh68fVner2JtoNZZ9kzXuoPz35lM6/m3nI1M2fl/Pk3KSFL4F
	 uDqfinnbx7W8vk43iRsFBmzrpjAWUWA3fkDgW6JDx5i7TCUlRzsoOxbdwHj5cEEeylBTB
	 /xE9mgYYb97gQgkoIO5d5/6ExRjc/eHHP08hB0vrsQIboZccafUS/8L5s5+8tqyoJ5pqT
	 nUEeso34vJQGy7BpoBpXEpmlm+b86Eh5NgIP7a77PnseCSgeizoGwEE3Zmnyle6j5gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=QK2wYc7W;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ABDB606A327
	for <fuse-devel@lists.linux.dev>; Fri, 11 Dec 2026 00:20:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ABDB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=QK2wYc7W
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b40a522c00so27357a91.3
        for <fuse-devel@lists.linux.dev>; Thu, 10 Dec 2026 16:20:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796948433; x=1797553233; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7kFn8BmdR3l37HbvdvWvbt8fDz4pT5FIcgANP4T7B6Y=;
        b=QK2wYc7Wjvp4P4ZIpHwfNIgvahEznazdkmOge9sqkN8kZD7eYENlanhydAxlLkq2MK
         YHmp7hANEk687QfuDuwSk4VdDVGCpzFMKqsR4rWhRuxbdLhZIXWS3BmcAn/NqcfxsaGw
         tI0ZGD3LL2GZU2/JQMzPJp2ZxWCy1Ig+tnueU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796948433; x=1797553233;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7kFn8BmdR3l37HbvdvWvbt8fDz4pT5FIcgANP4T7B6Y=;
        b=2sXP26GQGioMxq5B6pemLNvtYGZ1nAm4jrHRMZ19U05NimQZf0Y1j/+AJ9h/O9f2Bo
         f1BeSUWS63Pvlf8+MtjbAOt0CXdAH9Ol71LXyH0Rti71awu8jRj4E1XkRfwW0HrSJ2Kk
         gLSioE+jqRg9kf5KLKnxiueVlR/3LcKb3RU61/yUQurdxG1GbgtPD+5l/ltCgHe0BPhf
         AZorhMA8RRn1+UNFcZwsLE+x/tbrBl7QvMY10CpNW3CYkx656biZr0DCX+5uZZR4Dj7x
         aQrV94JKQQbqHiK0oHuyDQmYXAtn3SPU5eIa9BfLYCmocWvG/Hc29RnBioqgFA95/2T2
         CoQg==
X-Forwarded-Encrypted: i=1; AL+hErEUM30uU+90g3BJWXQehW61zoK340kL9fgfOB4wv2BRxZSxj00+qIe2bgRc2kJrpGb4wlyBNGbo6FD7@lists.linux.dev
X-Gm-Message-State: AB4q+uFiC2zNmYRgsWpw4kml2031Ud+0DySu/ByFWE9FE1ZJXUnsq0kN
	Lro12FEulbi5OzApX4urufRwUkuBClNXCoOuQmV1m33DlRt0xhDr0q4XcEIM3FIJoA==
X-Gm-Gg: AZFdTZcotFv7uMRZR1FTBWesDkc+iFkfjy3+ZDjxWlh4N8B96L8YuUDjPcaokUX2KzS
	K+ENM1OU+G3N2I14xi7rP3surpfKDu4FzfRmX4qeGF03c0ryF+AmeFGijrJ80SwtqYsDpwcn+lv
	cc7YIlvSk/R1t7M/l3s1glZkjNpxu4BZRdQASo9tDQCTrgosWYe1p7wVd53f27tLOJbUrx8+XwQ
	USpIwebr/UvGIeLqO8b+71WasNWt3TPqaSBRNvudO9HlKqmJPKdkYHIqgc0oentcJGcZsF/AAlk
	Qqy944shBRBS/CJxqy+LZMS13g46rmgmj3o3j0rRxIM8O2KqAzww4ifYmJHKhPPYmL1kS/vCces
	7L3kFQUEBP2Fj4luzmdBE0ZyHdEd1sPE8DXZIxvu+XygUixPFhaimlfFeWlOJoXlxwu1AAIaFaH
	FfqRZa7mcXTPjGRBXTLuQsSQ1AeA81beYhFQMAgfnG62Ob3Ll46dOhAqcum39IboPyF0Hem8er3
	oZF3RPOoTm/cYENwia7XHE2Cp9+3erByaW1b6AuthWp3y0NIET+9ulkKansg8QlU7ipuXldGVDB
	eotBtfwM5VGaLMtGdnLtnCrT78dI88GWVI/vAWgCIVW1U92gLTC76Ncg4HBtf1vSD9jkBA==
X-Received: by 2002:a17:90a:c2ce:b0:3ab:a188:b898 with SMTP id 98e67ed59e1d1-3b8bd529243mr680206a91.2.1796948432614;
        Thu, 10 Dec 2026 16:20:32 -0800 (PST)
Received: from localhost (221.247.125.34.bc.googleusercontent.com. [34.125.247.221])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b8bf0e7c80sm356398a91.0.2026.12.10.16.20.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:20:31 -0800 (PST)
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
Subject: [PATCH v3 0/2] mm: kasan: skip KASAN for GFP_HIGHUSER
Date: Thu, 10 Dec 2026 16:20:25 -0800
Message-ID: <20261211002027.1385448-1-jeffxu@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

Hi all,

This series moves __GFP_SKIP_KASAN from GFP_HIGHUSER_MOVABLE to
GFP_HIGHUSER (patch 1) and adds a KUnit test for it (patch 2).

Under CONFIG_KASAN_HW_TAGS, pages that userspace can map with PROT_MTE
must not carry an in-kernel KASAN tag. Moving __GFP_SKIP_KASAN to
GFP_HIGHUSER fixes PROT_MTE tag-mismatch false positives on non-movable
HugeTLB pages and GFP_HIGHUSER shmem mappings (such as
drm_gem_shmem_helper / panthor [1, 2]; the general swap-in readahead
issue for other gfp masks remains separate). It also avoids per-granule
tagging on large non-movable buffers like DMA-BUF and GPU/DRM memory.

Changes since v2 [4]:
- Patch 1 (David Hildenbrand, Andrey Ryabinin):
  - Added a comment above GFP_HIGHUSER covering the PROT_MTE requirement
    and the HW_TAGS security impact.
  - Reframed the commit message around the PROT_MTE false positive fix
    while keeping the DMA-BUF/OpenGL performance numbers.
  - Added Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support") and
    Cc: stable@vger.kernel.org.
  - Kept Ryan Roberts's Reviewed-by tag (no code change since v2).
- Patch 2 (David Hildenbrand):
  - Made order "const unsigned int order = 2;" with a brief comment,
    changed "1UL << order" to "1 << order", and put KUNIT_EXPECT_EQ() on
    one line.
  - Removed the redundant hardware match-all check (already covered by
    match_all_ptr_tag()) and the now-unused local ptr variable.
  - Added a comment noting that non-MTE hardware and kasan=off already
    abort in kasan_suite_init().
  - Dropped Ryan Roberts's Reviewed-by tag since the test body changed.
- Rebased onto mm-unstable (bdfd83064546).

Changes since v1 [3]:
- Dropped GFP_HIGHUSER_KASAN, caller conversions, and the extra KUnit
  test (2 patches instead of 7) (David Hildenbrand, Tomasz Figa).
- Tightened patch 1's commit message and moved AI tooling disclosure to
  the cover letter (Lorenzo Stoakes).

Testing (QEMU virt,mte=on; KUnit tests were not run on real hardware):
- arm64 CONFIG_KASAN_HW_TAGS: page_alloc_skip_kasan passed 9/9 across
  kasan.mode=sync, async, and asymm; failed 3/3 as expected with patch 1
  reverted (next test still passed).
- arm64 CONFIG_KASAN_HW_TAGS with mte=off and kasan=off:
  kasan_suite_init() aborted before running any test case.
- W=1 builds passed with 0 warnings across arm64 (HW_TAGS, generic,
  SW_TAGS, no KASAN) and x86_64 (generic, no KASAN).

Tooling: an AI coding assistant was used under the author's direction to
audit GFP_HIGHUSER callers, draft the KUnit test helper and changelog
revisions, and run the QEMU/KUnit build and test matrix.

Link: https://lore.kernel.org/r/20260519-panthor-kasan-v2-1-b7384458f076@gmail.com/ [1]
Link: https://lore.kernel.org/r/20260521105148.5497c281@fedora/ [2]
Link: https://lore.kernel.org/all/20261116230627.3537051-1-jeffxu@chromium.org/ [3]
Link: https://lore.kernel.org/all/20261123033111.2349160-1-jeffxu@chromium.org/ [4]

Jeff Xu (2):
  mm: kasan: skip KASAN for GFP_HIGHUSER
  mm/kasan/kunit: add page_alloc_skip_kasan test

 include/linux/gfp_types.h | 19 +++++++++++++++++--
 mm/kasan/kasan_test_c.c   | 39 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 56 insertions(+), 2 deletions(-)

base-commit: bdfd830645466a1dce3e4e628132e6d3476bda08
-- 
2.56.1.750.gf70dc682cf-goog
