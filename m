Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197166;
	b=0y38FddYjdKxrj0pEwvxB/gKLYaQInXDFyCVGzkYWotVTxwUFVVJdfJk6yCHOXIzoQGD
	 x8df/vRnhmt1vEiA5SbTAaCS6wh3J50sy52gjQXLREHqyg9xKBu4XvRu3sAdeW7OOovQw
	 wy4T3BXerURIDlJJrx0se9BBxpEpZvkdffvCeoTd7/Gai2jWvjG1QR6agKSG3zAGZ3G7n
	 SZI0/WKFW65rE+oDffDzBqTrqiV2rsDETyOnEIN6yauqw9zmhBT8IgdZW0w0xEUgrdMTF
	 UQgP9rO/1WjaZk7cwWzIw/rbyXXFPLIRpeNENnmhKwdwtzhU6Cd2hX54zLs15VESSug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=zwGsLJOD8yqwJh9IZMvjLdd0BJ/y7dq1eGltTfANAA4=;
	b=Pj1wi0f/xrFMS1iuXKHuRa1Pwdefh7DOxop9VjYb4makNhJYLY/+ACILLqIRK5svGZTZ
	 c1tUznq4l57N+VWfrWhlKetq9nrXJ0nEhLZs/RRIHovjamk9buZrCqGoqo+A63suy1SDK
	 3APDaeLs/B9KT3cnNGME0lSb0QdmiE5F16LeSf7IP9ezYkdrjvUxLgXSvjzSc3V6UxDaJ
	 /kQKUzLSgAFQcSebYWdz6JPR4TISspp6Wpt1xvU0BKnKDBQ+lhM5tFqr/k4CapwdOCRCX
	 sxELVr5fTnNh7MAC2kmFnhEyMX+XUgTBECEffUXionXQTa6jhcNfk8Xem31ok3HqspQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zF+8cSkg;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E702606A329
	for <fuse-devel@lists.linux.dev>; Sun, 13 Dec 2026 21:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E702606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zF+8cSkg
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b02ef6d489so27786001fa.0
        for <fuse-devel@lists.linux.dev>; Sun, 13 Dec 2026 13:26:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797197164; x=1797801964; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zwGsLJOD8yqwJh9IZMvjLdd0BJ/y7dq1eGltTfANAA4=;
        b=zF+8cSkgjVV5mWzq+j8xePnDdaByv3mei05DK+Dx9Yoqo92f73r1GwzuK+BHCnBAyu
         Ybgas0LRbxnCTFtLvRseIR/K787RqhO6BhVUUr50W+Q7Hfqascfl0IhgnunomsBjgHTj
         iQgHMh8DEBT0Wo2lROODaC4uO8yGjH7P0Uq4l5m3IvSKiOM/vj36riSKrU8gIUbfa+C+
         5VTxdqj0UZd1yPvwmdP0EENR9y6l4doEgxIjpKVbWpMRR4NDIo+gHJJKZjkYcixtKves
         M98cEqFRpNcnn2WMS6dMylkLXoAXKvETwiPZR37+AljS7/1AZk/htLw++PFXrygiJGZ6
         +2VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797197164; x=1797801964;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zwGsLJOD8yqwJh9IZMvjLdd0BJ/y7dq1eGltTfANAA4=;
        b=oHqzIzwGbnH/ONlkGEywcMbgvGAUNwbZdMhfALMu9O1luZG+nMrYaX5NVAlbz/Kin/
         3devXMnFxpccuKnrBLVtkAxveZd4+t0/lvqS1XZo/frOAf6U7jZV4zb9C9D3OnSOkTn8
         hMxF95YL2vK6vEgiQMbdJACiqD+pM6LM3W/f4kaw+O+vwdIj1DIiwRdlSrw8jw/M3p0X
         weAIhPoqnRjDOW4FBXwJNJw4fqAudEXuKAgzy0qbj+A4xyvT04zNyfRobgE0jR11gRRX
         sxUerGayuCJen1Qr3ebKman6L2uxWhmVgN+5xRcdRYov+S3P206kVwRwJ4polW537fRE
         ONwA==
X-Gm-Message-State: AB4q+uHN9rEEaRkAppTPJ6UytmBKJX//khfcNm7EfBwOYNlGVo9iTSjJ
	/IKOQwXcxYtXpvd2kf2Od0R4Y+lUv33Z0/rOokoXqhSdi3teSwj8x3ad
X-Gm-Gg: AZFdTZd/AACBQbCEGBHVkKJ9T7zKN2SBDnhm3LVBi7pC0gIeEu4CtgGTInyKn+antaA
	j2xEt3Ne3JWWQUwTk9LXFCLi/W4IHi7SoZAzzGHHBU7c9cm4m8mbtk/LOs7eSpjBtbBwaGtGKSE
	fhRUB4qgnhuJime/pR5UjCUM5wqB5Hybcp4OakUEoHWJW5yfBt9tgVGPF4VvLeQldSEBUjfG0EC
	KpbsbnArU1mfLWkjHWTujrN3jq9NQvQaQXIayNdPpuNBzQB47F9wsjGDy3pVtBDvzMHGliBLZaI
	aTTebTgTQo8uIUfXDAdg+aJnI6e+Xs75n3eegtHyi859pfk3ByYm2m54MwZP1aKQab6rd2sMotc
	orHeATYJGJWDo6SP92xfQZEmTwAUECvSJmYlj3LRkL4e22QetP8s0BRblT3SrW5mO/YXSrILnY5
	OLWN2lggiM6E9wiM7YKK395XmiD6Hi+8dexVo9WIQxr0UY8wsoBQ0R8I8VYHZrS2PJDAyxL+joN
	rlOWoV8mCzTT2QECryIqK5xpHQDZoSs4/uRi2jPZq50VU3PtEuODEAnbV5eaP28ixuQp/C0nmgv
	DMc/j/0zFvZwEvF9+rat0hC9eUjijFS51Y84NenVShHKzBfdxh/GLw4aXX6w10P/C8EEwpU1kzx
	Lcw47l+YqNkkxhsvNZV6TyjD/OyW2eqChCuaeUkzgM+GVjQnyiVfmGRqul9md0DCfQg==
X-Received: by 2002:a05:6512:128b:b0:5c3:7f98:6db8 with SMTP id 2adb3069b0e04-5c5189db573mr919165e87.66.1797197163417;
        Sun, 13 Dec 2026 13:26:03 -0800 (PST)
Received: from BlackArch ([81.198.238.206])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afd328dsm859589e87.63.2026.12.13.13.26.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:26:02 -0800 (PST)
From: davispuh@gmail.com
To: miklos@szeredi.hu
Cc: fuse-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	torvalds@linux-foundation.org,
	linux-btrfs@vger.kernel.org
Subject: Re: [GIT PULL] fuse fixes for 7.4-rc7
Date: Sun, 13 Dec 2026 23:25:45 +0200
Message-ID: <20261213212553.43715-1-davispuh@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAJfpeguQh+SULGR+6UxsTPmr2Q9R7HDjZS59xo8_0=e8mpj-UQ@mail.gmail.com>
References: <CAJfpeguQh+SULGR+6UxsTPmr2Q9R7HDjZS59xo8_0=e8mpj-UQ@mail.gmail.com>
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

On Fri, 11 Dec 2026 09:31, Linus Torvalds <torvalds@linux-foundation.org> wrote:
>
> Now, there's one subtle reason why we might accept more than 255
> characters: Windows.
> 
> Apparently windows also has a 255 character limit, but when they did
> their (completely broken garbage) UCS-2 thing, they made it be 255
> UCS-2 characters.
>
> That's not the same thing as 255 full unicode characters, but if you
> translate it to a sane format (ie UTF-8), it can become 765 bytes.
>
> Put another way: I think we at the VFS layer should limit path
> components to that. And because 765 bytes is such an odd limit, let's
> just make it be 1kB with the terminating zero byte.

Yes, please don't enforce filename limit smaller than 765 bytes.
My use case is that I have a lot of Unicode filenames/paths on NTFS
filesystem and I haven't been able to copy them to BTRFS filesystem due
to `BTRFS_NAME_LEN`. This is why I have been planning on submitting a
patch to increase it but never got to actually doing it...
I don't remember if there also were issues with path length limit.

PS. This is only reason why I still have this NTFS filesystem and I
would rather copy files and delete it.

Best regards,
Dāvis Mosāns

