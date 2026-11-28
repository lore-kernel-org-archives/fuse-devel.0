Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795894055;
	b=t+W9lxbr0kUcsmsNwV2xzBJQLZiiQDtbBTgddyfrE7j6EgFkZP5bgGJWpQivb12c9QMS
	 nh0PlZOwKJP5Bp1e6elkEkH79VYqTcIvQ1Ce2tr68IubBs47VQjG8S6GnTsTM5H3Mwvft
	 /kWcCfxcImubYkXIAHm6D2EPelEnhp5V0grEHWWmoclRuL1d/RAM+vWI9nS4Y2rI/SMXO
	 YqHMghXrppJ10WDHdL49PyONtLAX4qamF3icJes6aVpPqKLI7rfMT4h7cCKUmUDarFilC
	 QdWDKMoZAQnpnmDOm3zG8JfhPk/+KOVBt0BQWSLlvciGYr7kKm1ak4VJLNTqsYuHX/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795894055;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Y+y5DxO85uJDCGw3WRBlPILlQnhRY23IYR3zTM9LkYU=;
	b=FDaef7P9M6umvoBm/8uRmhx4gjGwqJtb5ZOIDCSulDVHpysaLQlWknV7886rHmVZDNd6
	 XgxHmBN57UW4rEywaoAisDFOTkGxte9xFWj7wzusXSZGEtGsDdG8rjrbF1gffotnuhaEU
	 Y5uNHAPXvRUM3vrSFlyMHyWy9NJ0qipgKtTNZG94JmSE+gbUhZmIQhHDTymvg7qLVCTeS
	 R+qeMw/2Y+Mhg7UYIA4GlijDYK2O9AMn1DWMt1a+ItO44o99uYIX0rV9Yjyu0qkF9Et7K
	 uNaG1TWk+0lkTJvUjGbxtYEFBppK4rldWJ2P2Rz+4TPkf6fzgQP8+ineEtkbZfbzaug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E2G5vHfW;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3CC9606A31C;
	Sat, 28 Nov 2026 19:27:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3CC9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E2G5vHfW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Content-ID:Content-Description;
	bh=Y+y5DxO85uJDCGw3WRBlPILlQnhRY23IYR3zTM9LkYU=; b=E2G5vHfWUfaIdAJRRQh5wJyu5N
	wDzNmnkbcZiW4yFdbrfuuaSifUa3uHGuVya7+11cYiPMsIb3uGHT6SuGY3XIH8j/g4Im3VIgR2eLb
	Go1WAFm/a+LSbTlREqmrQ3T8D/LZ83wotnvQxiuUzg4XCAHmHBaxULn/qSPcJBu4y4qyjLA7mHoQn
	xm6holzjjyJzDOq7OoLF3UgyQpQMZHCeNkhf43OZOz32IMqrUA2eI46Zb4KyoRFgs9g8ZYQK1AcIv
	ioYAHQ1kXEl+QoSaSeMwgly0ewBa7UuLPGXLt1moyQ03RJoK53JKqJZ5iTdDi/sovs7iiETII2jU/
	sfy2DKuA==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXO57-000000018uO-2JGX;
	Sat, 28 Nov 2026 19:27:33 +0000
Message-ID: <d68f0fa8-7839-4bd3-828a-09a4938026a0@infradead.org>
Date: Sat, 28 Nov 2026 11:27:32 -0800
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
Subject: Re: [PATCH] Documentation: fuse: fix typos in fuse-caches.rst
To: Prashant Aithal <prashant.aithal@gmail.com>,
 Miklos Szeredi <miklos@szeredi.hu>
Cc: Jonathan Corbet <corbet@lwn.net>, fuse-devel@lists.linux.dev,
 linux-doc@vger.kernel.org
References: <CA+tAuhOC7ifPWgWJDTPF03nzF82VdaFSi+RSxEeNMNbS1-9F2Q@mail.gmail.com>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <CA+tAuhOC7ifPWgWJDTPF03nzF82VdaFSi+RSxEeNMNbS1-9F2Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 11/28/26 12:29 AM, Prashant Aithal wrote:
> Fix a misspelling of "successfully" in the cache descriptions
> for lookups and dentry revalidation, in two places.
> 
> Signed-off-by: Prashant Aithal <prashant.aithal@gmail.com>

Acked-by: Randy Dunlap <rdunlap@infradead.org>

> ---
>  Documentation/filesystems/fuse/fuse-caches.rst | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/Documentation/filesystems/fuse/fuse-caches.rst
> b/Documentation/filesystems/fuse/fuse-caches.rst
> index 0778dd3d3..de1a452fd 100644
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

-- 
~Randy
