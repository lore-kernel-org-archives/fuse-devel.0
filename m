Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797714338;
	b=Acio48GjW7QHsPBQnVheDRRmhbHsIwp9bkWYpBTKOcK2n/VNfmVq81Vvy7bFTnrMrJ3d
	 TysRY8BqLhs/d5HENPcdxhV0W+jDlM4UgRsAPC9B9c4ax22s7/yS6oAaWHxv3BWZiWwt/
	 BwlKBqSvLmpdeBP9c1OEvDtk/GLaQI39Upwf5Nk9+qAa31Bm6r/wv9+sVoyw8C9lmTq56
	 il/jprOIU7csVn6b1lAHgfOyEW2Og/kcR3M5inc1RcLnHlNG4M8SEVZ9gaYD03ZXHHeL9
	 RYxcX2bsweuhwSArgqz+xBYmnE2rPG8Btz4jYqc0vUJhMLNpzHXwE0C05BW48MG0TAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797714338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+wVRSEbY3EL+ddVL46uOMH+mwo75bokHEeRcizeeOYE=;
	b=1vCtSmrOB7OND9yk2yPa/W1vuWcPnCe1luGPLCWLFQOjlKH8iPIr0Mobx/43pcbP1StW
	 twazKTjY5BHoA/atN0PGW8y4M+fClJDErdT8dkCbJtmoJ60hJYgCn8DfxhaQZpUhrPdtk
	 GmkYupiueWZElm8FzvctleEJzcYRJ2YyKa7lYz0UI9gwXRRHifGMrGRdWaoOplmh3cGb2
	 jpsB7pfm/D1KZSVas8nk7v341ZGr95eoz7aZ5jCxmnPo491qRniDmKT4dRcrlC26Xq8fx
	 qzoK9m5HUU7JuosgAM247dkQBVvSl+GiLxQPwo3e3oRYJHnQ24qIV/AV2o3sVjLeBZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DzDxJG0Q;
	arc=fail smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1613606A336
	for <fuse-devel@lists.linux.dev>; Sat, 19 Dec 2026 21:05:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1613606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DzDxJG0Q
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6ceed5105cbso479440a12.1
        for <fuse-devel@lists.linux.dev>; Sat, 19 Dec 2026 13:05:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797714336; cv=none;
        d=google.com; s=arc-20260327;
        b=SmvKaZegvAFVIm3jLSv164GA5ViDSltsQyEE7D/ziNyEyZsLcyEUbFgEIBoeLKz07l
         PzxyXa16oY+lqnQ2zxMNcO383o0B5ewP+YsE3sqeFwxauAWfnWWDqx5VPflLtaphBMj5
         DcW0ruKekTy/WF4kMedMbVDjoMpGoxRz2eXig7Q+ZADTdKD0ZA2HIZRSdhxRdd5EIDYv
         DEsQXL8LDqSeiXcepISbC74alYAbtNm/IHgGVQu09/VaL2YTecutwmaVcAVS8X6Rt43y
         Zg1eJJX6NU95UcNoFP3qbIs5lW05jb9IBxwikRZLY28ZJE4PNP+tr36dOtyvqh7u+YZC
         fyAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+wVRSEbY3EL+ddVL46uOMH+mwo75bokHEeRcizeeOYE=;
        fh=KBIO5fnqzzowlSIiO+TKRxrqTSo4KdnocI92VQfBzMc=;
        b=ld3t2G1v4h9INz1Zla44blrmBueSNbcRC9comA5kMTim2kTabNXHtfHqv10w1adGVP
         VNdHraVmdIrlMPAxMqlgFNBFyZtKsiI7FOtfDJtYx5qsCZE8JXRngAz/m56ISYt1kaU5
         ARrU4qTLSQixGf3PjTY+/usazyxZ5RCpW9lY04ioxTRMmKO97jlGqorLErvIZK+CTTY4
         XUlGIbLrYuXEuiqKJHGtz61Iowb16AuawSjnyscN47GQY+Ek1tE/LIB18X/xtallSZxp
         kb5GNWx8wlLgxyhFhYBzaCOq4Zp1lneaZm4RKN6A3lEWp+DzGusBgwinLv0q74WcCbHq
         GapQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797714336; x=1798319136; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+wVRSEbY3EL+ddVL46uOMH+mwo75bokHEeRcizeeOYE=;
        b=DzDxJG0Qag4MvpfOIw87NAxII7JJLTy77J3uy682fXj5RaN34hdS9iqTyCQ40kVGFF
         6Mvomu+C/3ug/ZiU1Q73K/D2wzOT/4zBl3AXnmVbF323OLBzNdq7JqeHZqsl9SWrkgUL
         poFoMCkGIPoqeiJskr9OTHkqcYDyMZkTzlSFouIdnV+BR7CWXo+LqcwEch1q1nJpafcU
         wNjsJ90Mi7FYQaHGgghXbH1uczm6zFHoW4ZjCLyK67Y9lXT+rBayDbe0fhroPzou3xeb
         NGFolcgp1ZVD9lKAHSaa/8RlKRA4Yat9eh8tZdTXw0Dr+TC/z0hHFN7dk5v3zIu2eCjx
         B29g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797714336; x=1798319136;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+wVRSEbY3EL+ddVL46uOMH+mwo75bokHEeRcizeeOYE=;
        b=yLrE8hQ6LFtV/fN5kSQt3Q+ZCj4rei7rJirPRvUQWddKx6nM82RKWrdJE2r5U3Rb5v
         zGjQz1n+UX6AeXJ8oKhLTBXi1oLCf42CZL37qDfUg2DKfVoZALH0zrdYmVV2LwVxV3ae
         mJr5Gp+NX1vm8UDbVTq+PMdN4HJ3F1PBbGRsS0tRuKMjFVqESltyd299KGeAIzXo60gL
         2Mc3jZagkDtJgthtZQrulwnudRS8TGsayfiQwx8kGQ6ap9pJeTX3h7ENBH8vQgOXXhnR
         Dc9HPzhHeCos6uiqggBXda9wKuK9h2vkR7v6lPAInTsHYGJ/vqrvz8WHqG+DlcExzp0c
         /+gw==
X-Forwarded-Encrypted: i=1; AL+hErE65V2iWnU/JM8E1/ERNblkl6teFPmgKtgob0XNxuS3jgEkNGyU++0SMoRz+SHqRk2kjwKMqx5Gm+NV@lists.linux.dev
X-Gm-Message-State: AB4q+uE2xaLEBbTtQ9fafBQGu9aLMZqnySjj6gPQyVz9d6CAWIndLibg
	dqc1o4Gm54Mcgs5zubH9Ak1CfvlKFSdYrWGhuxH1J+CmL1M4Urga73YRaxZu5Jp3SghaerH/vzX
	qcjoTuOByNxG6UtUzBKLxdlaObjbr3NY=
X-Gm-Gg: AZFdTZeAiLIxotPlXz+4rh6lFSPWbhSMEcYH6i/RfZd8f1kJa/Q/89TwPhE4CGPueU2
	nyGZIKrCRJqqdL5HoJVcpVzXYhxPeuW+kQOJsX/DpumNBDeeVRcDeSEJRCJvqHlAD0HUseA4vn7
	ammLLycHPxWEDwvSLNhShdJcviu+Gxe76+eF20AAyzRnUs5G0v+WJM9m1Y3bXq3aDDwJU1lO984
	yK+Uy+eH9+6RfWqvBCPemlLukV+UgnvbfiKZTtbfdoQlVSmK37yVUOMJrjpZAwcVl6rbZMdzHM4
	SBqRf71Ghh2IsGZoGKUYg7YkqyjuEjpA09Wa5kauzopDOtNWkP8aD7iNx6lp8E6zc6OQycb4HGN
	6MBMUoAWUYPI9KEtEkRnuyrYucrp4/7CuGpJx0BZrzi/2izmMhN0wUhXjEEx5/Foz3dXHLiokRX
	3um4KrL1gZ2owInEQ=
X-Received: by 2002:a05:6402:364c:b0:6bc:ab23:9484 with SMTP id
 4fb4d7f45d1cf-6ce64494834mr1065865a12.23.1797714335874; Sat, 19 Dec 2026
 13:05:35 -0800 (PST)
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
 <CAOQ4uxj=9YRXBSHnRMre8F-RE7y4DzZBRHCNGtwwwo9JwN8Vjg@mail.gmail.com> <20261219042742.GB989762@ZenIV>
In-Reply-To: <20261219042742.GB989762@ZenIV>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 19 Dec 2026 22:05:23 +0100
X-Gm-Features: Aa3M54pw8Ez0R9vWkx_d0hHBrjrZEfN6wXZgWuqT3kZYxxr8EfwUWrPG9YDHzwM
Message-ID: <CAOQ4uxg7jLZf2N5x3vmDXMnRZZ_V9Oe9F4GsnN5xyrvGW1ZFZw@mail.gmail.com>
Subject: Re: [PATCH] ovl: do not revalidate disconnected real dentries
To: Al Viro <viro@zeniv.linux.org.uk>
Cc: imeoer@gmail.com, Miklos Szeredi <miklos@szeredi.hu>, linux-unionfs@vger.kernel.org, 
	fuse-devel@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 5:27=E2=80=AFAM Al Viro <viro@zeniv.linux.org.uk> w=
rote:
>
> On Fri, Dec 04, 2026 at 12:53:14PM +0100, Amir Goldstein wrote:
> > > +               if (parent =3D=3D d) {
> > > +                       if (!(flags & LOOKUP_RCU))
> > > +                               dput(parent);
> > > +                       return 1;
> > > +               }
> >
> > simpler, before dget_parent()
> >
> >         /* Like the VFS, do not revalidate a root or disconnected dentr=
y */
> >         if (IS_ROOT(d))
> >             return 1;
>
> Careful - the use of IS_ROOT() is safe here, but it's not immediately obv=
ious.
> It *can* go from true to false right under you; what it can't do is the
> opposite (i.e. if it had been false, it's bloody well going to remain fal=
se
> ever after).
>
> I'd suggest adding a comment re apparent racy use, to avoid getting reade=
rs
> confused and KCSAN folks overexcited...
>
> PS: proof is based upon the following -
>         * all stores to ->d_parent are done either in __d_move() or to a =
freshly
> allocated dentry with no pointers to it existing outside of our stack fra=
me.
>         * all callers of __d_move() are under rename_lock (exclusive); an=
cestry
> of all dentries involved is stabilized by that.
>         * stores in __d_move() are downstream of the checks that would fl=
at-out
> oops if they _ever_ ran a risk of setting ->d_parent to dentry itself.  T=
he
> proof that these oopsen really can't occur involves quite a bit more than=
 that -
> call graph of d_move() is not small; said that, for "if IS_ROOT(dentry) i=
s false,
> it will never become true" that's not needed - these BUG_ON() are enough.

Already merged.
I will queue this fix:

-               /* Like the VFS, do not revalidate a root or
disconnected dentry */
+               /*
+                * Do not revalidate a disconnected dentry.  This lockless =
check
+                * is safe because a false IS_ROOT() will never become true=
.
+                */
                if (IS_ROOT(d))
                        return 1;

Thanks,
Amir.
