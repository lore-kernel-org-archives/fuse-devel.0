Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575653;
	b=W3uUwJjDlY4s/0VHAP5JDqMJqNumP47i2Q7QyxbnQPpPo9nt7HdQ2ARLikAeIzrPL3Jy
	 WDnToSLiPv7nc1AcDjaL8Bh1rcif6+eIVQZD4d/gh9SURv9TjXFvmhm7alYsCARJYF7xG
	 h/OLej1/zIk1/TltnGQp1qu4356VHX8Af9NtTxIAGbCv0yCu6b6/vcKBcsx/Of47vonXA
	 W5ZHFyUICoE6i5Ya1jbEQ9yI3AdcuoTFagixWe+HfD9TdE9AfjHciQo/F3pXUHZLVyTv0
	 p/832MJAn7M+KWL5walhSJv8GFyq7AVurFC4K6PnNfl+48omdej1ybTfppJ3XqSWmGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=RfH51KAQhsFW40nrbJdCCkojccDf1Fbo1L02XGq65EU=;
	b=qw4xPMTjOe5wqWqiyso7kAuQ9tOzV2+0QVqXvNLL2cs2ChWjSrszZ9R2zePY8UT40jo0
	 v5Gfm5tEqpTRPUtLq+hHDiflQmMonmBlaji/HUJw7oEY2i9NaHsJAm9qwhT6PTmdjDPhy
	 GnP7Dx3jeM6Zm6+rzErBeNPOycOFZNYFzlOphlQLy6cQ4ZYnc2ZKedSTR0UCbDhTS3Ayj
	 SNVDNNxVgUhZAeb7fL9H1ztcfjibDxEjnY7xqxgzq67RTugFdPBUN9C32K0fl4+4jqppm
	 NWI29Nxb+3ATeOBtijGeEjmPX80wPAGtcxv02MHftG/pq9vX0yY9JXZM1dNRr8/tJHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wpZ4/nXV";
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51CEA606A332
	for <fuse-devel@lists.linux.dev>; Sun,  6 Dec 2026 16:47:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51CEA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wpZ4/nXV
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f1d18fbb98so14304895ad.3
        for <fuse-devel@lists.linux.dev>; Sun, 06 Dec 2026 08:47:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575653; x=1797180453; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RfH51KAQhsFW40nrbJdCCkojccDf1Fbo1L02XGq65EU=;
        b=wpZ4/nXVStu689mfYGjsFn+l3RNxDZS3mFFD4mj7jFHfCIuAX9TLJm4KKv/R4/GiVK
         hFVj7ra8x+k3TzXEPsnHdyqGCxweOR4I1LSWHgJt97eUMye2bX/73hv/G5qUcelN3GGQ
         Z1ajcZaqkxVovOv+CVS24uQ/S+2A9bUeADXWUP6GTrAT6FSBFQpMJ05r18y7N+qoGGfX
         5a8rhYcQTrFxL8etFW23k3/q/Ow6sKged1ZLPsIxOagw0ypd5X9mtpOTOP9PGya4vfdG
         1AjZeDg7iXl+Au482q2G6P0KwuJ8sxTeF5APGjPJ1vK3LGghXzqGJnXyzldFu7mM1qUB
         QELw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575653; x=1797180453;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RfH51KAQhsFW40nrbJdCCkojccDf1Fbo1L02XGq65EU=;
        b=NjIs6wdFZKxWiezr4fubDKQt6X+rPctt5xdzkea+zJYz5Nmux2cdpcC7NBoNAuZgPt
         tlqWiAcPVQYK96oi3mb+TfzEGE043pDl0aU75DzF7GDt5rowA0jY3GRNaCQ9+5n5/4LI
         /fHhJ0/qIKuobtqh1kG8OlsSmVtoF65fOSo4AGtIiNnfnFjZTA+JJxkaZIH60fJsy3UW
         Iwb+voIphPJ6KDvwM1PEmaedJYZ4yq8ENk02pG5SQ0WeIUNgd/WLr62eMqel7+KJ7oXq
         SR0D/wua/Vr9u2DtomBN7mvYbc3EAv/Om1a+X7xDuTGy5ceDIP8i2J65M3kqTxa48qSC
         auvQ==
X-Gm-Message-State: AB4q+uE7zVRpIT5sTmSHvCeT3Y5AqDT3+NP+bWKYY7JAihnNoE1NkFyN
	AmygG/T469yUoBjXq6Ef6w6AgH/qtAYulcAIbWYyG8b3kb5hsea9h9mA
X-Gm-Gg: AZFdTZcT+51FrTKzD5ukZ08b7S1Lmibn907bi9958Ajs8RCzLj6AoQ8YvTv+8wQxcWc
	aU/tR5h7KJHJL6fp7xIGKXzX1iKss8rzyJ8HnyraGuBlBrXr2nzk+E43Km3DBgdQT/9kLqP2EUo
	MwUIjp27VR8X8N6GzQVqx4FdM/IfuGW2T8B82OmsyhicdYzI1Q0j6R9RvER0mfaMy8meQm3j7ya
	duHo7Rp9Dy994sUG6EJ/ivEM9tNxZ+hGMGEyxOhCAFqTq/fAMzd+CnULSnSX0YgHakYhk4lTcC2
	NAbThcEYKByv6mGrv2pe3Kz17RHPJohGwVymZi9R1yRLLZ/Dy8Hh0bIo/izgzpPcQ2X0iKO1SvA
	3ReLuVXloWqRYSNEcx00BpJ26pWYAQhbumN3Ne3PgAMIreb7+Jpf2zgw9gqYhaH6xSxEhiXOyJL
	D4EBEuwXCcAKUPQCQouITohYAnCqV87r+r4UZ0LCqi+WflHkLsMOnuoqRsZg0QssNDtzkAAOn/J
	eSgAVhGwjuMr+PJmaUXGscb631Af/VQg+kVuT7pf3O9GrcbC2gzVv9BBIheqItOg57WJWqz/bmr
	lH4gsPuDmzp3EK2ejBZKyjiPc3fGN9o1
X-Received: by 2002:a17:90b:5868:b0:3b5:2cc8:23a0 with SMTP id 98e67ed59e1d1-3b5e069471dmr7851511a91.41.1796575652679;
        Sun, 06 Dec 2026 08:47:32 -0800 (PST)
Received: from skinsburskii ([76.135.114.51])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166ab02esm4598217a91.2.2026.12.06.08.47.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:47:31 -0800 (PST)
Date: Sun, 6 Dec 2026 08:47:27 -0800
From: Stanislav Kinsburskii <skinsburskii@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>
Cc: fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
	Robet Byrnes <byrnes@wildpumpkin.net>
Subject: Re: [PATCH] fuse: Cache unsupported ioctl requests
Message-ID: <axWRn90ZveqkpYRL@skinsburskii>
References: <20260914-fuse-cache-no-ioctl-v1-1-70a05053ef0f@gmail.com>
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
In-Reply-To: <20260914-fuse-cache-no-ioctl-v1-1-70a05053ef0f@gmail.com>

On Mon, Sep 14, 2026 at 11:36:48AM -0700, Stanislav Kinsburskii wrote:
> A server that does not implement FUSE_IOCTL returns -ENOSYS for each
> request. Cache this response on the connection and return -ENOTTY for
> subsequent ioctl requests without contacting the server.
> 
> Only cache request-level -ENOSYS. Errors in fuse_ioctl_out.result apply
> to individual commands and must not disable ioctl support for the
> connection.
> 
> Check the cached flag before preparing regular ioctl requests and before
> opening a file for file-attribute ioctls, avoiding unnecessary allocations
> and open/release requests.
> 

A gentle ping on this patch. Can it be merged?

Thanks,
Stanislav

> Signed-off-by: Robet Byrnes <byrnes@wildpumpkin.net>
> Signed-off-by: Stanislav Kinsburskii <skinsburskii@gmail.com>
> ---
>  fs/fuse/fuse_i.h |  3 +++
>  fs/fuse/ioctl.c  | 12 ++++++++++--
>  2 files changed, 13 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/fuse/fuse_i.h b/fs/fuse/fuse_i.h
> index 97d356588d00..e9d8b48069dd 100644
> --- a/fs/fuse/fuse_i.h
> +++ b/fs/fuse/fuse_i.h
> @@ -720,6 +720,9 @@ struct fuse_conn {
>  	/** @sync_init: Is synchronous FUSE_INIT allowed? */
>  	unsigned int sync_init:1;
>  
> +	/** @no_ioctl: Is ioctl not implemented by fs? */
> +	unsigned no_ioctl:1;
> +
>  	/** @max_stack_depth: Maximum stack depth for passthrough backing files */
>  	int max_stack_depth;
>  
> diff --git a/fs/fuse/ioctl.c b/fs/fuse/ioctl.c
> index dc3a188f5d72..3ae50a25064b 100644
> --- a/fs/fuse/ioctl.c
> +++ b/fs/fuse/ioctl.c
> @@ -23,9 +23,11 @@ static ssize_t fuse_send_ioctl(struct fuse_mount *fm, struct fuse_args *args,
>  
>  	ret = fuse_simple_request(fm, args);
>  
> -	/* Translate ENOSYS, which shouldn't be returned from fs */
> -	if (ret == -ENOSYS)
> +	/* Cache request-level ENOSYS only; outarg->result is per-command. */
> +	if (ret == -ENOSYS) {
> +		fm->fc->no_ioctl = 1;
>  		ret = -ENOTTY;
> +	}
>  
>  	if (ret >= 0 && outarg->result == -ENOSYS)
>  		outarg->result = -ENOTTY;
> @@ -233,6 +235,9 @@ long fuse_do_ioctl(struct file *file, unsigned int cmd, unsigned long arg,
>  	struct iov_iter ii;
>  	struct fuse_args_pages ap = {};
>  
> +	if (fm->fc->no_ioctl)
> +		return -ENOTTY;
> +
>  #if BITS_PER_LONG == 32
>  	inarg.flags |= FUSE_IOCTL_32BIT;
>  #else
> @@ -492,6 +497,9 @@ static struct fuse_file *fuse_priv_ioctl_prepare(struct inode *inode)
>  	if (!S_ISREG(inode->i_mode) && !isdir)
>  		return ERR_PTR(-ENOTTY);
>  
> +	if (fm->fc->no_ioctl)
> +		return ERR_PTR(-ENOTTY);
> +
>  	return fuse_file_open(fm, get_node_id(inode), O_RDONLY, isdir);
>  }
>  
> 
> ---
> base-commit: 68142f986ff04b2b70b31db00f719bf690f64a9a
> change-id: 20260911-fuse-cache-no-ioctl-1bb573a27597
> 
> Best regards,
> -- 
> Stanislav Kinsburskii <skinsburskii@gmail.com>
> 
