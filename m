Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796657887;
	b=TDpjeEm6tqufppjgFtmWMQe+sAXgTV2cIji9+7igu8hUVYNhkbiYakggabW0As6grnNK
	 OYSOZxnDKl3kaXU6LHTK1NugTzKhQHlswAB8cYSNZgjBZtfAGylXt4SUAJVcMiqUS6EG/
	 lljXZM11C3YDRbnAixq1Myldsxn5SANASelbyIobtu7mZIwBsu19E/SThXtvXgYWR5yoF
	 bY9aQAfRtq9RYl6Vs24W+siBsZf0Fgp6oROqSddUPpBwNLNqIHPeIvwlpD41t0vrfEDkF
	 u/7B5SsCwfF40VfK2yxK5Ub2Duo1KqTBKBVWJ1WK1RP/Emqv8Y0S1Kl8u2ee98YDA+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yFydI2z4fAS8bFZ1DKiKS1EsN3UEg8G67TvxVpwHS50=;
	b=q/6vEt7wU6pa0zvFUGIyAm92ew60gr74KGAsIhTICAD+gw6pePekxlB1G4c8nAaG/hNm
	 0DZ0rMiD8+22psNc4aZVmeTwt+QfDLSDUA/S4VVxxaF7OndegDMIJk6QaImHjPblh8wbm
	 miY1pp9m0RlGvPs0P2ZCKWzgIP1vnOordc/QFbD41uNmVaG3l64Q6j+i+gWROHHV2tPjE
	 y04OOANUWaXLpz+HvKYttxFuYBDRTwItcK3k+ax5hhaZerl1MLEN4QhvKJedXeCPFU8u2
	 4h873bMsdYLRE8fo5EDB/GFFKycD8eQ8RRv/+KfAUgg5J/hGVsaVwiLUh3Fx7Y5ck4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szeredi.hu;
	spf=pass smtp.mailfrom=szeredi.hu;
	dkim=pass header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=WZSFo+5S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3660606A321
	for <fuse-devel@lists.linux.dev>; Mon,  7 Dec 2026 15:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3660606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=WZSFo+5S
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-92134c4592dso39216076d6.0
        for <fuse-devel@lists.linux.dev>; Mon, 07 Dec 2026 07:38:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796657886; cv=none;
        d=google.com; s=arc-20260327;
        b=pkhWX+6OYcor9OeU7/jlDowEKRzcGgjtTYgzQ+px3vTX/4dls4tMNoy6njgOuZO55f
         S7U3rvYlKMTWS3IP2twp1yp3UR4sas363/1vffRJTnrBI37zmYhG9QTAT+q60mPUVp8U
         YxiCPkb7ddiVqk0LWvbTKtW+QV6HU3dIZwrlMD2ho2HP+Cg0gER/WKtyib0/kfFWJaHi
         B4mhMBD/Z+fpgMrnCMMZe/008edUVtSLQpAUMEu8efKhTIXeO7zVjbw4fyldjf2Deke0
         SvHW3xPesMW4a4CaWB/Q2qMhYH0fnD2xslAfD/9SgVI44L0DgrrY0BzN3bN3vGz3rh/G
         dIBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yFydI2z4fAS8bFZ1DKiKS1EsN3UEg8G67TvxVpwHS50=;
        fh=LmRRAmGHFn1B0wfjxSs4F3POnkH6pZk522w2dyab2x4=;
        b=G08emQpiqPQsUDZ5rKkSTY/OAfE44AmMAHto/xr0mpdIQMAlvLPmBuDRQ75HS4RP7B
         BTePz98ZQNtIG70p+PBI/eZXEwRd2lNFjvzMF1ZQLJL6yUF8WuAn8fdotsqyuCPlC9Ew
         cS006lyHAh+MyzmqUN4Lnr8EwEFC7DCGLDe2gzODzH/AlU46Iyex5Za8zUowilNosD1Z
         gRFnbYbkLavkCtTVwKF+u3sNweuMmTolS5sCEdwM+MS8gREF4d95QEiKlFE3hNE+YeJY
         KM3tczyitNdvt/kZ6hEWoY1BMlby1Gtv1Oy+ear3YS1fl5+j28fH09hsXyzeqir6ujDK
         8jaw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1796657886; x=1797262686; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yFydI2z4fAS8bFZ1DKiKS1EsN3UEg8G67TvxVpwHS50=;
        b=WZSFo+5Sh/mKGjFH1MjTBpOrVKFVuzUvCexRoNup44SOh2/viRQ88elt4sv3kqLW6Z
         Wh6nJap5jhHtPxvw7YiQ5uRv2yxTK0DVBgyfP0CKzx6uJDKdRDOCOxmnim3hAYwNhEX7
         LAkGzPxsyauZMGMZfAsgrjJSU4oTXHcIDZs+U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657886; x=1797262686;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yFydI2z4fAS8bFZ1DKiKS1EsN3UEg8G67TvxVpwHS50=;
        b=r4OqzEHEPKO5hjctzvljthJs5x0R2m7cPixOrIvneG96z+hGQ6pc0kMiwRvHpE7GhS
         6CuwJMoz0uH4p+nEDaFLUVKZyefecjJuB+NHTs4ovfFDZCVR6lKeu0ReHewdvbXV9Kr9
         nqMHD7Eh+F6PdxifKjD8rPOihfxCR8wgbDnPCahR/Uab4ZIB0Qm+dXhucnVkD4PKuaXv
         e0jMht0bM1BUdDAP7i/0QyxqD7pgB9txIBIrzmhvsoffLLtEtu7/rJR00GlA5t5hLosx
         OdxJgq8de+FI7xFq9rbtQVhu3tDdiUifSOyO4Vm5sXDuR9GibbGJrgPnlP8OFQ8QuRmU
         9PoA==
X-Forwarded-Encrypted: i=1; AL+hErF6uf1Zy60/Cfz1JbINx36XaOFvczC8Yoy6bhARXqLSPU+yxUfjgJVfmDEYs+akUN/5hO8sa0RC2z7I@lists.linux.dev
X-Gm-Message-State: AB4q+uFI4ceFIZGMapPYe0MeVmjRQHlqlFezXs4dVtYBtwGdxVhWzpDG
	EGFLPVfyMRHmD/GHUEISXZneNaG4cvGBs0ffwgtjMjgWZIql1Lqyy2kwvIb2NJYkDSbnsRAbRUt
	u0auN2/nGWTgjI1Lu98S3HE/ZkgHx/zeqm7po6WYipg==
X-Gm-Gg: AZFdTZehSS2/nlqG9rPl37Q4h5Auv+ykBKKejbmG2jhoHwYd8TaZ7989EC+xCXKbUtD
	EoZwR7kE1+iBbQLExDNFSe1Qxo5FAYZnI1OSRY513fNlcoKO0o7plr446po3xIwIpLfqq/wyhj3
	Ep6Wphlrmrz8VlvqojsVmYfHBJ9LHSrrKpKQbqeyOIBSfGBYmGiR1E5f8s5xaBkw3nfXXZWg0oC
	QpaAVgNmMPRA4hFM8bC8XGlmb/sHJ+FnKi+RvGYiqwJ8jFR1b3VdZemMYqWWUE8HjwV0MBjPS7q
	ZvJqxDtokfvBhwQKllLmfjBABPVbn+KR2Uv7XUft1IKK+OTYGApQfluXltZ85AdxyLh0VP/ukap
	N5HlwPERh7L1KbbMb8aKzK6tmREHTtjkzAlK2KlHloXD4F5b5LwV0KbhQTyIHH59TCUqZ
X-Received: by 2002:a05:6214:838e:10b0:923:adc4:d0e8 with SMTP id
 6a1803df08f44-923adc4d19bmr14305066d6.50.1796657885568; Mon, 07 Dec 2026
 07:38:05 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203175501.288404-1-amir73il@gmail.com>
In-Reply-To: <20261203175501.288404-1-amir73il@gmail.com>
From: Miklos Szeredi <miklos@szeredi.hu>
Date: Mon, 7 Dec 2026 16:37:54 +0100
X-Gm-Features: Aa3M54qF663Mm8QF7zv4ndMLk1zQyiBdt1cSBaKV87JWDVN3wdaSyOJJOn845BQ
Message-ID: <CAJfpegtMmYq8Tn1XLOkQwRXJf0HFW9FfK=iAbWd7s2gCKK_FsQ@mail.gmail.com>
Subject: Re: [PATCH] fuse: refuse kernel-internal files as passthrough backing files
To: Amir Goldstein <amir73il@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>, fuse-devel@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, Lorenzo Stoakes <ljs@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Dominik Maier <dmnk@google.com>
Content-Type: text/plain; charset="UTF-8"

On Thu, 3 Dec 2026 at 18:55, Amir Goldstein <amir73il@gmail.com> wrote:
>
> The fuse server can register a regular file on a filesystem that only the
> kernel mounts, such as a memfd, as a backing file. Such files were never
> meant to be passthrough backing files, and some come with semantics of
> their own, such as memfd seals, which passthrough does not respect.
>
> Refuse files on filesystems mounted with SB_KERNMOUNT, as is done for
> files on pseudo filesystems.
>
> A fuse server that wants to keep the data of its backing files in memory
> can create them with O_TMPFILE on a tmpfs that it mounts. Such files
> cannot be sealed.

Applied, thanks.

Miklos
