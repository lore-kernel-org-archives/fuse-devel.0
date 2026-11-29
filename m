Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795936918;
	b=0uCc3toQCM2h8zyyVTZd4/k00VNBzf32vwDdIDcPgV60QfoO6yxsmbTowRtzDqPK1d3w
	 TOKYIooC4XfslFtzTwlKlTPh4TluOjl8G0F0MYHEcXVSQ89tmJuKfsP0Qb2kX7SKs67QJ
	 NzD740bTKBs7knADGlIKzTUYpLQZJv5IZUdTlx0OwKkxnbD1LgYt84arJ5NHYTQFEkxjq
	 j5cnWoWuHbQlEBJW3N13rob6bq/H1S5rSRdzhqPTMlwa0HWo9SrsR5b4SNjyLfbKTo+Qj
	 2XzUrQGRKXsKqvE+GCqdv0mDeBszJGQdci2KK1pJAinA+8NbvmZ6QodBpB9nSqsxwqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795936918;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=qxHpaLm/jvqAyUSoi1sEqvaAgO6d/x7u4Bc0BdmRlOg=;
	b=K56NMM1xR0cNZqHHF8BQ07dc9z2zDuh5phLtTkUo2vEiUuvG7wM6O1fe/gbrt/Y2N1wZ
	 woZQhDIZKj/uRvJYpOrRhzJkUy8UfoaN3hzFNzPUEbZ8QYOlQT4LSqmThNddtFX9jH3D2
	 0+7yMrC9viKLC7gNdVmvuNgq9eIY3USgLqEMCe3ReF4M0/jKMx2Aa9s7eLr2LTJXVoMn/
	 59BG+Tc/z6rouTV42Ep/GDzSFl48GdH6oIpJ19AlYFB7Y2ImY5Nb/9UhV+0uDbhf4SB5D
	 XAiQ1T/ScnHSzEYZeAiBT/rsaSiQvBTBz6wpoJzmY5Z47Y9+EHmYWQnW49MB4+coQ7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b="L/TYtU3h";
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03841606A31C;
	Sun, 29 Nov 2026 07:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03841606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L/TYtU3h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Content-ID:Content-Description;
	bh=qxHpaLm/jvqAyUSoi1sEqvaAgO6d/x7u4Bc0BdmRlOg=; b=L/TYtU3hqVDd+3TZUst2poh2kO
	24JJOxATBIJ9QyhIYrfnza5A5eZdJrrFJ/K35j4CLWtMaYrpEV8P/ud8r6oz2UL/OGktEUpDTjls1
	tZDfXQ6xO+x+T3tUIRlNLLRsvBSjfa3w8jNqW0Zj96NVfvKlx6dKhkxtaSvJ2zbIxKhewwZx0KyhY
	Wa/RWHAQY64Ro0HcvkkGtBqNlYMiEuSrwzXJtxU0XhR1qVtDMpiyz+OLlf3sODA6F7RKLe/EqoyKR
	hTYSccEeWY8guKHnp2emCMpHjNqI0NnxNvzJcK2SkdyoLJqPHobwVWMk7MmhmdMot6RDedFVBFK4u
	VaYEvZVg==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXZES-00000001eMd-3gXc;
	Sun, 29 Nov 2026 07:21:56 +0000
Message-ID: <0d360952-4453-4aec-b1c0-cfca7bfa45c9@infradead.org>
Date: Sat, 28 Nov 2026 23:21:56 -0800
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] docs: fix spelling mistakes
To: Vaskar Kafle <vaskkaphle@gmail.com>, Jonathan Corbet <corbet@lwn.net>,
 linux-doc@vger.kernel.org
Cc: Miklos Szeredi <miklos@szeredi.hu>, Shuah Khan
 <skhan@linuxfoundation.org>, Guenter Roeck <linux@roeck-us.net>,
 fuse-devel@lists.linux.dev, linux-hwmon@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <179592910887.2222.8084251064997207106@gmail.com>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <179592910887.2222.8084251064997207106@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 11/28/26 9:11 PM, Vaskar Kafle wrote:
> Fix three spelling mistakes found while reading the documentation:
> two in Documentation/filesystems/fuse/fuse-caches.rst and one in
> Documentation/hwmon/dell-smm-hwmon.rst.
> 
> Signed-off-by: Vaskar Kafle <vaskkaphle@gmail.com>

Acked-by: Randy Dunlap <rdunlap@infradead.org>

> ---
>  Documentation/filesystems/fuse/fuse-caches.rst | 4 ++--
>  Documentation/hwmon/dell-smm-hwmon.rst         | 2 +-
>  2 files changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/Documentation/filesystems/fuse/fuse-caches.rst b/Documentation/filesystems/fuse/fuse-caches.rst
> index 0778dd3d..de1a452f 100644
> --- a/Documentation/filesystems/fuse/fuse-caches.rst
> +++ b/Documentation/filesystems/fuse/fuse-caches.rst
> @@ -156,8 +156,8 @@ in several occasions:
>  
>  - When a new file system object is created (e.g. ``FUSE_CREATE``,
>    ``FUSE_MKDIR``, etc).
> -- When a lookup is sucessfully performed.
> -- When a dentry is sucessfully revalidated (``->d_revalidate()``).
> +- When a lookup is successfully performed.
> +- When a dentry is successfully revalidated (``->d_revalidate()``).
>  
>  A dentry expiry time can be set to 0, indicating that it is stale. This means
>  that a ``FUSE_LOOKUP`` will be sent to user-space then next time it needs to be
> diff --git a/Documentation/hwmon/dell-smm-hwmon.rst b/Documentation/hwmon/dell-smm-hwmon.rst
> index 3e4e2d91..243ecd2d 100644
> --- a/Documentation/hwmon/dell-smm-hwmon.rst
> +++ b/Documentation/hwmon/dell-smm-hwmon.rst
> @@ -180,7 +180,7 @@ models/BIOSes.
>  For performance reasons the ``/proc/i8k`` doesn't report by default
>  the AC status since this SMM call takes a long time to execute and is
>  not really needed.  If you want to see the ac status in ``/proc/i8k``
> -you must explictitly enable this option by passing the
> +you must explicitly enable this option by passing the
>  ``power_status=1`` parameter to insmod. If AC status is not
>  available -1 is printed instead.
>  

-- 
~Randy
