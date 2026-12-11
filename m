Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011155;
	b=cjVw6bjiTHOY+Y5QLUr1pG+2mjvvVOl8j6fPPDg2XaxYdi4zF8ZZd8ASeXYF3MF4SM8M
	 12fq9lUo+8Wh+yyqr+zlU0KvBvpJmLWW2egjlEY/MVi8gz7Ua6v6Sisdiu7asPveHTOKt
	 +njQEadlxpCiSUn8vl7xTV6mHrLXZgYGQ+pHnMbm7E502J/si4s7KNCeHx8cRboTnHppN
	 Dp+Qf1JFJwHdrWL0eroBnCTsmeM4idtn7L2K0+NYidS6tH2ZgdzEnhFMssWoM6eTXcmya
	 eBiZjFYyLKct1QLiEurn7eb8oBD348+g1AL5ZPu1nfOPbcBYj1cket8L0XeINwaR4ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011155;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=0QeBA/wbcGKxx0ls+EN6KutCi94oYH+AZLMWbt0DbIo=;
	b=swa1IxMyz3GFKNpF+Xilo9YDLzfm2n4JggicEeMBrlsVZo1gybaSL6QQbQLRQTnIT20t
	 DL6xdZ4pSJ0Bom402b12yEF4uUrYZAkVpALojOkAbB+SEepW9dM+NkcGZMH5UHiztXsaT
	 XYUxx2VPaLtVvRkALE4k+65XPhu1GDpBwgzlomqItNZLSm5z0la9LvBn+2sb1PdyP/10k
	 lF2Fvitq8P83WLjA3KTcTzSZzbhYAY5IOZHfPneSZoa97PlxxWNgyaH1GoDDj18M0EgLO
	 Og+clMJAIFF1Xue/X4KC9w0MckbIadFA836CXQRpVN1M3ji7jS6Id9PSNKE8s8535eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="G9/8Ub4f";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14E82606A325;
	Fri, 11 Dec 2026 17:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G9/8Ub4f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAC131F01564;
	Fri, 11 Dec 2026 17:45:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011154;
	bh=0QeBA/wbcGKxx0ls+EN6KutCi94oYH+AZLMWbt0DbIo=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=G9/8Ub4f0xLynBnX4xgn7A8aY790/gsuyWSa4jNB7RPToW8JjzQWA3bh12WlnrYkD
	 7B1wK0Vl93v/9YqOO8RStG+SuPx67U+Mj+A0g3q7zTZrN3wynzA8WZqvYsvAtX8ma/
	 MsLx8Ix+RkKgbf/qG/RhlESWmNL6VSC/Z/raa3ZWL+l1Axudh6ESOKI7HFqReura7w
	 AFA/ysnIoejOT/U0tS8YP4/bTLdm6XPdSWaAn2kmPA4OfZ5MNUQQge6miZCW9Puwk4
	 24qIcaAH4PRmiAnwSWBAP2Y2D8MXO21MRlkc/2XJ2ksNwSSDbRX8vVmWvfOxRRy+Uh
	 P83ImwWoc+MJw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96D92391B071;
	Fri, 11 Dec 2026 17:45:54 +0000 (UTC)
Subject: Re: [GIT PULL] fuse fixes for 7.4-rc7
From: pr-tracker-bot@kernel.org
In-Reply-To: <CAJfpeguQh+SULGR+6UxsTPmr2Q9R7HDjZS59xo8_0=e8mpj-UQ@mail.gmail.com>
References: <CAJfpeguQh+SULGR+6UxsTPmr2Q9R7HDjZS59xo8_0=e8mpj-UQ@mail.gmail.com>
X-PR-Tracked-List-Id: <fuse-devel.lists.linux.dev>
X-PR-Tracked-Message-Id: <CAJfpeguQh+SULGR+6UxsTPmr2Q9R7HDjZS59xo8_0=e8mpj-UQ@mail.gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/mszeredi/fuse.git tags/fuse-fixes-7.4-rc7
X-PR-Tracked-Commit-Id: a316cba8eb36442d3a7a9d077cae2ff0d23d5942
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 0ddb4dbd5ec9ca6bb74d2b820531c14dcd40dbf0
Message-Id: <179701115315.843299.4671901900530573518.pr-tracker-bot@kernel.org>
Date: Fri, 11 Dec 2026 17:45:53 +0000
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

The pull request you sent on Fri, 11 Dec 2026 17:38:37 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/mszeredi/fuse.git tags/fuse-fixes-7.4-rc7

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/0ddb4dbd5ec9ca6bb74d2b820531c14dcd40dbf0

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
