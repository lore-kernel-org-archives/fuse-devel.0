Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796647290;
	b=s7EZxtGg+Cqzdh3i2wd+FhoMVHimYsMTa0H5XkMxo2Z0dOSrgMjMdalbdN1P+d9iVPYV
	 ysJRHhZLr/FnISUG2A9fe3Qp3TFfDSZ5z7BqNHX24SXstXvkc2dehvz4Zo3N4ywKkIk/8
	 lzFPuktJwXuZbvuEqlA+STbViZwoLxNsxh30jiOn4zyBPfq8tbuIqEDtYUMCMo0D/dQ0Q
	 4IqoU8SIfnzvHP3dTPdkX2EuqcUV8MIr/BjlLWatY73NS/WG5/iAcfzQ9+lpgPhvwHxQg
	 daz8jOYbQCltoWue42/zxwjwSuO/TVsAtg9a2mOcjja+BJFwqJkDCz1CW8XaLvflNXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Dppf6rhfhEPdWZbqD/Ev89W87ODKSPhv6iAtJUgIdqU=;
	b=mXQNfO/CYQyFZIIVd57zSvrcSA5BS4LE/zmyfkcgVHsJORuyUWgzRmhbKxGfSMDuLMQH
	 n1/BtkvY3u4Bi2clhtsvpj7MzWtoHOGIeDimDOamNvGFJ6oNYbVvzJoMv9eDp83yVpa7g
	 EZAP7bpl7XHQZq4rpgGyAWSThUcay7cAR/EU8HAoIMwIReIKY3BIjSvdGYVQb9+Xv6hQp
	 PcUnELOlTgfGdy0laOd86MnGY125J6nFNqJ7GzBwodlOBMbzdnLEOfkJY2G8aigboswA4
	 vTPmBsMBpugVZ9TrtYXKSE6BipMGDRH1RjB2upRfgwEVhB3Duz5knodkVZqVo+bXoiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szeredi.hu;
	spf=pass smtp.mailfrom=szeredi.hu;
	dkim=pass header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=ed9Q6U81;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9299606A322
	for <fuse-devel@lists.linux.dev>; Mon,  7 Dec 2026 12:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9299606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=ed9Q6U81
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-921d59aa5d2so25149386d6.0
        for <fuse-devel@lists.linux.dev>; Mon, 07 Dec 2026 04:41:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796647288; cv=none;
        d=google.com; s=arc-20260327;
        b=eGtu0cXD1XccNNpnZSz9U7TINc2hR718OIdSAFc8zNwtx2pg8Lsi2CmJ9RAS9glDnN
         UhSHp6nTu0r2eN7wX5kembCml1g+lGKE6nATkLeZRPPx+/MDFfLOmuOPhzPe0GSrUUaa
         jP1Na4BjbIVZzSTzrDfe0BP/zS0CDMAC2Y8iTV0drwLwt4lGTtWRgAQxL0fu4WXjzoON
         uxnvAeMkulpUpbwSl2S8SosHayi9ebWUD/49zkHyIES6H1QaETZ//c2izHntolH13nhA
         RF6rmH3QE8+zaxQwC7/+C9fCJqZ9xKSYNOL7uCneW4tamm+awd6yF3sUrLNHIO+0rJZU
         BolA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Dppf6rhfhEPdWZbqD/Ev89W87ODKSPhv6iAtJUgIdqU=;
        fh=yPmXk6s3OBU0Jopplv0MR1S9YH1QeHmRDynuDQGfCwE=;
        b=Nz0bHgFLiXDWMKz2qj9a/GNki2z7yaLl9tLFzYGh6zFvyG4GzqOoKOsASqP/AuleqK
         sLk9qyTkX6i9IeMmhsFifMAHLzDCJmolN19sTLXYHmkoJeshkRiGyW53csRmtwTnZP4W
         UAmXChh8xHMv8fpWzeLRLJs3mxyTZNEQhNv7I8G87woezDj+lkWDnyGfFKGXvGs4YML2
         thDpPLxYett2Mpwua/sVeconMwuy8Go2Dz9TIT6FRkfe/d/FTDk4Aets1nzWBi47OQmY
         bBG73/Env3SQ7i4utlOZp4CpSfEBd4QgqG5rAdQE/Pbz9DdwFmqJY/8xRPJHAdEdOaBS
         sOdQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1796647288; x=1797252088; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dppf6rhfhEPdWZbqD/Ev89W87ODKSPhv6iAtJUgIdqU=;
        b=ed9Q6U81fxu98Up/UjHbHu/oWJO4YnXOkXrMIuWcmz7sIfpuQ44myoGYsqWPO/qw1A
         zYiiCT1WM5Ffzc8B0PVC0GExq+BSaDXi4uk3hnMuO59UW4ILmTOX4Q+rA+2C+L0uLSX1
         Efnlz89F1gP2r67kDUacjVa5+bTBiMtfKvfKY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647288; x=1797252088;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Dppf6rhfhEPdWZbqD/Ev89W87ODKSPhv6iAtJUgIdqU=;
        b=tAJ9lJUXjGOhEpBhO1XPN5+Z0+mToY3oxwmhrJo3b0m8WDZe95b/dXea/oT+eB8skR
         SEw9BqAOCPcfOQre5BGa19/VK8l3puxCV8dra1FmSXDcGzPGQTGcB4QnLfFVpp4X/Z2g
         z8H7YAvefXELxRnuhizFOtVVWOm1CoOGMDJbfZCrHpXRBih4x7z/6M4nT7+JO8EmV4bW
         efiA0fdwAC1oPHnCr5yxUHTxGYJBf6UX6cgajfbxhnJvK2qHKgrROn0G/NV20iRMah6O
         OuDkNgH1wIB9RUH1i2qg7ICsV9xtOQYKqfz2tMnm2qhwZ/VJExQ9n8RzkpqND6ZW1Vuv
         httA==
X-Forwarded-Encrypted: i=1; AL+hErEBpcrEDw5UQvpkqj+Tcb+b5KPtziCm7DHGk1eJXJgZups6tOQIlVuvHDOie0Chi9nivL/1UHO6f+SV@lists.linux.dev
X-Gm-Message-State: AB4q+uGG1ieIV5LZN9IKTkmlUpgvxj6ZOEtSc1mgeTJ7pF27AfdlwRBD
	j/e8HSHhJuQn5SjIeJ0JjCgeovNywVh81r4Zf7ByGRBtvWb4PxPflOUSG/CAMf2YM6yZmPvp4+j
	SGPOnlsO1+SMbyWe5P7SgI90ckljO1yAbqldjLygsYA==
X-Gm-Gg: AZFdTZcHZwL88EiywNOzbFmv/drlzGeE2b25WyC4o7Ul9UNW9jo4GEnOLfcSQr421Tw
	/Mtw4eVAfNnfDOmtWS2G/kPeFm+F0Y8RJrf+yPTarbCFkvuOZ3gPP+/8fMyLl0TLsEWNNNNXtq+
	wBO+aFDKu3yRLKS4LHn2O1T/L8AfRSi7PxhnI0i3AZt6a19Q7Tw77qFkNeUF9NHx9jNbiWia207
	uYJ7Il8Dpb6dP6OLFib7Xxs5By7dYOa45cr0MEzOj9zIge4y5xJbzhs1PmtcHA4yLxGRSPhSy61
	9qKlt9Sk82UCeWl+2+NxMCEZoIfsRMsomLcpXWupIz6qYBQcPUCKi0WQn0d+HnHf7baqqQ99h3I
	55eqSLkTRt7E7WuESw1/a+FNbKQ26GJ6KNnUHn5nAeCkwTL7m43EFCKoch4NwrAsYn/Lq
X-Received: by 2002:a05:6214:85d0:20b0:922:1670:2f2f with SMTP id
 6a1803df08f44-92216702facmr41926876d6.55.1796647288461; Mon, 07 Dec 2026
 04:41:28 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207-work-fuse-userns_sysctl-v1-0-80c8613af5f9@kernel.org>
 <CAJfpegufBQJLKXgTMvU07jBxp8=KatmcYvF4uGWy-4kxTDOj6Q@mail.gmail.com> <20261207-nahaufnahme-dezent-lehrstellen-4bd38b141ad7@brauner>
In-Reply-To: <20261207-nahaufnahme-dezent-lehrstellen-4bd38b141ad7@brauner>
From: Miklos Szeredi <miklos@szeredi.hu>
Date: Mon, 7 Dec 2026 13:41:17 +0100
X-Gm-Features: Aa3M54oVr8fstAvyfDwCT8bgupfMhAz0mQTt78N35iM9dW5pJOfoKtCZ6AOwPjw
Message-ID: <CAJfpegtjqzujppWVbXUfGpCkYyuGO5_+EdD+-c7T54hO4G8rzw@mail.gmail.com>
Subject: Re: [PATCH 0/3] fuse: allow to refuse mounts from user namespaces
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, adrianvovk@gmail.com, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	Jeff Layton <jlayton@kernel.org>, Amir Goldstein <amir73il@gmail.com>, linux-doc@vger.kernel.org, 
	fuse-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Mon, 7 Dec 2026 at 13:25, Christian Brauner <brauner@kernel.org> wrote:

> The thing is that I'm simply not clear how we can keep up with the flood
> of FUSE based exploits against both the kernel and userspace. This isn't
> at all theoretical. "hangfs" is basically an exploit primitive now
> everywhere.

Understood.  I just think this is

 a) too big a hammer, admins will set this, then realize legit uses break

 b) achievable with existing tools, (LSM, if plain permissions are insufficient)

Thanks,
Miklos
