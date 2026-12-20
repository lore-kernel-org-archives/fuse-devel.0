Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797801897;
	b=GoRNPsb3mvhgejqdiDSQM565mnd86J1pFH5mMuWM7oddv71vMZvAO8IIF9Yu1lpRkSfF
	 HbHy93SSTBWiakNbbSpslpBT0LFel/E3udId2+mx6O3DPKyS0r5V9050YH7BdDO6V2uY8
	 rHAcjaRli0jRz5xiq1mTEPS2cZ7t64H55Dfsy1Fy7rMy0OKBR+LQhMq5JXW8lR+hupq6H
	 DrsYNZbRPObRCgDNCEJUx1TnRcqytOElJyQo27rwChV0l/zVnKqH0YRF3EfEXTbf2jcom
	 zU8tIJf96nrmDVR8oi7RJOiW/xcWEVlqRfSsmloA639U6H01O0fje3aNAx+4LUhIEWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797801897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0rUsK/xZmgqzxByM84i1W8WExg3nq7Wv1z/GEud9WPY=;
	b=MFY0XKyipxomeUmLRHtj4gKmQjemIlRISWhqaTj+hjIsD6lYfCYrYiELC07XqhLlS/lz
	 Th4y6CuT6/nEqMffP38AE08lu+w1lnDEe9MIw8qATWQ4PbFr7upx+bVK1ePlcOJKmCNlN
	 0QInU5ANjDWn6n5p4aoQam0pkPkBHQ0L11vKUKm7HKfaUrJkipAzOq8KSlZS373P6rHyM
	 XDIfciTtn4cgedTNV6UJ62jR3NgmRTLkSYzZNYlTkq7QGYOd7J4uZD3Nd6gBYdv2q9CHK
	 QJdnDF+xAfnslKK/SUmaV904+sXLBnDybJ0KLJCQlDXNe4YiAPXNZHmx7BS8SlR27xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YZL/N5tx";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A7A1606A336
	for <fuse-devel@lists.linux.dev>; Sun, 20 Dec 2026 21:24:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A7A1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YZL/N5tx
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso19451825e9.0
        for <fuse-devel@lists.linux.dev>; Sun, 20 Dec 2026 13:24:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797801896; x=1798406696; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0rUsK/xZmgqzxByM84i1W8WExg3nq7Wv1z/GEud9WPY=;
        b=YZL/N5txvs/cXaamZHobOao6eK3TC0eMj+y1kDH6/VJm/k1W+Bvm3DrLXedv2TAv+U
         7uzs7e+/C4+xWlvzVwuxoHvzvQzrUAeOSSYzMQXxFxf8OxkjxSA17BJtl1Z9VTt9qJqa
         MaRPw5PUNAuUSPrBhZF2/jE96FRzFfHZnZAeQ5HViH/cqkpYrQXdWKidSTSad4M43CFb
         gRbDaUlWwNBUxse+4L2lv2CjcEqIKwQaIauLQ5mzzOKy8Llj3LTVaNmx14yN6tuEHTMK
         TqEUnleIXlxNr4Vj/Lt7h7phY4X5ZfPi66/y27EsDpQX3QMJ5dxk4RWeCpUub2jsMgCq
         09jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797801896; x=1798406696;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0rUsK/xZmgqzxByM84i1W8WExg3nq7Wv1z/GEud9WPY=;
        b=h8Q0t9/4zrIEFS2ciBUBpgp+hpktqBgF3aKTlAWepI3hpsLoisDmBe+4ZJvRPAFj2X
         XTSGMc47R+u8Swk3ZsQS9lh6vuF1q+U1Mn+9MMCGChPBcdcUdzDbo93p4+wvqoGnntvU
         wqDa+EWjd7ZVi7xz+NvNhP3Smjn4PBx29chMNSYagLPCtQy0F9Zj89zSYYpp7iYkIebl
         vLT0HkEpFghLdfK+HnRorGby65QQB/pm8hdq+DweKodfp4PNp/405GqW8UxTHXBm0dQ0
         deAmOATLd6ATQe4ElbU/lJ9CnCChMMSIT81A7jCEdK6uUzZy2M/BVuVujprh5mWRmvG9
         DBvA==
X-Gm-Message-State: AB4q+uGGPNiTkgPG0k3C+OHefBywSNNDtxJDCP4TjD2Fo4SWbqWjp2Xn
	rOZoI8oPHTFB7T0nWyS6riy7gdRBh3CoVM4w+pjPSiFYISlNFKQ3RL7A
X-Gm-Gg: AZFdTZfFGJjctnNRB2GuEOwhSeXKaFCxEJEU+L44DyF3t67tkfXuM5crlAXsvlH5bbo
	Y1zDKaKjaxrfF3oEtQd5Gzny5z1S0TmEty9bA0tW0wkaqRBRFp4wg26j0r91tKwEnZhDCnBvW8V
	OTMQwBXoyRK+LLCJ6AnSLtfK2AHrPUKdYX2C2POJy3GLY2CxsZjLIXgmGfv/JPNJJsZpl/5/BxR
	uhHiYHZqeAYxLLOyriIJYK55f0lAIUakey8PDAa5pAm3nPUjcToITlhzFxpe4rzWtiMgaCzP2JW
	MDJcqzjbJ8yDKs8ACPKpF8n2oS5Jsqs/PK4/JXJ2r8q+UnuTWp5HE+Kko+/7cGXV6Dngvek5HS+
	mSs6kF0Qyo56VeRNwQIpp8kP+bljjKrmqWkIaliO1t+pMky23hSWSF3k22Zn4EqZZ2iNAYzCCVq
	cLbYKoZgdnsZcQOPm+tgwIxsL3V62bNru74A7Vt3IhLzoBrplP46q8pMuMEvvK9wmgaPdLDuReq
	qy8n1u7mVgUqXYuR0GElFqPzZxBAV/CLCPRcIFSbv7mOkViwKF2oRI8VBA5CY//yw/iLSfNPLci
	9m+T8WtIHVHNOLJB8JdCDeMw0aLMMH1CP7iCh3hwGOnoL/QtI+IFTG9tBpiUhKQRI7E0GcZh0G1
	mFgpJCET/fHUmFLKY
X-Received: by 2002:a05:600c:aca:b0:4bc:1cc8:9500 with SMTP id 5b1f17b1804b1-4bdade6316emr87569285e9.15.1797801895792;
        Sun, 20 Dec 2026 13:24:55 -0800 (PST)
Received: from DESKTOP-OL07BOP.localdomain ([87.116.177.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eedde09e1asm10570258f8f.5.2026.12.20.13.24.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:24:55 -0800 (PST)
From: Hristos Nenkov <nenkov2004@gmail.com>
To: miklos@szeredi.hu,
	shuah@kernel.org
Cc: fuse-devel@lists.linux.dev,
	linux-kselftest@vger.kernel.org
Subject: [PATCH] selftests/fuse: test non-owner ACL updates with and without POSIX ACLs
Date: Sun, 20 Dec 2026 22:24:43 +0100
Message-ID: <20261220212443.367596-1-nenkov2004@gmail.com>
X-Mailer: git-send-email 2.43.0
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

When default_permissions is off, FUSE leaves ACL permission checks
to the daemon. The existing cache tests run as the file owner, so
they cannot detect an unconditional ownership check in the kernel.

Use the acl_cache_onoff fixture with a root-owned file and an
unprivileged mount owner. Without FUSE_POSIX_ACL, require the daemon
to receive the exact ACL bytes. With FUSE_POSIX_ACL, which enables
default_permissions, expect EPERM and verify the ACL was not stored.

Skip the test for root and skip the passthrough case when the mount
does not support it.

Signed-off-by: Hristos Nenkov <nenkov2004@gmail.com>
---
Test sources: linux-next next-20261218 (1c7085b7b1c1)
QEMU x86_64, 1c7085b7b1c1, uid 1000 in the guest.
non_owner_set_acl passed in both docache and nocache, no skips.
LIBFUSE 3.17.2 (temporary static library)

OpenAI Codex assisted with source review, drafting the regression
test, commit message and local validation scripts. The request was
to identify missing coverage and check for prior submissions.

diff --git a/tools/testing/selftests/filesystems/fuse/fuse_acl_cache_test.c b/tools/testing/selftests/filesystems/fuse/fuse_acl_cache_test.c
index 9c8840fe816b1213eb954b88a3a7ac38c67c65a6..d2659ba60e7dacf9b2cf5b5ee38a591df8c8475b 100644
--- a/tools/testing/selftests/filesystems/fuse/fuse_acl_cache_test.c
+++ b/tools/testing/selftests/filesystems/fuse/fuse_acl_cache_test.c
@@ -519,4 +519,48 @@ TEST_F(acl_cache_onoff, test_acl_cache_invalidation)
 	TH_LOG("Invalidation through FUSE_NOTIFY_INVAL_INODE: OK");
 }
 
+/*
+ * The mount owner is not the inode owner. A daemon handling permissions
+ * must see the ACL change. With POSIX ACLs the kernel checks ownership
+ * before forwarding it. Check both the syscall and the daemon's state.
+ */
+TEST_F(acl_cache_onoff, non_owner_set_acl)
+{
+	struct stat st;
+	size_t stored;
+	bool matches;
+	int ret, err;
+
+	if (!geteuid())
+		SKIP(return, "run as an unprivileged mount owner");
+
+	pthread_mutex_lock(&g_ds.lock);
+	g_ds.uid = 0;
+	pthread_mutex_unlock(&g_ds.lock);
+
+	ASSERT_EQ(lstat(self->pathname, &st), 0);
+	ASSERT_NE(st.st_uid, geteuid());
+
+	ret = lsetxattr(self->pathname, "system.posix_acl_access",
+			acl_a, sizeof(acl_a), 0);
+	err = errno;
+	if (ret < 0 && err == EOPNOTSUPP && !variant->cache)
+		SKIP(return, "ACL passthrough unavailable on this mount");
+
+	pthread_mutex_lock(&g_ds.lock);
+	stored = g_ds.acl_size;
+	matches = stored == sizeof(acl_a) && !memcmp(g_ds.acl, acl_a, stored);
+	pthread_mutex_unlock(&g_ds.lock);
+
+	if (variant->cache) {
+		EXPECT_EQ(ret, -1);
+		EXPECT_EQ(err, EPERM);
+		EXPECT_EQ(stored, 0);
+	} else {
+		EXPECT_EQ(ret, 0)
+			TH_LOG("lsetxattr: %s", strerror(err));
+		EXPECT_TRUE(matches);
+	}
+}
+
 TEST_HARNESS_MAIN
