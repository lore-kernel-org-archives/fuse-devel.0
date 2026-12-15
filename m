Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364264;
	b=gQDraZ7Z/hhDVzlT3c+mPbjpWeup/xR1QVm+xrQ6uKVrWlC+TWssVZ4+r0BGl5uyH58E
	 U8a+yG3I3oRuBX+w1tT7Wd2KUfv1nzey4kEeBoxlED9nxC6meFMcez5M7CbfEcQOXhQrV
	 n3VNfI0kgWq3TKhlhUK0p3mlUouF0TzliTNRTf2eH8+nbcDUDfQaAO5tMrcJQlg0YWRux
	 x51n+mE1LVL0aO2wzvypIhgjwyq1CUFyspDnFDN0I6QzEWSrW0wqhbNgIGWbUx/gnRz38
	 OsB5wDC8NNdZbh2SmSnRUCI/xUy5XUh2+ExV7y0o/WzfNbY88AAyUJJy/1QkZJgpf/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364264;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=E0ylcbc2MgWQrIHj6M8oJufBMyYVEDncmzWHgyn3Ygo=;
	b=fcPqiiG9ImbzzvsyJ31UOiwlbuL9DtVCrjMqbNsYXP0rfDtAMBbOPFKl9etNJSSs6/gm
	 DPwg+tNPgbO9MIquiywF0cMRjdXhRvmi08lXGgrXszXCaMS9mqpVTwMK114NzFEHLYPSK
	 IZxYu09pUMYeaDk/g4drnMtajJN2EIMwbvreuGQioHFkit0IcHmfOKtYQ2NndUFQaZHIe
	 agrk8ib429Dn6uVqEcc2ZjneU7DR+Jg928aDfWDTCE+WCfQkDFwQAY/ER3W64fvZYKEas
	 EyW9lky2Iq+0xE/uuyGm5EUM/Dg+3cZ/Z+YNxXgfRp+h8SZPZde4nfS1vkEjoCDp75g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BfpCZCf7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCD8C606A31D;
	Tue, 15 Dec 2026 19:51:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BfpCZCf7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6F841F00936;
	Tue, 15 Dec 2026 19:51:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797364264;
	bh=E0ylcbc2MgWQrIHj6M8oJufBMyYVEDncmzWHgyn3Ygo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BfpCZCf7WNi7IJhDWZekhY29FBaFutTKUrCxFUK37m5og0ZaiT4NcnNKJJK+ZOzTq
	 5ooMdvBN+L/53L8G4V6Vu+4dPQG0s+pqAjs0ViP/o8YELzO07BqXQXpeDnlo1K9dv9
	 Gj55cvSTWcI3U9hhNLXt/IMe8vOG+9FEcMFB1QArVugcaQ4f6Yr/nLX9DcwuWXMUrI
	 ksK8bZnXkm8nwFQG0XBTViqE+ohBPoKe+P9ZEupBX9og6WVoIX/QMN8aFrVZISO5kX
	 Ugm8RYItYsyDx+HDpJKj1BJhTTFMW5CO2N/EXokqNyAZeHfRmxi1YJP4PDAwZNKY1d
	 t9w+XdfCW6OMg==
Message-ID: <8329522c899cb668d073be38e43b6af6bcff26b4.camel@kernel.org>
Subject: Re: [PATCH] fuse: keep a write-back error of the data for fsync and
 close in setattr
From: Jeff Layton <jlayton@kernel.org>
To: Joanne Koong <joannelkoong@gmail.com>, "Yuxiang (Kurath) Ji"
	 <kurath0307@icloud.com>
Cc: miklos@szeredi.hu, fuse-devel@lists.linux.dev,
 regressions@lists.linux.dev, 	linux-kernel@vger.kernel.org
Date: Tue, 15 Dec 2026 14:50:58 -0500
In-Reply-To: <CAJnrk1YRibb0Rkyej=-2v4Cop+pp+C+mrKJZd+WTvUdzztKEAQ@mail.gmail.com>
References: <20261201100323.2958149-1-kurath0307@icloud.com>
	 <20261201101031.2981145-1-kurath0307@icloud.com>
	 <CAJnrk1YRibb0Rkyej=-2v4Cop+pp+C+mrKJZd+WTvUdzztKEAQ@mail.gmail.com>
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

On Tue, 2026-12-15 at 11:36 -0800, Joanne Koong wrote:
> On Tue, Dec 1, 2026 at 2:10=E2=80=AFAM Yuxiang (Kurath) Ji
> <kurath0307@icloud.com> wrote:
> >=20
> > Before a SETATTR that does not truncate, fuse_do_setattr() writes the
> > inode out.  Since commit 0c58a97f919c ("fuse: remove tmp folio for
> > writebacks and internal rb tree") the write-back of a page ends only
> > when the server has answered, so that write-out returns a failure of
> > the data and clears the mapping's error flag, which fuse_flush()
> > checks: the call that sets times or mode reports the failure, and the
> > close() after it returns 0.  A program that treats a failure to set
> > times as cosmetic, such as mv across file systems, then takes its data
> > for stored and removes the source.
> >=20
> > When the write-out fails and the mapping recorded a write-back error,
> > leave the error on the mapping and go on with the change, so that
> > fsync() and close() report it, as they did before that commit.  NFS
>=20
> fsync() should already report this without the patch, since it uses
> errseq (see file_check_and_advance_wb_err() in fuse_fsync()). Could
> you confirm with your test?
>=20
> > made the same choice for getattr in commit d19e0183a883 ("NFS: Do not
> > report writeback errors in nfs_getattr()").
> >=20
> > Found with a test FUSE file system that fails write-back requests, and
> > reproduced with fuse-overlayfs over a full upper directory: since 6.16
> > mv across file systems warns about the times, exits 0 and removes the
> > source.  Building the commit above and its parent showed the change.
> > Assisted by Claude Code.
> >=20
> > Tested on v7.4-rc5 in an x86_64 KVM guest with fuse-overlayfs 1.16:
> > futimens() and fchmod() return 0 and the close() after them returns
> > ENOSPC; mv reports the failed close, exits 1 and keeps its source; and
> > the writer's fsync() still returns ENOSPC after a duplicate's close, a
> > child's close or a child's exit that follows the attribute call.
> >=20
> > Fixes: 0c58a97f919c ("fuse: remove tmp folio for writebacks and interna=
l rb tree")
>=20
> I think this was already possible before commit 0c58a97f919c (eg mv
> writes out a large file, background writeback sends it to the server
> and the server fails some of the writes, then the write-out in
> futimens() consumes the err, close() returns 0 and mv removes the
> source). THe commit didn't introduce the data loss but it made it much
> easier to hit.
>=20
> > Signed-off-by: Yuxiang (Kurath) Ji <kurath0307@icloud.com>
> > ---
> >  fs/fuse/dir.c | 12 ++++++++++++
> >  1 file changed, 12 insertions(+)
> >=20
> > diff --git a/fs/fuse/dir.c b/fs/fuse/dir.c
> > index a04d93d5f..895cd0e0a 100644
> > --- a/fs/fuse/dir.c
> > +++ b/fs/fuse/dir.c
> > @@ -2212,7 +2212,19 @@ int fuse_do_setattr(const struct mnt_idmap *idma=
p, struct dentry *dentry,
> >             attr->ia_valid &
> >                         (ATTR_MODE | ATTR_UID | ATTR_GID | ATTR_MTIME_S=
ET |
> >                          ATTR_TIMES_SET)) {
> > +               errseq_t since =3D filemap_sample_wb_err(inode->i_mappi=
ng);
> > +
> >                 err =3D write_inode_now(inode, true);
> > +               if (err && filemap_check_wb_err(inode->i_mapping, since=
)) {
> > +                       /*
> > +                        * The data failed to reach the server. That fa=
ilure
> > +                        * belongs to the file's data, not to this chan=
ge of its
> > +                        * attributes: leave it on the mapping for fsyn=
c() and
> > +                        * close() to report, and go on with the change=
.
> > +                        */
> > +                       mapping_set_error(inode->i_mapping, err);

This seems racy too.=20
> > +                       err =3D 0;
> > +               }
> >                 if (err)
> >                         goto unlock;
> >=20
>=20
> Could you check the file's errseq in fuse_flush() instead, eg
>=20
>            err =3D filemap_check_errors(file->f_mapping);
>            if (file->f_mode & FMODE_WRITE)
>                    err =3D filemap_check_wb_err(file->f_mapping,
>                                               READ_ONCE(file->f_wb_err)) =
?: err;
>=20
> that way close() reports the error no matter who consumed the AS_*
> flags, which also covers the background writeback case mentioned
> above.
>=20

I disagree. Reporting writeback errors at close() is unreliable. It's
not required by POSIX and since most filesystems don't wait for
writeback you can never know whether the error will occur after the
close() has returned.

The only reliable way to get writeback errors is fsync() or
sync_file_range() (or the equivalent). I wouldn't bother with trying to
report writeback errors at close here.
--=20
Jeff Layton <jlayton@kernel.org>
