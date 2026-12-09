Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796832679;
	b=NwSCxd00XuT4YpbeKQHemYBHNSRACoau0Q3Ih1GWr0fdBfS4d0S/fLV+dfuch+Vv3kat
	 05OCD2lQtmjSo6Vc0lYXM5nVYbo6k1fCjdT+W9H5VuKTxnzX4SvEQNfXHkSbkJeN7gWQj
	 RK1GRsakITyOS6qy/h4xi7v6dZFv0QNUY4kc+x04rwXNcMHVZvjrErW+SlSlyPnDOWdsq
	 cK8VneRMN+6/8SH2D3mbHvX9e7XDwQNR5Wq/53uVrofL70BJcG+p5td7ZMZo0AJS3Hg2g
	 qKgsWBjvOMeD+A8uXGLPEQoGtXP6r4xHAPirQjLGnxeeni8mM+04xbwDQOD83sS3U2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=ulZ6x2BHO/Oe21oEPBznhJDnGfWkWAeIc1W2mQpfQLU=;
	b=HsAAG5stoyevt/2JaoO0c6fhhGZZ67JXsjwT1oE7FwTv/9yI5DkcmzBLPKdP4Gwlzlrl
	 UOLkCxWFnHnQN9Jsa0K5Kr/TL4u3ddOoXoN2HV+0sEa0TAX9B1Mkw2NUjOq38lJlqCgLH
	 UaonK7a/BRdYb+GXv9TSRlwV01zXi7BXekGM4BTdW13vRNLvb+AfPV+oc7sKcJ64HwTWr
	 /qhjJRnTxG/zEvbXLjROQSEN59WqtKNaTRAGewErcH7FlHSBSZsmpFGzi8AZYqzBuLoiw
	 PQ2BnLqm+pt8eiPNb26RKAQA2qIY6hbi+EC5/SOob7b3rkwy93Db9+0y26Pp8aUkzzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szeredi.hu;
	spf=pass smtp.mailfrom=szeredi.hu;
	dkim=pass header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=H89azCGO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A214606A31D
	for <fuse-devel@lists.linux.dev>; Wed,  9 Dec 2026 16:11:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A214606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=H89azCGO
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-53634b8328eso10016391cf.0
        for <fuse-devel@lists.linux.dev>; Wed, 09 Dec 2026 08:11:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796832677; cv=none;
        d=google.com; s=arc-20260327;
        b=MV3qiaoYSgR1XzGEtfPsZeSYvf2J058tOdsqHk+0ZcLUTSJp49x5PBEF8jnTN/J7VJ
         +fgfv6C4VPicBpVYuNrfxGCdrEcEMj4vV1K9n2UQn+DjSuLgFj8WHqkO3ODRJkxQ1UzK
         TTLgTJwnnhUMFfI7XMJn8um1b1jpuie7HbRKvM29+I8L1MDIsLeR9VjazxsIc6c458bU
         l4/W6YU0hlGPNrslCFl4qAlBRlwU/m9FwxbqXE6m+3NV6+c6u0VuNz/H8i3di8fH7Q8W
         iyGoGl95fAe/i5UZlKGj2/bMyJb/Vdybjs4VjNYPPLaUVy7J3G4QWhWdj8imZ2cbEw1Y
         GCxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ulZ6x2BHO/Oe21oEPBznhJDnGfWkWAeIc1W2mQpfQLU=;
        fh=rDpucCsTX4CCx0LtljPpikvm6jZkJQG+XyS37cma3Qk=;
        b=UQ7LMZHU/jPz03eiU278oX38VvSKEvSTqit7IIaA5FygyiwjPrRT7lcI8jwEc0RaCL
         OTlFm/F1e6UpinbS5gZhLQWcLApp4oX7MT9w3uNpe2e+YmeEZPKjKuV+/Hkqc2qGBfKF
         VKfZnBSpI/0qXJqU/Kj3fewoumXZA2aEm0ezs75sdQImMHm2YVdxB2oAdmllFn5F1Hou
         tbXzctvPlImJMoJ8BH46A2fntrJrdC/2uu5suW5AaV/cYzfHMnh5hBrBt++XhJRfMKog
         eRskmFRLpagiVgY1m0gfeN0uV+kbZNdFPkQC/0W+AOV6HXVc+mifPzXz5wgA9QQpwHBd
         JgYA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1796832677; x=1797437477; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ulZ6x2BHO/Oe21oEPBznhJDnGfWkWAeIc1W2mQpfQLU=;
        b=H89azCGORQ6wm2f1FoXe9cIONsL/OitSobZJmAHeGX+YsjIojFjIfmxLpPT5X9gAXK
         HXOkZXNt8mPiVwGUzX1EFyib5meLAO7bUwOj+BOhdz8Heg0j3Vt0snRU/fWWYddDX2LX
         0p2GfqwmdU7xyLXCAKsiG7NRTu3d8OrV6zPWE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832677; x=1797437477;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ulZ6x2BHO/Oe21oEPBznhJDnGfWkWAeIc1W2mQpfQLU=;
        b=WCGWSCLnRkqIf8+QHAggN9/y9dusGQWm5pcFW9raPhr5t0gWmaMLJtZ5+hpVLG9S5u
         yiHZgBn5KihtF83PDG3xz1nAT8txowXKcMVDlMPuwZux0SovHRvef0nEoCwasLoiUxGF
         TF6dY3pv+9ZIrBaSsRZj/uGLl7lGr4B5me48Ae1A7usOzBuWN5g1HjZeQNroqmlSkf0/
         IlmtyJk5dUqPIXGhSCV0ArQdYRgsbuWw8DZ8dgqlX8Mvbu5KccDJp8+z0LR633Qe0Qym
         NHmjxuceP+sZzqO6HYS0IXCf0xLBuCxaw5cj6TJioZyCjJZ1jXQUCtGIx/iF0AKECFI+
         j5GQ==
X-Gm-Message-State: APuU4Z8B87Lzjk6y3lds80zk2H3TX6g5AxiqbWoN3plSFxGVXXx0W12S
	Oqh9uKdyFjdMgOwt/+BK1XqpjWMOChzxZx2JHTufOGcJjbt97wgXK5NIlLsgT63HFatBu4tBo05
	nX4C5atSxeYfBr6DPzyf7rAfd2Ftael8sTA0zd1Jd2g==
X-Gm-Gg: AZFdTZcqjT3L5QSEWmDZvMCWS8DReFPlQsf52OCYyYihVLqmX40zctud7zFlBcpsDqh
	7lj+6p+yTol4AO2PndTGHSuXqaH0dFw+e78fnxDgFE7yqBNoYPyJV485Ajn5hHciUlWRlSN171q
	7MB8NGv+wU9yq8J6Ca9yOs4Y8M4G/pucObpvM+KjJU1woNcT2CF1eTMOV838ysxmC+uxDghCT0M
	R++slnT4UENf74pi6+T5Oz3H3GU0wKCi8mfci7BS5vBgXIws6XxOtlS03ZcrIMLwAMWDB4+d4l0
	gsP9E/HC85B+qn+bIrLlBWnR3Zd/jhs60Q0jYOOBdnsi8el6vKu6Y1Ws1utOP6aoO8M1oj6Hx8F
	pYC1RgwGeLDSPGJU0blsP7RIaclZOEUfBxSkUSRbsaG/NYnZ36nAGYiMmtz3DcuSKWnuG24bOLe
	Vqc3xu0Rlsc5UpzTv7jg==
X-Received: by 2002:a05:622a:164b:b0:55c:d707:5994 with SMTP id
 d75a77b69052e-55e7da5a083mr51447821cf.32.1796832677364; Wed, 09 Dec 2026
 08:11:17 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261121001608.996811-1-jamz@amazon.com> <20261209140718.726721-1-jamz@amazon.com>
In-Reply-To: <20261209140718.726721-1-jamz@amazon.com>
From: Miklos Szeredi <miklos@szeredi.hu>
Date: Wed, 9 Dec 2026 17:11:05 +0100
X-Gm-Features: Aa3M54ofIqf-Eal_afIvigw_sssHbpBK4dumn6zrHKk5BbsP496HKpGaluE2cWA
Message-ID: <CAJfpegs3VUTFMsARxOWCpoD2+RZjL9=SNerKnLCCkPBod5D9-g@mail.gmail.com>
Subject: Re: [PATCH v9 0/3] fuse: atomic open
To: Jimmy Zuber <jamz@amazon.com>
Cc: fuse-devel@lists.linux.dev, linux-kselftest@vger.kernel.org, 
	Shuah Khan <shuah@kernel.org>, Bernd Schubert <bernd@bsbernd.com>, Jim Harris <jiharris@nvidia.com>, 
	Horst Birthelmer <horst@birthelmer.de>, Luis Henriques <luis@igalia.com>, NeilBrown <neil@brown.name>, 
	Joanne Koong <joannelkoong@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Wed, 9 Dec 2026 at 15:07, Jimmy Zuber <jamz@amazon.com> wrote:
>
> Hi Miklos,
>
> Bernd has reviewed all three patches. Would you like me to post a
> rebased v10 with his feedback folded in? Let me know if there's anything
> I can do.

Will get to it.  Sorry for the delay.

Thanks,
Miklos
