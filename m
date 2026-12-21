Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864519;
	b=2rqVLuupTqWzmJS+LRioeeZ1Wa15+WbK8k9dT+DL3VBg3rRuqrE5iAOVnN6btVlGKCkw
	 RtVIxzkBxIQDJOfMu6My23OToL+ZCXkgnaaRb5wXS3K66GDkuCBS5VhAhcWS3NFlrS5yt
	 GLDoSAsBsCGQOaT7VDTcQQr6Cr7i3pO7qXO1wJoMLiVeZiUzbvIJbPxQUWRBTkR65ZpHm
	 2iV3qVm+a4mVyEBMt/5qxv6Npgq4tLDLzTEzz+6Ru92UlrMMlntKm73gJra7tr7FMr64H
	 UPfBVXZGz/C5yl5Tj2t3sbNO1zoAdLUz4DXglRjRqjRkimUe4RS7+NWA8z1d0P1UQbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=/6BiWaNrevRMrYGJFtyiQK+U5gmvWkDt4NEJqmtZ9cs=;
	b=l92ycHHTUU4SGPeUv7mfvYwlERPP32KOqRsuMnl2NKIsslGQCfXWLuFyM6FN/ML/NY32
	 +heR77UXEzkllZZz8VuwMyLvjHQUyel3GzCAZrvKs3p7uAvbbffO7CkjeGkxAWjcPgm0B
	 u3v0SQ2kvZ4sdjVPOlpfbfY7iC3eOmPtc45aq8Y0TQFGsh9I2ZnPCycBaVRN9O48XhrIx
	 3KGQNMyQV90BjmVp1gjHX1A/DZe4hmf3D66abPnCZO68n0b+9XltcVjZDpkf9NoXmFFrH
	 f09TVrNBrXehLP5CEbu4uuS72xsN1yQiKB6y6GAUztbkq5wJpQWrbcWDWn3E5pRY44Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=CBn27GD1;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 806E8606A336
	for <fuse-devel@lists.linux.dev>; Mon, 21 Dec 2026 14:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 806E8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=CBn27GD1
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so10447275e9.1
        for <fuse-devel@lists.linux.dev>; Mon, 21 Dec 2026 06:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797864518; x=1798469318; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/6BiWaNrevRMrYGJFtyiQK+U5gmvWkDt4NEJqmtZ9cs=;
        b=CBn27GD1zzMu9lB9No8XbOn+Shwpj65XaE3X0NvHHlzW5hNlXINjQuNa3M9ph+s+tT
         jkCYXgbEp9zIGuaD2lOj9r3kdXzLvmCDGEz5jWmBJRiAjOGRq9OI746hTcJ5Afw1JkPI
         7lPA6NHmumcUVeopke4wVFU/WgwH3QCYPh/EU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864518; x=1798469318;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/6BiWaNrevRMrYGJFtyiQK+U5gmvWkDt4NEJqmtZ9cs=;
        b=uPBfktOMOdx1VmcPwnlX/18dPXeho/aGinOkS42vjW75mRTqV/TaiaWUtJs7SAuYjA
         egxMBWnyblFMl/vor4tgbiSAkcsXavRQKbIkMtNtZxXjIK6+t7GS22yRrlS8kwz90lSN
         WDCWYZ6zD42zSeF8wX8m8OQuId/eWCBFH1i4lRqwhd+fBKIr48bD3Iefe8lSSjph4TKj
         gIl3R6oW0gL1C5yokQF9zcCYQHf6RZduzFcvNa6um0KQwZLPTI7Ry4YDUcTk0ELiscEV
         +nxZs77y1lQ3jK+GHAZt0x3x6azitlbW74tKOgH49s6t9flwmLofLzi/FP4e20mOIDuU
         t73A==
X-Forwarded-Encrypted: i=1; AL+hErHdSIXqBiB5RYm8mqHKmO3QhqOtEDGn1lvB4q/73DIt1zdtoSpPacjSzuQOg+ndg6iunYiGEotXTB/R@lists.linux.dev
X-Gm-Message-State: AB4q+uGsLcIZIxcsCdse28UvU2x3vf096aC2zKU08eagA8J+vVBiUVF3
	hhA5vklcOKPoEfJnxGRPfcSNDne9/K4wkAie4/f0GwRdtdqbWWpH/EJMunctxUeIIts=
X-Gm-Gg: AZFdTZffYkj+T5pVhVZdxH3Ki7Fa5/Su8OxmeuwfFeInBd9uRhN6QglYoYD8ftRvb5I
	b1PdMIAlcFTVGiu56rgpIQ3gLyx11eDAf3ak3BfNGocnMwvanGX0orrtAtdl7yXw6duLegIDLX1
	NK2nMmgd+hFRe8mN0NRyAoVwfAqQjOyPrwL2i+MxpB3P8x734ZiA6H5lPW94qGMx85gNgUJJ2Ff
	30tO4htehxUDSDDlX5rSOG65T6Iz9b5mE4CkpsoLhXKtPN1O+z/09inLT3HpSPW3iiEZTP+uZn1
	fRgk2q7C0xmW9/6Pb2q09Z1zTc2TPOWO2ciCmxewssfb4OX0xXsrxe95w5FV1qugMz66q+vAtIq
	/wOKQZdp29lm1xC61N88XIJiQ/8Q7/eU7V2sEcUFVWoHyO+yechgkRskBfTD8wRFfFQ1MYyOO8j
	k14JNwYpPqhXgq349QrAKeDVZ8IInJqUv0aXXN+c+OpwLVuFzA+frw8lcGmKLW+dyJ3mvgiYPuH
	2RE4mE4iu1lPFadb2Sl9L6oVHd3c/8qAs2a1OQ0PSSv6v2CiP7UzUxiJxYjwEiJjvCu07qwRHMA
	SBoGuVBV0rJtV54raGKwCWp8cD9omJYoFLIUXjTHt+UJOYUFh4Dms97M2Jr1cbKTW3gsoErykWf
	osnHqfB+DYvy0hK7wDMjtI4E0DLD2NxSI9FC6SEHkSQ+UTXyaxI7cq2nre6uT2Dr6k+aycpMYyd
	cN/AJJ+Jv5kO+6jUUPL5eXZRAQwlIjIjiPIzFXxMeN61J9fK+ugkbDz2h/XGVwS10sxhTGa+GdH
	Rw4rxwoM7dPElbKhL8LSMfdSQX2hnE=
X-Received: by 2002:a05:600c:8716:b0:4bd:8449:7903 with SMTP id 5b1f17b1804b1-4bdb256b3b7mr115031125e9.28.1797864517875;
        Mon, 21 Dec 2026 06:48:37 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm173220215e9.0.2026.12.21.06.48.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:48:35 -0800 (PST)
Date: Mon, 21 Dec 2026 14:48:32 +0000
From: Chris Down <chris@chrisdown.name>
To: Li Wang <liwang@kylinos.cn>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	German Maglione <gmaglione@redhat.com>,
	Vivek Goyal <vgoyal@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	fuse-devel@lists.linux.dev, virtualization@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: Re: [PATCH] virtiofs: don't allocate with __GFP_NOFAIL when reclaim
 sends a FORGET
Message-ID: <ayk8QPrCeYOV1PZn@chrisdown.name>
References: <1a943c2043cb8298f7394e2cec553f994bad8d70.1797414657.git.chris@chrisdown.name>
 <cb126765-2281-4cbe-ae21-9724f9f546d2@kylinos.cn>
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
In-Reply-To: <cb126765-2281-4cbe-ae21-9724f9f546d2@kylinos.cn>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Li,

Thanks for the review!

Li Wang writes:
>The worker allocates all virtio_fs_forget structures from deferred_forgets
>up front before sending them. For the test case mentioned in the patch, that
>could mean allocating up to 200,000 virtio_fs_forget entries at once.
>Under memory pressure, the worker could end up waiting for a long time.
>Instead, we could allocate and submit one at a time, since the existing
>logic already handles retrying when the vring is full via the completion
>callback.

Agreed, that's better. I'll do that in v2.

>During unmount, virtio_fs_conn_destroy() sets connected to false on the
>hiprio queue before calling virtio_fs_drain_all_queues(). The drain waits
>on in_flight requests, while the worker would still try to allocate all
>those FORGETs that are going to be dropped anyway. Under low memory,
>unmount could end up stalling unnecessarily while waiting for allocations.

Yep, good point. I'll make the worker free the links without allocating
anything once the queue is disconnected.

>Inserting new forgets at the head of the list reverses the order
>compared to eviction; preserving the eviction order might be better.

Will do :-)

Thanks!

Chris
