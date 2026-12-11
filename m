Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010306;
	b=IO2tE1f6b0+0m9Fh8DMVlYFPBl8jBFIXY2ooUbLR6EW1kiNXfDA4xcw9um+7y010MU7B
	 NLc7yIWRxkJcjdsSYxQD3+xPVTNLybyxz09w4rvlkuySYRYD2noBrqPttTXzlwJ0+5CZU
	 uiSeEaFnjBJWjcUVtVPZRBqpXEv1bnZCL+DaoPG4CusE2FNyMlHArH9qe4V0ncnxcp8aT
	 /C+Nr+7xUt++JOALB4P9QpiQ/GB1s16G8dpEWjYPNbfy519pLD7iYl7Fy+Y92a7+U760j
	 tEJ6nGC2dnFiYHMZqBXz3imo5TMpzyLKmylrF63V9wZhVOPHn8S0wL+idDyzXWQ690Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=nVwMhG7kdx4SqAf3LlF9eBhGx3E3BkcfI6dqQjVQWf4=;
	b=YU6vAvJJQDBIyVbCgQ7g29TZz6GPV4X58w5E6iTaCTrmH0fmFmTpEAyY6dAstr1zJQkH
	 wQn1qTWUlYknaxYt51sT5Cyj7YlW7GklV7BgjPH12w9Q68KovEghOyYY8FSm4GHgN+y+D
	 BvETIallm1uK8c6hOeoRcpAE7KFDp0vKGXoL93TKeEhZ5IuJNx0LycSyt1TeNZ2Af7Skh
	 bcMHGcDZhtd7uaWOugDee+SMSV3cHlGbRL4AwAmlqB5Vqy4xBmcVTkg8byml7M3y1mJxo
	 tohkn7jxzmhqUvy1IGsbQQWn9l1ztVzjMRmxli3WaVTQM9PeBJM9d2eWxgaPoHvM7vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=LuWetcVA;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BBA4606A31A
	for <fuse-devel@lists.linux.dev>; Fri, 11 Dec 2026 17:31:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BBA4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=LuWetcVA
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55e785b41fso41134666b.2
        for <fuse-devel@lists.linux.dev>; Fri, 11 Dec 2026 09:31:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797010304; x=1797615104; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nVwMhG7kdx4SqAf3LlF9eBhGx3E3BkcfI6dqQjVQWf4=;
        b=LuWetcVAoNR8tjlVO+vmsT4eZ4I1Cg2mIMQEOH2VNF3clUDFEeEwCOaHvIfWsCv5A7
         /8TVC3Dsjc3/WvM+x4rZLv+FlVw2CgdOrIgpfgqmTHn23oBBh/qRifw086BTLd1eU1lQ
         ktBB3cp8DdSzQ5EdsN+crEok4fkVn0Rkf9SW0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797010304; x=1797615104;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nVwMhG7kdx4SqAf3LlF9eBhGx3E3BkcfI6dqQjVQWf4=;
        b=PK6035fXslDTxDpaI1eOkIbczrWO96AUHeK9RkzEz16S6Di7HaclElrYCAvSFrc4UG
         pfLv2mYilFfhqwT+Gq44pVim9p4ckTd1lOclj/FMZihoi5XSmAPQro23PN31RuMTJpWB
         vldsahAr97N5RYEgqQybYlilJXiG9xYiX62E6ZrKK/wtVJHdecWDgLnpxsZPCEAXmEmQ
         7aYnwIdODz/csj9M7nd3H8baOHNJzTxssSByd6K8TADShkMYa26yLNHqJ2DpcHNkVwld
         w4CE/5VIm3ldbHSS1PnyOQLrE5zbKCdCScBatqYrLI7minZrfSrQefoWK1H9kQLc/KkV
         0nmA==
X-Gm-Message-State: AB4q+uEvw2hh/b1wR0npRVT4o17E0VX+idw2IFzkeu1QZoJ6uOxTwf/a
	q4wfarMkBgil475CkGbPr7S1xJPPJz6lQBAStKxHdAy32AKAVIFhGHS/UL65kDehmdDzHNgRVMi
	4LEP33tM=
X-Gm-Gg: AZFdTZf7PKOAl59koCbJNlFeYh4mpfWv5GJwgYW4VzQvxNnSv8caUB8/qnJT37S/+UI
	1AvLoiZcZNIpMfiRhRQzpAchYCAueJ9/lqhV1opoMagqKAqWxUIXzGWp+OAYKcxzBKSYCAsbbE9
	bhLE+tZj+ZLdpA20eA7wJiRo4cZlKRk6z3W+RxX0jqnycMk5A7MLJ8Q7qw3FTbPtnm/NoxBmqbF
	0pOIdaMHsyTCPg24+6//ZvhY7Z2FkS2kjewm2SntsBSFdPRo2gZKOTK2yeDCfiV5aijQlKosylq
	n+4albl0pEpW0b8PYnGLbfuV3OYaNetDm3LPI04fidTzN4CxvvadP46BuKOfzbaqexOaOkTI4t4
	1R+wPpiVpMN8NQ1M9DNQtYziU3BHZTIU71rLiVN+7gVAZ+Z4naH0+iZP0iSbs6JOfNVG8lCU1gh
	DcOs5SiYtBg4U7Wlv/HRwzascZ0BDB26BUAk03AkUE2rnkHdxwNEls+ctw0j9Joz89HpdELTbCv
	BuvJ+mvv/SxMVnMW/IqOnghX9V6jfp1nkxdls1jGb/fhVedhVehY9veN038mCW464fqUdLlQEv0
	8SkGAz719AKPlANDbukJfs8Yk/zw2YsF1fqpBjRab82aaFTcQyrn5vU8duWcP4CaKvJMALjQ41h
	lIIU=
X-Received: by 2002:a17:907:96a7:b0:c51:f967:649c with SMTP id a640c23a62f3a-c55d10e50d7mr235027266b.8.1797010303659;
        Fri, 11 Dec 2026 09:31:43 -0800 (PST)
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com. [209.85.208.41])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55de9b0265sm58971666b.2.2026.12.11.09.31.43
        for <fuse-devel@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 09:31:43 -0800 (PST)
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso1305124a12.3
        for <fuse-devel@lists.linux.dev>; Fri, 11 Dec 2026 09:31:43 -0800 (PST)
X-Received: by 2002:a05:6402:14:b0:6b7:bffa:6f24 with SMTP id
 4fb4d7f45d1cf-6c28671b9e8mr751783a12.0.1797010303095; Fri, 11 Dec 2026
 09:31:43 -0800 (PST)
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
In-Reply-To: <CAJfpeguQh+SULGR+6UxsTPmr2Q9R7HDjZS59xo8_0=e8mpj-UQ@mail.gmail.com>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 11 Dec 2026 09:31:25 -0800
X-Gmail-Original-Message-ID: <CAHk-=wh3-ok2GkVPZOawGtRme_TTUcLC0tKni0j76=X9yr55cw@mail.gmail.com>
X-Gm-Features: Aa3M54qc0ipBoEyzJzEwYUI8k060rA8aK_d1LH9TpsWSffeIQPWdmiY7fwy1_4U
Message-ID: <CAHk-=wh3-ok2GkVPZOawGtRme_TTUcLC0tKni0j76=X9yr55cw@mail.gmail.com>
Subject: Re: [GIT PULL] fuse fixes for 7.4-rc7
To: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>
Cc: fuse-devel <fuse-devel@lists.linux.dev>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026 at 08:38, Miklos Szeredi <miklos@szeredi.hu> wrote:
>
> Christian Brauner (2):
>       fuse: make readdir requests big enough for the largest dirent
>       selftests/fuse: test listing directories with long names

Side note: I think we should not accept insane path components like this at all.

Afaik, no actual real filesystem supports them anyway, do they?

No, we don't have a real system-wide path component size limit, but
maybe we should introduce one instead of just saying "PATH_MAX".

I think all normal filesystems effectively limit thins at 255 bytes -
and we technically do have a

   #define NAME_MAX 255

in <linux/limits.h>, although the VFS layer typically doesn't enforce it.

But that NAME_MAX means that *userspace* already often rejects larger names.

Let's start enforcing a real limit instead of doing things like this.
There is no upside in being silly and accepting garbage that isn't
realistic.

I've pulled this, but I don't see why we are bending over backwards
for "look, a bad user can do something that no real filesystem can".

Now, there's one subtle reason why we might accept more than 255
characters: Windows.

Apparently windows also has a 255 character limit, but when they did
their (completely broken garbage) UCS-2 thing, they made it be 255
UCS-2 characters.

That's not the same thing as 255 full unicode characters, but if you
translate it to a sane format (ie UTF-8), it can become 765 bytes.

Put another way: I think we at the VFS layer should limit path
components to that. And because 765 bytes is such an odd limit, let's
just make it be 1kB with the terminating zero byte.

Ok?

                Linus
