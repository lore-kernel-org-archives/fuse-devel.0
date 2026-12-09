Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796815756;
	b=cC5z72M+XomSY+vgASgqBbPYTPLYQaXpeun33PVJ2ZcNkIg1pLuT+TEQkP7OYqqhP5Ck
	 8u8zJvpBKCoN1cW4Izjq6O5oSZbI5egR76hu/N2rBIor3t+wahCd6xN53tUcRRfkIIkD+
	 uHaavfHNBrEKO9vsg9KVtr4KL7OgVQv+6Uvef08nfGW9F92SV7ejHqkGy6lTLjyelrOra
	 jWqhgx9e7B7qSYQ29AcFEzOTx/YHrJxhJJ9n23hcQGRWKgDBvC4lh45R6+p2a+0LOfwG3
	 vDI4SQZR0LFmBUJS4XcpfaT0kyL+qfd1CHwFX5pExCX+vM0fFPOas3EWxxMU4cGLRhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=kRmuKTanl/ngZLB4OAqWD27A+ehuFhY5r7I3KI3ih6M=;
	b=BXt8G5+4Fuz2V2l0/8sdn0kv37rIzGv15yfRX9AUc+orNfP98nPCuKrvvrB/pjZHW5s8
	 /qHUFXfB2qivelhrwm4ujZhizENZ5KAVgAQjMvoKLF3la0dJMNtcHpGIxuAxpbVC5JLb+
	 srnUzD4Yx1u5mquA4F4CVKzTAWt//GqlsL+XnoyyE0075Fn3IKPbI5M+ouEJFeHsR32Tz
	 uu3doZNYD4naoBE3MLXG9Jb2Y4LiWeuMCKHFWpPWulG88CWICNye3Upmn/ClwwydDeLjX
	 m21QGynaKOh2QwxzkVKd+6H3PTpIRvWUlrP7U+NER+xCIs5AzRZ8kvI6kzqEGp//HGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szeredi.hu;
	spf=pass smtp.mailfrom=szeredi.hu;
	dkim=pass header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=Abxg14vy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B093606A31D
	for <fuse-devel@lists.linux.dev>; Wed,  9 Dec 2026 11:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B093606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=Abxg14vy
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-53664b4860bso7525951cf.1
        for <fuse-devel@lists.linux.dev>; Wed, 09 Dec 2026 03:29:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796815754; cv=none;
        d=google.com; s=arc-20260327;
        b=istyM/EAtkbQMs0Ky+AqbQxmhLBCskPR1XR0GwZSAuYKfhD4FmXD9TAwBwp3YE47/S
         TZZRgeRM6GUwO8AUho6nckIih8cMCrA9IkfPK9raxUoqXsduyq/Ej4X8N+Mx7aZPcogu
         VencKHpY3o77YLV6qz0qTiD6F88djaVNAZn9sfMwQ93i+vnpbkcbTWTcbqGLcYkj8ywr
         psAw3HYxsffGGbdKv5IvMhDotjjHvw8URnFqR5QSQtM3O3AuY9M4HnINDjJEzhzHPOWv
         IQednBJlWvqCFihkaf6V9IRjw1T+SGtZEabmtnZQFESEAMVj6wc8OnmHw1GYh2oSim+Z
         o6QA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=kRmuKTanl/ngZLB4OAqWD27A+ehuFhY5r7I3KI3ih6M=;
        fh=I8djJu4LSY47bTMDDVtYcIyVv7dHLLpMv9C5sRJSgZA=;
        b=gny49fD3xODKRG4puurIxKaA6Su1BKVJaFeCxsSN0VUqbtGAVfIp56IPXczdJE8i03
         csboQtX5tm18nIjHOEGFI3lpHOc5VLUlAUbPQPJXGGUbFL/aGP/fmlFYo28c0eB0xBHO
         12UbDvu+RRSR2TJXC+/UMspJxaT/a7KpYHumphFVmiEJ/OrIIl2lcMnuQa6G3o8K3HKq
         aY1O9AKr+8WcLMjFY8fHCFqa8wPwuATjgJdcNGgA1rNkfwRnIw/+IiJZ72r5yhWFj7t8
         tSq0nxoUgKWTPrxCyOZIBja1UqHQDlsOIk2bgtwDpnMoERqt6TURFkEEZOKd2syunSeL
         WHJg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1796815754; x=1797420554; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kRmuKTanl/ngZLB4OAqWD27A+ehuFhY5r7I3KI3ih6M=;
        b=Abxg14vyrpwuSg/b07Kj46dWhwOWjt3vLzsTYe+WhdSnxHDJcwV7Sq31UIZOsWbCBL
         NWQseKHhqdoKNnI94cpAn+sbN1PQuzZvwIBLas+nbz012mHk/KWFfnjzo82F3kNPWp9E
         hEcd+rXo1Rt5RhtDo5nLx94U3JVeRK1NLzPRQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815754; x=1797420554;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kRmuKTanl/ngZLB4OAqWD27A+ehuFhY5r7I3KI3ih6M=;
        b=zCJ2GMhUGQiVDGDmM6/c66PjS2Q8GB7IRk/jHCRqP+SQg99CR9braW9NwLZ0tsPBJX
         Yivv5cACF5V5d+1kDBJ8Ip5BkVmbJ6R6y2I/yVdeEaMBqeOEAJHX9fkl0p3EvkfnWAXQ
         TWMqC8ggknIXqS5bQ0HS2UXUmAfB5MIsMUMdMVQ00d66ytgiR07IdiPk87j19QAxDdCN
         9JKu/cJ5Aotl8CXNqCS9cxFMIRicLKwNbb5dilsg0+zaX0ITONA+Fm+M3n1JeTY9JidQ
         IsfxG2O0ORqO6X//xg9dWMkv44J1AH8Di+MWagXiwvGjzT/+OCJrEoyC0qw7bjSRo7Kk
         F85w==
X-Gm-Message-State: APuU4Z8CgnDbDxEuigJBZSr5n8KzhOXdMvv9Wik/7H0cemb3KLm4JBvD
	yI3jOZLPH/IJaOwcUaN8gusgSu967gPsLc1yc/FY4H34IDLHnZkNxYjhQs/3UdGkkcsFnUA9Roi
	hVnYDvCYQ6KtYQa5bdXoS72zf03iCXPsQGfWX25HI3g==
X-Gm-Gg: AZFdTZeAEy9jRxrKqk96du0X4Em9rPlKCn1kGyAQb1gUprWcPmJhoHKL8OSFogI3dA8
	ma3OjTxfpDVFRff+uvbxrX5CoRJjkWgOcAqOSamh1kez3w4kbzMoY3iQ+fBUjUCPOfYWZbm/isy
	n1dE0FdT4dVXzdNrhY6KZFAzNHP46B4KX7luPCP77Mam+Csj1h9x7jRiq4IBpSV8n95WjoBaK3A
	vh3104XJTffeFzseHEhWqW6za0549nsuteSGWh88WO27kP4WBhw2/q2AQ5CvDR1nXWzd4scQvHF
	P4lnfNSm2+NVRiXc6FcMWwmidjNXXOs+EBcXENF6eZ8/H8pfilsumLno0qvtsufsle/fbhzXYz2
	EjazPHlO/fL0x/XDg8C30bzFnCSdjRpIWB7P2V9WV/Q+bglTL2tbVKYJQsgIJizgM8XIpI0U=
X-Received: by 2002:ac8:6549:0:b0:55b:90c0:69f8 with SMTP id
 d75a77b69052e-55e7da75330mr28862351cf.56.1796815753613; Wed, 09 Dec 2026
 03:29:13 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20260914-fuse-cache-no-ioctl-v1-1-70a05053ef0f@gmail.com> <axWRn90ZveqkpYRL@skinsburskii>
In-Reply-To: <axWRn90ZveqkpYRL@skinsburskii>
From: Miklos Szeredi <miklos@szeredi.hu>
Date: Wed, 9 Dec 2026 12:29:01 +0100
X-Gm-Features: Aa3M54q-S4HTzZlF4GBSR9-ObM8kiuefIrqPehoUfTkAvu5KlAv6He5trpLEhu8
Message-ID: <CAJfpegu_TjnmjqnMjYyBwRFpTA8tWhmFNRQKFi1VuHBX-pryzg@mail.gmail.com>
Subject: Re: [PATCH] fuse: Cache unsupported ioctl requests
To: Stanislav Kinsburskii <skinsburskii@gmail.com>
Cc: fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Robet Byrnes <byrnes@wildpumpkin.net>
Content-Type: text/plain; charset="UTF-8"

On Sun, 6 Dec 2026 at 17:47, Stanislav Kinsburskii
<skinsburskii@gmail.com> wrote:
>
> On Mon, Sep 14, 2026 at 11:36:48AM -0700, Stanislav Kinsburskii wrote:
> > A server that does not implement FUSE_IOCTL returns -ENOSYS for each
> > request. Cache this response on the connection and return -ENOTTY for
> > subsequent ioctl requests without contacting the server.
> >
> > Only cache request-level -ENOSYS. Errors in fuse_ioctl_out.result apply
> > to individual commands and must not disable ioctl support for the
> > connection.
> >
> > Check the cached flag before preparing regular ioctl requests and before
> > opening a file for file-attribute ioctls, avoiding unnecessary allocations
> > and open/release requests.
> >
>
> A gentle ping on this patch. Can it be merged?
>
> Thanks,
> Stanislav
>
> > Signed-off-by: Robet Byrnes <byrnes@wildpumpkin.net>
> > Signed-off-by: Stanislav Kinsburskii <skinsburskii@gmail.com>
> > ---
> >  fs/fuse/fuse_i.h |  3 +++
> >  fs/fuse/ioctl.c  | 12 ++++++++++--
> >  2 files changed, 13 insertions(+), 2 deletions(-)
> >
> > diff --git a/fs/fuse/fuse_i.h b/fs/fuse/fuse_i.h
> > index 97d356588d00..e9d8b48069dd 100644
> > --- a/fs/fuse/fuse_i.h
> > +++ b/fs/fuse/fuse_i.h
> > @@ -720,6 +720,9 @@ struct fuse_conn {
> >       /** @sync_init: Is synchronous FUSE_INIT allowed? */
> >       unsigned int sync_init:1;
> >
> > +     /** @no_ioctl: Is ioctl not implemented by fs? */
> > +     unsigned no_ioctl:1;
> > +
> >       /** @max_stack_depth: Maximum stack depth for passthrough backing files */
> >       int max_stack_depth;
> >
> > diff --git a/fs/fuse/ioctl.c b/fs/fuse/ioctl.c
> > index dc3a188f5d72..3ae50a25064b 100644
> > --- a/fs/fuse/ioctl.c
> > +++ b/fs/fuse/ioctl.c
> > @@ -23,9 +23,11 @@ static ssize_t fuse_send_ioctl(struct fuse_mount *fm, struct fuse_args *args,
> >
> >       ret = fuse_simple_request(fm, args);
> >
> > -     /* Translate ENOSYS, which shouldn't be returned from fs */
> > -     if (ret == -ENOSYS)
> > +     /* Cache request-level ENOSYS only; outarg->result is per-command. */
> > +     if (ret == -ENOSYS) {
> > +             fm->fc->no_ioctl = 1;
> >               ret = -ENOTTY;
> > +     }
> >
> >       if (ret >= 0 && outarg->result == -ENOSYS)
> >               outarg->result = -ENOTTY;
> > @@ -233,6 +235,9 @@ long fuse_do_ioctl(struct file *file, unsigned int cmd, unsigned long arg,
> >       struct iov_iter ii;
> >       struct fuse_args_pages ap = {};
> >
> > +     if (fm->fc->no_ioctl)
> > +             return -ENOTTY;
> > +
> >  #if BITS_PER_LONG == 32
> >       inarg.flags |= FUSE_IOCTL_32BIT;
> >  #else
> > @@ -492,6 +497,9 @@ static struct fuse_file *fuse_priv_ioctl_prepare(struct inode *inode)
> >       if (!S_ISREG(inode->i_mode) && !isdir)
> >               return ERR_PTR(-ENOTTY);
> >
> > +     if (fm->fc->no_ioctl)
> > +             return ERR_PTR(-ENOTTY);
> > +
> >       return fuse_file_open(fm, get_node_id(inode), O_RDONLY, isdir);
> >  }
> >
> >
> > ---
> > base-commit: 68142f986ff04b2b70b31db00f719bf690f64a9a
> > change-id: 20260911-fuse-cache-no-ioctl-1bb573a27597
> >
> > Best regards,
> > --
> > Stanislav Kinsburskii <skinsburskii@gmail.com>
> >
