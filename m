Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796036757;
	b=erG2SNYsqsTM0hHSI2sd9jHDQpmWEAnUSTQ68BVmk18/N9j800frFKIpoNTgSUFS575s
	 Fe5P1XppKgTPyUIghkauGONen5t5lI6FCCBvhDpBshZcTziDyuRiqQYWSZnE0lPo75D4R
	 FXpx3rrvv/FXeLPwpF0uGKdPTihys/Fm5RxQ+6kninsCBblldugoPXtVIHnvnrRNP5BcQ
	 CgXTeWD6isrhcbzeNiob5QjgTuqBdMDvmaDY8d0DG30x+yqbFcFMLK3bxAI6bpWd61t1b
	 VVHjxNpsKE2SgZI6bf3ht/uKg09NpqA9eIY2f8kFi5bkvVy7c+l8JZTH/jNkMZCa57Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gTDXehxrN7Tidcwpa6+eeukbc76ReKzteg4yRJFw7ZQ=;
	b=fAniZL99tr7X8MJJA2rH8lU7chiu2q7DZOivsL0RQo7SSljsLdJYeWhDUo141JZLo1y9
	 DpmSeCXlwlIACVN7ZQ7DRXmxOw6Hqh8WMc5KoNz7/53OA7LuEgjK905RSPEQ8yG5hAmuN
	 rje4JxbVbmN/2S+wvMZTlmk3BQtGKRtHr1uHPrGmpso1B+UcP1VavTy12Zh1ILPVjazJt
	 AcgEIum4NZGSYxhv9ykK0WUIIcVFtiZTc1oVY4LwP7rta36QrdCq1coNnwyj0BBOjMj/D
	 P3VgwDXpOMFot1iKAIiLjcuVEI6kSyPUFWJb0WukrR59Cp6nva9/lTwQPiT+2a3UcKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ypa812bx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEDDE606A334
	for <fuse-devel@lists.linux.dev>; Mon, 30 Nov 2026 11:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEDDE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ypa812bx
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b8a52db5f9so12440874a12.3
        for <fuse-devel@lists.linux.dev>; Mon, 30 Nov 2026 03:05:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796036755; cv=none;
        d=google.com; s=arc-20260327;
        b=SzIU6fT/HumoENsAw18cMezLiVBO2FwqeHeBtWHGKqCqAexVxEz2fUmPPVUGYsscy3
         UpdX0Aop+TwovjxzfrpM2jxFPYvKyk0zoSSK6Hjw6y9IZH+On6iSODQVkVLLSKOebUOm
         S9QlU4bjJuTZSjSWkVBi9wWBoKe8mfPWoCtntQPfmvP7a0e4LkA32nNtPJcM3oKFoB1m
         Fpc3t5T+U/A+KSq0VB0pDeKu0GsyUp1Zq4WLTIud08fN+Wy8rxMyTc7jekRNp4WaFnvO
         VyMU9TW8QcAUB5Ety5uTWCyTa6vh2tLQqTpz6E36QJ50ehwIoQiq+V4tnfpEapWP80zT
         wcpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gTDXehxrN7Tidcwpa6+eeukbc76ReKzteg4yRJFw7ZQ=;
        fh=bMjxGmGt0QB2x92t9Jy9GldNj1Ert+U4XXZJN5y7l30=;
        b=MieGgQSxBvd/uIbB1aVpp1pOxvCLlZnCaDFoEt1oSvXsD4S1OOClzqlWIX0+uUrM9I
         T0+yFH9LUjCdLVXM+ll3sWK8fQ0T+5xyRyX4KwUkIYaWzDuknnAhEPi57hP94ilIILOK
         ty0Rzo4kVNzd/UmhrRt3fxm6pyscSH3KR5ktdMQLaLw/ATzUZMKqqXf/u+WYkTrfKbt5
         ieDj2S2c2fq+PzHNM7H5MTD3Sreb8lWSoifb2NduAnAzTKexwh7Ih5qOqNgGH8Ddt8A+
         w9ZotpwcpwijnW0k5MtY2boEt5qzj7ebnWtpU+qWe4yNtHgy2FDyFAXcfygizLCAHRyz
         I54w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796036755; x=1796641555; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gTDXehxrN7Tidcwpa6+eeukbc76ReKzteg4yRJFw7ZQ=;
        b=ypa812bxAwIYN8rlED1XwXMQ5lhBfPjZ/hHtlKstM2KJtl7WNphWJCaAqVmg5YQqXC
         L+AVJvCzAOF6jDe0V/yevCAZ5fCFNst6QLlP2RNnr3ukr2SXh8w0ForarU3+h/5ug2Av
         K+qs1cFYkyWFb8KAPPmwwvfM5K7ee/NhTZT5MvBlrNAMqkr8nvO4o2NQowZva0mis6E3
         UWC495u1mzmXIm4nZ5XgXZeZW2vi1Q3eAFqggHA0Nxs3wOdK2sez6WXxcLwOAeFimp98
         XdYA49ng+1iSQKqI4kFV86PIEUrHzMulYAxP1rgeuCMokDEaRTKruloa0sOcUJ25YCH0
         TJAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036755; x=1796641555;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gTDXehxrN7Tidcwpa6+eeukbc76ReKzteg4yRJFw7ZQ=;
        b=bJovISL3QFhXLV1xiwFv8ulMzpFEuCGQq/7JXrKv8kPSPI1tj84re2POaLXTtGljmt
         N8XKPipEPPudzKre3t/ju+xDR46Y56irhNBc7Wwrxy1CPzXrNUDJ2FNyWbNEXPNl7aUm
         vNrDps8felRE+kVMqn1XXv3yP124hOx6YjnWenEUIOqhXM9P4cEAkacXWlxp1Q5xzuOY
         afjYylWUJZPmUuWWPgHcLPKjK13AltHO6xlpFCIcJoKzK4c9wfjsQvADqw+1eCzYaABI
         rfIupjm1WcVIIxoeFQxEwNxzSIDroHKL+8ooEr23nH2mQhptt95edHc5xXvMiYVK31Q2
         5NlQ==
X-Forwarded-Encrypted: i=1; AL+hErEniIt7F/rFiwMIiKN0EoiJgf1rghczWukv5RDfYHgUli0uVyGuBazfDYNdzj2v/AH5Q8Y4liwdUCQo@lists.linux.dev
X-Gm-Message-State: APuU4Z89uS0EUQIjpS8Nnr82WEitxVaYMcQljSXoEcnNCvzzV7BzGBfw
	zuOIpymB4gzNwAectLEkg44j4Oi6t3IGvctxFCKZ8yOr+3aLORNlzjKW73rszeunnLAUt1ExCYl
	aJ1VFL8gO5ipRCMp2pJKihlnC8knMdvQ=
X-Gm-Gg: AZFdTZedJjlgR0oXkid///+5J7W1k2z4kzLCeexAJRDIFKq8oYEkYh4LYHTIvsBgDFj
	AjJynugh2HRzL4PlUwrMzAT2oZ3KDixAB/G9YtRwAsTXRemmdkua1k2eIFc5fK3II9sJMB0m4Lj
	ZkCtQtYo7NEt0HO2wzywlzoe5lrkFmfodOm2ZMdvccCSIYCSB830fzY9EOeOSb2Kb+SfrQm/fnw
	zf+VsGguQZ9jkYhXNo0Y4NxA9VB8LxpRXhwcGcwJkvjMw2NnlEQEonMxxGQK/7gfr9jASeudcHq
	XShtqrVIwZli4OSp8GKYCRlJ7K187GpC9z5t56HdYtyAZ2rm7manxho7w/cwJ5p+9caOl5SkHtR
	KvlHHYcdjYtvlbfE0WguHzQpdXOBwVXyvZhcvWaI0cbiSP1ABGlcDpfZABvPjwAeGSQFoIg==
X-Received: by 2002:a05:6402:3553:b0:6bb:2049:ca92 with SMTP id
 4fb4d7f45d1cf-6bb2049ce80mr13584995a12.18.1796036754765; Mon, 30 Nov 2026
 03:05:54 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130082634.2750846-1-rw@kernel.org> <20261130082634.2750846-3-rw@kernel.org>
In-Reply-To: <20261130082634.2750846-3-rw@kernel.org>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 30 Nov 2026 12:05:42 +0100
X-Gm-Features: Aa3M54oRZEsPaJYYq8glMcjXSoZ_73gLNnka3EQNthtE0nuUtWTzzJS06xf1QbQ
Message-ID: <CAOQ4uxg_9wvd0KqX=DTUXs2Ky1500TY_YZ6YhrSbg8_9qZZ-nQ@mail.gmail.com>
Subject: Re: [PATCH 02/10] fuse: Add a public header for users outside of fs/fuse/
To: "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>
Cc: linux-mtd@lists.infradead.org, fuse-devel@lists.linux.dev, 
	netdev@vger.kernel.org, horms@kernel.org, pabeni@redhat.com, kuba@kernel.org, 
	edumazet@google.com, davem@davemloft.net, miklos@szeredi.hu, vigneshr@ti.com, 
	miquel.raynal@bootlin.com, david.oberhollenzer@sigma-star.at, 
	upstream+linux@sigma-star.at, Richard Weinberger <richard@nod.at>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 9:26=E2=80=AFAM Richard Weinberger (sigma star gmbh=
)
<rw@kernel.org> wrote:
>
> From: Richard Weinberger <richard@nod.at>
>
> A driver which implements a userspace backed device on top of the FUSE
> transport does not have to live in fs/fuse/. So far such a driver would
> need fuse_i.h, and with it every internal data structure of FUSE.
>
> Add <net/fuse.h> and move the bare minimum to it: the request arguments

Why net/fuse.h? Why not linux/fuse.h? or linux/fuse_types.h?

Thanks,
Amir.
