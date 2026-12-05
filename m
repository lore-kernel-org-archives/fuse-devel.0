Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796437606;
	b=x79yYVNCXW36O8xai8LscOENHF3HRCn1sMuyETKZksg+2qH9gYPZBUH5/UGPA4iUezfd
	 M2ovwR5ZEIxfHmwzd+30X4qNv+psDat0yo7jo8eaaexnTL3SDLbqY72DK1T9T+TiTp46Z
	 EQIP4nCOjq7S2GvUBbaGhnglPJjMxUM+jQrz1YKSsG4Ub9oacp1TMDaLN9kRsKhUMKdpJ
	 1RvZfYVUXJ9yuOkCL35PYD02TSKueEkygPuFgxLHUyhCOAZng374mMuO9FmYxjdQ/D0wb
	 XrwGTy+dy5WEOyU+UH1vXVR1qsNfTvW0NRLLWBUiUKtN6yMobHSGfSTmsSTEBTJnfeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796437606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=MDTvBf9OHci78thaPaMyVj/STWWaSEMWJYp0u1EsPSQ=;
	b=4NE6sqxkhJq3E6R9vOwA+GonKP1QYsdMWVMZvInytx9zYj8d5PZ6WcoplC+3jw52rANC
	 b2lLUgY7NMnAvv+NQ/FBHzvTefRuUCY2DLqQAdxuPzSjwiBedcomeNtxEhFryB+n9da9j
	 6NabZR2tx/HBSfoo+aRh7/OCwRdl51uqQXxi5LyaNSOen8pUp/t8IVGELPSyGImehq5Tx
	 UCkhAu3ldzcFZmLEipZ3DfDvlS4umiUjw9sAtwYborPsqPXXdvUt6/s5MO2gtyOhglyQO
	 RIP6VR+V7RrmlcyR7tWNGbQPG2XUSlUvdP3Zuz8QYe8vNcIExqmYAHMoQPTqT7nbZ7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hSCnON+0;
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17AD9606A32C
	for <fuse-devel@lists.linux.dev>; Sat,  5 Dec 2026 02:26:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17AD9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hSCnON+0
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4994d67d0e3so11817035e9.2
        for <fuse-devel@lists.linux.dev>; Fri, 04 Dec 2026 18:26:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796437604; x=1797042404; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MDTvBf9OHci78thaPaMyVj/STWWaSEMWJYp0u1EsPSQ=;
        b=hSCnON+0KxCTMHou7wr6F6owrrupsNBP+69goTbLLR+wsHW+u1VQGE8W078BsnECfa
         b/lhbxb7Mjjz3y2ApbKmZsvTmKnYdvwdcxEDB7d2ot2vGx7SH/mnJ1cE9qCsTEIWfnnw
         Lrv2DWwidvXKHvQ31CTVYLy6mWvTtcZpEZ7WKahaEzvK3AOmFrePnKwMi04v6+awAkuI
         bASk0PhXYB6Dz4c26zKNjoakl2Q077fwKcqORkJ6JUn6dvqW6bHCoTRPTA9DSgAA55zh
         +OihdBVDiAGOwZFts1etOHD7ymBENw2zaZV/uIdZRwSgssUOOoaqwmbF7ErC9FYeHrQP
         ZmIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796437604; x=1797042404;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MDTvBf9OHci78thaPaMyVj/STWWaSEMWJYp0u1EsPSQ=;
        b=Whv/rTIVe4Y3/JJuldGLasYTU03SaQQp+2VGtbGuK7tV/GXBXmKNq5vAgzmvNDENdy
         czUxsr3GgNil5JPnyPTQ8btP5l74ySLQuJlgI24fZe24qEKNOeOVSyg77HrB+I2qo8it
         qe1pp1wlSnw2S7aEm+T5S4JKezjlOEUAzsNPT2sUybXStMqgfRmFSXV2InF1sT6x6dX5
         lIY/yXon3zcipV+ISCRoBnjzVp0GY4vI+zfD2pVYs/q4p/TZBhxFQbPVr1shIqwbrjGJ
         2yi+OIOBtna0J5xoFAbRgtozdubHUbKWCR8BTM3/S4PH/9oj30rcXbYADQcCJBv32x6+
         M5bA==
X-Forwarded-Encrypted: i=1; AL+hErFvg1LpJv4wh+l+vf++zUCdCrTbWdkPOx925sm1T27kuOWo/RVwIKlvaTcHbsfm5UwgZ4Azb/fcLGeq@lists.linux.dev
X-Gm-Message-State: APuU4Z99RbZfKyePnvt3SimJ4Vb0G7IjD/vNKZka57UJg5Bo3C3o2uGx
	QzH+PSqcTfguKITaZX97f+Nr431NUOwVvVSmg/Dv0aQNE1XjxLas6vlsUkfDW7pZVTdkZUfA8Q=
	=
X-Received: from wrqy8.prod.google.com ([2002:a5d:4708:0:b0:4a2:f12f:819c])
 (user=dmnk job=prod-delivery.src-stubby-dispatcher) by 2002:a05:600c:c08b:b0:4bb:7033:de79
 with SMTP id 5b1f17b1804b1-4bbeb8d11b9mr47475685e9.35.1796437604308; Fri, 04
 Dec 2026 18:26:44 -0800 (PST)
Date: Sat,  5 Dec 2026 02:26:42 +0000
In-Reply-To: <20261203175501.288404-1-amir73il@gmail.com>
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261203175501.288404-1-amir73il@gmail.com>
X-Mailer: git-send-email 2.56.1.663.g77904e546d
Message-ID: <20261205022642.3106352-1-dmnk@google.com>
Subject: Re: [PATCH] fuse: refuse kernel-internal files as passthrough backing files
From: Dominik Maier <dmnk@google.com>
To: Amir Goldstein <amir73il@gmail.com>, Miklos Szeredi <miklos@szeredi.hu>
Cc: Christian Brauner <brauner@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	David Hildenbrand <david@kernel.org>, fuse-devel@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, dmnk+artist@google.com
Content-Type: text/plain; charset="UTF-8"

Verified on mainline d06ce6f1eb5e in QEMU: sealed and unsealed memfds
now fail FUSE_DEV_IOC_BACKING_OPEN with -EINVAL (blocking the seal
bypass), while regular and O_TMPFILE backing files on a user-mounted
tmpfs still succeed without warnings.

Tested-by: Dominik Maier <dmnk@google.com>
