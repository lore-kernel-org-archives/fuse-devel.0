Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797616957;
	b=fh+b+RwulxuzR9PzzhdYaPWEejIHXa14r0A2VDHchEtK5TiIEcYQ8yMZmIaFgK4haN8m
	 s5nQPia/5dabyj2dUVlsrVsMF4aaJn06jKxV6vkbp1+lUxDPTyq+1s7O2QD0AXot+osk7
	 TPHbZNAKB9n49lIkDQN9Hw/mPzi6DKSxXYRfOAJrREURbTleHxxN+Cqfu8GgDZHAXteEn
	 rRf1s0+etvmOSWVuzKqOKfBnJSsuTfWTnkVpqKgPYIv2j4O1VBU65z1WO+AC7rS2gJD7A
	 HNK4mqBPiNWC5mTxQ1qqefOtJeIfzANwBh8F/AV5KF+HufBd+RdfOvIPHWX+eAfgghA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=AeBJ6gjM7RXrzG8cr2usjVTAwE6aZ+2Dn7JZQkMIHXk=;
	b=grizNRBDpUhsbuClPyaZr65ZijuYdi/W60+pn6iLIYUHCnorgxAsEbhUJfNPRnYGfw3I
	 AuQnrVxHpRRMvUXsI2JmQyiZhu1nMW9NnnVrbXdevUH5LWwI9X/EfH6IS1QCqOKaEjYvD
	 cClT0flBorpudn9jjliWBtSZC+QXBlipyZ8aCPdhpigNBg1U89ZK4CVnaJnmgV52BRAUo
	 IXwrYK1fAldCs+s9WoUaAJ9wMBjSZoy4O1Iibrrdqudaq5XrOaIBOcf3LInLDlRu8gs3O
	 pctJmjjuOkER8c6XYKycbIKezrFIiFAGlVwwqSjICTuC0uIZjr4M44q8OkKWeTDyrpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szeredi.hu;
	spf=pass smtp.mailfrom=szeredi.hu;
	dkim=pass header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=GSGraquC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC11606A684
	for <fuse-devel@lists.linux.dev>; Fri, 18 Dec 2026 18:02:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CC11606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=GSGraquC
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-921cf98f9e4so10873716d6.3
        for <fuse-devel@lists.linux.dev>; Fri, 18 Dec 2026 10:02:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797616956; cv=none;
        d=google.com; s=arc-20260327;
        b=mTwRSraY0gb/5xSEEuUEtSJQxV3Kb4W06M3KYZrzJV5ZciR56QIhamro3nJWe3dYWD
         D75CCh1cofYEwiM6FLmh/dpg3f0nw/E+Gfoc2uJ5501bYEkoSzHbcaUV6WZbyruO3lvh
         ESHaOQuyRd1EXJd02u9x6cFzgM1yA5in1XGn0NdSMPwZdzmnu0H9W0D9qM/ZPZPFQrkW
         zY84w4bpwn2x+bRT6+D/Gie9RgPVunFrSD9Xneeg12RCJVroO9vZgfyZwIEvp0T9UMjG
         pjdo4FtGgFsHgGg8mVHflQx03QRwmW+dIdtMIYVqIg4KhWUa/1+YydT8t1bK/hAN0qzi
         TJVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=AeBJ6gjM7RXrzG8cr2usjVTAwE6aZ+2Dn7JZQkMIHXk=;
        fh=hT/Pa/QyCHIPXBtdrn/gdawT9KWe6oDd5UO6+/uKumk=;
        b=kZnMQmS5V8Kpj+EPZsASOzb1fVrptuG1/Y3dJDWKzYLSo2QFN1ZxVGAzs7WFoj/ZAR
         RCy04dR1QiwUFt5h4/nCTiusEqRodteidRxW/onR/mhZuxfWzdYZrPMFbS0P9s8csvuK
         Gjvy/lcQm3/Xv+mpt7yV9rCFCcRraZaC6xMBlyn6ungMyDSRqoh0+hDY8nsBC4yDSbeG
         ZFeaojoNkHHWoBufdDULTq9zwsYx7PM1pxhH2CL24Vgq2kt/ICWVSQGBwFsgCZN/UGae
         4Hl1iVbtEUDJqwNZ1KHLmxYSqNZaO7Z40jolxoCUVwJvdB7K5R63T4soA3/byuakThZl
         YG4w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1797616956; x=1798221756; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AeBJ6gjM7RXrzG8cr2usjVTAwE6aZ+2Dn7JZQkMIHXk=;
        b=GSGraquC/1UWKX8BWOTzAQy850hod/Fi+TMqx5e3ff+Rq6ctDq4E2CiL6CXM+At7Wm
         lcOWUxeJ1dzzpn5I0wgZNA+trl8EfdSydjzPD9Rhf1mxSXR7us9m/CYew0u4y47bJASB
         2oX5g2hMQiZZ/CbxBdf63P97UUe6kO3PVRyFk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616956; x=1798221756;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AeBJ6gjM7RXrzG8cr2usjVTAwE6aZ+2Dn7JZQkMIHXk=;
        b=XPmdzVBuHAxpaq/bQSzyG614+wiMpfy3s4o74TKdBGb5UBhIMjPSTHTN5JvCR3fnX3
         U3QaBaasbGEnPcT03LEwDwiBQKfxjstgCpHKhRUnVDVLYIaf/D9gSktzcNxwDIoLaqwy
         16mAJYXm/UhtepgSxgHEVBuVWxNIwKxeenzGMB8ivBqMxogljn49AFsIiYgVavS/fd+z
         bWi9BzRoyRUhjal7NbhRlVApgRydpyuJZXw0zXawSXXprY9wZgdcDcbP2PXi392MgYZc
         0HUbEn57fq46HYGJ7e1+bV96jt5UYcXcacVFUsIFOiHAvoecsFFga4k36Atie8iFRdTc
         OnCw==
X-Gm-Message-State: AB4q+uF+r3eREcMb8cffBeRFNN5joh9HsVtz/eOLn7JrjP5S9FVsl37q
	tzZKE8/FDsg3pRKZeR2Nf7Br0HaLK1cAAOOyINPwXgKIW33mp8QGaAht4PdYAl/Xaj4v+ML5wJB
	mpbNzbhu+J/zWdxPjAB79iS00dcGgU3pNXGCQxwJnuw==
X-Gm-Gg: AZFdTZcEBFI1pPKtlAfWzhZJ94nfSEk/TUUON9fxkSAgzrxtxabdedE10TEiD0e/6VS
	0lxANRBMvfE5KIhp170TY+pcFiiHZ/A4+1h1LaTNaGcn4Ar37PrdjEZ6j99zuMuT48qfAwNo9HF
	A29rKOnJdqQS9yKd1ngL5Qkccq4GApcVhaMXWMVwLfgpXlgOsXYlCV/w6B6sf26FBuU4PfjSqKW
	hg4XCsHLM6wYcwbFWJGYCMoGCqSWUoY8lD3kIqhXZrVZylP69Nt6g8GweHn/+T5uZ2ngzJ00sxR
	xdRccOB0yEyW4u/E+rsf5SCTlwU+Yqe+LEjRJupt97TLprLd4ntuu8ePK2Fh3KtQSy9dDV1WS0w
	FhSYdlm3mfbWu6FbBnsQlQImQFfdsNWGgQtvzf9BC93+6BdoqKr86EpUGkepChVjVZB+j8kTKWp
	UnJCH3o5Bt5S0Z
X-Received: by 2002:a05:620a:ac19:b0:94c:a02e:77dc with SMTP id
 af79cd13be357-94f11812ff0mr914538785a.41.1797616956114; Fri, 18 Dec 2026
 10:02:36 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218170435.901059-1-jamz@amazon.com>
In-Reply-To: <20261218170435.901059-1-jamz@amazon.com>
From: Miklos Szeredi <miklos@szeredi.hu>
Date: Fri, 18 Dec 2026 19:02:25 +0100
X-Gm-Features: Aa3M54oDpEfzYuYIwQOxngXJF63yVqONu5qoMmKDQhzoXMt8KbUK20bXk7_1h9g
Message-ID: <CAJfpegud64bbgEoSBz+JyCSKC00udXL-gLJiQgQUBJCzQ+53-A@mail.gmail.com>
Subject: Re: [PATCH 0/2] selftests/fuse: fix the FUSE_OPEN_ATOMIC selftests
To: Jimmy Zuber <jamz@amazon.com>
Cc: fuse-devel@lists.linux.dev, linux-kselftest@vger.kernel.org, 
	Shuah Khan <shuah@kernel.org>, Bernd Schubert <bernd@bsbernd.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 18:04, Jimmy Zuber <jamz@amazon.com> wrote:
>
> Two small fixes for the fuse selftests in for-next after the
> FUSE_OPEN_ATOMIC series:
>
> 1. atomic_open_test.c was missing from the applied selftest commit, so
>    the fuse selftests do not build. Add it as posted in v9.

I did run that test, but of course it existed in my tree untracked,
not sure how that happened...

> 2. write_extend_eof_test and writeback_short_write_test answer unknown
>    requests with -EOPNOTSUPP. The kernel falls back from
>    FUSE_OPEN_ATOMIC on -ENOSYS only, so all their tests fail. Answer
>    with -ENOSYS.

Thanks, added.

Miklos
