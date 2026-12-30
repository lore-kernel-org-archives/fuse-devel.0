Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.75.121.85
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798615712;
	b=bCCHIPC/l7DHkc+sTkD9iOdlfKfoOASWrIFkiTknj+YxRXgzUf0q28/oM5SMDK8rPScw
	 BGNV7ZJjdx+DGm48caeVcMy1Uqt/ssWwdqMUuNER0JM2he6xbVeRUnVMKwyqDGLeJBqaY
	 zMYqVEZIZ74L+nXJySYw84HYJbLtNJ8xiPoPxWDrEJeDYqbixhtDmZgI4cTk4LDY51lK9
	 EYB1O+OyD6U99qmjSzwyPStVR5kM4ukElCi0tFaU/q1aKYZ1/QPOHNGm5M6BdNkoJPC6Y
	 j96SuYVmRgse+QV4PaucVXM5lBbf6kjJutRBKY2OYXyzsWp3Is54Qx057NC6UBtP81A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615712;
	h=DMARC-Filter:Message-ID:DKIM-Signature:Date:MIME-Version:Subject:To:
	 Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rosieuXHEi/1LEo6dC5F/1miCR8hgiuOTM0mEEo3uhY=;
	b=4z2Pg0zBOU+e/V3JBVzmiRWFua+D1AbRs3fk5+rn0uapF2XbD0hhGfj0TBxuNmf7vAwB
	 IyKf+qNcpcDEG9h5cRqBh8O2IBBCaOo20Oc6hYF+8dJa8SQ8wp+Dwbyp/20/kffMeW/Tx
	 mBSAflIOrvdrGMXt+YZbxTW8BuzeO6xfpzx+ctUNtKjMuQy4f6gn5bva6VuqhNG9AtZOE
	 A+sJB81zz2nMscRRJxTjr8yiH66Fk6yPF58d/7exAWRmClNGyxIeTqBvLc/RgkTWQ6nMG
	 Dy7iuIyJXTXXt0eYxVIqXmf9sYPrCyUjypNSlkZmcpWXQyvP5oEo1jQafO/xrQq976g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fmap.me;
	spf=pass smtp.mailfrom=fmap.me;
	dkim=pass header.d=fmap.me header.i=@fmap.me header.a=rsa-sha256 header.s=mail header.b=jj6xV6xJ;
	arc=none smtp.remote-ip=51.75.121.85
Received: from fmap.me (fmap.me [51.75.121.85])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D3D606A335
	for <fuse-devel@lists.linux.dev>; Wed, 30 Dec 2026 07:28:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50D3D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fmap.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fmap.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=fmap.me header.i=@fmap.me header.a=rsa-sha256 header.s=mail header.b=jj6xV6xJ
Message-ID: <d6f6618c-42e6-4976-8366-2ce111166cf1@fmap.me>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fmap.me; s=mail;
	t=1798615703;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rosieuXHEi/1LEo6dC5F/1miCR8hgiuOTM0mEEo3uhY=;
	b=jj6xV6xJExfNvpHdz0HWMmi3DZX3AGzf+1BStT6ENq3qMQCasM+vJP0EpGZxu2+tvVYiLT
	WhgU7SmMTbs+1pQtbntSYE65j/Askao3P20YVDqE6rnxcHDh8jzyrBp9r2CLKKaz+iEbZr
	H4o4cwAZV4gYmg/vmkLM7Vkn3grMuag=
Date: Wed, 30 Dec 2026 14:28:18 +0700
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Subject: Re: [fuse-devel] Debugging a stale kernel cache during file growth
To: dorian hoevelmannn <dori.hoevel@gmail.com>, miklos@szeredi.hu,
 willy@infradead.org
Cc: fuse-devel@lists.linux.dev, linux-fsdevel@vger.kernel.org,
 linux-mm@kvack.org, amir73il@gmail.com, shawnq1@163.com
References: <CANNEG3VfEAuGDUk=pqWjLKSGfieTr-WV+G6L48F4FsZ_B7-B9g@mail.gmail.com>
Content-Language: en-US
From: Nikolay Amiantov <ab@fmap.me>
In-Reply-To: <CANNEG3VfEAuGDUk=pqWjLKSGfieTr-WV+G6L48F4FsZ_B7-B9g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/27/26 01:26, dorian hoevelmannn wrote:
> The change in fs/fuse is close to Nikolay's patch from April.

For what it's worth, my quick update. We can indeed also reproduce this 
issue with mmap→fstat (https://github.com/abbradar/fuse_growtest). I 
have an LLM-generated fix for that, but I didn't yet wrap my head around 
it — I need more time to build an understanding of how the kernel page 
cache works. I'm all for pushing partial fixes that at least cover `read`s.

Nikolay.

