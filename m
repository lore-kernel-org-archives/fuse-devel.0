Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797546319;
	b=eUCsMEjfFNa94eRytW5V2C/SPV3EBpS30kBYFy9HM04dHuBKOnsTYfCZrnrmZXu2PwXn
	 3LiA8K1MJCwkJ6NBgvtG0mmqY5MAIskIqnkYF+uwecV43XFXjoCPSRPoG79eVOE4zGaPd
	 gg9nwGdf8nAId9XFsMT/7bUIrO985KztEW9spB/mgkMouw2xKg5iaRWvJwCRd2BbjTgc8
	 1ilYUHq8UBZUyg+wTD6StRQdJsdMe1WQwvzk+qBV7RxSRNjq8/Z0rU3Xlis5NJQIP0zRc
	 7uYKc8v34dEezoH0jySosFbXgmDj9UkNa2x19Lav+y+0rpoR7vNve2ZIRqxJtFT7wNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0jSv3NDYzmUtpCUusQ68mz7kAUP6apg6P+U6vtcktcQ=;
	b=zlLj8lwBbN8ee0xWqtatw6I7lKKFW4U0Et7FECC0tMe+VFDBFz4Gn7n7Y6QKVTskTcbb
	 UJ+//cK/f2ik+5BD8PAa5g5b9daL5spiQVjE4H+VfnwXxIllmCaxNtFy1Ous57y3nT4QK
	 n25Y2Yr86/MEvNKjIGrgsDKPxfdoLeAPEMk80bOxZneacPTziz2nq/MmQaA0jeVV1QP5v
	 rp/vZ4uPFhjti7YcetR09/d3Z/i2P169Ok53Fd6f/zK5XeWyeXWCwHAxlTtMnCqDOhCie
	 /9q0vxVs7JyLv0QySbkpzQlJdZw0SWyKEc21pTOEL5zfUZUjtIJ6GZ5VbnPcFlx/Yug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fjJ4lkMK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E62606A31D
	for <fuse-devel@lists.linux.dev>; Thu, 17 Dec 2026 22:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5E62606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fjJ4lkMK
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ec860521d9so888691f8f.3
        for <fuse-devel@lists.linux.dev>; Thu, 17 Dec 2026 14:25:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797546317; cv=none;
        d=google.com; s=arc-20260327;
        b=hSeKkGkcsmQCYjGCzbdmed/FvUx7o8Fnpn83+z5EPFwJnAqGRM7P9LuXaA2OMBCgrK
         ANSEiaUbEHlGG7zYVL5CDd1YbLUinZyGuS3iGuoQOGL3gP3AZV9THYzQ0WkI/1+/LFyc
         y8fF47+T9p+7FJtM2tu393GH48N23SRiGJV029oQ61IqlgU3Y704TzNEh/pnjBJOj3Ty
         Rd5UjJVbixI6jdRR2HqVRpjCl3903/KEgtBg2urTYBPYWjHkjGQ4CBmVSjPhDuVytSVn
         Qa37vmZKElmXRzGLjbYfUUJSnC/HvvyGb6o19xdO5QKqi1XVZrjOS14puGRvzLFYV6p0
         rvkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0jSv3NDYzmUtpCUusQ68mz7kAUP6apg6P+U6vtcktcQ=;
        fh=Li4Av0mSQABprWIHJ9/9WS+NNAV18n+GrgyXCgY/Lf0=;
        b=pyu0JK/kF1ePgLkEtIy6+nc9OD0/nw+M+85prWZ/zsVLhpRjxBjB62jwWCzZo5sr+K
         jipPaK4x16cFmPZKsC8C3SuVprvXKEXvQ7HSDgNa6pCrl7Sty30hAWzlLzQ47Q36Q+3u
         4DMzta+TxQYfR7UBg6jAg2WUpAThQLfuTyNjncbkWwRvbBY+RCLq5EsVOMP+fHfkQQz4
         xh9nWJuSUAguI91chAOEYSwULgjxlwj0t7ZFxfe7ZrkWS0pNlyk3zBuD8I/Eh0SQey1U
         TvCYibedpxAuITPdwTuBc9dQBb9yVzbUsZZ6THH6o7wgdjhMqwOEBHqciqiztZmhp5Uv
         LzUQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797546317; x=1798151117; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0jSv3NDYzmUtpCUusQ68mz7kAUP6apg6P+U6vtcktcQ=;
        b=fjJ4lkMKprf0eIMVe78Vl6muwU6QqQwHWtp0s1tzysgaFWZxQpH85ldcjrmxRYs4F9
         i+v2y6k/zFGj7hjFefl1+QC7WjwCaJnzmkMGGgBEtVrBliUWcyOE4sbMQ7riRyYsThKP
         heUaSQISVX9VeFidEnY4FBsTQSKHFDS/XUxVwpJgbLf0KaWHvkwI6mDatkq92mNKA69G
         1mO1bVFXWY3dYvmvJn7m7hdJYNCYJhxVpIvPZqEEM4qWf9ponjDBg5DrWryg83k1TBN9
         FZoAfhwWVyPu1ImvY7x5mEvJGt7V8a4NeVu7x8Xpdz5UyR6yor12mEOsdVH2GlvC54JE
         ehxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546317; x=1798151117;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0jSv3NDYzmUtpCUusQ68mz7kAUP6apg6P+U6vtcktcQ=;
        b=htWOOrC/bPbkN5Q3OztWl8gWMpKGncFmWvNAiltH4R/iLsXVVxkvGXcjkDT6Fn3mft
         ffG3WCLgUKWUMQwIKwvjwahAxv4b5uTKSZmyfKh7xDWrTinjLQszmaUd5hvIdnUEdsey
         WQeXKZdA/n0sxf4qVNZeQ7x+vsi8PJ434cFhXnKrH45DCTuzM5ORyuosiDENl5kOpdTm
         WLtUSwxam6KPqnDosTfLi8onGDxlXCCTmnNZIk2NRLz3yPqgddoYs5lZ8idnCw9IyjwS
         iaIWgUlar6S8dJIQ7QA5QlU0lYEXjkyB2dx68tShUfIKOKxhsKC1AHbM8WCd61FUGE01
         CbSA==
X-Forwarded-Encrypted: i=1; AL+hErEpwhCTyucgcj4R/7D3OB7z9Mydo9lvZUMt66U5/MGwNQ+1yXlLze/1OVpSPGfOM2SEch5Nthq7mNVI@lists.linux.dev
X-Gm-Message-State: AB4q+uEeWXYUXyT/rdmDozhZDRL3Y08p7eQgxgzeA2QTFH4iy0J7jPbu
	HCx5yeBfDFanSRqEnXyuEy0TQlzyjHQMRtgajJly+PCYThU6helZBvHoY4gKXQlgqjoWxeUlLfg
	W3WDHx4X+Sc0X5MEfznueWAVdr/EnsaP9O9ij
X-Gm-Gg: AZFdTZevLRbgQ6CqpsmVssCAtUpUMzAjuf9phkYQ3VKQpUVwLqvNuCuYGNei8sNpufy
	RT717fAIfi5pUszYcvN6/UDejrmZgmUWgZf5Dqqwj50OFesFNBKaX3LKEuvWisck2s5HYrrh/Zq
	bp6GbPnRcaIddiQPgwaV3xNFOfJ7CIwrQDvSHIft+n3KU1VEGcHCW6QqzOM/r5FmqH/wiIK4d0u
	0rlHTgX2MdOLATGgkXGIggeejvKp7sGTOMygNZwSwbZtf64/tBWAfPQjZa0uwv01OgIp0K70hzG
	W9otCtdhIcG5TSyt9yBhtKipdz8fCkhVOskxB40icShySQpR0+ViJ+vylhycOYAloZq72XcZiRb
	lPcxF4YwTvtsStvdezSJxFLyro2Jo2Y3ZnBg7ZledhGxd+baIlFWRDNgGYxGQq48FME2hfrR8aT
	UnWgw3Xf1xdk+ToKoqhonrWbvk6QTz73VmbOBwIimR
X-Received: by 2002:a5d:5f50:0:b0:4ab:6077:32a5 with SMTP id
 ffacd0b85a97d-4ec1ecd4b99mr5489133f8f.30.1797546317139; Thu, 17 Dec 2026
 14:25:17 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <ebfRTFG2HXFFO_he0mUbbrm3UfXxz9MzgsRk8SgCrfwtBwaZ391vkLsUTCsUdqHmJU8f84f7PGL0BqBqzsrosvJJYD6vdoPvv_cTxgreGfs=@a7snv.com>
In-Reply-To: <ebfRTFG2HXFFO_he0mUbbrm3UfXxz9MzgsRk8SgCrfwtBwaZ391vkLsUTCsUdqHmJU8f84f7PGL0BqBqzsrosvJJYD6vdoPvv_cTxgreGfs=@a7snv.com>
From: Joanne Koong <joannelkoong@gmail.com>
Date: Thu, 17 Dec 2026 14:25:04 -0800
X-Gm-Features: Aa3M54rRYIKRfSihPvHXmhogXgM-jmHmz3xeu1burNVbpu--ixDIE1nwQ3hg4zs
Message-ID: <CAJnrk1a-mPHroyvdtC1+cFNSHYzQMX=HA8fdRc-GVE1QJCf2eg@mail.gmail.com>
Subject: Re: [libfuse] zero_copy_v7 branch: wrong data on zero-copy reads and writes
To: Yun Wang <arsenova@a7snv.com>
Cc: Bernd Schubert <bernd@bsbernd.com>, 
	"fuse-devel@lists.linux.dev" <fuse-devel@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 6:32=E2=80=AFAM Yun Wang <arsenova@a7snv.com> wrote=
:
>
> Hi Joanne,
>
> I have been testing fuse io-uring zero-copy with your libfuse zero_copy_v=
7
> branch (42950a8) on v7.4-rc7. With passthrough_hp and io_uring_zero_copy,
> reads return the full length but never fill the caller's pages, and write=
s
> to an existing file put wrong data in the underlying file. No error is
> reported in either case. This appears to be a libfuse issue. No kernel
> changes are needed to fix it.
>
> I know the branch is a draft, and upstream libfuse does not have this cod=
e.
> I am reporting it in case it helps before you submit the libfuse part.
>
> The cause is that fi->zerocopy does not survive past open. sfs_open() set=
s
> it, but _do_read(), _do_write() and _do_write_buf() build a new, zeroed
> fuse_file_info for every request. do_read() and do_write_buf() in
> passthrough_hp therefore never take the zero-copy path. They use the
> bufpool payload instead, which a zero-copy request does not have.
>
> The kernel already indicates which requests are zero-copied through
> FUSE_URING_ENT_ZERO_COPY in ent_in_out->flags, but the library does not
> check it. The attached diff saves that flag for each request and sets
> fi.zerocopy accordingly. No changes to passthrough_hp are needed.
>
> The attached script compares 1 MiB reads and writes against the files on
> the underlying tmpfs:
>
>                               42950a8        with the diff
>   read, O_DIRECT              all wrong      ok
>   read, buffered              all wrong      ok
>   write existing, O_DIRECT    all wrong      ok
>   write existing, buffered    all wrong      ok
>   write created, O_DIRECT     ok             ok
>   write created, buffered     ok             ok
>
> Newly created files are fine because sfs_create() does not request
> zero-copy. Run with:
>
>   sudo ./zc-repro.py build/example/passthrough_hp
>
> passthrough_hp may also abort with "Received invalid commit_id=3D0" at
> unmount. That is a separate issue in this branch, and current libfuse
> master no longer handles failed CQEs that way.
>
> There is also a smaller issue with option parsing in this branch.
> io_uring_bufpool, io_uring_registered_buffers and io_uring_zero_copy are
> bool fields, but fuse_opt stores an int, overwriting the adjacent q_depth
> field when setting io_uring_zero_copy. Passing "-o io_uring_zero_copy"
> alone or after io_uring_q_depth=3D8 results in:
>
>   io-uring queue depth must be > 0
>
> It only works if io_uring_q_depth comes last. The attached diff does not
> address this issue.
>
> The cover letter of the v7 kernel series [1] uses the same passthrough_hp
> options. If those zero-copy numbers came from this version of the branch,
> they may be worth running again.
>
> Feel free to use the diff in any way you like.
>
> Thanks,
> Yun
>
> [1] https://lore.kernel.org/fuse-devel/20260814185946.3679478-1-joannelko=
ong@gmail.com/

Hi Yun,

Thanks for your interest in zero copy and for running your tests and
looking at the code. I haven't prioritized the zero copy libfuse
changes and I think that branch might be incompatible / have other
bugs after the restructuring landed in the bufpool PR, but if you need
the zero copy libfuse changes by a certain timeline, I can prioritize
cleaning up the branch and submitting that.

Thanks,
Joanne
