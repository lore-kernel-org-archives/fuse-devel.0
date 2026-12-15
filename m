Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797363398;
	b=sEsQJqbVkgefr52jgIWg90MF3YhSqC9L45o7FghtuW0grT9YcmlBXigfbQHwZSEGoIGS
	 y4HVFntsK10S8WSRsCzEUN33fcobEJ5G47x/j7RsJdqDnjX3Bx5SUbdwQNafn7eX5fDif
	 WZv6uyuuvGs54W/0Mu4FYyUXeVynKQmNGu1h08Pw+0/Fm0wZN+yW37FoFw+QcKupAYKNH
	 C1TBHuG9E6knaHRZne3PiAOGNtcgKJKkoESPDIy+HDgY3FIQGJtX0pJH3cj6K4rEaIlEH
	 GbJDdghB/4gkQsBBVIqusDlsGBbaSwH7+WUAWjcwaVRUCQQ6aek3r/TaowO32Qf6rEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1CInlw7FFCOEqTxDw6NBTOnlH1x/U+8x0CjAEjpyUqU=;
	b=5qf6ffwQ0ZrHnHQisJc6a8trYKA/AeAQZzCGfxQgOVSMZztOvemMS0Q0EWwkQBP5SQ6v
	 9ZuccTUyT+8ZmcDiDpuLNaGgQSo1cN2Jf9htIPz+YTrJiXErcoi1E97Yto2iomPS4dWBy
	 8UKLv7+4aB+VM2OTjUW8CNLkC5MZJq9c5M3M+P0BJjCg8qVdgo4f75tY48UCZU520gz4T
	 kwEqZBQPGwtRxUcgjVIRJm/sZzHVGaTyag5Qarj1u5emhHtUQjVDDxQXstFcsVMOjjg8y
	 VhyO8FtZfxWl04WIM31srWlm/hEIt14I5JyqkHYkf5a2ebMY8Gj5/Fnp1uskJTeMEvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gyy3LnL5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1762D606A31D
	for <fuse-devel@lists.linux.dev>; Tue, 15 Dec 2026 19:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1762D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gyy3LnL5
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-491971ac844so921321f8f.2
        for <fuse-devel@lists.linux.dev>; Tue, 15 Dec 2026 11:36:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797363396; cv=none;
        d=google.com; s=arc-20260327;
        b=crpUUjzijQcUsD6RdRLdi4pbaoirVp1UxdGAkupse8dW7NmNGCcZoPxVp0qW/smFI2
         5/kCi7cwyzXe8Z9CGj2Uq8H9Lqh4RlSgCp0WjWAMQtGEbvfT+W+i952jKJzQlCPQhf6G
         OW61f5fTexteJby06LtFHq2WkL0m5WBv6oNLgNgRN0ZgFNa8B4OcLvjrmlZ2h+tOPP57
         gXte2+UFyutPie3W87NABwuDgF5DUtAy6EW1HwVi9jyiKOPJLS3NeekNPTf8LKw8KEkw
         zTVuZJNvMw3bVe20H7gTwSf47ZURNeWijndv9b4Hs50zAdZtG0Tw2BqasZcmVfHb7HGO
         yTQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1CInlw7FFCOEqTxDw6NBTOnlH1x/U+8x0CjAEjpyUqU=;
        fh=3k5Y7yH3cYc7fGqlYOjXlGI3R6jGv02KunH4L/jfnM8=;
        b=iGLCCmwNuvK8EdFZIg6pb9FeC587nNCajoxOjpuEg3TFsWvW5OSAax7KxFxyKzO2zA
         mKm/8LEF57VMV8LE3VVecBxd+vHLyIL8E3p2CmmM4CG1657TCTuLLw25wZ0cJ/l07Nvb
         egvbZU87YBqozd8akKJ7A63wNlb32/kyHwEMlULD4q4PksVJq2gGbDiYxAXKsSOVNUWf
         MaykZdBDe3b1Rof/Y8lnebtthEW5aptd3Yc4RHVq945m/azljCkKN30PU8+JA4LEYrS7
         kAAGFvTAmSwZtWjA0+VKzz74uVGfWiVrBS3qawzG5X1lOsyAZSC+KTqHMQt1urjqpu6T
         eadg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797363396; x=1797968196; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1CInlw7FFCOEqTxDw6NBTOnlH1x/U+8x0CjAEjpyUqU=;
        b=Gyy3LnL5sDdcmFGvHicNDkWhGvuVJYKMi2a+7WzHKADGzLT3M3zQLcZy/dHdHsmdoI
         XVtHozfsTAUb1i4catKob//37gVbOfdbwPqIgHUl5QfHbd6SvA+HmAWTJ/WQmx3kJ+tm
         cVLd5QrA6TvMCsTNTjSjafAYiww1npI63W/xZOosrVgIlI3HA+b6KLUF39nd5fumpBWo
         mXfDPQw2mZyQ2/CcMkMFVxkoC8lwKHK22mnjep8NgoBw0CendVBG/WiCDrbRXWZJug+p
         0UvjgtT8bkFdQo4IXw6Rd8xpETSKiUALZC935aoDHpRktPCrzmYrEeHPApGTJ2/DrJTj
         JrLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363396; x=1797968196;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1CInlw7FFCOEqTxDw6NBTOnlH1x/U+8x0CjAEjpyUqU=;
        b=yWpas9CbuTIhRmYLdGapaMIEeaol6aSPo16Cpby7XHnyYFiDKD55CSr1Ww+BhgcwV2
         UFTIfiZIjSgr3F93BTcwRDai5fkZEhcDBJXtMJptIIxR412J+2jQPcRnf0NvhCM6SOPV
         RYfhNHKQZ9QXw5gUSJ3bIl/QFgahh+94scKW5btmeLuxKLQVVfnvuRO4RrvSk1pGXV0E
         ri3KQmsmivdQvC+VMO0mpyBdaGgr7q/pcdCliGu+VUhF5JbSFiLTJjQyOdLxR3/wPcSO
         2mp+kYCLD7/yUpEEVg/zywEVHB7FhFNwv4PEJoFDGp3V1Pcmba7kL5lp+eoOY7zT/cFv
         sqkg==
X-Forwarded-Encrypted: i=1; AL+hErFcQBIub+dADCycbL/BMSxtL13fLRKb7vTpZsUfyqihgdX/I7SCnNR2naMiaGxWdw0o/vtc75fT7OoK@lists.linux.dev
X-Gm-Message-State: AB4q+uHkkHsB5bccgGOurLSI8N86CmXUJQNomeu0a8sJ+mDgeM5FH34y
	2qVuN6CmHCSwWy92n8l7qhyNcpSUb1w//TdEH5ftECTjsTqezk6KLLla8DqG64nVylLpvp5Shph
	QEW62OOui6OvExIKudAYULzPrdBClduI=
X-Gm-Gg: AZFdTZfFDjaFoPbm0jr3bqYx4r/c5Lnq9rhP8OJ69CrlNlJlCtngB13lHorWlq+/0Lj
	A88Vmz/Fw1qbBjvf+U8Qe9L3ZEvoaAjls0r5IV+ZPV9o6baP6qD79eTfBYElQzh7K3d1twnz8Cv
	UGKWIbX8m5AWVt6xftJQzy1EpC9hWOi01hnY0eHbRyNrzl6VqxG6zMpRTkcDi1OXSHJJQzGNhZi
	2eiD9pw5ZqGB/jmjSIz3o0Tj22J3z1v2bvS0daqsa/jkqqbs6yVguoNvl++0G0cXYNOz7kOzRiI
	3gQKVbdSR3tc3JZNWdBQymTryRe7RyVNZWFrDyczDa4moGTylGveFU31mnZQEOADeRPIwEVLlGU
	nJTYVbFVWD2pJBwXU/XK6U7BstAG/ZJEyySpp1RE3IOrYZYFOJASPIIjdMXSjLVpEyIqoE57HmU
	wro9zRKQG9xtLHbfnBZ+VMf/9NB6Xd3lSgaEy/KtrN
X-Received: by 2002:a05:6000:2482:b0:4e9:23ed:9400 with SMTP id
 ffacd0b85a97d-4ea59f8a012mr573574f8f.6.1797363396324; Tue, 15 Dec 2026
 11:36:36 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201100323.2958149-1-kurath0307@icloud.com> <20261201101031.2981145-1-kurath0307@icloud.com>
In-Reply-To: <20261201101031.2981145-1-kurath0307@icloud.com>
From: Joanne Koong <joannelkoong@gmail.com>
Date: Tue, 15 Dec 2026 11:36:24 -0800
X-Gm-Features: Aa3M54pSrQ_Ki1tl9-sKNkSRCgxekkP1Oho5_xZLa28kTXBI769q4tgfYKVBkic
Message-ID: <CAJnrk1YRibb0Rkyej=-2v4Cop+pp+C+mrKJZd+WTvUdzztKEAQ@mail.gmail.com>
Subject: Re: [PATCH] fuse: keep a write-back error of the data for fsync and
 close in setattr
To: "Yuxiang (Kurath) Ji" <kurath0307@icloud.com>
Cc: miklos@szeredi.hu, fuse-devel@lists.linux.dev, regressions@lists.linux.dev, 
	linux-kernel@vger.kernel.org, jlayton@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 2:10=E2=80=AFAM Yuxiang (Kurath) Ji
<kurath0307@icloud.com> wrote:
>
> Before a SETATTR that does not truncate, fuse_do_setattr() writes the
> inode out.  Since commit 0c58a97f919c ("fuse: remove tmp folio for
> writebacks and internal rb tree") the write-back of a page ends only
> when the server has answered, so that write-out returns a failure of
> the data and clears the mapping's error flag, which fuse_flush()
> checks: the call that sets times or mode reports the failure, and the
> close() after it returns 0.  A program that treats a failure to set
> times as cosmetic, such as mv across file systems, then takes its data
> for stored and removes the source.
>
> When the write-out fails and the mapping recorded a write-back error,
> leave the error on the mapping and go on with the change, so that
> fsync() and close() report it, as they did before that commit.  NFS

fsync() should already report this without the patch, since it uses
errseq (see file_check_and_advance_wb_err() in fuse_fsync()). Could
you confirm with your test?

> made the same choice for getattr in commit d19e0183a883 ("NFS: Do not
> report writeback errors in nfs_getattr()").
>
> Found with a test FUSE file system that fails write-back requests, and
> reproduced with fuse-overlayfs over a full upper directory: since 6.16
> mv across file systems warns about the times, exits 0 and removes the
> source.  Building the commit above and its parent showed the change.
> Assisted by Claude Code.
>
> Tested on v7.4-rc5 in an x86_64 KVM guest with fuse-overlayfs 1.16:
> futimens() and fchmod() return 0 and the close() after them returns
> ENOSPC; mv reports the failed close, exits 1 and keeps its source; and
> the writer's fsync() still returns ENOSPC after a duplicate's close, a
> child's close or a child's exit that follows the attribute call.
>
> Fixes: 0c58a97f919c ("fuse: remove tmp folio for writebacks and internal =
rb tree")

I think this was already possible before commit 0c58a97f919c (eg mv
writes out a large file, background writeback sends it to the server
and the server fails some of the writes, then the write-out in
futimens() consumes the err, close() returns 0 and mv removes the
source). THe commit didn't introduce the data loss but it made it much
easier to hit.

> Signed-off-by: Yuxiang (Kurath) Ji <kurath0307@icloud.com>
> ---
>  fs/fuse/dir.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
>
> diff --git a/fs/fuse/dir.c b/fs/fuse/dir.c
> index a04d93d5f..895cd0e0a 100644
> --- a/fs/fuse/dir.c
> +++ b/fs/fuse/dir.c
> @@ -2212,7 +2212,19 @@ int fuse_do_setattr(const struct mnt_idmap *idmap,=
 struct dentry *dentry,
>             attr->ia_valid &
>                         (ATTR_MODE | ATTR_UID | ATTR_GID | ATTR_MTIME_SET=
 |
>                          ATTR_TIMES_SET)) {
> +               errseq_t since =3D filemap_sample_wb_err(inode->i_mapping=
);
> +
>                 err =3D write_inode_now(inode, true);
> +               if (err && filemap_check_wb_err(inode->i_mapping, since))=
 {
> +                       /*
> +                        * The data failed to reach the server. That fail=
ure
> +                        * belongs to the file's data, not to this change=
 of its
> +                        * attributes: leave it on the mapping for fsync(=
) and
> +                        * close() to report, and go on with the change.
> +                        */
> +                       mapping_set_error(inode->i_mapping, err);
> +                       err =3D 0;
> +               }
>                 if (err)
>                         goto unlock;
>

Could you check the file's errseq in fuse_flush() instead, eg

           err =3D filemap_check_errors(file->f_mapping);
           if (file->f_mode & FMODE_WRITE)
                   err =3D filemap_check_wb_err(file->f_mapping,
                                              READ_ONCE(file->f_wb_err)) ?:=
 err;

that way close() reports the error no matter who consumed the AS_*
flags, which also covers the background writeback case mentioned
above.

Thanks,
Joanne
