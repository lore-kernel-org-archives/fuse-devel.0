Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797612727;
	b=H6KtNil40lwj9JE65RH7hm5n8moOOVMaICfs/F6ripoq2mczE8wLpS6YgoQF6sSeakEX
	 sRlejYdAlAxldsYrX35QXwnjs0sNZnOQZTUd0Tp7+ZZs3qP09IiaClOHEBZDVfrVyz1on
	 cd3vpwa+Gt2+hmqvQT0uC2Mb23ZobwjZYvE5uzjJKx/xfDj2gneRQMsMBm4MrTdu/KTxY
	 d9uXBK448gbwSoau4xigI3o9J3q7tpl8dDL3WFEsHr4qEHKDPm2hHSKCkGipW+sxPZ2d5
	 kc8vh9gTyJF+zGKPia45GUrY363YYyHVAaHnONNtr8k7/gm6hCcFMq8CNVLIMJyX70A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=cxqHycgfO7IECl3w5AK9Q3l5+w2KsVI565EdPSyzMSc=;
	b=ADB5LhADY2ewurFv3hf4mpqYzJz8sFfpkEji0Eky25ZZT8la9P7aasWoFsOCrc8ZLttB
	 wmvwJex6DyYHCjXp4wqrU64woFHRJOYU5+S5w7f6aPv6vSckU+7SioEP42zX5bm4o9SWj
	 L0h4hIAgC2aLtiOffYNxY7oWWJIgLL2T1+ZX35p39cNxqEaw6GdopBvAEQDUngdQNbLB4
	 cjZpJYc2mDUST94FgfQJ32P7BotVWPtUjQQ0s8zZOy9rK/cg9cRX5pE18h05lKmBGultX
	 F/GkQb+V0WBt6AI6KDMeYLKChdaXxG0sU2ueOjUZalzburHg+PnENZ8oO1qNVRTR7bA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szeredi.hu;
	spf=pass smtp.mailfrom=szeredi.hu;
	dkim=pass header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=KYb3Pbsu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E17606A32D
	for <fuse-devel@lists.linux.dev>; Fri, 18 Dec 2026 16:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56E17606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=KYb3Pbsu
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5366ae57896so17724581cf.3
        for <fuse-devel@lists.linux.dev>; Fri, 18 Dec 2026 08:52:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797612725; cv=none;
        d=google.com; s=arc-20260327;
        b=Kfwn6z3HxcPmdzMEsy8koQ/kvoOQjdRnaLB+B4gnUoX8EoO+v6xCSZv1tYBFABK0w8
         9rxcBZHnOr1XV2QPgzkbEb0E9lnzRcRcQFTqRnLibVGyJwQjhJ1F3VTd0FjYdhd8oIIF
         RRNlV92pgkSqaDxdJxqevsgUGEAXtYCIgDSs5ZYULXbRRTdew4lETJO/yfHOZ4IC6xm4
         bUWshfrz/qTp/5hCCUNm6X5tyOCUu1mLIyMfVustKcTndD7ZoKkjrNYTR2GTv0PQogGB
         mSJ9b3tJs+WuDYVyRmZHCsux90hVMN7MbDakwqOodhWWvq2Fyr7x/ZfbH/PYvoqfFQK/
         MB8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=cxqHycgfO7IECl3w5AK9Q3l5+w2KsVI565EdPSyzMSc=;
        fh=qEXaCcHbm7rQSclTjgZND43crpPJ9obOJty2J5U/1UU=;
        b=XiJ0igpRKPBRpiazcBCUPO42OcutOv89Gyj3Lz8giiWqjyZSMUWNPmDGf8MtY7Hml4
         yQbkJYLCSkMypQ2Pgtp2OYTfzS1wsQHSXI8peRwnb9R1/4/5qMkrKb9vcwEF6Q58hbjF
         EmR9e+wYvOoqYvEQunFWSrQeGnwmFwr85p+49mXNab9zM03p5N2Cm9eflzXJE2bSpqf/
         T4CkkcbPzQlq1xiCImoQpk0LqYS/llH46uBQIQWHY/7eJo56ekejiqV8oj5wJkWpmEOb
         8yXCJfGSNOzPEHfYoyuYHPOHfKNwBvO6XLdfhsQ+LOPfIoFghPvxcn862OWJEDoPShNA
         nXqg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1797612725; x=1798217525; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cxqHycgfO7IECl3w5AK9Q3l5+w2KsVI565EdPSyzMSc=;
        b=KYb3PbsukuznSBeWYHRLkx0rOTYOLJ9d2OQDRD1sADr0XWJWE5K3bTwNdL0S8me4Fp
         Mi8OGEiLROBW3QtlLrrJMulaPB2/y6Cz9XZeRnGdO3ZhC9s6Px97thtd0XnlF82ka1m1
         jx0bx1r1fQbZlxtoR1UoxilOz6PeIXAL8WyHo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612725; x=1798217525;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cxqHycgfO7IECl3w5AK9Q3l5+w2KsVI565EdPSyzMSc=;
        b=w7wibGArH+qwatHhM+1+mmHgkarz54Lyh2zL/CltQpJBY/mPkeGoEkW4CntkZZ4Vm5
         9Fh0Lo9g2djjeFxtI3QGPMn+SQ1iRsVi9hu2rBtlY8zI4vcYNJAjJccS1Am8dPVPwsAI
         jqF9kjwmAYy02koJDNCBT5ubHqB2Xh5zCwMehH+1qDScDIS+6H19IlPL9jwZ6RzSl9A8
         FHoRGzxkPKhpcaq2EF5QOdyKPgeJbkoy+FY4tw8vDzGBsfSbkD4MA8aBTlXxkNYPxV6K
         TVNgCM5rZzHWH29c6pwOpiSoKYu4phNMELBxsclWoE3Xn1USF2yDJ6xOXzIdLA4OOo4O
         6ANg==
X-Gm-Message-State: AB4q+uFkWD4a1Us3xei88Cv+RyDta0SmYgrlMos6IkEJ6oiPspMyOlqI
	nnLROMQzCgiRIIFNLZNGHnxRFtyoYuDi+RuEOVoWuVdk0Q44zgLzmf3gOfzNVzXDoRRsZnOillm
	Zsssm5Q6ittaeIts3GfW1Db+bmmDY6t3YvBGn8miKbAX8GsT5J2kLEU8=
X-Gm-Gg: AZFdTZckd2yfkEX0gtg3znkKDc98SbOt46oPa1UwiefOIwqwahrS4jTPeS43dxmumMP
	VgesSAQxJLULrN9YAowzoOfncTQnE0OQRpZr+7lnbLGoZI0uUJxBFzPNBy/XuYTM6jk/mERwwWd
	fl4jxPHcQCzS57NO1c1F6m55V9wYRYJGSChl68xyH2o6XFwpoU1PpaPjuqMP2vBirOW+TsVw/3M
	LHeJ0G4dfoktyxDxoMtlzTMpdLwbRi4Kz2+xJwaKySZ78klpc7nLcTyFou2zvp679Zi9od0lSAn
	BNggTImbehW3qZbaqyJ63UJqOX6q5VTSTTcW5vtsdLUdlEKhjPdPZbm9SJQr3Y5RHRgkxxDgWY+
	i0duF5esW76b/pW0nH5Um5ACMOn3+WnkwN4H4PrwDaEt4F9UIm+/L1Yezi7PoYN4xmGADXdQA0p
	yWxTUg+OIY23V0
X-Received: by 2002:a05:622a:872b:b0:560:513b:4550 with SMTP id
 d75a77b69052e-560513b494fmr129712641cf.7.1797612725204; Fri, 18 Dec 2026
 08:52:05 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Miklos Szeredi <miklos@szeredi.hu>
Date: Fri, 18 Dec 2026 17:51:53 +0100
X-Gm-Features: Aa3M54pUzxWByD5-M3YMqeZUWNmpRMtVIMzOnrDYhakee5Ch9CeMP7OBvFTnbB4
Message-ID: <CAJfpegvTnTVFqpPFaQpOQncZy0xcSEK=z9kz-NTWz-cR-f+hPg@mail.gmail.com>
Subject: [GIT PULL] fuse fixes for 7.4-final
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: fuse-devel <fuse-devel@lists.linux.dev>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Linus,

Please pull from:

git://git.kernel.org/pub/scm/linux/kernel/git/mszeredi/fuse.git
tags/fuse-fixes-7.4-final

- Fix bugs introduced in this cycle, all simple few-liners.

Thanks,
Miklos
