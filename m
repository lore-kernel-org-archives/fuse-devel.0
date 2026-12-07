Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796656984;
	b=RmE5SwiSRfQ+8FCmZcLR15O6Q8C7qmqtSAXbrGFOVFpmUrbufo96BFWHZ1RdWfHdLjN/
	 QdLmeA1Fi4SQs5X/HUVIhjtPoPZ2FRE0CF8JsCfr5klpkBx3k3ka9uU9bG8sBUZ9f58jU
	 K/Ai4WdX+z6160uUh55s397D2VphRBjRQYASaKE6PsYIkCCICfij2EnxOylm8J6LjuNQe
	 srChEnFDYHeEs4TADDtWRjuGZHaThQ7+dcYr7xBz5BUQuACNpVRzKqZSWC9DXPesEle8Q
	 va0AHafT8UuDHOlOfdFaoEKHNo13BEP3vAB6mFMI9CPnUL0kB9Gt24EGvI7FWlhnRZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=iVbVOIpYRxlhSTwnDS7vHaBQbA8K9bQUxvles+uvxD0=;
	b=aUoRv97xSWTqTbafTdeRaHjMT3QiBydN67oI6NFNB0OR5JO2+mczmhV6dFL0IuN495HV
	 mFw9BbhL5EC4BJVHDTilHP/L4SVyRTwapVJh8BVsrbUZ6djGPDAvoyI8fc0bxXbQbWrWu
	 YtuKcobOplJIsHjFIwVJSRDHOnywTjP9uXhOe1NBpuMj8eqSpc3igQ4DLpXCjIByQx9SV
	 440XeREHzJj866XKpefIDeDR2fzP1Vhua+FTdYl7NQLvBHRIHs9KnuJ5NmV216VKoizbX
	 +toUB167zu0pYOduifwkQx3q0neypq1XEmmlNYEqayqz9nynJoh7u4O7LZNIhHbOYSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QlU0jIrA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 089A0606A31F
	for <fuse-devel@lists.linux.dev>; Mon,  7 Dec 2026 15:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 089A0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QlU0jIrA
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso4096803a12.3
        for <fuse-devel@lists.linux.dev>; Mon, 07 Dec 2026 07:22:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796656978; cv=none;
        d=google.com; s=arc-20260327;
        b=AI8SQFr5ySLKcTKQwM8pEFESP2tgF/O/3Dt44s/YpxDMrhIpw+kJffS8NSZSH54Mob
         NpasCOrw0XKrj/t1HnFUsqU/uyNoaARdXxESXauwbxwDFyOfMZCynyRzD711cEcxyfpC
         3ZRMLDDl63+MZ6EUR8oaaCYMkpWLMCvvS1S4tBiOJAVh6rcIqHE7ek2fL9DCZIeZQXHr
         n6F2QTSIMe0+M3KuMFItqlncUQRv26QHKSS6LYe2poktO13LRJIWyIFGTa95vH/bE9NK
         aMKf4OREld4IWbTtxNWoAOpPEeb9IOrmyAYk5QQsLTjg0z11J3byENJJOrHymd8JGqhy
         hhhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iVbVOIpYRxlhSTwnDS7vHaBQbA8K9bQUxvles+uvxD0=;
        fh=I+63cJB8qUrSMV8tRL2tXqxljDJkjpTWMKAUeir2k9Q=;
        b=Y3VksZPTIywCNZYBHgl5nABFJDxJGcchTV14z7pt10hdsQ+K2BvjWEGk1MI340jf3q
         DK9WNzRVd4L6VEPUqBJ6ugQ+kN/JaNj+hZ0XzkgmKJ3kaEXG8QU4Uh6EESEDdaVOhLv8
         TPMzAruegsvXdYoMYwLaMDISh4GiSEiPitE4WMgJLGJFgjC2UHKeEF9b91R666FaSsFJ
         3imNhRCyjQ2mdldaEmARjbUIvQgNqsoqQVbqxcsNV0kOvVK4fcFRwvvwxoZr5NdkLmmY
         0JEhtSh8vuCcSMaNtsjJwKryJzKUUFf+GbI08X/si0cy1n2NxUf87G6gTYlbusmccDU5
         Z0+w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796656978; x=1797261778; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iVbVOIpYRxlhSTwnDS7vHaBQbA8K9bQUxvles+uvxD0=;
        b=QlU0jIrAOIEMdzPWF4kav2fhXsVCmZubX3N+J6YXy3zRc83mjGV0/v8GZXRQYZ8Oow
         XRAUlgH3O8MpgJekBV57tQCtOfNIOfEAorcGT4WWKcsOH3NmABQC/NCqCnqjPoZlolAt
         2/oqID7HVB0NQRSuqPSZgcs72NSUv6YKav9GR6LxyUoMSY6Cif2J8gmrw6bTGqMvs3YC
         V7GMb3Efqp0tLjX3bQ0fgLaSrMnssLNK4nvszPoBOtO+biEOo06dAhrVNG/XboVG8gzL
         WPetu8G22XkeKJQHQx0anr6F6dHZ3nrhANLadldjK5m08g+WdKLamA6JJCscUXHqsJoI
         vhpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656978; x=1797261778;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iVbVOIpYRxlhSTwnDS7vHaBQbA8K9bQUxvles+uvxD0=;
        b=CJ/r58kspt3yYNF00DKjo2P//ke4glMsfi8y7Y9fUZDkUUy3dZ+YiwFA8SXeHNLQL6
         h/Y6Owp20ddMeqk/xUHqdSIjT8ph1e1ZK+UePi5o+NvJe4QqKy+AaQx9RKAQi6/4gL8+
         dsCcLn4AOOyCfe9utBBpduO+omvywgjjBaX4AKkFoK3KXN+AMrWd5Z7s3TEsUOfcyZOd
         VS/Y/nNpb0sUHAXzt5qsFCE1hsO9venNjeUQ3giK+UY6XgST69AsP798bVAavdoKUOgv
         /V4ayx3gPxgBHh8VCAGfuwC+whf4KOk9l22Q5kjdZABbZ/B0hzz21ViC/tmTwmHXkd3q
         iwKg==
X-Gm-Message-State: AB4q+uGNqJSPjfySFF0ckyK5xsF+j0BNa1G+mEmEKl3nfoKm2kCF/UEp
	bbipxBE9w3TEvn/iU1Wa6VkJ8BB5CJXuPZkd40sjszC+OEMSM+bC/bhTlpPRvK8hONmhIVP8qsJ
	5tWM3HFO2X4TBrF4JCfOMM5bTsBqjIH8=
X-Gm-Gg: AZFdTZcLmGhl4IKYs/+l8cGoyyNUtBSr470osrG6v8KeB6203EYxMtXe95sj7afWqtg
	qcsvuRPK0ni40L1JjTxJ2iNppcC/KVRfpqF4yGQXdT06bGTnxUtfEwfmoKTvllPLjV3JW2XvD1I
	PMxNpaI1KIIjcahUEl74qnoxyebkiwrOJzm5RWpzTtbOBNNKedV86pIQ84Z3tXlW5/mOcufNFd9
	yLTIaUyD1cJKd5XFMyyZfOAzdaufkrLZz0FrQD2FpXsQ4My5w2BzJdQ108fStsM+dqJgG6socsR
	9oUnukjGwyYyMRal2vh4oLBVckNkoiudGIVFOsVbSX/QTO8XgU43GP+H+iDXdtD+SG5xezA44CX
	kRgBn7W1mi54N9m2B3XKXjAOrGJJc962qIF2INjH0HYyUuDXmnOppgw/Hxb5vwMgk4sxe2Q==
X-Received: by 2002:a05:6402:234c:b0:6bc:ba10:5130 with SMTP id
 4fb4d7f45d1cf-6bcc225cab7mr5205102a12.39.1796656978237; Mon, 07 Dec 2026
 07:22:58 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207143846.1151497-1-mszeredi@redhat.com> <20261207143846.1151497-5-mszeredi@redhat.com>
In-Reply-To: <20261207143846.1151497-5-mszeredi@redhat.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 7 Dec 2026 16:22:46 +0100
X-Gm-Features: Aa3M54rHKNYpssScjLbVbxQ56yMI7rOLoFTvbP0l8roZmkbR2aTX59jEozj0780
Message-ID: <CAOQ4uxj8xRufKsC3+ONCTTzUnLqcoSxkYoOM+ho87vRavxrYWA@mail.gmail.com>
Subject: Re: [PATCH 4/4] fuse: check for zero 64 bit backing ID on open
To: Miklos Szeredi <mszeredi@redhat.com>
Cc: fuse-devel@lists.linux.dev, John Groves <john@groves.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 3:39=E2=80=AFPM Miklos Szeredi <mszeredi@redhat.com>=
 wrote:
>
> Zero is a reserved backing ID, so a lookup for it cannot succeed, but
> fuse_file_passthrough_open() only rejects it in the 32 bit branch.  In
> the 64 bit branch the request goes to fuse_backing_lookup() and comes
> back as the generic "backing not found".
>
> Reject the 64bit ID case with "invalid backing ID" as well here for
> consistency.
>
> Fixes: c712cd362596 ("fuse: support opening 64 bit backing ID")
> Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>

Ugh!
We are so bad at reviewing APIs!

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

> ---
>  fs/fuse/iomode.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/fs/fuse/iomode.c b/fs/fuse/iomode.c
> index 38afe1f238ef..d9456735905b 100644
> --- a/fs/fuse/iomode.c
> +++ b/fs/fuse/iomode.c
> @@ -189,6 +189,9 @@ static int fuse_file_passthrough_open(struct inode *i=
node, struct file *file)
>                 if (outarg->backing_id !=3D 0)
>                         return fuse_EIO("32 bit backing ID set");
>
> +               if (!outarg->backing_id_64)
> +                       return fuse_EIO("invalid backing ID");
> +
>                 backing_id =3D outarg->backing_id_64;
>         }
>         fb =3D fuse_backing_lookup(fc, backing_id);
> --
> 2.56.1
>
>
