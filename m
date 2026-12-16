Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430847;
	b=U5yeStLBMLzcwOBOZSe+3RrUsbroKF14XRLn18URtJHpGi8QM/0Y2GsgGa4QBgvge6+k
	 puKgaPwkmGH4csAZxHkdrSbisbTH20xC1D4f6tM16IpN+XfVjw1vPFlBMXvIUoceXRVRj
	 5CDjVNLXITNQ4FwLfbv/F6kHrF7QIp8rrOSgio4Dzz7OqICMxjEzPJ6au0ACXwgQtgEID
	 3yxtet8kesClgEhHNsJxeJOhCgDGkT8u8Az3+DD7+pbX1fkcFZhXlE/wq8HpC8x/e5YMG
	 EGqvfSM/8Ld2OOVO1Pom9qaeHxC+5XwRXNmeREhaMn+7avPad3+66Ruih/nWRtRFZ8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430847;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=+9Ph4gezMIWzQ4Nt8w9RConPp45a3TIZcNyE3M61J3M=;
	b=xfhm6s4jJhWpjIJYdk1owO+FlL+OrVgW1rn+tS7NFTH2O9RyDDW4piIj+JfpxFap2AFp
	 5P3LYGqXMSjdsoRf8lc3DstK5C3ft7Win2fno11ZAjH2JNc+VkvhazrgIE4g0XLwxLd02
	 NPr286il7w6YD5/tYjkYSeC9Gz25kw6zYwi9HjYsvVdn4v8htTIZja6nt38quElBnaCQ0
	 d6mTYD12IaGj5vj3TzpDYtInrNl9hm2EaP1QL2xPURjQECf+LWlwb/UTkG03kqkPZiNR6
	 sxuSos+AmB+GrfDZkjtW3WpFieta4UWY16kZK2stfP7uFLU1OwfLClZ6cA2tyITzZRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I84La/3e";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F80606A31D;
	Wed, 16 Dec 2026 14:20:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I84La/3e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9F5F1F01567;
	Wed, 16 Dec 2026 14:20:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430847;
	bh=+9Ph4gezMIWzQ4Nt8w9RConPp45a3TIZcNyE3M61J3M=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=I84La/3exbcJeQuzsQUR/K7aL1PPewroJsgL+Kcl8N5JIGeTbIEBV8i5yGqUNa10b
	 4CU9Dn8o2GYZZwHuBkCB29ly/HW9zzxfrEh2HBjv0BXytD8SIoP6EbakxXpFeA5+A6
	 /IUrxehTvVq+ZhuF3ldaXrZCH6+obmrdmzou583fkbahdAlTnKxIOiJPorVWZQ/x3i
	 DR6MFWgOq23Rtw9geQ2BRWV67i5rPj/GcnGyAclxLXawIkfsgLvSLbLp2NbxKfujvL
	 hecwtH3W3FAzgW6TJ7nNvn048W70pMh5Ch1IU6CXKhaRcK7wldv/Aqgx95OMqSg+Em
	 66mqiPQV48OAA==
Message-ID: <d0fbe98c7ca3c59ba244afd7310fd3f41f4f5b97.camel@kernel.org>
Subject: Re: [PATCH v2] fuse: check the file's errseq cursor in fuse_flush()
From: Jeff Layton <jlayton@kernel.org>
To: "Yuxiang (Kurath) Ji" <kurath0307@icloud.com>, miklos@szeredi.hu, 
	joannelkoong@gmail.com
Cc: fuse-devel@lists.linux.dev, regressions@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Eric Yun Lin Chiang
 <ericyunlinchiang@gmail.com>
Date: Wed, 16 Dec 2026 09:20:44 -0500
In-Reply-To: <20261216124658.524628-1-kurath0307@icloud.com>
References: <20261201100323.2958149-1-kurath0307@icloud.com>
	 <20261216124658.524628-1-kurath0307@icloud.com>
Autocrypt: addr=jlayton@kernel.org; prefer-encrypt=mutual;
 keydata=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
 QZIQXVeAA+smfTT0tDrisj1U5x6ZB9b3nBg65kc=
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (3.62.2-1.fc45) 
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-16 at 20:46 +0800, Yuxiang (Kurath) Ji wrote:
> fuse_flush() reports a write-back error at close() through the
> mapping's AS_EIO/AS_ENOSPC flags.  Another call whose write-out waits
> for the data and checks those flags clears them, and the close() that
> follows returns 0.  Since commit 0c58a97f919c ("fuse: remove tmp folio
> for writebacks and internal rb tree") the write-back of a page ends
> only when the server has answered, so these write-outs now take the
> error of data written just before them:
>=20
>  - the write-out before a SETATTR that changes mode, owner or times
>    (fuse_do_setattr()), for futimens() and fchmod();
>  - fuse_writeback_range(), for copy_file_range() with the file as
>    source or destination and for fallocate() with PUNCH_HOLE or
>    ZERO_RANGE.
>=20
> Before that commit the same happened when background write-back had
> failed before the write-out, and it still happens after an fsync()
> through another file.  A program that treats a failure to set times
> as cosmetic, such as mv across file systems, then takes its data for
> stored and removes the source.
>=20
> Check the file's errseq cursor as well, for a file opened for writing,
> so that close() reports the error whichever call took it from the
> flags.  Check it without advancing it: a duplicate or a forked child
> shares the file, and its close must not take the error from the
> writer's fsync().
>=20
> Found with a test FUSE file system that fails write-back requests, and
> reproduced with fuse-overlayfs over a full upper directory.  Assisted
> by Claude Code.
>=20
> Tested on v7.4-rc7 in an x86_64 KVM guest with fuse-overlayfs 1.16
> over a full tmpfs: close() now returns ENOSPC after each of the calls
> above, after a failed background write-back followed by futimens(),
> and after an fsync() through another file, where it returned 0; mv
> reports the failed close, exits 1 and keeps its source.  A close()
> after the writer's own fsync() still returns 0, and the writer's
> fsync() still returns ENOSPC after a duplicate's close, a child's
> close or a child's exit.  A program that checks both the attribute
> call and close() sees the error from both.
>=20
> Fixes: 0c58a97f919c ("fuse: remove tmp folio for writebacks and internal =
rb tree")
> Closes: https://lore.kernel.org/r/20261201100323.2958149-1-kurath0307@icl=
oud.com/
> Suggested-by: Joanne Koong <joannelkoong@gmail.com>
> Signed-off-by: Yuxiang (Kurath) Ji <kurath0307@icloud.com>
> ---
>=20
> Notes:
>     v2: check the file's errseq cursor in fuse_flush() instead of keeping
>     the error on the mapping in fuse_do_setattr() (Joanne Koong); this
>     also covers copy_file_range() and fallocate() (Eric Yun Lin Chiang)
>     and a failed background write-back.
>     v1: https://lore.kernel.org/r/20261201101031.2981145-1-kurath0307@icl=
oud.com/
>=20
>  fs/fuse/file.c | 11 +++++++++++
>  1 file changed, 11 insertions(+)
>=20
> diff --git a/fs/fuse/file.c b/fs/fuse/file.c
> index c64b2a8b5..2780322fc 100644
> --- a/fs/fuse/file.c
> +++ b/fs/fuse/file.c
> @@ -492,6 +492,17 @@ static int fuse_flush(struct file *file, fl_owner_t =
id)
>  =09=09return err;
> =20
>  =09err =3D filemap_check_errors(file->f_mapping);
> +=09/*
> +=09 * A write-out made for another call (before a SETATTR, in
> +=09 * fuse_writeback_range(), or for an fsync() through another file) ma=
y
> +=09 * have taken a write-back error from the mapping's flags.  The file'=
s
> +=09 * errseq cursor still sees it.  Check it without advancing it, so th=
at
> +=09 * the close of a duplicate or of a forked child does not take the
> +=09 * error from the writer's fsync().
> +=09 */
> +=09if (file->f_mode & FMODE_WRITE)
> +=09=09err =3D filemap_check_wb_err(file->f_mapping,
> +=09=09=09=09=09   READ_ONCE(file->f_wb_err)) ?: err;
>  =09if (err)
>  =09=09return err;
> =20

This shouldn't hurt anything, but personally, I think we should
discourage reporting errors at close() in all filesystems. It's
confusing since it can never work everywhere and gives userland a false
sense of security.
--=20
Jeff Layton <jlayton@kernel.org>
