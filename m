Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797298296;
	b=SNolQNYZYUM7D4RfIsfo4zzkIJ//6WTEh+DNLdS2x1CyAfmO9X3+T7tT6Cpo2ynOzVJa
	 2OTUILhkaQLOHftS/1gzRGBEtCf41ChgtPgNKu8EghqWauz/6+sS62d2tY6NIpXiGfQpk
	 xRfCDg53qG4j1JLNIKYbvpe4qaziGNH1iBn99J1+nyOh4wbZ0MbamDTLqQ6n4Qo1FuPvu
	 R3IBRL58d7u/gQ2+1YgvTPH55mmPHXpf6hJ0PRd4cFC4UmfBUmquIdYMrEN2BlDrmUBP0
	 HX69WhSZt26mlnWmyUTvL29nfeksnTqW9fCeesNByeW3SbEIFcPswSHHJ2xOIDp1fJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=moE5TKbKR8oPFJpyVOPT9TrNJhtQFCbjUP5i+kE4PJI=;
	b=q8qsUk3Hj66VcYZnqNJyF3SRbVpzfxhIvPUdWG1bJuDMih2pF0VB/Lr6oD+nQlOnVkxT
	 BVk1bEQS3LATsEku40hlHXBU5CYN/+astQOp2ib7tbxH9cpSceoEpYr26Uy/KlztcFnwS
	 lI/1faE99TC6PCMALavNkv9ywhzvsxmdQzTeDImONrT/xomNZdE286eWhC4+SbExltL8x
	 qgGhuAKA0Ax9ovVl/uVtifZF96zguN08BenF6t4/Boq8jIChsoz3zeWF62RgzVETubRtl
	 9vVfbVSmS46fA79Rdd7pL2Mjfx4JXdKH1blDbiHTTpkgdyfMNphIG8soIJrlHl7JZgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C8DB1YXr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D043C606A31F
	for <fuse-devel@lists.linux.dev>; Tue, 15 Dec 2026 01:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D043C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C8DB1YXr
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48e3b22e971so115499f8f.0
        for <fuse-devel@lists.linux.dev>; Mon, 14 Dec 2026 17:31:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797298294; cv=none;
        d=google.com; s=arc-20260327;
        b=UqRXP19NLULy8628BnpaTA2DfbM/Tuh54LOt3luuesNkx+4Fg1wgp6MiNL9AjqWyjh
         5sQQQBn18/pctGWDR9HPVQwmnSDfh19uM+qbUYLFtCKkO0toSqaAHsttfTk0m8kdJmlN
         m6zdE2guwEwNPhrWClFoCdInInM0TbGJH2ztwrhVTTz7lht2/CjCL0eKzrXYocyb04QX
         gnt1gAVoBRAVmVL6ZqoD5+vV5Ts9w8XzctIYQ+jn0GA/jIbNpMmGaW5VBTf5K+cSdntI
         ViGLumhPF8Qr+UPPuxD4kKroeLgAJ7qWDYgsrnMQZvZZqZQqepLw7j7isxkazjzPmpJo
         Ybpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=moE5TKbKR8oPFJpyVOPT9TrNJhtQFCbjUP5i+kE4PJI=;
        fh=WzOfldzaGSZ04K7j7FU2GFCPcTVqTAN4TZgUoa2nLIc=;
        b=M1JH8U2/vso3lc7CzU0qRoqkA7ediKHY5x2aT4nuBL4ktGuo7ztHap47vm0CJ+VBVk
         PqZpvzWgQ99N/QSju9RQQpVTRa3nHB9yIm4B1Zyh3w7Pxw5lfg/nN97D/x/qWlvZSoZ0
         foAs+J7zsNszsOH4Vu83zIlYKFX0H6ZvUBzdr1rWBCNNYiodCBKsITmpXGU5O4qQr8oq
         hxRzlnfaxvNWYxHOYS0X+4eI6LZE/o2NXuk2u/ay5yMdatTFNP1O2V8DFQBBLZ/qYZ/d
         eyXsu1ZBh6d0haQgeDmzFZgfxTOGh7Gxwpz+Id0TgEGLoVrZFzwTqwuXazbfctPQrk6u
         Hr0g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797298294; x=1797903094; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=moE5TKbKR8oPFJpyVOPT9TrNJhtQFCbjUP5i+kE4PJI=;
        b=C8DB1YXro8L7oqwira2QeT+S8AJ+wjF+WP90vfo1PR/AmH38IdOcTpaHbkAHz8v3Ls
         s/Oow4F8AXzCYPFP/ZS+NnPWIqOXho7WGsLv3CETyWQX65CmNZ6h2I9Fkta7uYZ/0YrJ
         K8L36tK22YXs3fLXumwaEpqQh/peSX7aGZUU5cgTGNwDEGXqAW7xQjFHIHlwysW8Wr2G
         fEBDP/i1UEY8FNpjHRgi1FmgtjQgKUaKFbh7Ic6jCHnX2xQP/Fehb7vt+bjZz6L5GBH4
         0+HonjdAvR80OZJH+fQZydxdH6Lf2tzlt5nnMRGDe5c0UKAdkWJXjivAQWCqUdXjsH9c
         ctZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797298294; x=1797903094;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=moE5TKbKR8oPFJpyVOPT9TrNJhtQFCbjUP5i+kE4PJI=;
        b=iUzBVPKUqNUqtytL2psTUTOkK8hayclxYc1hrR5u5MRDvzHQEeH0Jml3eqpdEKtlgG
         HMGvtEJ/MgDBd6db6QVMEcVX9QwpcgQ35DkmiOtDJEA8zny8LT0w3WRyir14gXh61xv3
         tuAGdZA+fx0UfnUA5HFG1CP2yD+uYGTBcKN9b5selqdBVpI24Hmd8UpHI/fhGBYQCNi0
         BCGm0Mqc6TcK9TWRIlrUWCatBUrj6FXQ1IzAPpA4aQ9vU7C9enBq5zNgSSr5AKgka71a
         XA8UY7dnIuG94eDCzTKtIEVq1mLMOLbRyCKOqNuBbmrFmUMJF2Yo4plD6ZqXc/wzsUl0
         hlaQ==
X-Gm-Message-State: AB4q+uHk6J+lE/iXufoXnU++JRtlFMbzdbrEsQVQbvyxmP1J614qyoPU
	MZSa5vjx2uub49++liLxNJqcetRLeSEseFyIaaeq+TiqkDxJD/vVP6n6/wavsXyw/jAjwOhdhrk
	LkWu6gBBm1oBUrDZcedT8nIWd4JWgIaU=
X-Gm-Gg: AZFdTZdMuSoQjjEIa6dEOri2S7fg0SRpAaFcXDS0s4JUPasMh3zuw5dBprx2DNYEoii
	3fK8AHFEuUm7aj6GNtGdBjemuW12p2kAKfv/42iUMZr6n54xpBMrIaDijr5KbRz+T2FoNozFNNb
	GlzMphjnLJKZfLZAPW+tjU+8s9/NnR46YbdgddqO8FwYVekoUS30WWIppcHMvQKqnmmwZYiWGBm
	LtxyCwkcIJ3tVnhnB6MQtlvqNC6ZO6yc9DfvPEq16dXMI3Z2Z21SflkFytUZXc2yTF3op0PklXr
	jzE0hAzGDNjBFCG3LGBakPpg8EH3zXs6x34E5yXXzg8Y4Fa91Qqi7tH505BJ7JlmH5RYTtXMt8W
	KIB3k/nqjcT6cyMDEqZxxlYkGBF5Po1mAqpodthnG/vFEwHNTB3QPfDtXuIDmylb/CRPpHxhGMv
	JQiERLOEIkZCgJeeJfBxlF
X-Received: by 2002:a05:6000:420a:b0:4e5:1d33:66b5 with SMTP id
 ffacd0b85a97d-4e92530c731mr716349f8f.32.1797298294097; Mon, 14 Dec 2026
 17:31:34 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261208-fuse-fixes-for-7-5-v1-0-eb4f38af7c76@bsbernd.com> <20261208-fuse-fixes-for-7-5-v1-6-eb4f38af7c76@bsbernd.com>
In-Reply-To: <20261208-fuse-fixes-for-7-5-v1-6-eb4f38af7c76@bsbernd.com>
From: Joanne Koong <joannelkoong@gmail.com>
Date: Mon, 14 Dec 2026 17:31:22 -0800
X-Gm-Features: Aa3M54o9IyIJ6uBE9UuN5O8EKHM4rwvMIrkUi6rRhk3zjgtuCe2a6W4ywubIUSM
Message-ID: <CAJnrk1b2-WGrOobzcdH7Fd-SECdQzNcVRm0vf08z_xp+mnozJQ@mail.gmail.com>
Subject: Re: [PATCH 6/9] fuse: reject cross-ring commits for zero-copy queues
To: bernd@bsbernd.com
Cc: fuse-devel@lists.linux.dev, Miklos Szeredi <miklos@szeredi.hu>, 
	Bernd Schubert <bschubert@ddn.com>, Luis Henriques <luis@igalia.com>, Shuah Khan <shuah@kernel.org>, 
	Christian Brauner <brauner@kernel.org>, Miklos Szeredi <mszeredi@redhat.com>, 
	Pavel Begunkov <asml.silence@gmail.com>, linux-kselftest@vger.kernel.org, 
	minki Jung <minki@luxferre.cc>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 4:26=E2=80=AFPM Bernd Schubert via B4 Relay
<devnull+bernd.bsbernd.com@kernel.org> wrote:
>
> From: minki Jung <minki@luxferre.cc>
>
> FUSE zero-copy request pages are registered as a fixed buffer in the
> io_uring context that fetches the request. The fetch command completes
> before userspace submits COMMIT_AND_FETCH, which sets ent->cmd to the
> new command. A commit from another context then unregisters the wrong
> buffer table, leaving the original registration accessible after the
> client request completes.

imo it would be simplest if we could enforce this restriction for any
queue, not just a zero copy enabled one, but I think it's too late for
that due to backwards compatibility.

>
> Bind a zero-copy queue to the io_uring context that adds it. Reject
> REGISTER and COMMIT_AND_FETCH from another context with -EXDEV.
>
> [Bernd:
>  - check the io_uring context per queue, not per request, as suggested
>    by Joanne Koong
>  - compare io_uring_cmd_ctx_handle() and drop the new io_uring instance
>    ID
>  - also reject REGISTER from another context, as its entries could
>    never commit
> ]
>
> Fixes: 43f8343858eb ("fuse: add zero-copy over io-uring")

maybe a cc stable tag here too?

> Signed-off-by: minki Jung <minki@luxferre.cc>
> Signed-off-by: Bernd Schubert <bernd@bsbernd.com>
> ---
>  fs/fuse/dev_uring.c   | 22 ++++++++++++++++++----
>  fs/fuse/dev_uring_i.h |  3 +++
>  2 files changed, 21 insertions(+), 4 deletions(-)
>
> diff --git a/fs/fuse/dev_uring.c b/fs/fuse/dev_uring.c
> index 70ba0096fd0a..54f9fc92306d 100644
> --- a/fs/fuse/dev_uring.c
> +++ b/fs/fuse/dev_uring.c
> @@ -382,7 +382,7 @@ void fuse_uring_conn_init(struct fuse_chan *fch)
>  }
>
>  static struct fuse_ring_queue *fuse_uring_create_queue(struct fuse_ring =
*ring,
> -                                                      int qid, bool zero=
_copy,
> +                                                      int qid, void *zer=
o_copy_ctx,
>                                                        bool fail_if_exist=
s)
>  {
>         struct fuse_chan *fch =3D ring->chan;
> @@ -401,7 +401,8 @@ static struct fuse_ring_queue *fuse_uring_create_queu=
e(struct fuse_ring *ring,
>         queue->qid =3D qid;
>         queue->ring =3D ring;
>         spin_lock_init(&queue->lock);
> -       queue->zero_copy =3D zero_copy;
> +       queue->zero_copy =3D zero_copy_ctx !=3D NULL;
> +       queue->zero_copy_ctx =3D zero_copy_ctx;

Is "queue->zero_copy" redundant now? I think we can just use
zero_copy_ctx !=3D NULL to determine whether zero copy is enabled on the
queue or not

Thanks,
Joanne
