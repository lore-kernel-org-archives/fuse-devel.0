Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240974;
	b=ojkMmX59/uhvcuwHdhSWihHd2FboTZacnh+pBBdQrOr5LVxRd50rfQeu4T/hEuSdHyy0
	 1lECuDUU1ffoB1xvFxrSHkeyTuP0ZIpf1lf9fB5Q2S4uWEU4IMcEKqJHx6yOoscoghX5/
	 O/MfThiyJPhX+cpnE8OAuNHICv6mb2pt1l6XxIqGzCsfHE8b3yKTpYOxQ7AdJSijUw2TI
	 UH9fJUyu8WlWtlKJM+ajUTgEL7ibeKMT1s84W0jhU7jEMGA6ErbCsU1jdfy3AEeksnlyh
	 CXDFFGCwqdpdH0LnmZsFXSweO9YB4CopF5kmyZKMAD6bm5V6UQt/CsPIOg1f7TFmb/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240974;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=9NSPBgvxPOPtLATVzq1+trZbLMwLu81pXhDXdLKFi2Y=;
	b=TmdOkAVX6gQrWCqRYVRxdkFVMvvPL8o4slPwb2iU6HKT6bXrC2bh2fQY9vmWlKeeMmjA
	 gP3dt4UpYEnaJcv/WAhvJ6adQ1wViGXGDS6Pr5Idn1KgyJVqpAIHJ5sWkjJlXAVJ6DGRT
	 DmOe7G8qy6I238NWpFwg3btuoTxCtDeerK5rCTsq3aiRXXMvFNCRO9g8tiIv3//mg6gqZ
	 VvEFfvzmBSBr64+f0ITcdm52JLpQgm07LMyZwisAVSGclq3mZfpk4pZUJvGba3C8TKz4s
	 DsMbAhz7tTNRVDWxVNA5foISH0YsCSLCO1kAtOD8IMpI2bhxGd50gc6swcb55x+zSWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=eHSTbMda;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA55E606A322
	for <fuse-devel@lists.linux.dev>; Wed,  2 Dec 2026 19:49:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA55E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=eHSTbMda
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net EC701410E0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1796240973; bh=9NSPBgvxPOPtLATVzq1+trZbLMwLu81pXhDXdLKFi2Y=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=eHSTbMdaooQJew0R7IR8TjTG4MKsEMtoOzr+jppmiEy1KZta8QPM02Zg5q7i26Jsh
	 0scNig9uPIrAnbe98ZqxSyh8yoVH7QnWlwwuNj8KpL5j4vMytM19QEwhnWA/cyR+OQ
	 p1RcyjVj7rrmSqmeIW8wRs8TaZ6kV19dSHWW3oUu3NXoKQPYs9xRu4HQsVWU5iek9y
	 M8lW5eR6h+rcRfQ+QsKFcfTAfHaIS14fosE+zguz3qJZPQoQI91PGUzy6EWmWJD2W/
	 QaKs4E6qbJGST6DFYdHikWez+X0DE8sTjEeJfRqMMEXoWZqjIucyijavr7Ix9NcbfY
	 ty+ZZeVTNx5cA==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id EC701410E0;
	Wed,  2 Dec 2026 19:49:32 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: Vaskar Kafle <vaskkaphle@gmail.com>, linux-doc@vger.kernel.org
Cc: Miklos Szeredi <miklos@szeredi.hu>, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Guenter
 Roeck <linux@roeck-us.net>, fuse-devel@lists.linux.dev,
 linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] docs: fix spelling mistakes
In-Reply-To: <179592910887.2222.8084251064997207106@gmail.com>
References: <179592910887.2222.8084251064997207106@gmail.com>
Date: Wed, 02 Dec 2026 12:49:32 -0700
Message-ID: <878q27bgz7.fsf@trenco.lwn.net>
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Vaskar Kafle <vaskkaphle@gmail.com> writes:

> Fix three spelling mistakes found while reading the documentation:
> two in Documentation/filesystems/fuse/fuse-caches.rst and one in
> Documentation/hwmon/dell-smm-hwmon.rst.
>
> Signed-off-by: Vaskar Kafle <vaskkaphle@gmail.com>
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

This was fixed in docs-next a month ago.

Thanks,

jon
