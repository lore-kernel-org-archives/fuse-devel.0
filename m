Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796821227;
	b=BGgiD6+Rfm4AxqoBJ8T+GcaM36BqbL+jCNiyJxds2ARQWsTUeIdKa96SDetiD3FhJ5Oa
	 sVYIbelPbK3/hDHdq+ii8OKzf3NtGJYlpXBmlI2JowxoyrChLNb0DflWuIaC+ki+VIagj
	 Kpq8bUpYZoO6LG2cL7GxNCu2MbmsZGAdV6fzrYkEoLPKGzyNUPZ1+PoOGApUcAlJslBnl
	 uWmIM+1ZND8pvR/mb1P/tbJCho2IdVz3LGRX6bI3itUbIMSzIFcAFVwEGbZLxf0xJyNxB
	 fL7SupbpGqy71QV/qcvkSBVncBOft+njftPqqev79X72Bq98FB38I+jAjbspCR9sV4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EYAt3A1asx/0aRAVEaOwsF2+sP6G3jrtER2s2SIUKaE=;
	b=XbIMt5uJfgRp46b+tqNJbZvJLyyHiMAkAAjsj1StVq7uO9/o446We19x2mXB8XUNPACb
	 /ePlazLQm4+gcRvs3AXtDEjnOZT9nAVPMawk/f+zrx+veM3G8b+Klc98jnZETs7ywUe66
	 hbJ/9LE3H5fZsxK7yLwUFR5Oqaqchs5RvLOpk7olOsGCg1eEtElyEobcwKT9kYf/0WwUt
	 CR/mv9UNydDSVhdjBeU3mm80JMW8N7hSulXENBWxYaDopiJwW8xmjNRw3CQM3T1r9VAYM
	 F/glGOqf2eDyjIIXyV79WzpkhjaeQ6yrajQ9H6nCjOs00tze8X/OfOFw7wf+KXOa8EQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szeredi.hu;
	spf=pass smtp.mailfrom=szeredi.hu;
	dkim=pass header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=ZLOa6y4h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D7D606A336
	for <fuse-devel@lists.linux.dev>; Wed,  9 Dec 2026 13:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2D7D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=ZLOa6y4h
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55d2f5f1e26so8534081cf.3
        for <fuse-devel@lists.linux.dev>; Wed, 09 Dec 2026 05:00:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796821225; cv=none;
        d=google.com; s=arc-20260327;
        b=jQR4EetSnGCuvbdnrRQXzcC2e8Kel6RNf4I8rglE8Vjn45Z5lYclsiv2HDzpedMKMn
         D+7wgdvTMHF0fGptS5bGUsWKWW0g7DVxnP9aUzwAySBZT9zXzNa9Jq4MwqAhHsT4NXKP
         5zT3kbROQ1kR1cjKVoYGTAcS6K97x/ds7/0embHkVREWCo68ivpNcRiHt5smTEzkNhB3
         5srntw8zD42XrdM8Jl5LlJJE/sOWsSUsXuLI/p4g541dxifazeXHAAaaTiglfY0+538Z
         U7wVpUTBR21BfvcjuSaNJKuRIMIqsBu8WXjkhRleOroaXSCzjdkX3fA9UROZhAFR8lO6
         Y3Lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EYAt3A1asx/0aRAVEaOwsF2+sP6G3jrtER2s2SIUKaE=;
        fh=2JnaPXgwCxmYvIfwP9MOpeXJ7G/wUKKfPiav96ruAPI=;
        b=mhy2ZCePU5USx5zz35ymY5f54Gnt0qsxupTWweE5Si73PNkYxNh47jACoC0foyGlOY
         RoJqj7sjD8FYfkPjHrmLcpqFCz2d3xU8yMuOCdyQjlrgf8eYJIQ/W0dSfjEu7gLGuJ1y
         eZ1vHYZR2zVmjuo33NDQkquOGeYSHebaG+52QswkeABRo4vaKugculSlj0xj7MSzCUNb
         Y3R36ykVdA0vDcVGrsv9mONb19d67vxBhwkrSGJqlC0dM76h3eytvqD3HtfJUJTCH7h0
         B1HqPukzPAUTYBZqg0j5Hu/EvRV/wsOEJErFEnfj6VQpgC76u7ybmoeTPkWU0rtVRNSO
         sgAg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1796821225; x=1797426025; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EYAt3A1asx/0aRAVEaOwsF2+sP6G3jrtER2s2SIUKaE=;
        b=ZLOa6y4hIxi8uZr6OOUr8tQOcV0okIQJxnJHR+Qb6w1UJ5hklX5B4Iy3cETRmN1VV0
         vpHgPJ2PMOxdYeRSaSwWZdaZZHIfd2b28+ZAPK7H/CsiSQlDJRv7Ympzcp0sEi7SnvK2
         neHBmrH5NzEKS8k1z8dM7W1tbDFir4Bu1Q2ao=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821225; x=1797426025;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EYAt3A1asx/0aRAVEaOwsF2+sP6G3jrtER2s2SIUKaE=;
        b=Fv2saaOyygrzlLd4nlRC/B2ruJYv1ccWwdnXTIHZodnGlYum3EvkNP3tFuJXkSNzG8
         Nw9MPFn6LnepC0LBGq8/xWzi+zJPcm9mA3VQTcpFMMMfmOWVleWWPiVll9nxN+j/6TCL
         LUhKtg2G7K393WYAKjsPDPZbhMdq4m+YfTUB7fW5YVO4O3b3Z9mO7LswNOvmMQGalUDw
         ovdvxuygWKki3WM+5gwd5D2YNU/9dlQfSXmJ4jAeLIekFwMN85ejqjnomVIfEYe8dCv+
         BQkrwhDS4u6s7X7epZHdCdQvRN4eKReehZ78GrF1Lsy3Az5zhTqNxnrVBzyY9js/EOWA
         TjZQ==
X-Forwarded-Encrypted: i=1; AL+hErFGU+vrezIRfviAYXd9kzxYfoCMlhTockEKV3S6J48mqjES/MKfnzo1PH8N8THi4cqexPN2E5Yia++a@lists.linux.dev
X-Gm-Message-State: APuU4Z+ONuFjHDjZN00AOwsQeqYQeT9QMfjQG1ybbhVZ4VU1xD0Nsknb
	vivjT4wB79s4mnnNy3+y3AziXzbMf2DxHOUAtLwomSoksQA08aXuezFWje3h6HlzqlR9xchcjgc
	hcOmGr1OOyEIZxVnKVlPkI6fee/qSUhb/PCifLRvOFA==
X-Gm-Gg: AZFdTZfcylZ5CBiHxW3XbWnt3ZXbzP0nFgD5dtuMwOXq2EoR5woXObAyuOonTCgMtNH
	e81TQc2SVSk0ie8dQFrwm10MFO1IJWIcERHC0LZXB2U6IH5H0z5hpkvkyVr72Ml8Bsc3l+jjr6n
	IzkmwIEWrDFZYsJ5oD8l22fQmR9bMu7UmcHUFopvt7rZ1ZLPJTqdzQz1S8Gt40OdPWT4HbDHpza
	Fd+gbRJUi6h5K1pTAPx+7l39naRfSjTKRE8CP8Ejd8uyFTXwidA54pvVbL8aGa4J22U3Yb7gJWK
	Z5hI8heUf02PohzX7I+BC1ymI/vOiejs3gwAR8ySEIaUOgvEf/R8egvEFkvnhvi09XPxi0naNcT
	R6uX35tMsn4S5CzoezijNImq/At9Snlt4CCx471aSm8ZeTEs9I4BN3C/fVU3y9jROxOHFgapUFr
	BqG3BfBhdJTnafMXnR
X-Received: by 2002:a05:622a:1cc8:b0:55d:3648:a107 with SMTP id
 d75a77b69052e-55e7da59fffmr31507781cf.38.1796821225442; Wed, 09 Dec 2026
 05:00:25 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261127-b4-fuse-wt-eof-v1-0-e055e2af652d@exe.dev>
In-Reply-To: <20261127-b4-fuse-wt-eof-v1-0-e055e2af652d@exe.dev>
From: Miklos Szeredi <miklos@szeredi.hu>
Date: Wed, 9 Dec 2026 14:00:13 +0100
X-Gm-Features: Aa3M54rI0Z05spZtEyShBU6fxTZeH3d3-wD_e3z_ooyJJGZ0ucTO0V7Rw6XHcRA
Message-ID: <CAJfpeguFtWEh0U-f7OOxR=v7bWCx50-Hsgqujn-KyTVrMKoL7g@mail.gmail.com>
Subject: Re: [PATCH 0/2] fuse: fix data loss when writeback races a
 write-through extending write
To: david@exe.dev
Cc: "Darrick J. Wong" <djwong@kernel.org>, Christian Brauner <brauner@kernel.org>, 
	Joanne Koong <joannelkoong@gmail.com>, Shuah Khan <shuah@kernel.org>, fuse-devel@lists.linux.dev, 
	linux-kselftest@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	regressions@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 27 Nov 2026 at 05:09, David Crawshaw via B4 Relay
<devnull+david.exe.dev@kernel.org> wrote:
>
> Since v6.17 commit ef7e7cbb323f "fuse: use iomap for writeback",
> a write-through pwrite() that extends a file inside the folio
> holding EOF can return success and lose its data. This happens
> when that folio is dirty and writeback of it starts while the
> FUSE_WRITE is in flight.
>
> The mechanism is that fuse_perform_write() unlocks the folio before
> sending the request and only updates i_size after the reply, and
> iomap_writeback_handle_eof() zeroes the folio beyond the old i_size.
>
> Patch 1 keeps a folio that straddles i_size locked over the request
> when the write extends the file within it, and updates i_size before
> the folios are unlocked, like iomap_write_iter() does.

Please see possible deadlock scenario spotted by sashiko:

https://sashiko.dev/#/patchset/20261127-b4-fuse-wt-eof-v1-0-e055e2af652d%40exe.dev

Thanks,
Miklos
