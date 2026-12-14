Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797274591;
	b=iS853sjrTDJUkNLnEDy/WmpwfcCuiPTL4CSv2OVtEr2rgyOjHmIR/0EuR13WaGkvvIS0
	 fwe6JXtjywQetoJnpURi8PBKjRrlC2TYfmbD4AqjwPw70MtGes3kPbi7wEpcMvQNQTSAZ
	 UdmXshnKphp2YjCjNxNGBDykeWBCvbHRBftWnyzZuKClwWS3pziQGuWa3gZK3pt0pVObD
	 BiojgSZovL7rYdGuH9K3OTareUXg7bfvtLc002/lSAcWrQe47ttZQoi3Oj3cVSY3+X1T7
	 7KvdAvnxKmuO1gEcTobIgFXw+os6rtab94PQqMxX4MdpBsnS+/7sZzbLO1XVfamUJsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=AWcunZgChqP/+SyckaAS0t1T5WnSWxhgXTzdrtmh8dY=;
	b=zWFc7GWGMIY+/L3Y5EnTQHT75dswWDxWkMebxDFeYUapClGl4oflVXU69cNEICPlcbgM
	 sLpeHIIa8R2tADpm0emeD9d3lWtPBXNraaOf4BcE41IaVrC/Ba4aeuMFJeIDmoCw1ZT+k
	 JSBLWIXCvBfuUDPhpV78IQ7SMKp1TVqY766HI6GZfvKUb9yAShc6eSp6VA4gfXZAkRSQx
	 w0ulxDE7xNSM4tvPtOJt/uAl/VyQazFPo0v0H1mx03UBB7AYBE6TzybaTpHUABs74r2dP
	 sr3s409J/YNnjb9ilNEqGl1SWes7fHljRw4ll7PBK4UkjDo1tzoE9r0KzPWFBTF1wAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bf3ruCfa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 583CD606A689
	for <fuse-devel@lists.linux.dev>; Mon, 14 Dec 2026 18:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 583CD606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bf3ruCfa
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b2f7573eafso3119177b3.2
        for <fuse-devel@lists.linux.dev>; Mon, 14 Dec 2026 10:56:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797274589; cv=none;
        d=google.com; s=arc-20260327;
        b=HB2rAJKBRgC9e+x+l5KYEzls7LvJzkzT9L1lOIJxFI1l//w+9TZj8pr/RD4FLFjX4h
         cs8wbe8eQ1Cr6I8/cyK5jdWeedCAiIQTt2z9HwLl3RTKW6Ndl1iij2LdN7emlDUgdDv7
         MY5GCMq6yzliP7IKjIfoiwQnt+3K7DyHcsjC4aTwr+8bl0ER5i5R7dMYWl0/UYKsOIjH
         lms+CQRAgRkhScY8JvqOUlZI9xdw5cbI3W3CbOLNeOPvtly7DI7nHVDb5gdFsIoHGbEt
         60Hq9WmsH1rAawVFeBEdzJpVmvP5NSA2Zl1X65vYpyChtiiH1u0DS+hQJZTytx1BOz8G
         ht8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=AWcunZgChqP/+SyckaAS0t1T5WnSWxhgXTzdrtmh8dY=;
        fh=bnN8nVMJGsNfMUglwBK0KA6kzZxRc/v9tPIKxqNyX7A=;
        b=NWfK0lMQ4VldMANHOKX79jkMbeLaYoTLfEboSV4EvbF9nocapnVvUTJMBatAmNWaVP
         mLmP7jLOF0V8CGA57RM4cA21h9VWlYdXw339pCB09g7zdP5wRIRYwVrgmCLw2Wn+b8wl
         n3r+N46Er+o5rnQ97lTWNrnb6D8WvciFpTqkGy+tr98vZrts+r0/yZdhL+WoQr1LI0T+
         ST0zkP7alAGSFIi9xUmNbQpV79uWmyVJ8XnqLb4heeCi5Uxn6rhcjlUfLIGWcA3bIv5v
         xLeNyCqvh2MbAWClYHCvAz80EzKkEl7laKYVh3qhvzbUKHmXPRA9XhDcFlQI7wZ0rAzY
         hXuQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797274589; x=1797879389; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AWcunZgChqP/+SyckaAS0t1T5WnSWxhgXTzdrtmh8dY=;
        b=Bf3ruCfaBAQPWJO3y0MTMGW7WHDXZZ/Cp7OzjHnTQsHXxfwWwNZP2jpduUVO62X6vp
         YMlb27CXs/3Sa1w3Fhi8zp+brnKwN9maLmnJvSVrCaL7vnAKJYLEs540KOGH9VlwKCW9
         OFlepaqmjnq5vMtjt3No1P+rlqWxje9cjDM+8lRwKanOBm4ZYNS62lupdxWSiRM1C2/C
         zTyHxlE74HROAJCcubjjEGNCNItz4klZa4NzAvSuj3/UoOVDX/DzmcgOohLfRYLFWyEr
         PEtFIoXCnA81f6LJFg3hpajQw/TydkQ41rogHOMcVunHA8FAS5ovgEURcV/tC4JPe+mN
         oCaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274589; x=1797879389;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AWcunZgChqP/+SyckaAS0t1T5WnSWxhgXTzdrtmh8dY=;
        b=fA+h+99+0sAOSndVkR0vsCNpJPqTkv5z31e5k5xJ5bsTXXgkKgfGvAqpxIMKhorg0F
         pI///f24/2WbzMJdUBoQ3i3E2NVfZ3B4ZCvYj5XXitu2QhxzTDAxoABEN99Jeh/+C0yp
         hy6g6OVrrzflGo6aDcY0+oMZvRyPepjyULzin/usKueNOOrg7qv82vDDkhLMc8CLBDtp
         uPnKF62x/+dVLd85VzGaP7rHQa7QLCNxxUe4qgEn/8HrRQ1yblELtHNNqP8cYicuPcBR
         GGPN4/Hp8Nd0cFAqgbaSIeg85I7V4RW4BPcAoPozmzvgUCeRsbh/AteutuXReNFwlqz/
         siSw==
X-Forwarded-Encrypted: i=1; AL+hErFqrvW6dB0K3Kcsu9VbTtRnhOEelVlK5k8d2/LseUE7JjkZCmvp10Fo/vuyaCqo+yX42DOS+etQsmak@lists.linux.dev
X-Gm-Message-State: AB4q+uEKPkAP+Ocik3pJF0c6TxFglcWSjx2k7cuiFfwpIJAua+xuzJf/
	l2sFJkDSkM6tSZnNyXsn5wRqgSteRADN6VCOh5c8/2REi3qLfQWWkh5u8aZGXKiXh7aPKuc/pC6
	emUS5mcd1tvxUnddbHQJ8xlSFZGOUX0s=
X-Gm-Gg: AZFdTZcBTzOnIr8DJf8sREy+ghMj0FH+g+WNNYNxT9ng63ZBx8/jVqGcZgvSjoh/Jo5
	O34/SP3SOhNEQOjlRFeCY6eOPshj0u+/wENoKwTUoNPc2AbOC7ltjwkmGyDS7VeaB9/mGd0ZypT
	N9DadSTQ4Y8JhaMPBaPezuY+IMxx/LpqvNUd7vcJ/0Toyv2jRtspEW6AW29uC0QHgSuylCc2O8x
	BNIAtIIHSIGLSQ+B/hDqTbzN4MSOZqaac3lh/cr5vzBNKkVgeW24HTqYD/BmNqfHSHAArskyP8D
	CrV5F6U1bTLUKIWd3453I/E4AJcWXoMxH29SBTc52PP0x9l/ucYhZTOphqlUzXEbxN2giu3x8M4
	Ub5D6aAWtR4ybXIhfDekuTVSM+vtdBMGpYXZytEdkkoy4NOBRFcx2oaU43g==
X-Received: by 2002:a05:690e:bc2:b0:67e:47eb:8f80 with SMTP id
 956f58d0204a3-6805e9607c9mr7487332d50.5.1797274589346; Mon, 14 Dec 2026
 10:56:29 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 10:56:28 -0800
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261211002027.1385448-3-jeffxu@chromium.org>
References: <20261211002027.1385448-1-jeffxu@chromium.org> <20261211002027.1385448-3-jeffxu@chromium.org>
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:56:28 -0800
X-Gm-Features: Aa3M54ottWS4ln7uNnKfaxbNYfScjK14xgZzL7w5X2EacduPwBbG7hHt0cdHwTg
Message-ID: <CAPAsAGxRY=DWhN4aNE_WVrO0N583VMd8QNFuNXgTkvZ9WQCbTw@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] mm/kasan/kunit: add page_alloc_skip_kasan test
To: Jeff Xu <jeffxu@chromium.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, 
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

> Add a KUnit test (page_alloc_skip_kasan) to verify that multi-page
> allocations using __GFP_SKIP_KASAN (GFP_KERNEL | __GFP_SKIP_KASAN,
> GFP_HIGHUSER, and GFP_HIGHUSER_MOVABLE) under CONFIG_KASAN_HW_TAGS:
>
> 1. Reset page_kasan_tag() to KASAN_TAG_KERNEL (0xff) across all sub-pages,
>    and
> 2. Return a match-all (0xff) linear-map pointer from page_address().
>
> Tested on arm64 with CONFIG_KASAN_HW_TAGS under QEMU (virt,mte=on) with
> kasan.mode=sync, async and asymm.
>
> Signed-off-by: Jeff Xu <jeffxu@chromium.org>

Reviewed-by: Andrey Ryabinin <ryabinin.a.a@gmail.com>
