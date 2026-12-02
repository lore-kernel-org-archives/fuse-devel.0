Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181388;
	b=V8J9ymfm7zsCN/xMTiVAcPKfGzWpO3mWcvT+eD4S4ZSyI3lOuQJqb0tIdZWwTRQoQ7AP
	 NwT8e2mYjjTrjRfUrAQ3JARzPjyNNNtI7xphLSBKgOfkXrCYdgX99GgHwYI61pGpLSnsn
	 9rRsZYWK5sBO8TuYupIO+Q5Lk24N4C9C824J3TrLCBccby8THVvAPzvVNma1fQK7b4q7j
	 yTLNnj1qpLShVh6jXGU/MqECw1ADCXH2+px3cWaCuN59PchY2srmPbp7F7zOTmOh7rx/5
	 a1sbeG5ZOIfpYJY5r8vz0IK1PVInuZnju6uDoMr8O4Ec6vEU2JdFKh/bDn7ceL1pW5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DsgA25NEyI53e1K8oa2Qw9WCF7XmQAZVYtld+hYZXAU=;
	b=IvtulTnwsWLZAfziBcmV9//qwB6KZyJEOG/qrfEpGY5Sah272ROgogB40u1ipZOIz2/b
	 JEoEJzCg2UHQZ/KURWjob+fLNisEbdOYvEN7mnaiaQtdqzTmfzKt/YqJsteUXNkKcMb32
	 0LGU54V0DZNZySXJAdDeuDpiuysfVq++mPIwFE5wWxc8mP+3H8rnnrzgqrFRax4iLEOQC
	 ubQrcKH6NOSxynZfrNTLlL5InVWiGMIt7dVca3kXl9mmkC1aF33bKc9BYJnK0W0TCVmZG
	 mNw5+6D6k1hHnVNtXO3GneR31Af/eYPkWeDLR1kctuljUUMTsfneg8+l+hMWCTHdFEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UcUXvNTZ;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91C63606A69C
	for <fuse-devel@lists.linux.dev>; Wed,  2 Dec 2026 03:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91C63606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UcUXvNTZ
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so8382483f8f.3
        for <fuse-devel@lists.linux.dev>; Tue, 01 Dec 2026 19:16:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181387; x=1796786187; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DsgA25NEyI53e1K8oa2Qw9WCF7XmQAZVYtld+hYZXAU=;
        b=UcUXvNTZF4XkCg6AG+xjFYO09XssZECj8DXpAodGWMD/AzQnokhk/xYZvi3MErJ1ZI
         kJwZVXupI4ZMso8X2w/uJXXZGh0BXWM5y//FZk5VKRD5c3Aypbm4ngLyUgn8E6YRwRZw
         qU2PbslPz9Pp0S18jfxIYxZ63k1mFGer7dU/2920iLKCjfe1o5KtHW2nCUvD23nHYlU/
         VyXXs1PnqqKXxVk9peC3jCX0sY1bLtHoQES1xUMa02QJjifMx9r8nrwLszrEEZANewox
         SreOTT4sxcziL938/BGOEM3Cj+Z7JgmsfAuax1ICswIcpbRbz3Qe3kFRiRDCNH1hvXAI
         R5jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181387; x=1796786187;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DsgA25NEyI53e1K8oa2Qw9WCF7XmQAZVYtld+hYZXAU=;
        b=n3l/2lPylsyIOqRnAC8j8HBJMiGnCNRivUG0oOvh2Zzx9fWYvzmVjrZVByRbnP2lRy
         pai5cWt6BIjKg6UPkh0rL+lAej3tIeUWBm/sLdVIl6pkcI2DspbE28feRJRnlhi420pF
         8J6u87tPk8+XKyy3+7bc0IR4XQcdh8/hPtwkRCvpofpYTJG6wGEvXUMMKTOh44+L0YvQ
         XEhcnmOatme+uj5iBamrT/9bPrEgads277FaOV2En9cfH1LJt1IruVVcnFbZQJkB6sHD
         7uYSYEANLSIG8oejWmmU+uUyyai4arozYWQM/SVcMshd5FvOpKTPYpALvm9k3Pa4zMJm
         psrg==
X-Forwarded-Encrypted: i=1; AL+hErFssBCfKybVeGm2lph/VV/emdByB5lMAvcRDjafqNln3Cex0Ii4DtKgztCuUHmGsNwsmrjKLIr1+DFD@lists.linux.dev
X-Gm-Message-State: APuU4Z++OlnGw7tfveY5HL7nWRxEkNwH5t1vTZqgxcXLogYMDhZ/SlPL
	pyyDewvHzUxa2lSIGeH8mxx5+sjzI5xyxPDRHADVoWKRznnSEMn1/YSJ
X-Gm-Gg: AZFdTZd8nir4zK9PLbU4SJkQ8pgs9yl4DE41FGC5tiZyCxDxrCdwOgzKV5SPveXDXWI
	uWH7vAvAjnM6ztdnHk6zk2eVxtjYbjbeokyiQdvfZI62XlMamStygramOLwq+s5qqAoDv/F/e28
	p72CCtJEOhsQUaMGdLq/qDnWecdvFGxUb37dq4Y21v3glJFqQ7BPof+/zqx65OGs7u2XlkBTSAf
	eX6V1Xgy/RV2dGTsrInXhw58nvhHfeklcYOuCdVf15IcjEMtps89HW7YiBU3lUOvyS8NQ9GJH3b
	Ogou0OAE1HPws7q7Q922QOQVRFrXQeLGNjjjRpZW3919cGd0BscX1qV8XhFmGgbXNMvP2zW77zT
	Anpc1RG5yJqORmwInGVBFiDJo2DgkUcC1gGYalMpX1BR3kVURer2SAu5Ml1skjNMh7/O7ZJMNXj
	RYcsXge7NGpKOWUlrMyci/VkMLrk0vUBBVUe6YkrUwJzwSpXKMMUadV+RZGNBKlo167zJKcQYjS
	DZ5NvZDGLWFKu8nOk9L6zBZ3vt+1sg9jVxI1UlbFnxX5RcxXpeSjYh+M2oBXSPVUcev6CIJBwRv
	+Ezx3aLGQppGEUfhU5wHRj+MON3Zu4px/ojnZg==
X-Received: by 2002:a05:6000:2602:b0:48a:f404:695e with SMTP id ffacd0b85a97d-4abb5518f07mr79213892f8f.50.1796181386952;
        Tue, 01 Dec 2026 19:16:26 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.16.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:16:26 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Miklos Szeredi <miklos@szeredi.hu>,
	fuse-devel@lists.linux.dev
Subject: [RFC PATCH v2 18/22] fuse: Check CUSE and ioctl buffer sizes against PAGE_SIZE_MIN
Date: Wed,  2 Dec 2026 03:15:21 +0000
Message-ID: <20261202031533.1665444-19-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031533.1665444-1-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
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

From: Ryan Roberts <ryan.roberts@arm.com>

The BUILD_BUG_ON() checks that CUSE_INIT_INFO_MAX in cuse_send_init()
and the ioctl iovec array in fuse_do_ioctl() fit in a page cannot use
PAGE_SIZE, which is not a compile-time constant with arm64 boot-time
page size selection. Compare against PAGE_SIZE_MIN, the smallest page
size that can be in use, so the assumptions hold for every page size.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/fuse/cuse.c  | 2 +-
 fs/fuse/ioctl.c | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/fuse/cuse.c b/fs/fuse/cuse.c
index 2538db153991..607b74731f76 100644
--- a/fs/fuse/cuse.c
+++ b/fs/fuse/cuse.c
@@ -438,7 +438,7 @@ static int cuse_send_init(struct cuse_conn *cc)
 	struct cuse_init_args *ia;
 	struct fuse_args_pages *ap;
 
-	BUILD_BUG_ON(CUSE_INIT_INFO_MAX > PAGE_SIZE);
+	BUILD_BUG_ON(CUSE_INIT_INFO_MAX > PAGE_SIZE_MIN);
 
 	rc = -ENOMEM;
 
diff --git a/fs/fuse/ioctl.c b/fs/fuse/ioctl.c
index ce1807704da6..3d57c7c75055 100644
--- a/fs/fuse/ioctl.c
+++ b/fs/fuse/ioctl.c
@@ -246,7 +246,8 @@ long fuse_do_ioctl(struct file *file, unsigned int cmd, unsigned long arg,
 #endif
 
 	/* assume all the iovs returned by client always fits in a page */
-	BUILD_BUG_ON(sizeof(struct fuse_ioctl_iovec) * FUSE_IOCTL_MAX_IOV > PAGE_SIZE);
+	BUILD_BUG_ON(sizeof(struct fuse_ioctl_iovec) * FUSE_IOCTL_MAX_IOV >
+			PAGE_SIZE_MIN);
 
 	err = -ENOMEM;
 	ap.folios = fuse_folios_alloc(fm->fc->max_pages, GFP_KERNEL, &ap.descs);
