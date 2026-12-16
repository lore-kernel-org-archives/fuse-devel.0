Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408969;
	b=BO7l19Jtsjtem6Tt7wfDiW114w565wPiNqNaDHzNAtWAmPRNIjRZxpDdWjA/kkSrIm2l
	 eXTQWrkeb+ChTc8SIPHaMZHXlIjpN0HYNY5VUIGYuEcywlMJPJVwM9jUcp1lmruL6GbFt
	 RBfSiI6+X6MASCzxfDMfFuTWwTl7cIXtewvSASQFB5BcUD6pPgRUj6dR6SvhLWGC2XXcP
	 HeNsIvd8x6KH+v6rjUYfQowmpwsMk4tpbN88aYoymaGHajJky9RA56HRTZ32ddP1qCTg8
	 ltcYxRjyBksMVdWvDT1KDdF7xqX4uVbNc3qLh2zifYrIQQdCtjbKmZx7jjjNNEFUxug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408969;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=zVQBqvFoWITekjQzJUrsM7toraShLPvf4sVaJX73t4o=;
	b=a63W31pFAz2gsUI0muADsagUc3fliqbQzWUuB/YN1dbdtcn6gk3FBTqy8AKzX74YaBdV
	 769wc2WGTbmg7AIayU+jHMkwiBchh8LJL5xmbgxHGNw+IHIMTEB4R6uBlQg2VmDYIY3Pl
	 rjYbdqPjsUIfpzEMMAS5LIdK47dldbj59xSza2NRLQ0NOuc1Oz6vAhmZ4LvpH2jlY4IQQ
	 U6RbFf39gHTDwHZ5f1tDn6G6GyZKG5D7iefKEgIpAW5kdqfc9m1nZJV5xyjbpr6r7lNjC
	 TRWt+VbhJQ3/J4Ym6GHkF32zlPyNZhEv1LkSVQPKOjfoiJSEJp+0NvWU1hjjS6wdrWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iLCMCb+m;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D03B8606A31F
	for <fuse-devel@lists.linux.dev>; Wed, 16 Dec 2026 08:16:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D03B8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iLCMCb+m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797408967;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zVQBqvFoWITekjQzJUrsM7toraShLPvf4sVaJX73t4o=;
	b=iLCMCb+mUIHOBD+rpwz8rmM0u0kzh/N7Gg/d/6qmRglg2/B28sBNgmYK+ATQVR3DZp5R6Q
	eJd/fLdHPTrk4aFwAwZ3RuR9zmQLy9K/NeqdwCM8ieP9mukR0nuJrpZ8gStFDiNU/HecoX
	r1IGMhr6v14TxQggigZpl4B+6tpHZsM=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-138-ykZFiofxN-S1fio1c7tnNA-1; Wed, 16 Dec 2026 08:16:06 +0000
X-MC-Unique: ykZFiofxN-S1fio1c7tnNA-1
X-Mimecast-MFC-AGG-ID: ykZFiofxN-S1fio1c7tnNA_1797408965
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a009f82bedso11925035e9.0
        for <fuse-devel@lists.linux.dev>; Wed, 16 Dec 2026 00:16:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408965; x=1798013765;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zVQBqvFoWITekjQzJUrsM7toraShLPvf4sVaJX73t4o=;
        b=0IdoFmygMpNv8ebRopVutwCkIXfpD6RliCRz6C9hzw1JglxBOfi/J5dSswH7E9ZrzQ
         EfzU/tKvmKaepe45wzW6d72ycQiD0t158MHW11rUKTJm0LDsKx2lqUkSo7tkiU4n6IMO
         wTjFCHdNT1DCXd6+rhao5LFKDiEHAtNotdSca79YEZ/WmbXFWgpnQ8mUqRRUzbwuQp7E
         WQOb1/mhWSPJ2It73SEQC2D8v7ie2hOx5VjLBOAYkXdAeEsr651+zdAc2Su1sEJSywNC
         WfQZHXvI7pCMNZphAHL0ogmPyX1jBtez7rlHBliT9e0B73z5uxo82cYTiQh7sa2V87VE
         H+nw==
X-Forwarded-Encrypted: i=1; AL+hErGVXdjTCYC4z1iDs8jg6tYWzui8kgQEiXm/SyKLvLY4pUCyRYA5jELXfcfDCk9yFuNv/8KCxsrUAYhs@lists.linux.dev
X-Gm-Message-State: AB4q+uFYTo1KPjvhwQq3OI6T1xiXIUe+fP8P/URb+zbGuPUkpaaQBW0f
	70DHKjQMnFbaqr07qpYoj4DdHAoCxHs3+i6stpeCIwNb0YJM5wexuTKIk3rUJYQeIcmJJvOo5IX
	igv4uvpBN2B9VEvCPtR/Vv/QSaqYp41+UYc9xt/W+Nj+mS8OPJ1MT4GMQrkYGv7c=
X-Gm-Gg: AZFdTZdxsQGoV+jkshKyw+BZC9o3Yx9i7JK1MCwBhMjw6Pnboeg8SSGipYLsB7Z8sMy
	pd/ewGj24JJmlxaDwo6NvOyyWKelwkBpycZDI14pHkMd5kbEHAYwoLvakwF9AyuBSe6ThGdv20h
	JBnRs661X8qWxUqxv4xN/ymFBtvSmr3N5fel347wJD0sobGUOyIUKUoyukllEJyUDVoR6D+aIvN
	NJ2gda2tdUZfhFgzxqFM5cXX3ZcMMzTxPQML49g1uuQiIgTJVPa8bpAQx98jecKG4puaHETILow
	4oznlc3YjTVp7+evMjqr5ECeWBR6jtMTD5sB7jImP1Suu8auIqZIbSI47ijD6gWsBujK3b9ncr8
	qwOZKk/AcVlzXklQ9MeNuMr/er0u1aatAPBSXR8jAIZxJscy3anOr
X-Received: by 2002:a05:600c:37cf:b0:4bc:23a9:d35e with SMTP id 5b1f17b1804b1-4bd92cfd1e7mr34370495e9.10.1797408964908;
        Wed, 16 Dec 2026 00:16:04 -0800 (PST)
X-Received: by 2002:a05:600c:37cf:b0:4bc:23a9:d35e with SMTP id 5b1f17b1804b1-4bd92cfd1e7mr34369795e9.10.1797408964246;
        Wed, 16 Dec 2026 00:16:04 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm4059532f8f.10.2026.12.16.00.16.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:16:03 -0800 (PST)
Date: Wed, 16 Dec 2026 03:16:00 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Li Wang <liwang@kylinos.cn>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	German Maglione <gmaglione@redhat.com>,
	Vivek Goyal <vgoyal@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	fuse-devel@lists.linux.dev, virtualization@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, virtio-fs@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v2] virtiofs: fix lost reply due to unaligned cache line
 sharing
Message-ID: <20261216025140-mutt-send-email-mst@kernel.org>
References: <20261125093908.48619-1-liwang@kylinos.cn>
 <20261216031939.9219-1-liwang@kylinos.cn>
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261216031939.9219-1-liwang@kylinos.cn>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Tuh6Qye0NHusbDkgCrIb_1qZapU04ItSgBFP9HFqpLQ_1797408965
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 16, 2026 at 11:19:39AM +0800, Li Wang wrote:
> Currently virtio_fs_enqueue_req() maps fuse_req::out.h in place for
> DMA_FROM_DEVICE. The object comes from the fuse_request slab, created
> with alignment 0, so the allocator only guarantees ARCH_SLAB_MINALIGN.
> out.h is 16 bytes and therefore shares a cache line with waitq.
> request_wait_answer() updates waitq while that DMA mapping is active.

and this sharing is not allowed by DMA rules.

> 
> On a non-coherent DMA path, unmap of this partial line writebacks the
> dirty cache line and then invalidates it. The waitq update stays, but
> the reply the device stored in out.h is overwritten by the previous
> contents of that line. Those contents are still the initial zeros of
> the header. virtio_fs_verify_response() rejects the header, and the
> request finishes with -EIO.

I'm not sure there is any guarantee the waitq update stays, I think
invalidation can corrupt waitq in an arbitrary way. It just did that in your
emulator.

> 
> A virtio-fs device with cache-coherent DMA does not require that cache
> maintenance. Losing the reply requires the device to write the buffer
> through non-coherent DMA.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-41eaaf0f-0eb9-4809-99cf-5f83439eb848
> Signed-off-by: Li Wang <liwang@kylinos.cn>
> Reviewed-by: Michael S. Tsirkin <mst@redhat.com>
> ---

Given you kept my Reviewed-by - changelog?


> Verified the issue and fix using a helper script that extracts the actual
> struct fuse_req layout (offsetof, sizeof, alignof, and ARCH_DMA_MINALIGN)
> from the kernel build configuration and simulates a non-coherent cache-line
> writeback ("dc civac") when out.h and waitq share a 128-byte granule:
> without the fix, a dirty line on waitq overwrites the response header;
> with 128-byte alignment/isolation, the header is preserved.

Except...  how many people run virtiofs on hardware in non cache
coherent way?  None at all, right?  In particular, things like
endian-ness will be broken... So the question is not
this scenario, the question is whether this somehow triggers with
a bounce buffer for confidential.


> 
>  fs/fuse/dev.c        | 7 ++++++-
>  fs/fuse/fuse_dev_i.h | 7 +++++++
>  2 files changed, 13 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/fuse/dev.c b/fs/fuse/dev.c
> index b198cc729cba..6ac1cdf15a21 100644
> --- a/fs/fuse/dev.c
> +++ b/fs/fuse/dev.c
> @@ -2340,9 +2340,14 @@ static struct miscdevice fuse_miscdevice = {
>  int __init fuse_dev_init(void)
>  {
>  	int err = -ENOMEM;
> +	/*
> +	 * The DMA group on out.h raises the struct alignment to
> +	 * ARCH_DMA_MINALIGN where that exists.
> +	 */
>  	fuse_req_cachep = kmem_cache_create("fuse_request",
>  					    sizeof(struct fuse_req),
> -					    0, 0, NULL);
> +					    __alignof__(struct fuse_req),
> +					    0, NULL);
>  	if (!fuse_req_cachep)
>  		goto out;
>  
> diff --git a/fs/fuse/fuse_dev_i.h b/fs/fuse/fuse_dev_i.h
> index a8eba46a3e51..aa817842ebd5 100644
> --- a/fs/fuse/fuse_dev_i.h
> +++ b/fs/fuse/fuse_dev_i.h
> @@ -12,6 +12,7 @@
>  #include <linux/wait.h>
>  #include <linux/workqueue.h>
>  #include <linux/fs.h>
> +#include <linux/dma-mapping.h>
>  
>  /* Ordinary requests have even IDs, while interrupts IDs are odd */
>  #define FUSE_INT_REQ_BIT (1ULL << 0)
> @@ -90,11 +91,17 @@ struct fuse_req {
>  		struct fuse_in_header h;
>  	} in;
>  
> +	/*
> +	 * virtiofs maps @out.h in place for DMA_FROM_DEVICE. Keep that
> +	 * header on its own DMA granule and start @waitq on the next one.
> +	 */
> +	__dma_from_device_group_begin(out);
>  	/** @out: The request output header */
>  	struct {
>  		/** @out.h: The request output header */
>  		struct fuse_out_header h;
>  	} out;
> +	__dma_from_device_group_end(out);
>  
>  	/** @waitq: Used to wake up the task waiting for completion of request */
>  	wait_queue_head_t waitq;
> -- 
> 2.34.1
