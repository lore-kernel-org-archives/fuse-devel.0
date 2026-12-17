Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499079;
	b=aZZ4N9I530ogPHauVVF4CajW8PUKustcNvIC3JjQLtL3mRxQrD/bWZYgw+v80v57tb89
	 ZuuohDFoI+9vbV3YxevwweR7ksdttYAb+Am6l7tGd0iQwI2hszfjQxroLR0K6ZGM4fCUi
	 KhnV7fC9rihk2Tsm1NTPBkwAOw9OGZCp638LvvQ3bdOGp8TuEl59NoIhJ1mmdg1GBhWXr
	 lARklgLEmIc6Uaa8Xm9jh7bgQY4q4n7OPcye2IVXeS/1ETzuIqCOC52p7JF6NyEtAm0UZ
	 ZnBNnybm1VOFwg95s960e7lulSUs/Dtep/0vhI6uyJ4saCRQSj8m+6OQCDISxNuIUiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=ASGKPRvbseimDMRWi1waRTvpg/xXfndyYm1frdHr1vg=;
	b=0Jt5Td/Z8zo3ljCNbsrdSdijpusX02uWux1fJBq+iDEJpJs4nJX1P9sO3JkwC7wcw8cm
	 d5b2kgkxtomdH0XIok+D8qVXCFVQY+eg8H/PS0y4jOy2ZMPVE201zYydJfAf45gtPUU4h
	 UUSN0Dns2TWlFZgYiyqtzLpEuQtuwzdWJ9lvgGSKaxpKnoboubvI6dclGZVs2gH6Gp1aW
	 qEemo7xZw2W/dnLRrQfnGrlGTtJ0czyCPFN2gJ2KSsOjAifqsL/wprr7Do2/n5A2A5adU
	 Iy5dH7bcaodTqNpZpG4u8hqbMVnIjrgpsd5gmn6TCjXnbNbtXewizCX0Ob+dRKS+b6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=suyDOI+0;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0499C606A32E
	for <fuse-devel@lists.linux.dev>; Thu, 17 Dec 2026 09:17:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0499C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=suyDOI+0
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-491846221ffso324840f8f.3
        for <fuse-devel@lists.linux.dev>; Thu, 17 Dec 2026 01:17:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1797499077; x=1798103877; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ASGKPRvbseimDMRWi1waRTvpg/xXfndyYm1frdHr1vg=;
        b=suyDOI+0BsQj3/gBlSRdce+rHTFcj1aAIxr/4wawpMihVpqAD9SVr/swIjLR3ukkmQ
         XUQy4qFcVmE4HuO7dn6uFwzXK7waJrgLrwgEEJ/gLBDZx2c426b8FAq7rXuHT/9oJLsw
         cJPYXC2CfzefpJAvDPqN6ePuij4itwiaxoag6eB36XlsdGKmFmTS0lMKXYTWUPOnGUl1
         x5Fqwy1SmU/HLN8o88A20leMWX0Tc87IL7/wSpBxM/Z567W2ifGj9HtELNylrZVUOECi
         2/9vd5cakfzHRry/zsPCyJ+7M5emadqONKsIiGhE90Mwfd8BRzjl6Qr1YDJHGts8fKpV
         ivNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499077; x=1798103877;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ASGKPRvbseimDMRWi1waRTvpg/xXfndyYm1frdHr1vg=;
        b=0RB943hPCUxIwxXahmliQsPuFD0q3yoe22LGBylAnSvErFNNYYxNMw9EfoR0YHjZt+
         Mzr923pVkqMpQpDHBTBfGgL6UAM39z7o6mLMSTYE09+J6KjaGc5+1bpDgOr1SbTze5KQ
         o0aKz2mgHQwx2hQQZ8oL5pCmYkwQW5MYOnneTN3Mi3EXc4+FLxEUjkr/NMkqV0GYb7ez
         /g4Sk7atnupH5Z6x+tC4Vt1gQ5lqJZph5b1K5cQ8vLkc0w+/tj89EkRoh4nihy6INA2f
         qzebU0+KPVnfRZW9SabCRIDsBUxgofdP3imVtsxkif663cOW87iM+83FXn0NSp0MkDfe
         4nMQ==
X-Gm-Message-State: AB4q+uGVkfzyHfltSdNsacyGsIy6iYjviLVEy7JFnUSHdVJE49bH/3mw
	FtkA5/ofUe3ZB3uNmrVj8NAjQmaeQ5lbA0Y+O/uDj//cZKHcohRXKHhRsQCUKtNJjr2D+AAH+Sm
	wiBKBMK+m
X-Gm-Gg: AZFdTZf1lUo7ns4LGyShXrVBB+PLDG8L+GUjqEu1EeU2zy4tT6RuhxMncnHVN4PalTi
	Tw1O0dlMNoVmXlrKudpzRBCBRkdc2ddhE6KwHxOwy05hPfAJ8gRwhLg7036AZcxlcEyuZk9jKLr
	J4V/6vFymUHu8DmccyUZzzdwzjnU+x5141JF8hAqIYxEQQdwi6YvA4z81aZxTrq6QJpye86vCf8
	DrLc/puVBAabgvoHADPdVelQUyjZA0YZzyExYVVFPY0lDrpuTLF0epuVCHx8JRSYvK7jckIGOpu
	3DcaGQo2oy4PKb6XbCMn2s6Lo3qZyKUDAU+htkq9IZazbAnRGpr+c3Vv9JMpjUHJemWLTMOyBCb
	ZW2XWKuCo4ad7FZTGwAeZg02/XVX5mRT2FsWX0KSYrj/ZXKEoFXq49NY3ypVuoRz7O3JZH4HAMM
	GRkD3g4TK5bMjd/AyDV6uv2JeKs1yIfiyyNlPJ1DXboSTh07imvcax+w2m+KXiAGzgECHe5EJD2
	8n3RweSsrmyJp9hPArkDvrGB9/CvneoUqFS/a+R61H4jaArTX56W+RVCbXMO6OoSsXHfn078sWB
	lr25bzZGVJ3bvaL+9vMb7LuAkn4zNpiwZxNk83J7ZYH2B4g/1aC7xALEsamjtTmTnBOJWUP9S5g
	qPCbDjZ2TVCnA+YHaHA3Au6z066Dh2PhKgWwtRqzUEgsDwm+8DXfPElSmo12hBt3hYsjC2/eVT4
	x2Czc=
X-Received: by 2002:a05:6000:2c05:b0:4c3:5e14:c4 with SMTP id ffacd0b85a97d-4ec1d79c285mr2380272f8f.11.1797499077192;
        Thu, 17 Dec 2026 01:17:57 -0800 (PST)
Received: from ?IPv6:2003:cf:5713:9e00:c5a4:667f:7303:bece? (p200300cf57139e00c5a4667f7303bece.dip0.t-ipconnect.de. [2003:cf:5713:9e00:c5a4:667f:7303:bece])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm11553862f8f.22.2026.12.17.01.17.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:17:56 -0800 (PST)
Message-ID: <53089fc828f01af4c49f7a94fb7844eb1eb5eb85.camel@amutable.com>
Subject: Re: [PATCH] fuse: use i_uid_read() and i_gid_read() for submounts
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Josef Bacik <josef@bacik.io>, Miklos Szeredi <miklos@szeredi.hu>
Cc: fuse-devel@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 10:17:55 +0100
In-Reply-To: <20261215-b4-fuse-submount-ids-v1-1-4cc9088330fb@bacik.io>
References: <20261215-b4-fuse-submount-ids-v1-1-4cc9088330fb@bacik.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-16 at 15:18 -0500, Josef Bacik wrote:
> fuse_fill_super_submount() copies the raw i_uid and i_gid into a
> struct
> fuse_attr, and fuse_iget() then converts them from the user namespace
> of
> the mount.=C2=A0 That only works because only virtiofs has submounts, and
> it
> can't be mounted in a user namespace.
>=20
> Use i_uid_read() and i_gid_read() instead.=C2=A0 No functional change.

Hi Josef,

>=20
> Signed-off-by: Josef Bacik <josef@bacik.io>

LGTM, please feel free to add:

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

Kind regards,
Alex

> ---
> =C2=A0fs/fuse/inode.c | 4 ++--
> =C2=A01 file changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
> index 1868a9e22bc20..dcbd1c9faa1c1 100644
> --- a/fs/fuse/inode.c
> +++ b/fs/fuse/inode.c
> @@ -1662,8 +1662,8 @@ static void fuse_fill_attr_from_inode(struct
> fuse_attr *attr,
> =C2=A0		.ctimensec	=3D ctime.tv_nsec,
> =C2=A0		.mode		=3D fi->inode.i_mode,
> =C2=A0		.nlink		=3D fi->inode.i_nlink,
> -		.uid		=3D __kuid_val(fi->inode.i_uid),
> -		.gid		=3D __kgid_val(fi->inode.i_gid),
> +		.uid		=3D i_uid_read(&fi->inode),
> +		.gid		=3D i_gid_read(&fi->inode),
> =C2=A0		.rdev		=3D fi->inode.i_rdev,
> =C2=A0		.blksize	=3D 1u << fi->inode.i_blkbits,
> =C2=A0	};
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261215-b4-fuse-submount-ids-6ddf451394b0
