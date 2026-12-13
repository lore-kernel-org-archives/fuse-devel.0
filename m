Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.146.106.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193725;
	b=fOcPbY6W7B1pVJsW8tpbHUiOXS4cLcN7+a4e9bwRMcvqbA1T1F/ZWW1CK2HwZvo5m0co
	 KGzzn/4Zw92WQGTwKX4qeSrTDGSfWUmp8YgQFXPPHCrWeItdDnaihs1UsieARyOuL11Am
	 Z3GsGBO41POkqMXYJ2yOGk6ZsrojImINFajMn+TiEG8TgPuLke/O6SzcSzrja3y9laio7
	 tQ25heDZZYyzYwlL2RDCp/WUlJhfhSb+WlwUo7pEz6IdS6gwMVJAkYYsfeT3kAB/tgdyV
	 0wAmfgrguH7F2O/hheSXVwIcjbbL6ZyiqwkGBJfCNhfzTLDM8ig7lfKPycgFrFR4VjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193725;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6edVxYEA0EnST27klhFpV+VjB8QjRQnaLXGUZselFas=;
	b=RY/jTMorgSVJXC8Sg3gSMJKCijfc58ExeDsyWqpgkplOoIEiBsL4fVe/Vii/3DSODdDA
	 Do1wDDswMJQc3dAwTOqGKHMmxYbKuWbgSeoqXrgXBfgdYr8T2hVhvWcPe6dazN+olnL7j
	 JH2EPdBFV9pNiSN9FzllI+GG2nC/aMPax51Bz9sz11peoJP6A5P0uvHiTVidlEZFB9WuX
	 iPbsNfYBb1qIi8nB+DBrO64x48CJqefFfjFjNVCBjasQTiNMY3Rz1R8Pdy1dzSYth+Gy+
	 GcbEyg7difu4KKXw9S8XKjndVLKcMWv3vIMKVV8rPGtc6UBvIzz1DA/GlZ6JAORrqXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=birthelmer.de;
	spf=pass smtp.mailfrom=birthelmer.de;
	arc=none smtp.remote-ip=62.146.106.33
Received: from smtp02-ext3.udag.de (smtp02-ext3.udag.de [62.146.106.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D4CD606A31D
	for <fuse-devel@lists.linux.dev>; Sun, 13 Dec 2026 20:28:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D4CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=birthelmer.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birthelmer.de
Received: from localhost (014-123-021-089.ip-addr.inexio.net [89.21.123.14])
	by smtp02-ext3.udag.de (Postfix) with ESMTPA id 252A2E018B;
	Sun, 13 Dec 2026 21:28:35 +0100 (CET)
Authentication-Results: smtp02-ext3.udag.de;
	auth=pass smtp.auth=birthelmercom-0001 smtp.mailfrom=horst@birthelmer.de
Date: Sun, 13 Dec 2026 21:28:34 +0100
From: Horst Birthelmer <horst@birthelmer.de>
To: Qu Wenruo <quwenruo.btrfs@gmx.com>
Cc: fuse-devel@lists.linux.dev
Subject: Re: Is it possible to support multiple trees in FUSE server?
Message-ID: <ax7-gqjV64JBabJc@fedora.fritz.box>
References: <0d2a3647-9686-4c04-bb88-bd2ce047d810@gmx.com>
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
In-Reply-To: <0d2a3647-9686-4c04-bb88-bd2ce047d810@gmx.com>

On Sun, Dec 13, 2026 at 07:26:59AM +1030, Qu Wenruo wrote:
> Hi,
> 
> I had an old project, where a read-only btrfs FUSE server is implemented:
> 
> https://github.com/adam900710/btrfs-fuse
> 
> One of the limitation here is, the FUSE server has no way to change the
> st_dev reported from the FUSE fs.
> 
> This means for a multi-tree fs like btrfs/bcachefs, we can not directly
> report the inode number to user space, or different inodes with the same
> inode number inside different subvolumes will conflict, and user space will
> treat them as the same inode, since their (st_dev, st_ino) are the same.
> 
> I'm wondering if there is any plan to support /dev/fuse mounts with multiple
> trees?

I have done some experimenting in the past but didn't have time to polish
and publish the patches.
I have experimented with different st_dev and with multiple connections
to the same FUSE server. The second doesn't need any kernel changes only
a FUSE server that properly initializes multiple conenctions to the 
different 'trees' (if that is what you mean by multiple trees, basically
multiple mount points serverd by the same FUSE server)

> 
> If not then I guess I have to implement an internal mapping to distinguish
> those inodes with the same inode number but in different subvolumes.

This was my starting point, too, but for me that got way out of hand
in the user space part.
I was trying to support automatic mounts of backup snapshots in the 
file system.

I probably need some time to dig up those patches and rebase to a current
kernel version.

Horst
