Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.146.106.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065376;
	b=MrHisnJCjrMMW2POl5GDULidt9ixZWtSr6KJmYi4n6fuKwvAFOJSuGmpK5ZfMnbmLe1Y
	 VmqrM2tZfvrd1mE79kRchRwPCOpGiGgvZaBjJQZDGgKnEPNpiH+H5gbY6VNYitRVIz1oq
	 sbrx5TxBq9HUsXviHtHprADId2n/8CXls/I+O/X41cjzU1g5sJoFt9eqsnSRXutOGPc27
	 TJF49eIUeez4g6++VwGe64h8GxcDZYbkH++P2hG+oLATe2PrCEN+dPO6M3/0iI43AJF5C
	 /N1qLgzE8Qq/1TP+Ncy3Glosj8I1q0m9aYC/k/dI0pOtyiPOWHAiPiEdFNtdaHFYsmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065376;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WlbyXkAeTTbfbw+bwapksZpRhvYmAZwBrVwXZc4pfE8=;
	b=mq4cBcoTqMZdBjV1l1vwwlprpK7jLJX0FOl2NFI+CJUwUr3F1L26gRwFqP0dPsRNezC6
	 JoI0WvjpK1WrzBQVsV7xpncf3gPFzNAPYK2K+1r/4MnppH7wzwpVTgKf4TzFswRIWqzSM
	 rD3bP0jviBB23QC4DSax6bEiPCIIyZknb68xK2oRw/LVpC3CVjHwISRCI7vjE/NUN3/D4
	 jQnSihnWy2H7xm/ayk5wcg9zHU1+ZPqXXnoEgtE9CJtDJUzkOTrBdPMUELkArNMNN84RU
	 VZ1+xF8oBUW/Srp4H7X0SKQPzfgfjtiGrPGEGYv+YMjcdIekaMUDvPd9kjT/aDJFhpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=birthelmer.de;
	spf=pass smtp.mailfrom=birthelmer.de;
	arc=none smtp.remote-ip=62.146.106.41
Received: from smtp04-ext3.udag.de (smtp04-ext3.udag.de [62.146.106.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5DD0606A31D
	for <fuse-devel@lists.linux.dev>; Sat, 12 Dec 2026 08:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5DD0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=birthelmer.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birthelmer.de
Received: from localhost (014-123-021-089.ip-addr.inexio.net [89.21.123.14])
	by smtp04-ext3.udag.de (Postfix) with ESMTPA id 2A698E0253;
	Sat, 12 Dec 2026 09:49:25 +0100 (CET)
Authentication-Results: smtp04-ext3.udag.de;
	auth=pass smtp.auth=birthelmercom-0001 smtp.mailfrom=horst@birthelmer.de
Date: Sat, 12 Dec 2026 09:49:25 +0100
From: Horst Birthelmer <horst@birthelmer.de>
To: Bernd Schubert <bernd@bsbernd.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>, 
	fuse-devel <fuse-devel@lists.linux.dev>, linux-kernel@vger.kernel.org, 
	Horst Birthelmer <hbirthelmer@ddn.com>
Subject: Re: Re: [GIT PULL] fuse fixes for 7.4-rc7
Message-ID: <ax0J42Co_HQS70Gm@fedora>
References: <CAJfpeguQh+SULGR+6UxsTPmr2Q9R7HDjZS59xo8_0=e8mpj-UQ@mail.gmail.com>
 <CAHk-=wh3-ok2GkVPZOawGtRme_TTUcLC0tKni0j76=X9yr55cw@mail.gmail.com>
 <5aa3ed39-b38b-4a8e-963b-993785364fd1@bsbernd.com>
 <CAHk-=wiR6iY9xqtbMMH30YQ14mQx14qxL+SZ=rUUw-SUMYbJPg@mail.gmail.com>
 <3441dcc3-3666-4d04-8434-29811fa548b7@bsbernd.com>
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3441dcc3-3666-4d04-8434-29811fa548b7@bsbernd.com>

On Fri, Dec 11, 2026 at 08:48:12PM +0100, Bernd Schubert wrote:
> On 12/11/26 20:08, Linus Torvalds wrote:
> > On Fri, 11 Dec 2026 at 10:12, Bernd Schubert <bernd@bsbernd.com> wrote:
> >>
> >> And yes, I should not have increased the limit to PATH_MAX, but
> >> something like 3K.
> >>
> >> The proposed 1024 limit is too small for DDNs use case.
> > 
> > What's the actual limit for that broken use-case? I can't tell from
> > that code, and I don't understand why anybody thought it was ok to
> > begin with when user space programs literally use NAME_MAX and may
> > simply not work for larger names anyway?
> 
> As I said, I had especially tested with memfs_ll in libfuse and didn't
> find any application that would not have worked.
> As far as I remember the S3 name has 1024 as limit, but these might be
> special characters those are escaped by the translation layer, to max 3
> * 1024. I hope my memory is right. Horst might add more details

Thanks Bernd and Linus for the 'heads up'.

I agree with Linus here. We can adapt on the user space side. No need
for special 'stoppers' for this in the kernel.
It is not such a common use case anyway.

Horst
