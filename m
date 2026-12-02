Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796241034;
	b=SnzM8fmfs14X5SVCyKvfx0sjGFTe/61/CnPAFA3Cum+Hcp54bCOgrIbcZGVTLi0da5Jj
	 qWlgkDCFS6hNjwKhUZ2qXABaou6dMQeZ1tS1xDWWZloKUibn7xLsZ8tElzaR6Dh8vXG0a
	 sc4OdtIqvTP9dohHgv7OvTZSrxmHUdHwfm5jdFuNQRQ72hEhVwQBYQMwBmlOS+M/eEVkA
	 77nF4XvhhV/u6U5EkVEagFHr3IchAUyw9PetdljTt4CZxOfcp7KW/CFZ99eUseJnK5skn
	 Wsbj/s9Zat1Oski/CkUyHJlNwlkRbT0XqHBTQ3E7OwO8JOaiVYybLghahCEHL118QOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241034;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=/WfAWuI4PFezI112sTGHsp9FEizrJWpLmDXbsG3eY9A=;
	b=XsOcRVF+Z+bt4ayIMVcgI3aZThR/xSVfhK6E2Fymdo2YFKGL5R6eVW7Fyx5DRvBqVuZY
	 ETbEH9bLeshG21iwlnM1FNuJohC+yokdQYVnwbXvv9Jq3E7z448b20caYSxNBsyfkGjb0
	 iUcKFYbM6Kw40kzwzY4a/s7+j4Q36hX6AAAW5ZwuvOmJhChRllSeZLh5EPRr856erho3J
	 Pu0a9bCWVIY2RIJLIxocR9gHrxTSc9zSyHmJbCKVUNuL4t4FkUIeBAyU4ifiHUxrRWUgr
	 uM8OrMobPgk8Xtz1jYAfUXmUA4+xHB55M1VhNWRIkWuhNVJu8BF+KbB4PnGOJYkCOCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=EjQejeuk;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E8AF606A32C
	for <fuse-devel@lists.linux.dev>; Wed,  2 Dec 2026 19:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E8AF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=EjQejeuk
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net 9A855410E0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1796241033; bh=/WfAWuI4PFezI112sTGHsp9FEizrJWpLmDXbsG3eY9A=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=EjQejeuki/7GV5+KECM+poihcgufb5g+acbaSRKn6sI1mVWcDpS+vKxiOka1/eRKb
	 obNRLtHoP5tWnPzUf24WPNn0ytHp9ygDOlbCSAGnY/2s9Mp4NLHUWG/1ZJvpQrxbl9
	 RU5jMt0wO4ze+7RIPnTY+3SXaipy2k6AsX28tPaFWdCiAZPQ0Vd4mnXGOBezhB8mDh
	 TFeSLN9pwjuntOksEGd8n6KgX7GsijY5sW15IwTz98FBiQg/NFoe3pjZxlcvX66Iji
	 JZcrw3aqVY0ZLD4rVxRYtyS/ClyBwVp3GBidZ6OVeVELofLSV1mcTnOHYrATHrL+hb
	 0VRNqp6FrO+wQ==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id 9A855410E0;
	Wed,  2 Dec 2026 19:50:33 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: Randy Dunlap <rdunlap@infradead.org>, Prashant Aithal
 <prashant.aithal@gmail.com>, Miklos Szeredi <miklos@szeredi.hu>
Cc: fuse-devel@lists.linux.dev, linux-doc@vger.kernel.org
Subject: Re: [PATCH] Documentation: fuse: fix typos in fuse-caches.rst
In-Reply-To: <d68f0fa8-7839-4bd3-828a-09a4938026a0@infradead.org>
References: <CA+tAuhOC7ifPWgWJDTPF03nzF82VdaFSi+RSxEeNMNbS1-9F2Q@mail.gmail.com>
 <d68f0fa8-7839-4bd3-828a-09a4938026a0@infradead.org>
Date: Wed, 02 Dec 2026 12:50:32 -0700
Message-ID: <874icvbgxj.fsf@trenco.lwn.net>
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

Randy Dunlap <rdunlap@infradead.org> writes:

> On 11/28/26 12:29 AM, Prashant Aithal wrote:
>> Fix a misspelling of "successfully" in the cache descriptions
>> for lookups and dentry revalidation, in two places.
>> 
>> Signed-off-by: Prashant Aithal <prashant.aithal@gmail.com>
>
> Acked-by: Randy Dunlap <rdunlap@infradead.org>

This is the third independent fix of this typo that you have acked :)

Problem was fixed at the beginning of November, thanks.

jon
