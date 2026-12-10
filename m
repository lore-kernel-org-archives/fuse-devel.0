Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921164;
	b=zuXwv0bkTWjn1AiIRGlsO4LTlktAd+bLtXwqMg9aoP2bgzrXCMlorcTxf7DBtiwq99Pn
	 YGXwypVj8nQbzddzA7tHW1mY9mXCb/kbEU+ZnTlCNHCPcsox837dGoJx9Bj5LgL45HjhP
	 cuHB2jzmmMVrw47SCXA0I2f88v/2S0CaVU6yNELQ9Hq5aPKOMX/4F0qheKBFbKuLNEHlf
	 JEXFZCSo0ERfYwjkxMM/I69n0rdFrzluh+ADW5eFAAHDpCX08Ebc2CHzyEAwG9/CLvIrQ
	 GIpRvgQnJFhmzNU5cKsXoos+eYLEuL+Twy20O6/VV7q18dwq2Of83LaT1FeLWVp1UsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921164;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=ra98N3SGVVWPa7NH8qdSvVfaoqA4zKQK8wsFG0CwRxo=;
	b=NBcC+zkPeU78dCYsxqFkR68c/c3ByU7gd9nINPK2yRgsJ7ICJlT+f+v1ZcV+CD5K0fqj
	 NX1SxgHfUE4m+fxdOvvS7qN4ILhsHWxlxpNCMTYkU132DrM/rq19U6cZi17fbroDlqI73
	 sCA4ixZ5cQHyabEEyiBLwhuDauY2xh/Y2FywkAz+0aiLKOJ3tyXWvp/kVuaBD3Ud69DSD
	 nL7BjoEwcWKtmVNYk2GwpwB8ZDUuthWHVLKE5Igd5Gnpj6c9FtlFYUPNHfoIgkEf8GH75
	 gWei4WQNzS1+4Z3Rk8ZSoRccwYV9e8mRRAPjRFcCYJWAO6XTUOv3+WA4OaRf7GP8MUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jPyxwWJ5;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6987C606A329
	for <fuse-devel@lists.linux.dev>; Thu, 10 Dec 2026 16:46:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6987C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jPyxwWJ5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796921163;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=ra98N3SGVVWPa7NH8qdSvVfaoqA4zKQK8wsFG0CwRxo=;
	b=jPyxwWJ5TGMavyP/NO0zTAGXRxHmPepwcKkpE0WTHDHTNYWp/Sy4M78SDjUYLk2b2WnCrv
	Rjw/EmIWnkyVQL32mehkoCjQPhyyj2i1zH6sK33NxTHAso11bvcUanNstGR3wl1hDAZ/TS
	/Hfoe7lxM/KZn5Z4vIzO0rHwnNglhrs=
X-MC-Rep: binary re single
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-41-KGqWAhWaPu6UN0_Qvpsu9A-1; Thu, 10 Dec 2026 16:46:00 +0000
X-MC-Unique: KGqWAhWaPu6UN0_Qvpsu9A-1
X-Mimecast-MFC-AGG-ID: KGqWAhWaPu6UN0_Qvpsu9A_1796921159
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bbb2a62535so64755e9.2
        for <fuse-devel@lists.linux.dev>; Thu, 10 Dec 2026 08:46:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921159; x=1797525959;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ra98N3SGVVWPa7NH8qdSvVfaoqA4zKQK8wsFG0CwRxo=;
        b=TrU/NfYiT1tJUDa4Xs8dv40ugIvM9obbiqSdJGTGT8pk3rOhBj78rNYdkn3+fuKjKI
         0MZLTDhB77j4gGAlDRitZDy1vuq02hU9qR6/cNuZ8/bD62P+EVSwPCH32P/zuCG26Y9S
         OXkwBOEo5uTOFxJJfpcf4rDjDdbkT09dLz13mrWj38g5NJ5lwINZQVjUWKUXnDfXIfLj
         4vPjcFFMOktly9fUCOz52Z+dKRJ+OmiudmVYYbgfaTy1+ri4zI7Yiwqbpaq1xvaYFBZv
         c3A0KdHlw0zEmZDJ7kUTJXRZHUpRSzbEH+JKnkOhZps6Kp4UlskWuN74oWwPy3+JM6dA
         JpaA==
X-Gm-Message-State: APuU4Z8INb+/kdn7Mwcr7psVf2rswNG6wtyKMzGPQMZ5cOYZhAe8b3yb
	wcbNZCEemmFFNfA7WkddjYiwqXB6O1wAl+mq0qwI7Hxev1V5NeeeTSafwc5EZneysM7oZeHxg5+
	7jAP0WcWplh3IDrI7WmLTsgju04G5tRMdKNzXscQ33hrnOl3LOkNoJP6d0O75cc4=
X-Gm-Gg: AZFdTZf7qgMSIhrnQ9un/5rgiH/HnsQVzaxOKOokKGsKzNqoKs6/DzquVYmRWrWqjAo
	grQdOL3K0qNlS367El5bsIWLZ+Xw0jaHuuF/QIsyTNY5lCA9Aqx2XeRufD47ts4XMPOsKgCMU6d
	l1+oPni92x3COToBwkTO7MzttKdbo7ai45zdoOCfXPQ8das92xTLmxjwRFdnISUDLWhTGGosyrX
	ZD1InaWGx9IWPH3aTH8l5cb2fqHoJok/l50Df6dlCZdEd92HoIL0uZpvOJvCViuQPVpVOWUM8td
	daMicuP46H26etyUDazwq/3zbcbcATrYkmz4wXxd0bGtF62koYzOR7f26NCXgYL4T+iW59X84V9
	s1n41FTycJfYH74Cmy1DuRgI0355HKfssfytWOd2R9vF6Ekarvt1kY2sQ2RvPaHG8+KvFxX7dCT
	RCfaw580JaRPA=
X-Received: by 2002:a05:600c:890b:b0:4bc:25d4:b8d7 with SMTP id 5b1f17b1804b1-4bc25d4ba1fmr9061315e9.29.1796921159357;
        Thu, 10 Dec 2026 08:45:59 -0800 (PST)
X-Received: by 2002:a05:600c:890b:b0:4bc:25d4:b8d7 with SMTP id 5b1f17b1804b1-4bc25d4ba1fmr9060945e9.29.1796921159001;
        Thu, 10 Dec 2026 08:45:59 -0800 (PST)
Received: from [192.168.0.18] (217.red-88-4-146.dynamicip.rima-tde.net. [88.4.146.217])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2705ee94sm2348585e9.6.2026.12.10.08.45.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:45:58 -0800 (PST)
From: Sergio Lopez <slp@redhat.com>
Date: Thu, 10 Dec 2026 17:45:46 +0100
Subject: [PATCH] fuse: honor per-write append state in FUSE_WRITE
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <20261210-virtiofs-rwf-noappend-v1-1-6b182b2d8ea2@redhat.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MTQoDIQwG0KuEbz0BFfrnVUoXMiZtNiqxTAvD3
 L3Qd4C3Y4qbTGTa4bLZtN6QKS6E9VXaU9gqMiGFdI4pBt7M39Z1sn+UWy9jSKscLprWetVTuVU
 shOGi9v2/98dx/AA0X1dgZwAAAA==
X-Change-ID: 20261210-virtiofs-rwf-noappend-07f2cd8f5a9d
To: Miklos Szeredi <miklos@szeredi.hu>, Rich Felker <dalias@libc.org>, 
 Christian Brauner <brauner@kernel.org>, Jann Horn <jannh@google.com>
Cc: fuse-devel@lists.linux.dev, Sergio Lopez <slp@redhat.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1412; i=slp@redhat.com;
 h=from:subject:message-id; bh=CR3iJE3eq9mMl5Ld6mVf31by9tD9tT39nOh+hPODDSM=;
 b=owEBbQKS/ZANAwAKAfRpJ40vDAI1AcsmYgBrGtdDPM3qGMSVJ8H5ZBKpDjRZtTNeiTvSW8nFm
 pj3NBe3l7yJAjMEAAEKAB0WIQS+1fz3US2GgJFC6KL0aSeNLwwCNQUCaxrXQwAKCRD0aSeNLwwC
 NUU8EACWS4JrVIvkrN2SH8ppMCfO9PE42pZpibuxu+VGxEiz9Sghwi40DjUYmS3oeo9vj+hfkf7
 dFz9HxbE5zkwjxpjsL10hytR+D5PuPJdEWfQgWG7i56B+WshiTPzPZRJjMZpjXyVUGy+RURZsb4
 V9RdAxlHOt6jtPsfoO9g6AIR5Y+kR1SAE/u+Hh2xtjB0479b4Wx3Duq7M8y86AJSE7gir7e2tbj
 ZsywH5qf144CJWagjMdET61S9UvVV9nmqCbcTeVjvybo5tD2Bp64sXo9tG6+L2Z1q6qlM/N0RU8
 0e0Qrp7UvhpUoPhpI1fdz/8NWzuE4zXO/Il6pZvBRPU3a4tkQMWBjOnY90zr+fkoMKlh5LCrZrV
 9AdMibFTHWxU1/5l1XH6Dask3nos94hI2cCx4Ve5unZWhEuKM7DhP0PXYQxS1D8TrycMd9URNtK
 IbAWlfC5UYMg7xomrmhrQA0TdDckNb0ZmLV/NiA+/9p7HZq0+OxYfvHCP6GJ1YsjPcmN1ntnfm1
 ScaRCriGzYGpM9Zw16f560/wSJiUnK7jlnZ3BOuqI933hWIqSy2sYk+Vejj48CLm8UZGXauNj4j
 j1gIiy1FM7DrbH84UPWTlCOcGiZ1vBDpFECMVba39osy3Trk0OEHO2D65UP4PnJqtgvf3N3i/tB
 ebXXOdinmnhBmKw==
X-Developer-Key: i=slp@redhat.com; a=openpgp;
 fpr=BED5FCF7512D86809142E8A2F469278D2F0C0235
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: w-B6ZOahZQUIBQ-yehiAeB-J-MZU-EheLpjnQTlBsk8_1796921159
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

RWF_NOAPPEND clears IOCB_APPEND so a write on an O_APPEND descriptor
can use its requested offset. fuse_write_flags() instead copies O_APPEND
from the file descriptor. This can cause a virtio-fs server to append
the data even though the caller requested a positioned write.

Derive O_APPEND in the write request from IOCB_APPEND. This also passes
through RWF_APPEND on descriptors opened without O_APPEND.

Fixes: 73fa7547c70b ("vfs: add RWF_NOAPPEND flag for pwritev2")
Signed-off-by: Sergio Lopez <slp@redhat.com>
---
 fs/fuse/file.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/fuse/file.c b/fs/fuse/file.c
index 993a1d2b3151..02a85d070a8e 100644
--- a/fs/fuse/file.c
+++ b/fs/fuse/file.c
@@ -1208,8 +1208,11 @@ static void fuse_write_args_fill(struct fuse_io_args *ia, struct fuse_file *ff,
 
 static unsigned int fuse_write_flags(struct kiocb *iocb)
 {
-	unsigned int flags = iocb->ki_filp->f_flags;
+	unsigned int flags = iocb->ki_filp->f_flags & ~O_APPEND;
 
+	/* Servers use O_APPEND to decide whether to honor the write offset. */
+	if (iocb->ki_flags & IOCB_APPEND)
+		flags |= O_APPEND;
 	if (iocb_is_dsync(iocb))
 		flags |= O_DSYNC;
 	if (iocb->ki_flags & IOCB_SYNC)

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261210-virtiofs-rwf-noappend-07f2cd8f5a9d

Best regards,
-- 
Sergio Lopez <slp@redhat.com>

