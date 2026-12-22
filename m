Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962632;
	b=eIy5tJxJrQOBBYs4+rTeYXwfrZ2qIF8+I9SYTjZokaGCbXPdR7XLsmfB5RLZa39u6cH6
	 Ax9M2OzgIbS7DfVACGNUSWRb68cbQKUYpS6CktvSexsvv/Xi0ukORCpueHzgHYFrLvvP1
	 rVLmnpbokhbV14Wa2Sh6dCFsFN81PwMSw7RzgGZZRwP/sRUeNikAIdvDVFNajt5J7JjTW
	 92fEWnH5vV0COYKRiKlQ8e8QTNF0UDM40xYM3LC+dlMVZMUbExY8eamVEUbpIAzLwOCoQ
	 BPlNvNy3AAHqW425SzlyTJUe4PJQqbVKVnMpTuyJ5T5V1y9rzQWr63gyN1+A1bq7yhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962632;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=rRhRFldFexf9kEPaIGviSTZhNVaYsyiF8zN+Tc/gHT4=;
	b=na7ZjURwDy9a49vhTcu5OtsZHlNRW7dD/DUGksrPDZhr3tkm0WWdsso3Yg8wtJwzcKP2
	 H9sZ1A4NTThBvFBR/lFyCI1dOYD7Mm1IZyraGfPp6JbfWQfXssEFIGRRCZyx44dx1yBRE
	 SR6X9Bip9f5pG76A3CvkrvcBoSqSrKHMM3hg/jF7pN5SBegr8drwAF/iyGuRRlJI6d7Pb
	 50BdxeoLag+Gcj66eKLAggJplMmV4dJFRRDwduqIuZWkr3BtbOGGxrQHrPoIuu84j2yeU
	 dfnbMhHsz13dZ3JpR7e418DHcrxxikPA2weus/rP8+HS6I0gEVJxwFDaBYZoN6ay+/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b4PislZr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B4F060A2603;
	Tue, 22 Dec 2026 18:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b4PislZr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7938D1F000DA;
	Tue, 22 Dec 2026 18:03:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962632;
	bh=rRhRFldFexf9kEPaIGviSTZhNVaYsyiF8zN+Tc/gHT4=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=b4PislZr2qrBP9HocipGUH0bkXyJCQMa0S0Ywl9beWJ7BQOB0T4D5RbtA0mc7DaYd
	 67Ige/0j2tk/zCqz76ISnaIvbSwBXhddDPovXV1im3n3BEXtRyyj5LqY8RajO2Mym4
	 TgGcekrkGXr9FeKugAqmdP+fc1ifcm2vS5dAiGyWxLflhDmF87h74GJK78W0yMEgLZ
	 VH8d10eXwj49pzHiBNlVlJfjIqLMQBXXYJ2lFn0ylxIsM6U2bmsu3+rhyby7LLWKnT
	 LLZLkmM9YIHi0OH/SotjUpO7Q6jicCTZv3MmjeE4ebUi/DAjGzg8wBhS83VZw2NmY1
	 oMw48/0yZGRDQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FCAB3808236;
	Tue, 22 Dec 2026 18:03:52 +0000 (UTC)
Subject: Re: [GIT PULL] fuse update for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <CAJfpeguZbREWgTae6-ALKJ5vY+qC7umH-Mij_fbVidWXP=gWDw@mail.gmail.com>
References: <CAJfpeguZbREWgTae6-ALKJ5vY+qC7umH-Mij_fbVidWXP=gWDw@mail.gmail.com>
X-PR-Tracked-List-Id: <fuse-devel.lists.linux.dev>
X-PR-Tracked-Message-Id: <CAJfpeguZbREWgTae6-ALKJ5vY+qC7umH-Mij_fbVidWXP=gWDw@mail.gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/mszeredi/fuse.git tags/fuse-update-7.5
X-PR-Tracked-Commit-Id: 485cabb01826ac645a668ca4b652a527142bd063
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: b337cc23176aef71a6aac1c4febd6974c2ba99c2
Message-Id: <179796263118.1050280.5954552470681728021.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 18:03:51 +0000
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

The pull request you sent on Fri, 18 Dec 2026 18:59:30 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/mszeredi/fuse.git tags/fuse-update-7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/b337cc23176aef71a6aac1c4febd6974c2ba99c2

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
