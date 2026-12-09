Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796819350;
	b=zxbU3ZnrrFasx9rV0L6Oqw1oD5UjXKiBrcmtihUHk8IWmA0JB/U2/H51zYS2aOKhvVP2
	 FVJnwxbNJSECzRySl1U3Zt77mpmePnVs4+OY60Y2AXDcFAvSq3T8395qx7YNKDuGPt5st
	 aeJoTCyjx+bgpmQZBFpCgJICUAHzEOVk77Fc+LBilH0C8zv0IObxLS8g9ti5wrf28cA5e
	 uxMunuGsvPutQpLCnZtzTWVVeZR19Jfm/5AG/57/ffISlIWVwOt3oktl973GiJBXUEe9O
	 4C9RYRzaeGHec7wvOBXlDJV/MXu2ePqOuyzYgwB33oqKNNqSIC4BA43eoWZScTDxzHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=AaSRbscDjrasTZmJx08fKc6JQbu5qy+r65TJZwKDETY=;
	b=wfKJ0nbzuLHJU0by6JiEPvuZXt03vk50ogXaxNyrCIMCqMvo30ghhY3kwYEkrvD779oC
	 lc86PTzayLCUclQxsPWrxf/NyTXWqNmpr7oy5AXXtaGFTtCWgvmMMn9W+LLjfBM6xlRq2
	 Z1G8XH+URauKCbSbGKQXsoqK32FIhZmaDrAEIeDwaoqKgUHa75J3+VbofHKsUBjFhrcjG
	 9YNhza+l8T3+cjGeE57Orfk8CTeduv8fM/oEAuh2ciwf523vPc3K+IoTYXgi7eTe9jI4I
	 JIqobbhSg9wBqrHJDsdbErWyB+9F+Idd/UpsUO81SCHE6Z+2NQ/g1WDbWVRgW/DIb5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szeredi.hu;
	spf=pass smtp.mailfrom=szeredi.hu;
	dkim=pass header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=JzwuqSdC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01672606A31D
	for <fuse-devel@lists.linux.dev>; Wed,  9 Dec 2026 12:29:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01672606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=JzwuqSdC
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55d03bfd477so9039521cf.1
        for <fuse-devel@lists.linux.dev>; Wed, 09 Dec 2026 04:29:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796819349; cv=none;
        d=google.com; s=arc-20260327;
        b=jQ1velVrbH6HQIoDF4N+iuomWO1afGkUBYAHz5OgE+mPiadyCx8uQeV4F6HQV9viWj
         SWU9gyxUSje352VYswFIbqOlu+pMjrknfJKBi4yAurbwFZOfq6SuO+vK471kQzES3DSm
         104QfpZ3yzEgfEOCBpW68hhl0zufVQYfLBGlk920v5BDyhvUoFWuy2n14b271HwqYEm9
         4DQdn5GRaGHXkj2YUNEWZtBg9BZaedM6Zxlfm68jhYY+djqQ029KQMVKn1xqfcHkBvDw
         LGiOzeUGjDR1Pwr70lTQ5jP+Yar4YfG38r9boK7K42e9bfjWpe+scN1vQMxsBaqRucWX
         BCZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=AaSRbscDjrasTZmJx08fKc6JQbu5qy+r65TJZwKDETY=;
        fh=I8djJu4LSY47bTMDDVtYcIyVv7dHLLpMv9C5sRJSgZA=;
        b=nctYACgAwdEz8cTEFcB040j0ckWGaZQ4ZxDGVNoyHXP8cHRnmrTTp9DP0ntP66XJNp
         rlP5yx2geckE2d2ufTrufhNKgFjRU88ipFpOmkY4AeabJtNd6WBOQwbX183L8UvtSMIP
         Josi0nIULDwvnyk2x8EhCY5GfsROCiPzCSqABBUUwitaBqw0y9hWbWSMq/sMWe1GVv+9
         gIDAIrjNf4pdBtjZUjnhdkVda0Q9UmPjhK+WNUiSUKX10XC9kVcbEBwfM3MDsy/UZYCT
         0WyIngUbPXZGQW0txaShHexwGFZSenY/X5bJowALyK7yvg10pExE8pSeOlzXFgUA9SUf
         ONEA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1796819349; x=1797424149; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AaSRbscDjrasTZmJx08fKc6JQbu5qy+r65TJZwKDETY=;
        b=JzwuqSdCR7XpoIrVeJW2IlzBzRN05xLIwcq7o7wRPBBKv6GjzN285ndqtKDlUzCAM8
         b9/I0QMfNQ6HtaA3Jdq0a2WWeH5+ctxgltlpBuJtXr8zB/vOQt1rCV7ApLTBEn7IyqgI
         OvFlbVKwXgUZo3vCbHgR6wlOrAsQscC3yuTl8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819349; x=1797424149;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AaSRbscDjrasTZmJx08fKc6JQbu5qy+r65TJZwKDETY=;
        b=YY+1HGTzGTCpKESXW7bYAb/LJy4TefM38YWEAcasVOSMtSrSNqPo4PrwbUQ6Ew8MxZ
         W8B4SnrvLF85uB787LTkVclr8AH7UEwuciv3co4U+8+zSgc49/INTGpphyJVd3vZ2ese
         L8a1B4fg1SuSiB8YzOSExdMFvsBrkXghY1aIk1a4wBrhziOitS/giSFYpV63fWqFS+jY
         Aypn7Ng4diVOeYo3CFPAhxUa08/IjtWRAlBsr9qWX2FF95tFr3JqO9moHRvRQNM3MAV1
         SVdtgdobAoQHjV565tWqsyZ1ZvuDClk7o7U6TASrEghFbOu7g3AZnm0dua7IZz8JD1YN
         bqHQ==
X-Gm-Message-State: APuU4Z/gwQSapaTFHqWmkBAO4r7HLjyH3JiV8k4KeEny9VXH2VovezYD
	/qiW2DLoCJN+J6l72ZlxYvZVpOyTXztFT5rutbfZ81eVA03AzjlTfhrrsbxI7ysbUHdlwbWu6Ry
	4IHUnP9rjzU7xWeTAmuUj7TU7vREeKNk0/iOvX39ZzA==
X-Gm-Gg: AZFdTZdsfdPoBR38HYxl8rQzvcK3Rr2h9p5NzRJxz0krTrglmKxkjX2uzs6xTaIajGk
	Td/80yyzFOCtDzpoZ5OZdkOYK6fNZr27IaRildee3dwXcl+lq8X65CoFy6y4oMxjCN3fm3dI242
	o86LlwEw8PkRqUjBYwzdkdukuESAWB3SOkiZKl5+vOhCFjEtME//OY/miDYMKEajX3hlxric9E2
	MawBzhE9kVli8BLEfQqTCN+zzKFR5SWFYReOatGAD3xvp62AOh+iZOVavpUtsP3367mVzy8JCVY
	7A7fvldFy+aVRRyhOH2OI/aLHmzlh8KQrzODNtq710a+SJrcci52wWJqg2LkQVTi9e/nXjZgYFm
	uAidZiiZMJA6ERK1IHOkvIvJMGFuBNcLGUJVG+AlJJwkZUOO77aohXZbH0EWBBc8s1iIYvUg=
X-Received: by 2002:a05:622a:314:b0:55d:8486:afe with SMTP id
 d75a77b69052e-55e7da7f294mr30212091cf.74.1796819348835; Wed, 09 Dec 2026
 04:29:08 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20260914-fuse-cache-no-ioctl-v1-1-70a05053ef0f@gmail.com>
In-Reply-To: <20260914-fuse-cache-no-ioctl-v1-1-70a05053ef0f@gmail.com>
From: Miklos Szeredi <miklos@szeredi.hu>
Date: Wed, 9 Dec 2026 13:28:57 +0100
X-Gm-Features: Aa3M54pIZFHNrG_se7k-jKFjvdv566O6tAZkC1WgidScz_14njZRf8syBOIyYsQ
Message-ID: <CAJfpeguunDYzrENrRKFQpMU8gN=5uat-F-YeQt+Y++RJEUmc8A@mail.gmail.com>
Subject: Re: [PATCH] fuse: Cache unsupported ioctl requests
To: Stanislav Kinsburskii <skinsburskii@gmail.com>
Cc: fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Robet Byrnes <byrnes@wildpumpkin.net>
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Sept 2026 at 20:37, Stanislav Kinsburskii
<skinsburskii@gmail.com> wrote:
>
> A server that does not implement FUSE_IOCTL returns -ENOSYS for each
> request. Cache this response on the connection and return -ENOTTY for
> subsequent ioctl requests without contacting the server.
>
> Only cache request-level -ENOSYS. Errors in fuse_ioctl_out.result apply
> to individual commands and must not disable ioctl support for the
> connection.

Regression if server returns ENOSYS on some ioctl cmd but success on
other. This needs to be mentioned in the patch header.

I think we should take that small risk and revert if a regression is reported.

Applied, thanks.


Miklos
