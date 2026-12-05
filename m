Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796474439;
	b=ZmS9ek7zcI2hv86SZ8iOffinyZqPfQBSgKXGLzdrTRRGg9V1BXJra+kt8Gh3qlDkNZ+Z
	 oHEgE4aBlRHgdeJ4r2nmmWB2Nnzdv20SDMxRMH5jmZu5lxni341DZ3OBKmbI/D8Gs+lr2
	 falgTnJFa0To+qPsJCmXoVW4foYHS2clXkjCph2MuMoU0cvJ+1jkZqPe9TD04KxwltCXp
	 7SA2SEUrM/S3JEjSAorilzkaZjKimBOYqaSuv5kju3dJ+nHaxqngNdJMr6Dkw1fbdA0IQ
	 Bl2UrotnoFZ8goCtw94Vvg+EWb5doYNl75B7tJ3do+tx5XWGAoCTeagesVd0WRu7HWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796474439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=joS3rJbKVW2P5s9oHHjLGcfNA6l/EPnktilSO2BY1ag=;
	b=GucU61+JajB2z9JEQXi23i7yT4t6XG9M7o3mMp003LvliNLbYzcxmn4EJnr7AWeMr0Xs
	 KYiInlMxzHmcM1KtZIfs4kAUEe7oAjlz/0BuEhi1F1SsT5ZqhhEEdENAR/tUG0cTEM8qE
	 XQMzkTjZL9OwDoK2C/XU+Ffd+TVsGeOiyFVXvjA+3kBibcGSxdIgKouqHyE+kP8i8NpO/
	 BKSMf1KCTsHlt+xc/MBiPRp0udVqW66r12E44NBdvi8BIj7zpNT6AZdAUVRtLRVIp63AU
	 KS8D+23QW0DfLQFzWV5l4rvSUtRYMSf1fARO+qnc+NjOIE6LxGC2JK6n+gcwIMWDrsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NUA0nsRg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FBAC606A333
	for <fuse-devel@lists.linux.dev>; Sat,  5 Dec 2026 12:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FBAC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NUA0nsRg
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bc4867022dso1983034a12.1
        for <fuse-devel@lists.linux.dev>; Sat, 05 Dec 2026 04:40:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796474437; cv=none;
        d=google.com; s=arc-20260327;
        b=XRnYsN0sI8lmBxwNGT2ESSGIm2tIF9Ny2fLeeqDS4YSNxhha8gYWryY7CvHMdShujw
         UmFd3PO45J7QUWxtunKcoh/V8oN8cFfujXDiFEI7QHMteYuAqUVKB/NlmAJpPC9TITCp
         /wRTeFVs7a/a0K+l9hFxLIT7K8wSDKY+u6Ku0iuEYcNTdTM5vi50m+1QdCOBQ7T9F193
         y37SP+6c8PCKTO4zG0MFnftYOqDjRIpr9J7bg1D2Ejn8Cy5Wh8CcW+mto2oJFMM3Kup+
         pl3HC7CtEXkn3ozkxM/gLdLR5Pg4CGVdpoxOyndBKapyIv6YLLwaWzPUTcaXsjU12ciu
         3Liw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=joS3rJbKVW2P5s9oHHjLGcfNA6l/EPnktilSO2BY1ag=;
        fh=0C3ecOAAh5BRbdw/DdX1EbTkR9tpB2kVxQteoDsi0z8=;
        b=YRHUlL0xY8guQlRHRGmXMnAbVfnWzepStTwiTboW4jLSE8bUeO1xVI0qx55XJW/zhp
         y+/NVs0WSQSh0pGNWtarDVGYQzRm+j46eRSrZFCCxGMjdC6Od9meG1c9N3YQWUH4NN6F
         eag2Nk9PhpzpaAGvLDIlBb2jCATVo4p60hWO+vqfnqy6hBM/Ky++jqlTDTnZOnJ+qSY0
         tTEI7GRDbMIpNBjx9VXcTzfyqjW5Hq51mbVh1SuA5mrLDoKCfG6PUwAc3pNzXpWtoubM
         E4j2AEeaiosF+qj5l8Fj0tBtXmfRr+PajQeHjnZTKIZisMvyLQFjqizqm+m64BC0XWGN
         5oQA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796474437; x=1797079237; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=joS3rJbKVW2P5s9oHHjLGcfNA6l/EPnktilSO2BY1ag=;
        b=NUA0nsRgiNadYsVd8My5eti27otWV63Lu8lroI+1V4KlhEc7urWPepP3Fns0EpvusQ
         m8jgLAA+ujfTp6hR6lbLkZCJSztj0AwrQs9290frwdJUqgVgvb25uXMoAEXOKp12Xs8q
         NqhAUgqnOa1roxITDx4JI/3KOG9eAHKpOHhlVb/to6bO9G7RAkyJMhVRBDEP+XVU0jii
         MuJSnsJWpvsaE5TSmKpQLXMy+KnP2GbSv7DKVHoaWM5+yxZp165bQ6djrGHp1PLlgfln
         nOq8hCfkIL/9cVpxTKSkpFi75xRF6CpR993G4xWPBWnDcgqOvh+QO2S/av5wCq0DIFNj
         yocw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796474437; x=1797079237;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=joS3rJbKVW2P5s9oHHjLGcfNA6l/EPnktilSO2BY1ag=;
        b=ok0Hwl+hqYaIlj3KpAvjwrYupqD5rnhMbaIu58Xz1Sp4+VS2+FfYGlsTQXDgPLySmR
         sZtqde14HimCcVs3dUNGWHxMv3tUxX/46Mt7gZD1WLz9Mrv/jJ62u4u+Up6X+RF2SfSL
         NnKLV7/T+SOSHeCJp5HWecVWr/tTkmfXQGJgddL7UvLde6NqdsqDzczU819nJpPHw0qc
         EHjoodCEFjZycSge3RptxwOlixqgabBgqsilGdcdTWEFU9Xtu8HMfz20qdkv7RRncgEr
         N0DU+hiGyT1WFKi+E8M8yoZq5YedNMyMMiWP55y8CG95cG+gESXCdnTmDnXxaN/gMJHE
         fbJA==
X-Forwarded-Encrypted: i=1; AL+hErHo7Qx+aXtVxgIQxs5WiXzrJrRI0sWAdhxIZyS/9G7UydWNJuKQjvynurI0pl8XpB0kyu16TFMJYIWR@lists.linux.dev
X-Gm-Message-State: AB4q+uHqtGZrWqHqf9t89ix6YtXOxsfGRvZkt0UhuD+LLTea5iqmQGQf
	mNTohh1Qy7wFqN2WYFsSiTtjqYOMDN2XBsasMGcPQWUR3QH0nBsKycmmROQhCWUPlGOjJOjBd1b
	2V9YV17f2QH9RLgFNWGq1xV9k5wSplK9ChhcEmSw=
X-Gm-Gg: AZFdTZfsk6BPDwtpRGPwQ8UxGftCRG/Ts+XoXmLEU+j/EzHcB02srgKzOvsODn7wmWF
	/k52JFXEiu5PdSz3KGTNRdEDwrrj+TckEMcnrWvFYH3KysZgkzsEnTeq3GvsBrK9ymXpgZnbRHp
	cXtBbezvmyZF2XUoQL3oVhhVEqB9jFSbwDnd91I3edbpDEa0NRWbyTJlWClgyVI58cDMgYyQdzF
	d2xCWNdCzNCmyEhEgOm0V4gsz+2x/ZN37ttxe18K5JA3Tc3/JNvxK42rIRJmWDLQS8rMCk/ytWx
	rmKlxsD1ERCEB0m9NjmW8NMWq5Me7JXJBUcrNRaxYfBJy5becG3YZMr7kGKhyAmRppdTkhebxS1
	oOydHFN2ameNE7bNQllMEMFsXvnGscAJnsb45BZR4nj6CHSxgKepvmMTW7+9uwz13LiMzJg==
X-Received: by 2002:a05:6402:c746:b0:6bc:2470:e2f3 with SMTP id
 4fb4d7f45d1cf-6bcc1c0cdebmr2992368a12.31.1796474436771; Sat, 05 Dec 2026
 04:40:36 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205-b4-ovl-disconnected-revalidate-v2-1-29c6dbd484c6@gmail.com>
In-Reply-To: <20261205-b4-ovl-disconnected-revalidate-v2-1-29c6dbd484c6@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 13:40:24 +0100
X-Gm-Features: Aa3M54pVNq_02UNnD7x1kXoytcRVPb7eD7gpRdoDvdsWwnKpYt_gXjG0L4xVTAA
Message-ID: <CAOQ4uxgKFzFpNTCJFCfXmCa+TEw6_HNkDtM05LeX06HzSfG9kQ@mail.gmail.com>
Subject: Re: [PATCH v2] ovl: do not revalidate disconnected real dentries
To: imeoer@gmail.com, Christian Brauner <brauner@kernel.org>
Cc: Miklos Szeredi <miklos@szeredi.hu>, linux-unionfs@vger.kernel.org, 
	fuse-devel@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 12:14=E2=80=AFAM Song Yan via B4 Relay
<devnull+imeoer.gmail.com@kernel.org> wrote:
>
> From: Song Yan <imeoer@gmail.com>
>
> When looking up a copied-up non-directory file with a lower origin
> after dcache eviction (e.g. drop_caches=3D2), ovl_lookup() decodes
> trusted.overlay.origin via exportfs_decode_fh() -> d_obtain_alias() and
> stores the resulting disconnected dentry (d_parent =3D=3D d, d_name =3D=
=3D "/")
> in oe->lowerstack[0].dentry.
>
> On the next cached lookup, ovl_revalidate_real() invokes
> d->d_op->d_revalidate(dir, &n.name, d, flags) on that disconnected
> dentry, passing d's own non-directory inode as dir and "/" as name.
> VFS never calls ->d_revalidate() on IS_ROOT() dentries, and on a FUSE
> lowerdir this fails persistently with -ESTALE: since v7.1 (commits
> 2396356a945b and 5a6baf204610) the d_obtain_alias() dentry has epoch 0
> while fc->epoch starts at 1, so fuse_dentry_revalidate() returns 0
> immediately; on older kernels fuse_get_dentry() invalidates the entry
> timeout and fuse_dentry_revalidate() sends FUSE_LOOKUP(file_ino, "/"),
> which fails with -ENOTDIR.  Because ovl_revalidate_real() turns 0 into
> -ESTALE without dropping the overlay dentry, subsequent accesses keep
> failing until the overlay dentry is evicted.
>
> Reproducer with a FUSE lowerdir (index=3Don ensures origin decoding is
> enabled for FUSE's null s_uuid even when redirect_dir/xino are off):
>
>   mount -t overlay ovl \
>     -o lowerdir=3Dlower,upperdir=3Dupper,workdir=3Dwork,index=3Don merged
>   echo copied >> merged/f
>   sync && echo 2 > /proc/sys/vm/drop_caches
>   stat merged/f   # ok
>   cat merged/f    # ESTALE
>
> Check IS_ROOT(d) before fetching the parent in ovl_revalidate_real()
> and return 1, matching VFS behavior.  The upper dentry is still
> revalidated as usual, and a root or disconnected lower origin dentry
> has no parent-child name binding to revalidate.
>
> Fixes: a9d019573e88 ("ovl: lookup non-dir copy-up-origin by file handle")
> Cc: stable@vger.kernel.org
> Signed-off-by: Song Yan <imeoer@gmail.com>

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Christian,

Would you mind picking this one through vfs.fixes?

Thanks,
Amir.

> ---
> Changes in v2:
> - Check IS_ROOT(d) before fetching the parent in ovl_revalidate_real()
>   as suggested by Amir Goldstein.
> - Update Fixes tag to a9d019573e88 ("ovl: lookup non-dir copy-up-origin
>   by file handle").
> - Update the FUSE epoch regression version from 6.16 to v7.1.
> - Keep index=3Don in the reproducer (FUSE leaves sb->s_uuid null, so
>   ovl_lower_uuid_ok() disables origin decoding when
>   ovl_allow_offline_changes() is true).
> - Link to v1: https://patch.msgid.link/20261204-b4-ovl-disconnected-reval=
idate-v1-1-f9bf277d1a43@gmail.com
> ---
>  fs/overlayfs/super.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
> index e61aab199..94e1d00ce 100644
> --- a/fs/overlayfs/super.c
> +++ b/fs/overlayfs/super.c
> @@ -95,6 +95,10 @@ static int ovl_revalidate_real(struct dentry *d, unsig=
ned int flags, bool weak)
>                 struct inode *dir;
>                 struct name_snapshot n;
>
> +               /* Like the VFS, do not revalidate a root or disconnected=
 dentry */
> +               if (IS_ROOT(d))
> +                       return 1;
> +
>                 if (flags & LOOKUP_RCU) {
>                         parent =3D READ_ONCE(d->d_parent);
>                         dir =3D d_inode_rcu(parent);
>
> ---
> base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
> change-id: 20261204-b4-ovl-disconnected-revalidate-58343ebb61ce
>
> Best regards,
> --
> Song Yan <imeoer@gmail.com>
>
>
