Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796036894;
	b=JksBrZ/uKNrE1+WGUZyZf1Npo0XzLUds/QwRA9S60ZG9mh303lFoGUGt7VC66MbmHxeX
	 F9Sml9f3G+gVAbfZIMQ4r99k6x7PHHpKdX5WJxy6K2c44zBriUTKFMIelXtU8hIeVLKoE
	 wbluRd4vXefTJETjDhSJam2uKrPw+lJO2Q4DcZJKohRi0diTFRwYt3duD794cUUvXVacu
	 SohKIrpBrXTrBd4b+TewbE/MCYhLetqX/mYjQh4zSRuQKg0/53vO4cc45NYATWFmaxfu+
	 caWw3voQzsVvtHHrGhQIOGT99M/7JGyDIUWsyY/ENaktL5EL6TE8L2pTgZ9RvltQoQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6AFLj5aSkTlAYI2ZcHGvHm/wW/ds0qVnAyuKvTzC2vs=;
	b=tMAlOg6lmCpzpfdZMbhnU9JauzJuez5cLkJ81rU5NkZkY8g+AKabN3OJK+wzI0LWoCsD
	 zCM7mNWbpCrdAXiqyNDrwp0vnMExD0JeeSI1++14/9HK4He9vfPJWAgJloymy7fL+92BQ
	 htLKvYg6q3PNiD2S0/SmnAmDkHb/7sm04AJPvgxxY4bVc0hqpr6FhhMngqXmi8tDN5fj9
	 WX6jFSqriepWK0xsKDsAqgIDRAPNKY0i/UKs4ZxY9jrG+qTgFF3xKIk0h9yZSRdbSpSfO
	 teFZVnwGi5qXVKAqH8k5OhjJCj8+gG7OzfLu+qirRmWbeOHpetXeK5TOB68ZX9A5Ysw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k7bic31H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70DB2606A31C
	for <fuse-devel@lists.linux.dev>; Mon, 30 Nov 2026 11:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70DB2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k7bic31H
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so15591981a12.1
        for <fuse-devel@lists.linux.dev>; Mon, 30 Nov 2026 03:08:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796036893; cv=none;
        d=google.com; s=arc-20260327;
        b=qHIAb7B2aJibb3Y30GNJv8V928YoNiu9FGxX9Wt8xzXLZhF8rz09mKR29hA6BkTZD1
         fcB0ELT8OzSBW6euI06J6bvjD6LVRcL2hW6JnN2LjulnxuffuUyLewNUO2crXvBJrMHC
         Fe8ZXIJAN3bYmrD7BZ1vbTkb4VQ0WEn04OXS3dlzGKTXEjjRW+JJxjc9+v3qg3jIcFbO
         l4NIBbRNsLsk2MdHBCsajA/i9hCgkLLAvQzstzMf29L5YQ4z+8mIfdfa+qxgflbs2uaF
         ncyZxQfdsY7xeGL0/VltCFN0l28Em4o1Gy1bZX1Ita/F0mMbCSKEG+CdrfyxU174kbEH
         ivOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6AFLj5aSkTlAYI2ZcHGvHm/wW/ds0qVnAyuKvTzC2vs=;
        fh=+nXEQc9nKUmYiUI9hkdqMfW0T81fVePFdejq5Zr0XFo=;
        b=WpIU1FrmEof++Vu155IMGTihGFdrSj4Wkx5cv7BxLxicw6YkrjTEZgSCg/JM5MyPU2
         0vFkemTvWomuUHN9bXAoEDL64AvoMFYIA4GKZWobt/pn8efnEvT0PvwRCN7nQAplkjtB
         /0H/ghGswS3l5dStK8xit7opbTsLqw5m9GwCq8bqow6HHswDGTqa9Nfy/hRvSWVzB8a/
         ni0/z8SyyfFxGJjaiGwL7bTeohc+fWgyJLmMzqLmLbqsWrngBClUg9bKcbfRInOI8LFj
         z/rb4BLjOhmJ3PunhJvAPeHzirv8HTAnwAlVAH0GixW1IBaDjRtrV+fglYMYuLNygeQs
         iLeA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796036893; x=1796641693; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6AFLj5aSkTlAYI2ZcHGvHm/wW/ds0qVnAyuKvTzC2vs=;
        b=k7bic31HmnwGCAwhUwgfuctRXAHL+/uAW5eeLZ5stRpZATusAxCT4vd93JSnSyBCaO
         bzGCkRDpuxZlbOAwM9Ljp7rwpJdKK7d4R/BgdjAElP2NPh2b4z9WGudphqAV7/gVjoj1
         Hk3Ak9PC7C9GOil3jTaX5GUWGnIGazFZpo0wCgKGOtBtJW22998o8porKZcOE+8rOKbm
         geaT/L/yiZZvty2Mam6Yq8nyTyUY+x0qTWxk4fcn+dh1ajs1ysrM9PXphmwm1ZXLgpl1
         i99ryny3d6vWZG6cWuI8NrZ+UIaFM3Gin5cmWEA+r1i2nFWfjaBb3SIlHxCcXnnuxkwP
         BWfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036893; x=1796641693;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6AFLj5aSkTlAYI2ZcHGvHm/wW/ds0qVnAyuKvTzC2vs=;
        b=wiuazuQevsZp8RnIu+izuo27lwOKuRKa1gTy7c4ShAMTBvpI9anGSD/s2pqa4YR+wG
         kaLDHGEBleQklJqbISWvbA2VzXtUIpzEE6Y9syAbilbCHBU0+znPuCKECjW/b+C0tBFh
         6TOEJnZLsbbnCMQGljwXgw+SgNZli9VIs6UMa1bslH5mFCYp8Ou8trzackXIJv+nVWb8
         a/CK0G7RfRIxDlzEIsYsIWO9c+GdaIct2EGKr81ArwwYbnUWhEXp3ABaVbn8AxCkSeBg
         sYRln16W2DHHKWxSKZ9/sWvHvY4ber7uLmw3WhtPvfhEw7ESDt6Vwyb+Dlf7o7cqPqge
         D2Aw==
X-Forwarded-Encrypted: i=1; AL+hErHbcKyLF8xkQe2WVft4sAvXDwUXcI3MtgsxhI68L9hI2qorjEW6LgLkymX0yBLozGxbpQFOtfrlQ9Fg@lists.linux.dev
X-Gm-Message-State: APuU4Z/HrSaQueAq1EK8sl4K/Td8tGv+S90o/4uaaQcl+yU3tN/xEAuu
	+5X8ulKLwzaZy8Ph+AcCFkBgyKZD8c7LzuLzJIPImOIrZ/2Xx0p6f0VI/n/cUdEIbcrk3rbJPrI
	38VimbCQZTwYrVLNouiz60iSYfrXFuHo=
X-Gm-Gg: AZFdTZeb1HGLp/aWj9LeJj+yCz1U1CVigJcdI54ZrrGTKvUKBKrSirBa+HcDALu/oo6
	vy8HpbnSzGQRyVMg8Tfc2CBlJG445mSrVxPoonqxXB/zcBT07q1R4kpmxLwzW0hqP+17/qMe0QH
	OR7OsW0l1ILud5L+361LUk5xSkv+JD3saKgI7tvzaDhlfvLzrAb6C9TuWjmPjIIQGmUXKu2IH3m
	cdZqLR08NU54tmZ9up7KSdeFfePl7EbESVDbctu78NbLt0mIo13r4OTSIiiPPVX2zsgseMnecy4
	6xjFuiF0YGBmRcHgEE0/2b9zTkyWL893qqUUvnX+AaU4dYxGOFtoIlf/xtNCcgJowFfYZo0wWaj
	L+SxawS+ZMUV+tu/3Jdfa3C8qSSJx+PKsZx/bzJDVd6zF8DqQrD+ccDrs5707L7EkZBInDXODwk
	gAplHJ+WT1zkA4iQw=
X-Received: by 2002:a05:6402:c4cf:10b0:6bb:3e87:10ab with SMTP id
 4fb4d7f45d1cf-6bb3e8714e9mr8311219a12.4.1796036892520; Mon, 30 Nov 2026
 03:08:12 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130082634.2750846-1-rw@kernel.org> <20261130082634.2750846-11-rw@kernel.org>
In-Reply-To: <20261130082634.2750846-11-rw@kernel.org>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 30 Nov 2026 12:08:00 +0100
X-Gm-Features: Aa3M54rZto2gnoqRGysrmWI8XauZtSGfQlI8C92AqnOwB7EmAzCtN_2SbvxOpZU
Message-ID: <CAOQ4uxjOuypACMNOtaq0BxHxdDexq3ANrG1teSP9qZHTTCZdBw@mail.gmail.com>
Subject: Re: [PATCH 10/10] MAINTAINERS: Add entry for MUSE
To: "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>
Cc: linux-mtd@lists.infradead.org, fuse-devel@lists.linux.dev, 
	netdev@vger.kernel.org, horms@kernel.org, pabeni@redhat.com, kuba@kernel.org, 
	edumazet@google.com, davem@davemloft.net, miklos@szeredi.hu, vigneshr@ti.com, 
	miquel.raynal@bootlin.com, david.oberhollenzer@sigma-star.at, 
	upstream+linux@sigma-star.at, Richard Weinberger <richard@nod.at>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 9:27=E2=80=AFAM Richard Weinberger (sigma star gmbh=
)
<rw@kernel.org> wrote:
>
> From: Richard Weinberger <richard@nod.at>
>
> MUSE is an MTD driver which sits on top of the FUSE transport. Make
> sure that both linux-mtd@ and linux-fsdevel@ are CC'ed on patches such
> that MTD and FUSE related aspects of changes can be reviewed.
>
> Signed-off-by: Richard Weinberger <richard@nod.at>
> ---
>  MAINTAINERS | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 6626e026deea..1bb8c7e90f99 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -19186,6 +19186,13 @@ L:     linux-usb@vger.kernel.org
>  S:     Maintained
>  F:     drivers/usb/musb/
>
> +MUSE: MTD IN USERSPACE DRIVER
> +M:     Richard Weinberger <richard@nod.at>
> +L:     linux-mtd@lists.infradead.org
> +L:     linux-fsdevel@vger.kernel.org
> +S:     Maintained
> +F:     drivers/mtd/muse.c
> +

Please consider following the sub-sub-system entry pattern

FUSE FILESYSTEM [MUSE]

Thanks,
Amir.
