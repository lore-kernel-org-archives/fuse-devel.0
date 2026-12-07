Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654338;
	b=bWpUtDhJl0JhuE4CQNsG+x8ybO+xGqgsn1VpSARpFBy5wnoESf8JcLc0W9QO/FToOri/
	 TZcIyane0Lg/1SUC2DEOaLGCR0x8aiwTeB2g2DqtEmWVViyW5GQbsUxq1rTiujtlBYURM
	 rX2prfU9xDtYaKme/Ok2YFKOZ6uMnerVl4l7iDqZ5wyGIMB6yD6UCOISy6gCmDHCKZAfe
	 8tX5/SJhclk3RAHo/bXvkaxzmQWEXmq3LSEGSDRlsdzXJbd4HI3+GCwKRqFAc4U3YABGL
	 7Tr4w3LhpaQJ7KINCZ4Akr/R6D/YypqUeExnsqf/AfOvJs5FpXGGlGxAi8pxHBnYI0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654338;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=OV9mu1tltvqmrkQkunSW23E1+0E/5ZKv8be6beBta6o=;
	b=fRCSpesy7bxtiAtFo/2F2iTcw/0xjTfUVwlFU/vCDyU/H0D41hJDyeckMZ8p6Rv0IlKE
	 rqhRVi/h8xeDqIJYUbfkHom6PjL8Mav1KJd2eHHipyuq4s6kIXpFKdf7cf7PwGp61bHrT
	 n9TNks0CIwbYOURlRMaNwL+H6Vdx8rFrEETD6ljV/2Ab8t57sVTMFgB33PZQ4enHOM/CR
	 viv7A2t2EyEb/ONWZgXsPTq34LsPbhvyfGUz1ZvvSYJdqshzqwIiQdbTypXt2AHk6GPHT
	 DbQ/il52D02DgZ9bocQ9XHX2+qMYQLo9MJEttF0wMZkM3LauW6WdL6ek4st5ELnYkBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YqHpYcUg;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5878606A31F
	for <fuse-devel@lists.linux.dev>; Mon,  7 Dec 2026 14:38:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5878606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YqHpYcUg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796654337;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OV9mu1tltvqmrkQkunSW23E1+0E/5ZKv8be6beBta6o=;
	b=YqHpYcUgQsuEF3Qx98oW4wEQ/lc8mmidqQmsAud/Howk7nFzVs0pLF9RT1jzOaHDVNNQK/
	R48QJQr9sqasDGcaSbAaZTg3a2moyz1Y1ynLBkt1d1/wZs/d+7DJI7gsZzrKN8oRZsE42A
	FNXDifFGUQn7rJmWQOp8a2s66C2GXnk=
X-MC-Rep: binary re single
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-306-Y7AZaE50MPKwlFkEt-fBdQ-1; Mon, 7 Dec 2026 14:38:53 +0000
X-MC-Unique: Y7AZaE50MPKwlFkEt-fBdQ-1
X-Mimecast-MFC-AGG-ID: Y7AZaE50MPKwlFkEt-fBdQ_1796654332
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48fcb657f32so2410265f8f.2
        for <fuse-devel@lists.linux.dev>; Mon, 07 Dec 2026 06:38:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654332; x=1797259132;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OV9mu1tltvqmrkQkunSW23E1+0E/5ZKv8be6beBta6o=;
        b=Zb6g4BnvqFtKxda4BB94qt8gSvndpX3R01yCLsJAVWeFqhX6GzZpc+0nQYv/EdzfLw
         VbbWCy8VIuqBWY5mvJct8p1ests6fZCe52mSaaWfqQ+Vk4+UDfV8/VrLGwobCYeEgk3N
         QQeeOHyl3u5N2ay1q23RJ4kehoQiJdaAPty06E4oyfOgpiqmd9aRmAgLnhDO5aQ6kmAi
         Rvdyq+vlfvOVDdaIzIHdQe0IcvvaXIGVeHEXjhMwaiMlnmGMHBojptCUY0rooenfiqjq
         KJxgHMjBrorZzv+WbfgncSGbWO/Q5uUg5Ss2QXPQUGHuqKKDcFBMu2T3tNzjnjOno79E
         C8fg==
X-Gm-Message-State: APuU4Z8m33ZS8sbxu4tNaXn1fArY4JjyGdkupkKPm/jpJGDYhh6Upd3d
	PixX53v3eMRKPz4ftCbE8hZdnJVl6uZTK8wzQgvGDZK64v52T+kAbLw3vOnE73+nXvmKomdr413
	swmr3ZCEmDf39Bz7SX+DsjezqbPvSbwNamwJQgTliQEYrZfrps05fX6gdxjP1V7wmTc0aHMQt0s
	Aq69YR3C+VRQwEufw1ig0TmEM3bSdBWvySYYVGO1aV9ZQn2IE=
X-Gm-Gg: AZFdTZfUpzjTmQUqUbdFb0ZeB42xMNOdZA/Hs5pOHYhFcLCcFNMlCy3ziXLJth2fo4y
	k+ywmHse2V41ep4XdC5vi26B2LWAAuALX1xsoukxXaCrqv7AwT9Ya/A91sZesCvepBQ2alVS81e
	fL0zXP1Q4tcQxhAhFDeuRUebS5+uoPYALgltgKNASCS7ooCKiD9YhkHkNrT5d9bFY90hIisT2pp
	Ug01979qzxjkhKwVjCm1WVDB8IhGPouI++Ma0Ng4yDQX8ySrOuXoHZi6hluikGLslWtVQAh7d7i
	0VfXFAIiB6W1/G1HpXNDSNqC1Ol1Ou7a/4GxR/474eRFuUmABUQgxg7kMmJbAGEMsBa1ewH/Fox
	TFy0bCf8q4elBZ7MxDChY0pOiS/KoRBZbsdolZwaJ5MLJLIRUdXcdzZX/2IXc3XbSVhsjSjPers
	raRaqDQyJO8clhfvU49ElNWlqRzk5RPJHzVY3Y2w==
X-Received: by 2002:a05:600c:34c3:b0:4bb:c483:ecac with SMTP id 5b1f17b1804b1-4bbeb6fcf2bmr208201375e9.3.1796654332511;
        Mon, 07 Dec 2026 06:38:52 -0800 (PST)
X-Received: by 2002:a05:600c:34c3:b0:4bb:c483:ecac with SMTP id 5b1f17b1804b1-4bbeb6fcf2bmr208200985e9.3.1796654332050;
        Mon, 07 Dec 2026 06:38:52 -0800 (PST)
Received: from mszeredi-thinkpadt14gen6.redhat.corp (91-82-183-160.pool.digikabel.hu. [91.82.183.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm423636635e9.3.2026.12.07.06.38.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:38:51 -0800 (PST)
From: Miklos Szeredi <mszeredi@redhat.com>
To: fuse-devel@lists.linux.dev
Cc: John Groves <john@groves.net>
Subject: [PATCH 4/4] fuse: check for zero 64 bit backing ID on open
Date: Mon,  7 Dec 2026 15:38:45 +0100
Message-ID: <20261207143846.1151497-5-mszeredi@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207143846.1151497-1-mszeredi@redhat.com>
References: <20261207143846.1151497-1-mszeredi@redhat.com>
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Hu2TW6lV6seAyme4vQS4kArzm1BMp0O_MBYmfjaWk1A_1796654332
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

Zero is a reserved backing ID, so a lookup for it cannot succeed, but
fuse_file_passthrough_open() only rejects it in the 32 bit branch.  In
the 64 bit branch the request goes to fuse_backing_lookup() and comes
back as the generic "backing not found".

Reject the 64bit ID case with "invalid backing ID" as well here for
consistency.

Fixes: c712cd362596 ("fuse: support opening 64 bit backing ID")
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
---
 fs/fuse/iomode.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/fuse/iomode.c b/fs/fuse/iomode.c
index 38afe1f238ef..d9456735905b 100644
--- a/fs/fuse/iomode.c
+++ b/fs/fuse/iomode.c
@@ -189,6 +189,9 @@ static int fuse_file_passthrough_open(struct inode *inode, struct file *file)
 		if (outarg->backing_id != 0)
 			return fuse_EIO("32 bit backing ID set");
 
+		if (!outarg->backing_id_64)
+			return fuse_EIO("invalid backing ID");
+
 		backing_id = outarg->backing_id_64;
 	}
 	fb = fuse_backing_lookup(fc, backing_id);
-- 
2.56.1

