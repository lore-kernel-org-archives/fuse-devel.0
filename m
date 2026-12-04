Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796385208;
	b=k4CBkoiKvrI/JIgZQJpO14BjJXNta+qGnaRPyigc9qRLV0QDCbdvM56i0SvCzgEXZpoC
	 /HRNsk9LzOd/rZkJUbWdPGonRV2jIAKJizgdBjQPDeuQcDWhONVtH7HJH0SVzivfCAsOO
	 D7y8m/HiQ2g0FfGWeVp7SY2VVTKd1fUYLD29t7oG4vDYBQ9fajzWkM9+RvomOozouXo0q
	 hdvXnTMLR5oPJkTZMom+hasmnSiFxonyvLE+h73KMFgRc2/GzbabRuhIupH8+5L8jtRog
	 cA8Ml3xoD7N/OiopqWZDEwoxQ+TrgZ/hDxJr6KjTWjJSBQkrwqMLMz77ttTW8UTcbHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=m7bXU+y2l0zlQolJvuSHR7EivtjWPEuEi31+NbLA720=;
	b=tljPa3bscvTZ9L32bPcYGgw9uc6eKz749c8aoAx5X6lBwqVampoC9ToIApUce6tlEXmE
	 X3ZCx2wwMiyVdcHCyU6f7rQc765smhrnlvOTFPnfoxv29bgQ/qt+EMB3wnGTlWoXNSaaM
	 ZQrCc7QUpcXmCKnBgm0TsL2so5/tRWVbPlj1FVgXbPwjEmZmrrCkwN33cGMPsc2btT7OE
	 buNy6+P5djCRTE4gC8pPNvd+eQ61cWhyqSem+23lC6avA0wwC0hUy7Pz4i9o3X7d6qdyY
	 kWonlHbgVISb5g1qBtAuOFp+1X5rm6Kp/+lSghQ/TZe8lxD9K+gu7LNvja0RFZ/ahJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ne9yK0X+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C125606A339
	for <fuse-devel@lists.linux.dev>; Fri,  4 Dec 2026 11:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C125606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ne9yK0X+
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bab10842f8so1282301a12.0
        for <fuse-devel@lists.linux.dev>; Fri, 04 Dec 2026 03:53:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796385207; cv=none;
        d=google.com; s=arc-20260327;
        b=GSfDXuz8+M95LCmvSDuENy2K/to26cwdBOt0tAuv3jux+fTc61CvxU4uC9kh+YVJdq
         AGnO2KLG6cIVHDqzNnD7sdxclW3F7/sp7Q1gQZMD22AOBoVvDorZTzLpxcQ/OJytVpnI
         tRr01O7rM47WeG5hSlfsq+F1cnjAmubIGiE/4vg8rXg4mxxKdVuoEpYBon9uFek4XlBo
         E57V7KE9apoWBP6b7VnUUmsdq/Wkc2+I+lQO7/Ab+CyyaxZTFfnNcmuPBPtSrfZ0Jz4l
         e3yBqkz07qGQDcDtvjajYnDjjGAjpgnnPvJpgCUCjf/6+6vDkax1oytr1pZm1Rr3/HDJ
         vKRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=m7bXU+y2l0zlQolJvuSHR7EivtjWPEuEi31+NbLA720=;
        fh=3iUAE2Fr81FhShfGFDlJVnJSggT6aHnsWZlWDdiBCrw=;
        b=nvJqdTxwobY/1g79Hf6NbSmSrgc2vtiM6au7hWqJBGJ8wzgQWg2V0+5i1ziJRcEOG4
         Yb0iSXTazG9tll3iR1syM1tVDJl/bwxfBknprfd1dJS5Cdm4TyBaRujZ/EJJdcMFgqeg
         lo/gWbmGUfliC4FpLiIW2lcdQ3NY+Z5we3dGCpHO8ahkM77dPKK4EN+3/M87kK9/oG6G
         4TWwgImRULnoYQJwOfTepoGTkxTS3WhnqOKAlxX4cAgZSnhYq5CGBX1IZ2V23fsAJMq5
         5mse9mgmWHvM6lr85yuO5jhpD513D1MzDWG95XiIzZQlIH1AVWMgGOeR1DB08c+YPXd4
         xRGA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796385207; x=1796990007; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m7bXU+y2l0zlQolJvuSHR7EivtjWPEuEi31+NbLA720=;
        b=Ne9yK0X+ixmc2yCYI1EAiTn5/HiwZE2M9u7znrjMbwZUacuK4Lr1Cu8UhU4p+zTNdJ
         xqFN+EhOLWBPwobKNzesxrzHq+ZnrYXNbVdx1qmoWoBv7y++Met/HWaCChHnHI0aGqtz
         LpbQOgpR8UusKCWXoTFrbrFmrThW3kSt+tFkOm8tl7/cAUs986/GbZfAEz3RrgvgDKKp
         P5fJdX3DN3439mptN6Pv9EZTCfzO+FcrQYhzrLobR9b6iqG4x1IXS5Qr1Kldrlknz5y1
         UHHVTI7EzuWFlQGSZ4bwPkOaugyi6nIx7vh0M6G5o9Za1UYCV6oSdacBx7rALJJSr0V4
         H0Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796385207; x=1796990007;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m7bXU+y2l0zlQolJvuSHR7EivtjWPEuEi31+NbLA720=;
        b=xLhhOipAHn+Sao+HudZ4Z8oSDQoTRNStrXnoeVLoxlVZVD2z4zF6R5HZz5QWd7VCz/
         xOMVfHnCe3JlTkKGZz5z/gAr0g8o6B2gRjjM3jFkhzZQdZ4WAUi3PaVSAsoiI7aKXmXz
         c+7KkKTLJDMdc1pe35UY6qNi4bW6XeL8od+Ufzuxru5OsiXfc6XVbJGjj67orjWtnuiA
         e5lZr3kVvhKcBadBbu0gsoJCSbK5if7eNUq/Fq+qIauOx+AgwKopAo8ntSwSUC37xV80
         Mckd5bvyqweX4DLsmeva1vgMW4n/fQkbW3K3zuJqpwzQLP26GTHzh3GX/MBtDPfMNyy7
         7LsQ==
X-Forwarded-Encrypted: i=1; AL+hErFQ2paK9yz32kEHRWr3frypzXa6fhNWem13dLL53A4Iv8wCwSDHmW2nrREasEM3xVTmOXcrEMahverX@lists.linux.dev
X-Gm-Message-State: APuU4Z+dFDNWlUIjvQNSHQ1fzWP1wOqnaZOhqyrj5mgebOyEX1WUYR9I
	7MoBgQTkXaSpjgVgbuU4kU9nVizHyp6Sr3y8Wf77pkl3n4pLyJRhwgtptoh01zsszt2XGcnYxyY
	lwO8c1ja7H6sZU26H1CRWpGk/D+6LlSU=
X-Gm-Gg: AZFdTZc5du9qRFQh1quE0+voy+eSUs0ocHdSfX6+PT4l4j9BHMTEp2XHqgbBeSkjweV
	h4153J1qm4+jKwyvSXunSjI7KHbsCuELN0LJGM0SajqUs6QKwjwXDtm7XurZbNrbfMyLKPir2b5
	OYUdnZH/LlrEPErV+4a9CS2SwGf4beBN3/AaSuBwkUlyPrBCg17iVtJuGXb2KJIemeUJh6uq0pm
	u2+3MELdc5cWPslZBdgCg6zIoVo0DL25Lq/wOoRk17b+nDRCbhLDlkmcrFnh9T/zg7BJ4gNNOwT
	asXwYv0LhRsAF8XjrT6ID8iIwQ3voHXYPkzwuYYQKnRMNyOHVColxwrm3A7WrECs2NliCtyTnWJ
	v7RUpholTryFznJkB8oXo3EljRK84E4xB9lNlyRw3blsIp8gGTiJcFWznQb36OnmqD87c5g==
X-Received: by 2002:a05:6402:104f:b0:6b8:968e:a07b with SMTP id
 4fb4d7f45d1cf-6bc9c68ba90mr2409457a12.10.1796385206229; Fri, 04 Dec 2026
 03:53:26 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204-b4-ovl-disconnected-revalidate-v1-1-f9bf277d1a43@gmail.com>
In-Reply-To: <20261204-b4-ovl-disconnected-revalidate-v1-1-f9bf277d1a43@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 4 Dec 2026 12:53:14 +0100
X-Gm-Features: Aa3M54qyWxjuSlKnDpWFMi8aONryy_cyYPQXGNDNGTgqOx5yRnNbhZf2jKTXwp4
Message-ID: <CAOQ4uxj=9YRXBSHnRMre8F-RE7y4DzZBRHCNGtwwwo9JwN8Vjg@mail.gmail.com>
Subject: Re: [PATCH] ovl: do not revalidate disconnected real dentries
To: imeoer@gmail.com
Cc: Miklos Szeredi <miklos@szeredi.hu>, linux-unionfs@vger.kernel.org, 
	fuse-devel@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 4:19=E2=80=AFAM Song Yan via B4 Relay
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
> lowerdir this fails persistently with -ESTALE: since 6.16 (commits
> 2396356a945b and 5a6baf204610) the d_obtain_alias() dentry has epoch 0

So it is since v7.1 (when both commits exist)

> while fc->epoch starts at 1, so fuse_dentry_revalidate() returns 0
> immediately; on older kernels fuse_get_dentry() invalidates the entry
> timeout and fuse_dentry_revalidate() sends FUSE_LOOKUP(file_ino, "/"),
> which fails with -ENOTDIR.  Because ovl_revalidate_real() turns 0 into
> -ESTALE without dropping the overlay dentry, subsequent accesses keep
> failing until the overlay dentry is evicted.
>
> Reproducer with a FUSE lowerdir:
>
>   mount -t overlay ovl \
>     -o lowerdir=3Dlower,upperdir=3Dupper,workdir=3Dwork,index=3Don merged

index=3Don is not needed for the repro AFAICT
decoding of origin happens regardless
(I don't think we have a way to opt-out of it)

>   echo copied >> merged/f
>   sync && echo 2 > /proc/sys/vm/drop_caches
>   stat merged/f   # ok
>   cat merged/f    # ESTALE
>
> Skip ->d_revalidate() in ovl_revalidate_real() when parent =3D=3D d.  The
> upper dentry is still revalidated as usual, and a disconnected lower
> origin (or mount root) has no parent-child name binding to revalidate.
>

Thanks for reporting this bug!

> Fixes: 5be1fa8abd7b ("Pass parent directory inode and expected name to ->=
d_revalidate()")

I think the bug predates this commit, probably:

   Fixes: a9d019573e88 ("ovl: lookup non-dir copy-up-origin by file handle"=
)

> Cc: stable@vger.kernel.org
> Signed-off-by: Song Yan <imeoer@gmail.com>
> ---
>  fs/overlayfs/super.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
>
> diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
> index e61aab199..51150b4e8 100644
> --- a/fs/overlayfs/super.c
> +++ b/fs/overlayfs/super.c
> @@ -104,6 +104,15 @@ static int ovl_revalidate_real(struct dentry *d, uns=
igned int flags, bool weak)
>                         parent =3D dget_parent(d);
>                         dir =3D d_inode(parent);
>                 }
> +               /*
> +                * A disconnected lower origin dentry or mount root has n=
o
> +                * parent directory or real component name to revalidate.
> +                */
> +               if (parent =3D=3D d) {
> +                       if (!(flags & LOOKUP_RCU))
> +                               dput(parent);
> +                       return 1;
> +               }

simpler, before dget_parent()

        /* Like the VFS, do not revalidate a root or disconnected dentry */
        if (IS_ROOT(d))
            return 1;

Thanks,
Amir,
