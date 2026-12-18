Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617216;
	b=zIinJ4KX1Y+wUr63QJq1tuKC9AnGoiWWhGNSUjQh4opTpy7J3y9wj0pqm0VvKcwHFiqs
	 mL6wVmnnutNjhX2PUtZEb0PO8t0tRR8s6MdwSamNKAMo+G2u+wdJBsn3E9lNKI7ZegaoJ
	 HJAr4BYQDT/hzzPNdDUk89YZwyuensU1nzL60hXX2BepK2xXYK6U9Mk7PB0hei1mQOa9F
	 QeLFWZ3uY+fKjNSMF49VKtUROr1ASMb2n2QgAFtPY/FpeFwB4UNiUQpRpagnC7sb/InJy
	 OhFW3RS+bv002wBdVrlR7/35OqbfwCEPPxXRCNGVDTb8u9PRzkxCLrwKwslrYsPGRwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617216;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=qrpdgEXvHsRE6AyjhOVXMLAs7d+7opyYvfiSzDosg8w=;
	b=YXF731kuaco4smADs5cukEAOs1DCoKKq43ca7bOHgo0vXPVdDAEwANSeSNWv1slHnSLg
	 poriSPp8TxDdDXQN5StgWEmOHvFkJUo0D23+jYcXaqAFBrEgvMji8PMNUhFYUV5z9XUsz
	 q8vVSvwM0gklFaiX4E4DXdM97g5GfGsnAOJRj+5Y0LQjIPeW5y7sl91qMGFz475FBpmLG
	 lwvSeypCbR2KDrKFkQxisd+RjsFkPbx0q3ZSV7BXQX/Uq06yNOg6/eGZAJehbk27J9ytd
	 +ugfE45j4vALsNOQH3rDFWuS6xCybU59kE0PZNexsAxXlkYaf/XAJAAJ35Y2GM1P/Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E2BztZnh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07E2D606A32D;
	Fri, 18 Dec 2026 18:06:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E2BztZnh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8954A1F000D9;
	Fri, 18 Dec 2026 18:06:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617215;
	bh=qrpdgEXvHsRE6AyjhOVXMLAs7d+7opyYvfiSzDosg8w=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=E2BztZnhAg9mkpWsPzoQk5a01Jmj5mSA4IGDKEiKQrMClgRg117Nalm3V2SXTne0y
	 e0sw1x3Dftc4NbJITCebKHESS6Ci9nXMNOgkWAnT7EXAGjXfVfxyEh2OAFiysHzRZV
	 iemSOqOa05Jo6xY+efSQoZ/7Po/w2Gtws4wN3TMGSTlytOUfKzKL2OiuHL25IMtRMi
	 d+gzI6ZYw9ZuvdIFlGqPb0xAMLhFMIfw8HBFTsr7FP2c8gzps2RAZZggVPAcvkd2IA
	 lTH8ih0Lxv8PrExV/JQ0jbAAV8JrWHD0tCtN0Rw8wvA3hMm+MVeq5HuTbC6IvT5Ok2
	 he57m7kas6lMw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FCBC392ECF3;
	Fri, 18 Dec 2026 18:06:55 +0000 (UTC)
Subject: Re: [GIT PULL] fuse fixes for 7.4-final
From: pr-tracker-bot@kernel.org
In-Reply-To: <CAJfpegvTnTVFqpPFaQpOQncZy0xcSEK=z9kz-NTWz-cR-f+hPg@mail.gmail.com>
References: <CAJfpegvTnTVFqpPFaQpOQncZy0xcSEK=z9kz-NTWz-cR-f+hPg@mail.gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <CAJfpegvTnTVFqpPFaQpOQncZy0xcSEK=z9kz-NTWz-cR-f+hPg@mail.gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/mszeredi/fuse.git tags/fuse-fixes-7.4-final
X-PR-Tracked-Commit-Id: 5983268911d2a13d417856b573bf181109798a63
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 21eda3ea57c561749b61dfd15776c6da0dd9dc74
Message-Id: <179761721400.1850146.14728234639973116838.pr-tracker-bot@kernel.org>
Date: Fri, 18 Dec 2026 18:06:54 +0000
To: Miklos Szeredi <miklos@szeredi.hu>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, fuse-devel <fuse-devel@lists.linux.dev>, linux-kernel@vger.kernel.org
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list

The pull request you sent on Fri, 18 Dec 2026 17:51:53 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/mszeredi/fuse.git tags/fuse-fixes-7.4-final

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/21eda3ea57c561749b61dfd15776c6da0dd9dc74

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
