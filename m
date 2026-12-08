Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735750;
	b=40USzkmwBa5ETgu+52m/gvAbF0GqSZTD9HwWVf37yEeEq/rzMeE7a9MHAMOachleZtEf
	 N3HK0/dww0/YHHAB8nsWT4Yg59otX0kh7ZpHFI4SCHYM/TscDMr/G4TSdJRUeQZZJ4/oV
	 iB0iPYaGQzpuIb0JpKuzo/vF6UE9Hnw8BHGQ+MTOHqzhGaVAqRXwByrHxnrZ5oCGpw2K1
	 YGzzOm/CsLErNYyLlK1RadZ+4+qOOw9I7jlf3eAr1hMDzSwEnlInhXtBf7RGucPVvO22v
	 npDDgtFE/Gd0L3TRHPktR0lreRzyptEUj9tWItvXj/ru0jfdbR9z1tkbz4XuJ6wUomw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735750;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=OzeIpslnv2u/ywpRx1R7HPW/dgJhrgekXs3KbIZBvhY=;
	b=QLJqbxDXjUeYI1I5rE383PGwQAFijkfkyi4U21K7yM34s35aSjPiE/LRV9F4d+Ax7aDx
	 k4oPp8KTc69zNmvFO+ULKDsdrDW4yvYRTLGLvbWPAOL4XjuUym0r60apcUVokY9sgiewD
	 Y6QErIOXtlF564hum6Yjuqxm1RftPizH/SpWUR5DEYlnN9tk5sbNRWEhAnIKUS960xHWf
	 R3Aa4DIuqdngEDt5Oc+DN/pApnU9Y+30VDuC5VCiRuFpyhCIlWDQR2KZuWtrcU9bmFN3f
	 9gvdssCL0vReftDy0VkZlatqw3m3hVqD/wSmegacp9qdzPMtpJC+pbe+diVi8a65xdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=AwjYdrfQ;
	arc=none smtp.remote-ip=79.135.106.105
Received: from mail-106105.protonmail.ch (mail-106105.protonmail.ch [79.135.106.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B69C606A31D
	for <fuse-devel@lists.linux.dev>; Tue,  8 Dec 2026 13:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B69C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=AwjYdrfQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1796735746; x=1796994946;
	bh=OzeIpslnv2u/ywpRx1R7HPW/dgJhrgekXs3KbIZBvhY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=AwjYdrfQAnIu2kKYAKyIf8oMXbGIBSpbhqhf5XzAo0qtQEyVKX7CY1NmYm+wj11r0
	 68dBMNscsBAAMOYDaK4scets53IyUTW5FPQIm1vR6sMyhwI/tF/Dob0C6W7pyc2Q7y
	 HThgBIl98Pxfjcn2uF4TzZTG0b2avX28fd7rIWA57N6KrIHLxJJW27KV4C3KS5XhzE
	 5NsSI9TMGXXB5JxR6IO46lYjZDU7YSqO7zmh0p+JcTBTiIRoKXC4/SyxTER5y5R2um
	 q++8q9f6NkarGaUgH8WFjqNQ/v/Sy9uwYYCG3NKsb9XtDDrJ6izGdCLHMm7Hb7goJO
	 7WnBakU+xX17A==
Date: Tue, 08 Dec 2026 13:15:43 +0000
To: Jens Axboe <axboe@kernel.dk>
From: Yun Wang <arsenova@a7snv.com>
Cc: Bernd Schubert <bernd@bsbernd.com>, Miklos Szeredi <miklos@szeredi.hu>, fuse-devel@lists.linux.dev
Subject: Re: [PATCH] fuse: honor IOCB_NOWAIT when reading requests
Message-ID: <b3MpzsnO_HWQNbzcGKTAGg3Im3lWbahjuR0IOEqbeOZwoQurGckEnB2-nI-J6JMTzmir1JH5OnzAjBk_NUmyWzoCdlt_NZZXHLLggccEGpI=@a7snv.com>
In-Reply-To: <54c904b8-5bb8-4dd4-9057-5a6c295d806b@kernel.dk>
References: <20261207-nowait-fuse-v1-1-93cac973f9d0@kernel.dk> <8c72ffb4-5cf5-43c8-b81a-86f3687026e6@bsbernd.com> <91028593-3f77-4e09-8124-1b64a859cf02@kernel.dk> <e9d73266-ecba-4004-ab13-f48e82897e66@bsbernd.com> <52d79427-5848-4d67-9d01-827d3b55d0c3@kernel.dk> <96bc4bf9-2b05-4d85-93c2-a81afc58f9e6@bsbernd.com> <54c904b8-5bb8-4dd4-9057-5a6c295d806b@kernel.dk>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 7f306e2d665de5046906fc92794feb415a7d90f6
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
Content-Transfer-Encoding: quoted-printable

On Tuesday, December 8th, 2026 at 6:30 AM, Jens Axboe <axboe@kernel.dk> wro=
te:
>
> On 12/7/26 3:23 PM, Bernd Schubert wrote:
>> I don't think Miklos has picked it up yet and I'm also still hesitating
>> with the part in io-uring, because it basically reverts what Joanne had
>> added. Maybe we should do the other way around and first take your
>> patch, which is smaller and then rebase Yun's.
>
> I think that makes the most sense honestly.

Sounds good, taking your patch first is much cleaner. I'll rebase on
top of it.

Actually, I ran into this whole set of FUSE non-blocking issues while
digging into liburing #1631 (and opened a PR with tests for it). Since
I wasn't sure how you wanted to handle the IOCB_NOWAIT side, I left
that out and decided to tackle the sync-init parts first.

I ran the selftests from 5/5 on v7.4-rc6 without and with your patch:
11/24 pass without it, and 16/24 pass with it. poll(2), epoll_ctl(),
io_uring POLL_ADD, and non-blocking read no longer block on a
sync-init device before the mount, and the READ_MULTISHOT case from
liburing #1631 now gets -ENODEV after umount.

The remaining failures with your patch applied:

- Non-blocking splice(2) still waits for the mount, since
  fuse_dev_splice_read() calls fuse_get_dev() first. (2/5 covers this;
  happy to leave it for my rebase unless you want to fold it in.)

- A persistent poller armed before the mount misses subsequent
  requests. In mount.*.wake (epoll, EPOLLET, EPOLLEXCLUSIVE, io_uring
  multishot POLL_ADD), the waiter gets FUSE_INIT, but the first
  request after the mount isn't signalled within a second. Before the
  mount, ->poll() queues it on fuse_dev_waitq only, and epoll /
  io_uring don't re-queue wait entries later, so it never gets onto
  fiq->waitq. That's what the forwarding in 4/5 is for.

- fuse_uring_cmd() still sleeps until the mount with uring_lock held.
  With your patch, a NOP submitted by another thread to the same ring
  100 ms after an early REGISTER stays in D state in io_uring_enter()
  until the mount 400 ms later (or until the REGISTER task takes a
  signal if there is no mount). With POLL_ADD or READ in place of
  REGISTER, the NOP now returns immediately.

- The fasync case fixed by 1/5. 1/5 doesn't conflict with your patch
  and applies cleanly on top of it, so it could also go in on its own.

> I sent out 11 series trying to sort these annoying lack of IOCB_NOWAIT
> support issues.

If I remember correctly, besides the FUSE one (#1631), the other
missing IOCB_NOWAIT case reported in liburing is tty (#1623)? If you
don't mind, once your patch is in, I'll follow up with the FUSE parts
it doesn't cover, listed above.

Bernd, regarding the io-uring patch (3/5): the uring_lock stall above
is the main reason I touched that path. Before I send the rebased
series, could you share which part of Joanne's change you're most
concerned about preserving? I'm happy to adjust it to keep her
intended behavior, or split it out separately so the rest of the
series isn't held up.

Thanks,
Yun

