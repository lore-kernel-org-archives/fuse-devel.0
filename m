Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181340;
	b=QM6ZWOtCB4j1f7BNQyc8F4y3yPb7C5il4/55hcjvts7+Mg5uthMm4MSyWNVkHFaq/6eJ
	 CjqTXlqg8qUhg5hPSrk7zKlzulzH8qIXc+Y7faQtFxvDLq9T8O9A4alqmuhUOnVnpq/8r
	 HTiTADGUVD48uKDcZ6UYBxVDfnOabv7vNa4NFI41O8bayeIgKdYMKNSBgDQNkTs8i1AO6
	 P+J9bDLctDAdnTi0b8/5gt9T6BABtYWx6KrQ0ziqRVkCfkkLwy45ce/hwOnKxr+hurSo2
	 M7S5t/4GNwBJvx5yY7TrX1uHYz2QI04yv3y0pHUZmf02BcQRBaQ9x5TrnsN/qsTsNfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kGi0BXqiXtzeJkySPvyRoBCp6pSyJjx7itfRCAdRoBs=;
	b=J0rYGtHatLJ6vqeV/+CmdRRthyfgtfxJGy+HQ/Z9wV8i2WuTGJ7L4PpoSUP/w1BJfKqj
	 n0Ufx7nKbdIVLRgvw7K/X5D7WoFrlHtbp57RHsEEWAiVPP6HdAKA90TOGREO9ZcGLhZk0
	 xCqTp69Gsk+O2CAVGTFwySIyCgzI01KCbyarqA53EWWnwe3H77v2mXvlva+4k1LrpvaGJ
	 rbZuVvcuX4M0aEUI1nuQmhIRwVT6osXdMchd5uigCLrMr1p1xvYEFLiaqBsdGVp4HGCm1
	 Wc6rZEPf47B7A1XdCi+It7d+CejpRJxcix5t7R4G63w1rgSWnPSPclcS+tCWXHnYnsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NBHkgCE3;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B5F8606A327
	for <fuse-devel@lists.linux.dev>; Wed,  2 Dec 2026 03:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B5F8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NBHkgCE3
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48dee593f18so11920040f8f.3
        for <fuse-devel@lists.linux.dev>; Tue, 01 Dec 2026 19:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181337; x=1796786137; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kGi0BXqiXtzeJkySPvyRoBCp6pSyJjx7itfRCAdRoBs=;
        b=NBHkgCE3wIUPNjwiMesFwurXly7Eee2I1bD4DtXmxZu++F8JBF2sAltjUlX6FsRnLO
         9ESrJwqTz2pk8TbbhuKrwDmE6KN1q21djEzbAHkv2ReLR78yVgj2stdz5AEnJJSAHVFc
         F/UDIxpUMbR60oXC6YzkWcghDxmC/bOt7wk3npRv/b3I9B63kivHF0KUTsVqJggdhnZ2
         U8d6OmSikIYJcSxbx7dqNTHbm+dB/g+ei8nDwBNAxmirs95vwvasmtChPGeffVa90d4f
         DgZBb+8STy5o55Ql0iNkm1/2SKgDsr0Cuw7UlT1mNW6qZgyb4ja6HeGrwjW8odnr7phU
         B5yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181337; x=1796786137;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kGi0BXqiXtzeJkySPvyRoBCp6pSyJjx7itfRCAdRoBs=;
        b=Y0a1N3Zh2PGmfHl/l/XT7pMSwL2zSxsSJmj1vGw9MxX5rmjGYRomvJqYx8AZHXiX6A
         wYVNQqHfsFJB6/R4iJmCwKiyHVyIK4rsLyqNepqKhBy2hQ8CXaJoWHnfcu49HwjswpU6
         Was/oYNJg3CA7a213wom6ePySlDQRQL+S2j9b/DXZQgiJ+XkdYKUNZ29o7HuyJ1bx+Ea
         ajKpJVEAvASnZXUB8LX57e4TDxcEhikDmkTDlCAJ17AzsgIEG3Ztn6fqFh5Qa9hmeZEn
         9dwZu2fYwu9dOSE53lA50pQSJRxw5CUnEtlSfntkgie9d3iYTS3anRHVI4l8VuSzEt2B
         g8hA==
X-Forwarded-Encrypted: i=1; AL+hErFUGp3ZsGvZPOR1c5DPgJet2c2hMVJEOLiOGqJDpXPyuMviHvtvnGC1NUU6vsA13LdmO5zc9/cWPOw4@lists.linux.dev
X-Gm-Message-State: APuU4Z9GLfkiqQbg6dKQWEwFo7QcBoXaGnUOKhHyKzhQIkwPNX+oCHME
	U5Q6CTVdeTVMjLae2dDMdg2EovTdrCL1wfHEDNMtueVw8qzSPBiFCF2a
X-Gm-Gg: AZFdTZctNuFpf63lZvYu6yMZpX8UwdZch5zLiPG+vXKgqszlNlboBbAwFWlS1Klrtz/
	kNjgDHC3WJKGy021Jym0PpJutrtOkhCK6D6jn+/ThUSgXFfa/qxa1PFDa1ULiny5TgWdN7NqTE+
	us/u9pXjnuFCCwkSoGOCfcQx8aVB8VEBbfeWVXw0gl46BfCvYr5t+fFplcgoPBjd7TOQJCzYhBu
	RRZLqTBoSHVvitWXcaX3A5VUlYNzzPqtiYB4Z8JvfT3X6DkgzNaKrQS4AcOHZIrzCBbz2dYvnIr
	DWgZ/4uCgjv9kSLampRXh6bw9+ZoyBqUbRRSu9o2YpZyMxd9/qw9Cx24e3bKnJvJnuTOG2FNeyc
	ieLNg4V6kCVsKLoYRwmCzV8J9DkrFNskB6XpAyunRkE9UJWWj1y+mMov3v+6U+X2fn4kbkYrhwF
	QN3Td3zDWajvyitWGxK4PPN7/+KHEQaJ0KFW9U4tmbI08NdYxxWiU2XZDBu3/CzneZRvHANWUF4
	rWaOTnCeFw9QPY+6jiVeMGlf3IlvQ1+6obPqkIm1GFkVBZemoy25wupDZW1gxUly7mlDuFRt85d
	0TWvwkqXrS3XQlh2Nfse2j408/ai+r2hL3zB5w==
X-Received: by 2002:a5d:5888:0:b0:48e:4300:c70e with SMTP id ffacd0b85a97d-4abb46bc414mr72657462f8f.46.1796181337234;
        Tue, 01 Dec 2026 19:15:37 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.15.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:15:35 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	ceph-devel@vger.kernel.org,
	ecryptfs@vger.kernel.org,
	fuse-devel@lists.linux.dev,
	gfs2@lists.linux.dev,
	linux-afs@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-btrfs@vger.kernel.org,
	linux-erofs@lists.ozlabs.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-nfs@vger.kernel.org
Subject: [RFC PATCH v2 00/22] fs: Prepare for boot-time page size selection on arm64
Date: Wed,  2 Dec 2026 03:15:03 +0000
Message-ID: <20261202031533.1665444-1-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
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

From: Eric Curtin <eric.curtin@docker.com>

This series is part of the boot-time page size selection work for arm64,
posted as RFC [1]. With CONFIG_ARM64_BOOT_TIME_PAGE_SIZE=y, PAGE_SIZE,
PAGE_SHIFT and PAGE_MASK are variables chosen at boot with arm64.pagesize=,
so code that needs a compile-time constant (array sizes, struct layouts,
static initialisers, BUILD_BUG_ON(), case labels, #if) has to use the new
PAGE_SIZE_MIN/PAGE_SIZE_MAX limits or a run-time value instead. For fixed
page sizes both limits equal PAGE_SIZE, so behaviour should not change.

The patches here convert filesystems. They apply on top of the core series
[1], whose patch 1 adds PAGE_SIZE_MIN/MAX, and are otherwise independent
of each other. Patches authored by Ryan Roberts come from his v1 [2],
updated for v7.4-rc5. The full tree is at:
  https://github.com/ericcurtin/linux/tree/boot-time-page-size-v2

Testing: allmodconfig with the option enabled builds cleanly on arm64
with all of these applied, and the defconfig kernel boots to userspace
with 4K, 16K and 64K pages under QEMU/KVM (details in [1]). The code in
this series is not otherwise exercised on hardware.

Tool use: these conversions were prepared with an LLM coding assistant
(opencode with Claude Sonnet), driven by build errors and followed by an
automated review pass. I have not hand-audited every patch, so please
review with that in mind and tell me where you would prefer a different
approach for your subsystem.

[1] https://lore.kernel.org/all/20261201015240.1017259-1-ericcurtin17@gmail.com/
[2] https://lore.kernel.org/all/20241014105514.3206191-1-ryan.roberts@arm.com/

Eric Curtin (17):
  smb: client: Use PAGE_SIZE_MIN in the lock element build checks
  fs/resctrl: Define the kernfs_ops as page-size variables
  ocfs2: Use PAGE_SIZE_MIN/MAX for the page-count limits
  ntfs3: Use MAX_BUF_PER_PAGE_SIZE_MAX for struct ntfs_buffers
  ntfs: Use PAGE_SIZE_MIN in NTFS_WOF_MAX_PAGES
  nilfs2: Test PAGE_SIZE at run time in the rec_len conversions
  jfs: Use PAGE_SIZE_MAX to size the metapage anchor arrays
  isofs: Use PAGE_SIZE_MAX for zisofs_sink_page
  ext4: Use PAGE_SIZE_MAX for the inline KUnit test data buffer
  ext2: Test PAGE_SIZE at run time in the rec_len conversions
  erofs: Make the decompressor bounce buffers flexible arrays
  ecryptfs: Resolve the PAGE_SIZE cache sizes at cache creation time
  dlm: Use PAGE_SIZE_MIN in the lowcomms buffer size build check
  cramfs: Allocate the read buffers at init time
  ceph: Use PAGE_SHIFT_MIN in the ceph_fscrypt_blocks() build check
  btrfs: Use PAGE_SIZE_MAX in a static_assert and min_t() for PAGE_SHIFT
  afs: Use PAGE_SIZE_MAX to size struct afs_xdr_dir_page

Ryan Roberts (5):
  fuse: Check CUSE and ioctl buffer sizes against PAGE_SIZE_MIN
  btrfs: Use PAGE_SIZE_MAX and PAGE_SIZE_MIN for compile-time checks
  NFSv4: Use PAGE_SIZE_MIN to size ACL and xattr page arrays
  coredump: Use PAGE_SIZE_MIN for the zero-fill buffer
  fat: Use MAX_BUF_PER_PAGE_SIZE_MAX to size buffer_head arrays

