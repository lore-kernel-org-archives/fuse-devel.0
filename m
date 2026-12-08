Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796771906;
	b=DvE1lda/ufW1msNQdlr/Qg9PDENoKNFgPYjACIQoJ0YWivEE22DgWSXDREZ5XSuYHu4J
	 vsj9U1pGyy/9NBOE7NHofVCKES1t81uKYoI5Oh5v54wFLbbQPq5UzROZCWX4vwyq/Oy2x
	 4UJlA7JCdCiKZqEV6IQFtZi4nHsfU+q0iivmUubMhTnDWZ3oM/bS5+9MqoaCCXyLOcaKB
	 DdrSlaqMTczYJNu0re452nvsO+M2WqKBXqy/SWaWeSWoOXvMC8lB49V8/eUwB1Z6L0Nvs
	 xowgdaPKuHwgn29tvzesEDdJ/4TCxGykSRTv7fmJkEmHYDzp24YbBmzXOzqQxBDLKCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=0h+Zez4NzbdhfZC5aaYAdXwbANk7YA7FyIaVnUzh32U=;
	b=k9ly0FXozeUqel1WFQMrwrmqOUnKq4QHX6DKymzY/jUIVDN2EI1OkWCGy7Aoim+SCIRz
	 yblHbm9LQp94ZCPBUGMy4AzQNSju5YiXO663w6iVSWn/V3JQtm0VZimUQ6ypCBfsypWeJ
	 iW2fPJYAr6ZvN6fpPKUPmLr/e0lwGHQFrB7fWGShuNcDJNjpz9e9EnSU5BxdYMyYXoUZE
	 2i6ZOgoWJ06ndtcLGc37FHHiCT+GkHhftlyoE1jGd5n9C8GEg+NxVFeH0Gq24yrcy0Y9c
	 JRrX7s32Om7OopjC5adkawUamG2pvrnKMKkeqaoUBba5JMn+zwAbhodMImA/+/ncb1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vmtUYc0a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC3E7606A333
	for <fuse-devel@lists.linux.dev>; Tue,  8 Dec 2026 23:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC3E7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vmtUYc0a
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67e722a6200so51097d50.0
        for <fuse-devel@lists.linux.dev>; Tue, 08 Dec 2026 15:18:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796771905; cv=none;
        d=google.com; s=arc-20260327;
        b=DyFkXXp2WUdhEFjcBh1WNG8B1zfoR2N5gJiRTXJ6DFu2wsU+1Kw9ChZ95NMGjgLSSV
         l3KY2pkCYqtR1zy2lpsRhANyKa+HjDS/lPc3WatTfgyZ0eZRou6mi41Y3I9Px8KaFFze
         S1tKqizOibWANqvGjM/1z0u7RGhEOQu0POMWUxLn3UqLeqJy6GGqBmjy8+tdBJEV2/0z
         2XDDeKhdVSrMOVK6xBMGzoR1/dzRGd9K9fOhiK1RtA2biJW1h8rKivmR4ktQYYUZF+xO
         bEgUClw61z4xp9b1xvvtezGQzBqGS9Vin0P/rNWZQx2CUGx6HFkl4WHYLRfKR9nXxWW4
         Fs5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=0h+Zez4NzbdhfZC5aaYAdXwbANk7YA7FyIaVnUzh32U=;
        fh=L5oRmHwyCZZlSyXCn//HVLuj2hmobGSZK8lZ7E8CdlY=;
        b=fD5rhRrpj/sch8/Sdc9LeHM2GquJTfcvnC/pij7CMGKPJWao4V5o6muO/F9wff58el
         CK175b50eVnbMOxqVrKBCfAXlyjmH2KkRIcJdTS83XQrSeC2+gOQDVu6gwh/mnPRaKNd
         m7o4NYCxvx4SkJ9dadjaOJHDyK1s5c+eTI5uWRWh22BCE+4dnBYLTI2cpe6cedkiJbmO
         bVugR/LdylzHM0a25mYmGYPY9tb8QhSjWKsyyXSd4IqCSh+42JFzuNdujBLxvJh9fA9l
         994LBMgo5G0hR/k7JML4BPtOQkx6dN1kwYA4N0lsIItfBOaSTw/wU0rKll5o60OhcDOE
         5F0g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796771905; x=1797376705; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0h+Zez4NzbdhfZC5aaYAdXwbANk7YA7FyIaVnUzh32U=;
        b=vmtUYc0aqLoR8dOVxFiXVQJTb3aPqPG9E368Yt5l665oX0mjjFaeBG9jOfMxJlFJGd
         sNjTABTwfprRweDOtbRygi8tZJzBLrXSE1rbxJ2ubLd+Ul26dJ1n+Yxyd1MMF4pSaIPU
         8OIscSwWTssvK4RUAr8C2rztVza7Yqhw3g1dkgBTpIT1i2UY0H9Ie2e7mWJ61qSwkf3M
         ItATbF+hBW8Hb5M8s7eNNcuIuty6wQ0o1ZA8209RtSxDbrnavponN2Ji5NndQOPXZqkJ
         a+AMzXOkgAeFJ/1mx0xEC0zjOzyCxL/SmE2gg0X6BiRRNxZghcsCthAZhr0BBcidLS0j
         NU9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771905; x=1797376705;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0h+Zez4NzbdhfZC5aaYAdXwbANk7YA7FyIaVnUzh32U=;
        b=n+bilEtbKvWOHToIB1ULKIBoNUOdJMZhYxFM3QziX5zBMCXBOfe5SNtgBY2XtD4AvT
         ORrm5z0RLnOVDjecjq7H39sIJDxl2CuKa6ePhRVVbcZbjPY/ftHAJabjjPl8XKc2Zugq
         wB7Em6FbZ+ulRKxDayK1lUoy75Qgw8MquE1aO8Z/KM5o7YrsgTTJgLf7yJTH4IfeQlNC
         75pvaRIlVoCnQj9QO/UvC4qP2SCX4mUXH/HSVyyxAoqDQOg3UzfUShN9Gxxb9eXhPMmp
         Vo1DJMVjUC/C3pekr+7Qmb0dyyNM0C5f0BsXNbuiGwLEvixOxHqBDwhGaQckwMWhDjHT
         k/rw==
X-Forwarded-Encrypted: i=1; AL+hErHJg+gnEdrt9bvyxFpQwtv90hZovJxx6FyNr4T4Gsa37W8KUZKa+EoXVePqHPuBMpMJJEwLCbwngc/z@lists.linux.dev
X-Gm-Message-State: AB4q+uElEs1C0HcHJdVJ9FHAkiTDGxPFOzfUwtbQckBST8mJJMIrO+gg
	4otja5fp1q5VSWhqDnSv5CA1j8af2U8EqA0KW54RZEkTO/h1129Yl/rTEH95c3Z5QsMDidsAn/K
	gnr56Wrq0w91VL9tTGp1AVeHql+O38/8=
X-Gm-Gg: AZFdTZeKEUuLObEOXehXnWGv8yr2EUmqg2N0O0bUlBoRRuillFFf4bPlqvjo58F5EZW
	us1fsEtf8SfQckstAbyFN8IT71a2zNDtVlnc2Z8hQQmOisfS1P012M6Voo0/pcOtXZAdXc42BsJ
	21xSryuNlrIQ36b8dgaFBDgrf4GAj0BoePp6tDY9+FsLzf4TQzzVm1Tq2ey48RdK5P6Lj3PA5uC
	nW/L7CVodYeGsnI0Gya3jNh7W+zHTm98pwoFGosYyfecUXONbdoQrX536ynGA6Vc3pg9gpzdKLl
	3lpOOyk2eerHclhkmk/gmXcIiCc8Ggjv/ld42DGsBnSQWEjJgHsQF1BrIF+DJDTTq5CQ4qyM89h
	8bZExPLuze2Smv1SBncSzHhO+hccOUWqMMu+/
X-Received: by 2002:a05:690e:1186:b0:67c:f0d:82e1 with SMTP id
 956f58d0204a3-6802d96dd96mr588522d50.2.1796771904935; Tue, 08 Dec 2026
 15:18:24 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 15:18:23 -0800
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261203191148.331955-1-jeffxu@chromium.org>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org>
 <7ed1f755-5759-4b5b-ae00-a814f16b7903@kernel.org> <20261124195455.164425-1-jeffxu@chromium.org>
 <CAPAsAGwQ7n1jDjtpfwNsphmBGs349XuQKbu+WQ2V4VUcM7ae5A@mail.gmail.com> <20261203191148.331955-1-jeffxu@chromium.org>
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Tue, 8 Dec 2026 15:18:23 -0800
X-Gm-Features: Aa3M54rgXZqU3r1vnCrzkbIXyTbw1_U3lJQuBL0evADN8uNMTIFPgVuqEJZMkK8
Message-ID: <CAPAsAGym1iLFMyBw=RMvdTOa3qUYrf9spYB=1uvL+LUHa9PT2A@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
To: Jeff Xu <jeffxu@chromium.org>
Cc: David Hildenbrand <david@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Alexander Potapenko <glider@google.com>, Andrey Konovalov <andreyknvl@gmail.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Marco Elver <elver@google.com>, Boris Brezillon <boris.brezillon@collabora.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Chia-I Wu <olvaffe@gmail.com>, Dev Jain <dev.jain@arm.com>, 
	Ian Rickards <ian.rickards@arm.com>, Jann Horn <jannh@google.com>, 
	Jeff Vander Stoep <jeffv@google.com>, Jeff Xu <jeffxu@google.com>, Kees Cook <kees@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Collingbourne <peter@pcc.me.uk>, 
	=?UTF-8?Q?Pierre=2DCl=C3=A9ment_Tosi?= <ptosi@google.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, Tomasz Figa <tfiga@chromium.org>, Will Deacon <will@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	Miklos Szeredi <miklos@szeredi.hu>, Baoquan He <baoquan.he@linux.dev>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Allison Henderson <achender@kernel.org>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, linux-mm@kvack.org, kasan-dev@googlegroups.com, 
	linux-arm-kernel@lists.infradead.org, linux-fsdevel@vger.kernel.org, 
	fuse-devel@lists.linux.dev, kexec@lists.infradead.org, netdev@vger.kernel.org, 
	linux-rdma@vger.kernel.org, rds-devel@oss.oracle.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Jeff Xu <jeffxu@chromium.org> writes:

> On Tue, Dec 01, 2026 at 12:55:53PM -0600, Andrey Ryabinin wrote:
>> Jeff Xu <jeffxu@chromium.org> writes:
>>
>> > /*
>> >  * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
>> >  * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
>> >  * free. These pages are meant for userspace data (e.g. anonymous and page
>> >  * cache pages, DMA-BUF, GPU/DRM buffers) rather than kernel data structures,
>> >  * and tagging every granule on allocation and free is expensive.
>>
>> I think the comment should say that pages which user space
>> can map with PROT_MTE must not have a KASAN tag, and that __GFP_SKIP_KASAN
>> is what guarantees it for these allocations.
>
> Makes sense. How does this updated comment look for v3?
>
> /*
>  * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
>  * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
>  * free. Pages that userspace can map with PROT_MTE (such as anonymous,
>  * shmem, and HugeTLB pages) must not carry an in-kernel KASAN tag,
>  * otherwise userspace tags will mismatch page->flags and cause KASAN false
>  * positives; __GFP_SKIP_KASAN guarantees the match-all tag (0xff) for these
>  * allocations. Skipping tagging also avoids expensive per-granule MTE
>  * tagging on large userspace buffers (e.g. DMA-BUF and GPU/DRM buffers).

I'm not sure that the last sentence here is needed. It's rather obvious that
without KASAN it's faster. Otherwise looks good to me.

>  * Security impact: under CONFIG_KASAN_HW_TAGS, kernel accesses to these
>  * pages via page_address() or kmap_local_page() use the match-all tag
>  * (0xff) and lose HW_TAGS out-of-bounds and use-after-free detection.
>  * Callers that store kernel data structures in these pages should not use
>  * GFP_HIGHUSER. Generic and SW_TAGS KASAN are unaffected.
>  */
>
> Thanks,
> Jeff
