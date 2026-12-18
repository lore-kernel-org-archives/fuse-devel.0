Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797605524;
	b=g1br3KObRWTr0mZt6NcFpf5F/HDtNcfUYsy/QrWepY7WAeGVgIxQgys3v/j5oNUkf2Wu
	 4Hho74k9sfOxUkixxG83e7zQ0I7YXT8NCztka9VnGs5tKwszkpZHTa6cI07zkOj7M8VSV
	 YLepy6V95LNXkk/gSbojkcQEyiPbZ9zutJjSuw+Te0+3GKx9E47eIkjjclWmamaTBL5oL
	 PAGqUQaDTYuyJgzySxspH72aO+MubAcjSwawj/YFyDByXVq2jjN681MoydeaHul10IT0T
	 7Zy4fvKOJLC1Bf6Jxefke3zMthsldxgVy/IjV2isWW+I9/O8KJt33T0vtHH6ZxriVTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=w9ZrCcoNzuDZ/oTxgz86SoA87eUm+O3clTE2cimVJHw=;
	b=TAsx9bKIKim0iB9+lMcuFZt2xDQVX+klUdZSB6GIli4BJVDN60gxeV1lxRv9hELWpUnN
	 pPO6jYyVvL+lGM3DXxUvSZuMJUlITch7VidsXzcl0h4yRhBGxb6xHT+LFF/qS/Gvy81jI
	 NB15a7mUMKtFgAkmuSdtMqLt9tFi+ZdMBwyhuB0pGLcoXdsoKfAAQ8W0q5nFAkeYVDit+
	 awXGI8clOOddHdPKEpkCkIusNYH0pIgfTGWY2uNlJmoAdJBs4dT427fTXmVnkBWHwlvZI
	 V7O2s844gVfM7VbeSqybr/g0kmJ+a+t906sFO7w6GJUIvO++K5mMTaSSq6n210R91Fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szeredi.hu;
	spf=pass smtp.mailfrom=szeredi.hu;
	dkim=pass header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=Y6djpemd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D42606A32E
	for <fuse-devel@lists.linux.dev>; Fri, 18 Dec 2026 14:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5D42606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=Y6djpemd
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5361e313e63so20382551cf.3
        for <fuse-devel@lists.linux.dev>; Fri, 18 Dec 2026 06:52:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797605522; cv=none;
        d=google.com; s=arc-20260327;
        b=RU48H/yQC7Lvr5QF3MzAZF6nFMEdHh4dv72VmQlDVzITPTOPycE6Sgu0zrgR/R+Myr
         Z6EWujm0YPwewfEuDoOL2/RZ+4ZonoLgM4RnsZLARSLlcaLqRsMQKffm0dVjmQuZ0ErR
         9bP7Ut/QayfY3guF29gc9+xw7yWvD08Lkzvjnd7mcdhQBt3ta/Uq3SbtFfC61vgaeb1D
         Pl0cbgzWkSnFkupj7wZfiSZqBf2BLnkAzc9gsOI86qxZNKOcVcTxvjS5C5Qat3r1MVKg
         TrVar74RIw3VX6MYz01dwQmknLTkPNzahuBya0m/LoW8ZpyHwgkhuDqtRRtSySP6VDxP
         VpNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=w9ZrCcoNzuDZ/oTxgz86SoA87eUm+O3clTE2cimVJHw=;
        fh=rDpucCsTX4CCx0LtljPpikvm6jZkJQG+XyS37cma3Qk=;
        b=CYqiFvITpII2l88vNkJS9TatP2pqFk70BhGCL8NQYhBXostVEg2ALO9XKBFWr6+cOB
         eiJtxkysLKMtWGeP2IEsiwgXIqWYMH+Fo8xnVffgVODSMoWo1FjDOwMPY77veOpWw2RB
         9bMq3O8yuhNQZOrbqmSy0oYCKopEnx2zGlASSzA85o5KwxaFMGWkPtf3TX/cL4cENGxh
         TqGzDcKOiq9yWHULd69wrg/a61eELRZO1xnMajIU27b+c5c6VL618jqNwFkUQ43GKlW+
         2wF/wIklZ0whBBZgh/3YfZz7ftqFuG+RHk4Ox4XH3ZQjkFtzso8HADuqN2NfEpAZLOS+
         7GQQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1797605522; x=1798210322; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w9ZrCcoNzuDZ/oTxgz86SoA87eUm+O3clTE2cimVJHw=;
        b=Y6djpemdbDLsNnLFyLbYPYuEmZ0N+r76zGdynL+wW5iktp93TvHz74qhpWkaRG6hXh
         9Mvnh+gb/kM/kJL+VyJdus+3ramoHUhYKjqsvNhpotIXrze+1oV9yUa0TX/kJ8CKDEUp
         U9uBRsDW8sKi7jOcIhjbFWlXlZMkFPb4ifCFE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605522; x=1798210322;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=w9ZrCcoNzuDZ/oTxgz86SoA87eUm+O3clTE2cimVJHw=;
        b=vv5Z9Y/M1Zdul8ux4LTyB/37J/C/+EUNFLD7SiVFRGArhioNN7HD9dhN5PiYiupMIj
         U5Jwb0rKC2Va33eRDQ+wfLRrO/kbfXkiC8LQhwuLPTHfAGWx9A65lawIgzBW4CpFYx4P
         /xEhES/s1qEift9UDDeeoM+hqsbtf2lh5GjsjnqLDu2urFHHapY/6F8/0sQkk+NvyAv8
         K6/x/w2PnO9fivr9W6XDLJeV2yBoB4CMuC/eB+LeTUAlsb7I7sKCQHderzSZAOqH3pgA
         3uKdK8HcREW+RtfNRi6g4mTHAS9KSPedNQWgPPkVOmtXO+3+U4hb446hcVzkwbwt4pOQ
         kwXg==
X-Gm-Message-State: AB4q+uHhS3WA1zjkVh4GBJz7Qf0bkrPaYj8heAdNqeTxiUt6+EPR7Gsr
	gkzzKwW4DTfR7Q924AWS48XCYt+ho18Z1vQCTAvD2NGpECmsx3/jZ0n4E1GedmD74yYogKs04iC
	qDGmizi/ZiAHVFtOCk0qNI118f8YaJwWVA6QQOm0Ujw==
X-Gm-Gg: AZFdTZdHUJU0xGGOGwUbWS9iB4NF6XmoEcTvVNtPdSzr/zzQEwdiVbZhWR41Gl0uxl6
	n/4NZ40B68XEIlmr92lpPef7Qn6jqqKgpjI6K3jM7ZgZ1PjaesxnVrRnX5s1ZrCUKe116JpajfB
	+PVIyQQA6BhaEt2LxIVXBEm9YN5XwEj+gk8+IBeROTDWY84OFVjx6fIXtTdjYs2PGdhCC6V8UY2
	QuTpsNTB2qLvNYbGoDxYNU19zOkjgDkpN5i161eh1aXF88yNMumCrs0kDpAAVcagzxXQKVryYid
	vzS1JrqMMyx+pEKLRm9evpaXvbeWq7zSqAUHUyysGBg7/Ypai2xXuf2MdxCOB2GQSOSdmcn3tgw
	d9x7rs2D8WCSiTdjzhJ+U7tCRK9Qp8YSOdq3cSc9MKvNQZBvroQHpluzP1SL9pZojgA4qR1KoZT
	WfAmMETH6RfxMp
X-Received: by 2002:a05:622a:1ba0:b0:560:1f7b:71cd with SMTP id
 d75a77b69052e-5605d04e331mr37865421cf.72.1797605522545; Fri, 18 Dec 2026
 06:52:02 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAJfpegs3VUTFMsARxOWCpoD2+RZjL9=SNerKnLCCkPBod5D9-g@mail.gmail.com>
 <20261218032302.1339779-1-jamz@amazon.com>
In-Reply-To: <20261218032302.1339779-1-jamz@amazon.com>
From: Miklos Szeredi <miklos@szeredi.hu>
Date: Fri, 18 Dec 2026 15:51:51 +0100
X-Gm-Features: Aa3M54pagJTBqF_OkAgYzQVZ3SnVmCy6H2hnYxwMjzt64kLCw9Nm4UP1k2u25oE
Message-ID: <CAJfpegsJ8K3K+czATVS_N-tRm=o4CCTyCpO2bJEAdk-0veVdLg@mail.gmail.com>
Subject: Re: [PATCH v9 0/3] fuse: atomic open
To: Jimmy Zuber <jamz@amazon.com>
Cc: fuse-devel@lists.linux.dev, linux-kselftest@vger.kernel.org, 
	Shuah Khan <shuah@kernel.org>, Bernd Schubert <bernd@bsbernd.com>, Jim Harris <jiharris@nvidia.com>, 
	Horst Birthelmer <horst@birthelmer.de>, Luis Henriques <luis@igalia.com>, NeilBrown <neil@brown.name>, 
	Joanne Koong <joannelkoong@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 04:23, Jimmy Zuber <jamz@amazon.com> wrote:

> - Uncached open+close, 1 thread: 511 -> 616 ops/s, median latency
>   1.94 -> 1.59 ms.
> - Uncached open+close, 16 threads: 5598 -> 7089 ops/s, median latency
>   2.69 -> 1.89 ms.
> - O_CREAT open of an existing file, 16 threads: 5783 -> 8477 ops/s,
>   median latency 2.68 -> 1.76 ms.
> - O_CREAT|O_EXCL create, 1 thread: 168 -> 207 ops/s, median latency
>   5.81 -> 4.57 ms.

Applied with some updates that were missed during the 7.4 cycle.
Pushed to fuse.git#for-next.

Thanks,
Miklos
