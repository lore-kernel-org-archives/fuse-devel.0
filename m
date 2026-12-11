Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016104;
	b=JLffyqAPLdNM7Wc2y5wiC6/eG3cwGnKR8xiwCF9Z2iJevdjfFNfJ5roTJhc5v3HM0r/j
	 MZdQlS1k6uxiJSneXxCVM9pjEn88ebbUJw6tgT0X7k+prlkQ4TsIocHoswA8E0oVsOIQx
	 AhVKuDkSkP/n7ObHF8ID7+/AWgSg/WM7cNo6EeKUFh8ZQKmgolrqqSTL0G6aXMGjyb6sK
	 uYkZqRk2b525j5mJoJEz1RiYjE8w9FGOsQfpvD+nxPl2Rdk1Oz33Ffr/7eQghU9GtWfHO
	 47rYakRggUs4aOWQmbyNBwer/CCcUqz/t03z1YCxNcLYJa4SVH+gnpXD0Z2YMtA7PMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Rua8IbGZMFtNy3ynKd6ipZIlVUXkhCPdsKQAdMTPmuk=;
	b=i2O45w1MYEgJ+S8PpPA51voEOsy8gbIfFzPuFdHWrJZXUgrrlvTPTXI2K1KeWY8JwCvO
	 qWAmSiYk3Ut/MYlaQ4ZQz0QE1TSBJE2iEGInrVMHuGyRDf6ZCkMPCLJ7C8J+XNFMPI2im
	 H4KRD5I+nVowCXcAUY0+ZPfI7HXDt3vDIx4+UPbZ3b10IHG6d9HTRXzOwVcl00C8EFOci
	 D/qfZzvxRpAVlEH+giLGdMgLQsTc3t6Oih+OIohyfz238v3enW3UspHQe2ycCNN2JE5Gi
	 j2XcyVJpwvOR0km3CbUyrSgM4Rt996mT1Nj0lf0bSuBY7vM+ghduOnnzCSlzK9u/tBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=c5WLL17l;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF825606A31D
	for <fuse-devel@lists.linux.dev>; Fri, 11 Dec 2026 19:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF825606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=c5WLL17l
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c55b2b09e44so210784366b.0
        for <fuse-devel@lists.linux.dev>; Fri, 11 Dec 2026 11:08:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797016102; x=1797620902; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rua8IbGZMFtNy3ynKd6ipZIlVUXkhCPdsKQAdMTPmuk=;
        b=c5WLL17l140iNW0mL2VZyqBWkp9LsOAMu3mjVw3eBza2L5AltI8CBlpoHaeUB76FWo
         w3rH79IOdGDwdUrVs/pi2YtqvI9g3pj37EDhJpqJukULJrhC7kGxreRPKhzmlGTX5a7B
         sMk57+vQdyLx2RBhgj81lRJyaOTNAhEkVmgp8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016102; x=1797620902;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Rua8IbGZMFtNy3ynKd6ipZIlVUXkhCPdsKQAdMTPmuk=;
        b=IQq9jK2B7LlsTJwxrFw4n34hDtTwVkpwUBqoVvdbOBBigh2ReIlG8dgtk7YhdSMQo1
         6jXZsL4HElZyfcO5tdmcn+crSGtme58R2qlylsi8gamVuJmEz+R9kW38eC8qvmnONKW+
         PkvgfpARCrfSHb3IZv+/jrP9UVozQHCWsISljrD5dm8Bc0s8LZ/mamigiBl5NxU3t0yI
         i5c2D58e34oRBvV3xvW6XBL/n/pwMX5w+w+hpkp/pyEQMnhRpLnpSdxphnj/kxmlynFP
         j5YmYOa3QAmGoXLi1HupUH9atUaXWjd9i8XOXHAbwYU5931Khm7i7qBIG12yx9x9RIRk
         NZGA==
X-Forwarded-Encrypted: i=1; AL+hErF5fIvgBKhioraxuyxowKQ55Hv/xpJwekOl3L8ZmFrdFsYqGS0sR/nnM3LnqDL3G8D7RXQbB1DMZTpd@lists.linux.dev
X-Gm-Message-State: APuU4Z+tgaH86+hFm+IYADvA2cjzm0bSjLwzr8glveAlxo23lfM4e5iP
	FrRyKHm/JquUMq1bkr6rG8LlZvxlcz+8ymxro1Lk7EKmdgbzrIscYSWnahw1tB1dic3NOd+CM34
	C2AliG0g=
X-Gm-Gg: AZFdTZc2y+YKNXP525xKVLBkdqxZLCLAJmORSqli24xcwdFWy4DIL3V78eqUw8LXGkD
	gyoLr3gdwZzkqZ3RW5L/TfM68BSWk0LIJt3Ab5niSwSMJ5GxEaYUjCWYoEi7oDZEUzPtuAM9MSn
	EeTTOKUdR9XK5waXd+zwxWea4Oi+6nWqXiMVynUrx2Gq0KbzxKKhbuujSTqwBRlEdMogVn0d8EK
	anTp7wuTlika00SSrFmrB+plru5Vz9+3EaYAcTKuvSnC+luF5pQnOOhRC8tMMwZ92wwxjMhKUFv
	syJEUmWhjQ+u+JurIhIdjBZsW/HBWY4UGwsu3lfw0PVLFk3dNaGP+xpm0uac+mtOTuSgFJU/PTu
	CU3YyuQGw7h0Dr7juC+j999Ib+6ORhdvvh53pZt8vG8rHNBwbx4xYlSDat33K2v/I+6oWakOBSl
	FKoRIQjpeUvTm6k0t0ouVZC2uoXvB8uik9doOyNPUkBHezfegzRb3MTzUpf1NwdkjYPGzjTuyDu
	uYCpv6b1yNgvyAYg3KrSEOa+i1lkTBLFwg/LzZx9YF/AvqWVysKPW/BWQtgPsrO1Xphg9ls2cm6
	YiVHNhxN6VMlNmdIDIdsmGJISSs6WKUE10WN8JSSjtBoqCOZawQZFbxYVQVhZ2Ha8iLQnZdKFJE
	gBSF60/LlJ3WDI0Wa2sNpoyBD
X-Received: by 2002:a17:906:c145:b0:c55:678c:5cf0 with SMTP id a640c23a62f3a-c55d1111233mr292200666b.13.1797016102066;
        Fri, 11 Dec 2026 11:08:22 -0800 (PST)
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com. [209.85.208.46])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d09724a3sm112547966b.37.2026.12.11.11.08.21
        for <fuse-devel@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 11:08:21 -0800 (PST)
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so1351197a12.1
        for <fuse-devel@lists.linux.dev>; Fri, 11 Dec 2026 11:08:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF+EylNMKuBoq6pJ8tHkno1y/7z09TQSzIp4o1WOx5Zym9d9mPMrMNN7ulQhoGSdNDSYEpb1xBnQYHG@lists.linux.dev
X-Received: by 2002:a05:6402:42d4:b0:6bc:91e4:805d with SMTP id
 4fb4d7f45d1cf-6c169140e18mr2552755a12.1.1797016100794; Fri, 11 Dec 2026
 11:08:20 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAJfpeguQh+SULGR+6UxsTPmr2Q9R7HDjZS59xo8_0=e8mpj-UQ@mail.gmail.com>
 <CAHk-=wh3-ok2GkVPZOawGtRme_TTUcLC0tKni0j76=X9yr55cw@mail.gmail.com> <5aa3ed39-b38b-4a8e-963b-993785364fd1@bsbernd.com>
In-Reply-To: <5aa3ed39-b38b-4a8e-963b-993785364fd1@bsbernd.com>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 11 Dec 2026 11:08:04 -0800
X-Gmail-Original-Message-ID: <CAHk-=wiR6iY9xqtbMMH30YQ14mQx14qxL+SZ=rUUw-SUMYbJPg@mail.gmail.com>
X-Gm-Features: Aa3M54ryHTq1OWHfyXEx3GoYhYSPuSRXVJ4QBZR4_p04mmj6IrqWLJbcDoNUvkA
Message-ID: <CAHk-=wiR6iY9xqtbMMH30YQ14mQx14qxL+SZ=rUUw-SUMYbJPg@mail.gmail.com>
Subject: Re: [GIT PULL] fuse fixes for 7.4-rc7
To: Bernd Schubert <bernd@bsbernd.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>, 
	fuse-devel <fuse-devel@lists.linux.dev>, linux-kernel@vger.kernel.org, 
	Horst Birthelmer <hbirthelmer@ddn.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026 at 10:12, Bernd Schubert <bernd@bsbernd.com> wrote:
>
> And yes, I should not have increased the limit to PATH_MAX, but
> something like 3K.
>
> The proposed 1024 limit is too small for DDNs use case.

What's the actual limit for that broken use-case? I can't tell from
that code, and I don't understand why anybody thought it was ok to
begin with when user space programs literally use NAME_MAX and may
simply not work for larger names anyway?

(And "not work" may actually be "will SIGSEGV or worse", but whatever
- we can't fix everybody who used reasonable defaults)

Oh well.

            Linus
