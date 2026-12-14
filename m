Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263559;
	b=FXGE1Y17XDado7diTTLFU3IN3OVs3sScQG2rLMVnvZwhVJz85S/JxW3BICDL8B/0tLr4
	 wJCVs8JqiGRP8oVNROgUGqHjqd3WjoWpQx9X02Fz/SGIyJ7i0Eayo33MiRrgQ31vwOKHp
	 fX5aQ+Ile1gZeT9kiSLzIMRXlshSTinR4lyBXXNTdLOlQaP0HWibWvczI3qALW+8t+kNk
	 YKCQTtRHWnYc+eEGLkqel4deng2AuNRHGm+0ZJ+onkBzJ97WgMEwh5wV5lVGsWRDAFRVg
	 Slca+AazBteCs65mFgK8jWfNyIlDsYwvVGWAIMd4UtRqPb80dfNad26Q87UJ3v9HxLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263559;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=u0NWptBDAaHYy9zxM2Q04I0yv0/NLCwg6tLAXHJxSfU=;
	b=n5MUE/H5aWXyT1ImS77mUCn6rn8jONTopmCY2bWPs4aPWHM8rJ3z9SLvj6yvMOlGmniC
	 jcxJm3zgpXlpLAh77u/DWmte4hPcvVyoR4CE4CaA7POg6LqHdyoyiNJTxrBog+I9JO73C
	 wEBj30MCAEyvRajKJ9fhywMw8/42ZLeNqsES7esZaR4ocrX1DeEUF9CwqiTwvsVZQJmet
	 sTjOOFxeXFrwjBYxFaQRBk9se3wMdSzVYsK43v75+DKjn1Aa2A0nIOGxw8Q8rM0PDwZpV
	 QnNwlGOf9qipCFJ4jksr8a9PoCksbobrvhNSXffXfpiQxzYV7KxSE4EKk3qcj9XJr3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JOcCz3T6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22247606A31D;
	Mon, 14 Dec 2026 15:52:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JOcCz3T6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32E1E1F01564;
	Mon, 14 Dec 2026 15:52:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797263558;
	bh=u0NWptBDAaHYy9zxM2Q04I0yv0/NLCwg6tLAXHJxSfU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JOcCz3T6qaPdxiqzeO90EvK+MiaROp3paVaj+Sdu0KQFLIivICkFJzWq1zw7IHmnV
	 uk3C6hECHiIeumqG6yXBMk1m5AjNHs0X1hU1utQ7qzgfK9PlWETx09UJBwyMmCkPKX
	 5lck/kzWV3Pu+kl+bx+r5FFYJ/NB9LL6+BVrhZcV/vtocHGb/vRllcaaInbGu4EELF
	 NPoYGGoAk6aPpJqWpFy2y6BE4+GA+LI2ZuNl420E2GB7SbpkKFvjdvbLS717Vjd6EG
	 grG1zLn7gGrO5nwb2aHJLArnEIOpro8gzMNNQBQO+5DFnmKIsGdO7aVKNgfYXsd+Uy
	 Podl4kyFcGq5g==
Date: Mon, 14 Dec 2026 16:52:30 +0100
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Horst Birthelmer <horst@birthelmer.de>, 
	Bernd Schubert <bernd@bsbernd.com>, Miklos Szeredi <miklos@szeredi.hu>, 
	fuse-devel <fuse-devel@lists.linux.dev>, linux-kernel@vger.kernel.org, 
	Horst Birthelmer <hbirthelmer@ddn.com>
Subject: Re: [GIT PULL] fuse fixes for 7.4-rc7
Message-ID: <20261214-kompendium-rustikal-verlust-ad9408534061@brauner>
References: <CAJfpeguQh+SULGR+6UxsTPmr2Q9R7HDjZS59xo8_0=e8mpj-UQ@mail.gmail.com>
 <CAHk-=wh3-ok2GkVPZOawGtRme_TTUcLC0tKni0j76=X9yr55cw@mail.gmail.com>
 <5aa3ed39-b38b-4a8e-963b-993785364fd1@bsbernd.com>
 <CAHk-=wiR6iY9xqtbMMH30YQ14mQx14qxL+SZ=rUUw-SUMYbJPg@mail.gmail.com>
 <3441dcc3-3666-4d04-8434-29811fa548b7@bsbernd.com>
 <ax0J42Co_HQS70Gm@fedora>
 <CAHk-=wgP=0wbA4Hpm3GZEjR3QLvD4an5s7yfDZqCBqQ6zv-xgA@mail.gmail.com>
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAHk-=wgP=0wbA4Hpm3GZEjR3QLvD4an5s7yfDZqCBqQ6zv-xgA@mail.gmail.com>

On Sat, Dec 12, 2026 at 09:04:06AM -0800, Linus Torvalds wrote:
> I get the feeling that we'd probably have to make the whole limit be
> per-filesystem, and I'm not convinced it's worth it.

Yeah, I'm not sure this improves things in a meaningful way. And it
wasn't the actual problem with readdir() performance per se.
