Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797095067;
	b=vqgcWK9XWcVzU5p3QMBLUcPt04V96XKpjCSvFTJtfCom5fSt9oXZ2m1hmyxVmOUiMlbv
	 QiKlue0VcWLiCV1u4szSEf/7rr8xl4i4+zsWB/V/ysDbUnBVxngOnEQnRIHHqDu6KNMFG
	 K7ZOpV++bguKVIJerRzZCbfhVD3HcQghSoynBZHqtOs5lCp6q1wjDBH8nVK5gO/zoF+V2
	 mQYa+4DI+XgDlr1xDh7g86WJmly0TFOvN/mBlVsOOvlQSJdi33sfRiV5qrWmKepo7AddK
	 xk2k432TFDGUsEI90yfocCy1YE3YfaMh9pRd3YtXbfxtpsvR+2QvYR0+GfDhMFRHG9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=BfMZueh/Tok1qDHEAZ5DMshruz9JxDUKl4NG+Etk5q4=;
	b=M3eS2EQDfAfTWHarzHLhqwbkeUzLpFdqfuoy9WoyJwAIG6Uk3b6xwiMRXG4HJAsj2BZt
	 BMyU54OUrujQxVTnPABBQl31Z4g/TL/HO0pcGk72yhC540kM4FLM4HmhXEPnVPKTSTdF8
	 shNJBDE0AKZ4tokCz1l9ff+w1FaryOrwbmd3uSGV8EwzNky3q8AH1g30OTzmMz9+jHuwV
	 KWkf8ntiwl/IiXkIuYHfjga4tpNt59XEp7Wf5byFwZur+5frFxihi433WVn5mPxjTwaRv
	 h8So3j8nn2z+m1045Uk/SIJNsXSueiId37+oqp20tp5fo3n/2LbN5EpR3IfNwX+9kWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=hUsst27v;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D903606A325
	for <fuse-devel@lists.linux.dev>; Sat, 12 Dec 2026 17:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D903606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=hUsst27v
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5273da69b9so367876066b.0
        for <fuse-devel@lists.linux.dev>; Sat, 12 Dec 2026 09:04:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797095065; x=1797699865; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BfMZueh/Tok1qDHEAZ5DMshruz9JxDUKl4NG+Etk5q4=;
        b=hUsst27vmH7eN4/nOTiKVKurj/vEGXVzy4GxXPWizifj42Z63/COG5uNHpF1VHpeGD
         8RsH+P2+Z3f0VQFsRq1wITf6qOsL1OGEjcUcyJC4xZH4SbgIpQ3eWrEIQE8UDz7aRlWm
         r7XmYjepHJAHxiQkxBFBNWk3ML9D5iII6i2fE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797095065; x=1797699865;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BfMZueh/Tok1qDHEAZ5DMshruz9JxDUKl4NG+Etk5q4=;
        b=g+GvMPW327cA7XJVCdr430/lWwVurGE0GmlawW2ss/8MFMwwpKUZVqmNv0lgD63sgZ
         kUI2BqKT5YKoFK52e5GsE0rSrDxOQ8yIHqOGoAD/+bEb071iLxjadq/K16onkVK6cfOS
         3BgIsKYqOh4lE1tDibApVjTe7F0ZblnI2CVgocXQ8FrpX7LQta9tjc+yLpa7VjSFLavy
         1iEhwfGg5qsMX80AtEFYgDuLwoqvgvplQf+zEBDXrUGy3eSPMxCvSY6rs4i7lIRVZisB
         2hb4Pbr/QKOWFyWr4G8Dxjks+RhZPOviA/qcPgug/D2v1YHICDfsmWimylZfZkNofA7R
         Q8xA==
X-Forwarded-Encrypted: i=1; AL+hErFXl/7etAJSqCCZ1DpYqzARZnVb1Kp0CXDlH9yRXTJG9Uasd/WtsIYrsTLmh/RpGKUdFymjhTuthr41@lists.linux.dev
X-Gm-Message-State: AB4q+uFZugU1+JBJ585TB/Txtx20iaxwhPVNBzfhLUXIS5KXvhKapb1z
	i2bB1xOC+5ARDR3xywUdhigXD4J5FN9uXGpjsYGeFTW/+aqxLmVPJmclUsF0qM4R/BbB6Vm8wzT
	vwh+NRbg=
X-Gm-Gg: AZFdTZdp8+qoRUglTzKcif7BZtLRf/3Xl2lEY92tQeROoEEutN1xdfWDtvRkYf8h3DQ
	SkgOif/hk9p8ZaYm1eNWhZ/gSrdc9NK+mLRDmwb9mscMrwW8lKBE9i7enDcgi65JBZdkP8Nrdrd
	8CPSdM8Uv5hgmS7Z5mlM4I5Ko26d9hXY2lRrSaGJBEoVHYNqM4WFK+afIiuSamiwGmSp5bbwf4m
	4k5V9UFhxDD4w0Ua9k9Sc/Imwj3zhwu0uzJHWM1VgftccJqHqPcVusoNDR8pUk7WSH4KBR7NOky
	PXejjTlcazonai24cFfZ+m8g60bbhwc2uhpmxzXhfuMpAyZbsB5to6rGlg+fTGoDq44+bZZB1/U
	a0Sifjx1KcFpIZfQNbyerDjL+cMMLzEO1U6qJfGaS49QlpxkOR15UQ4b0tVo4GELL0zs09LSZW8
	wzFj+SFmLvHrNVl/PVBRRj+5tlzbsT5G0YVbZeui344eanifr1DBU1Ry75psq+MqZ0dEyKjMHlC
	UnT0gbytGiuOY9azphBTNandKjVLU+sLTMt3xOjWwvR8wI0axHS39uQ26X+P6S9JsG92Ub9kbZE
	nUfjShAQz/+ZEPlpcCp0OQK7TUKqz1aXEug71jlr2YREQSzeXgF5PM4Y3yhQ5ojIaWD3zbtewGP
	C594=
X-Received: by 2002:a17:907:9445:b0:c4c:c997:8711 with SMTP id a640c23a62f3a-c55f39d57b2mr90031766b.38.1797095065021;
        Sat, 12 Dec 2026 09:04:25 -0800 (PST)
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com. [209.85.218.44])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0ab17ffsm208559266b.60.2026.12.12.09.04.24
        for <fuse-devel@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 09:04:24 -0800 (PST)
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c553eed3da8so267183466b.1
        for <fuse-devel@lists.linux.dev>; Sat, 12 Dec 2026 09:04:24 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEdSpbp3qksnp+8wlRR7pUKilGKAE7gikwuXAYZHJGJJXX7gWJgfjS9hTXLyG+f+6xV07kJjeb0f2IP@lists.linux.dev
X-Received: by 2002:a17:907:968a:b0:c55:a2bc:f868 with SMTP id
 a640c23a62f3a-c55f3a03e9cmr83538066b.48.1797095064191; Sat, 12 Dec 2026
 09:04:24 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAJfpeguQh+SULGR+6UxsTPmr2Q9R7HDjZS59xo8_0=e8mpj-UQ@mail.gmail.com>
 <CAHk-=wh3-ok2GkVPZOawGtRme_TTUcLC0tKni0j76=X9yr55cw@mail.gmail.com>
 <5aa3ed39-b38b-4a8e-963b-993785364fd1@bsbernd.com> <CAHk-=wiR6iY9xqtbMMH30YQ14mQx14qxL+SZ=rUUw-SUMYbJPg@mail.gmail.com>
 <3441dcc3-3666-4d04-8434-29811fa548b7@bsbernd.com> <ax0J42Co_HQS70Gm@fedora>
In-Reply-To: <ax0J42Co_HQS70Gm@fedora>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Sat, 12 Dec 2026 09:04:06 -0800
X-Gmail-Original-Message-ID: <CAHk-=wgP=0wbA4Hpm3GZEjR3QLvD4an5s7yfDZqCBqQ6zv-xgA@mail.gmail.com>
X-Gm-Features: Aa3M54ra4EicCAQr6kA66t4E3NDk9IqcMt0mGuw6Pj_BrcXDvDsu4QTHvOuJK24
Message-ID: <CAHk-=wgP=0wbA4Hpm3GZEjR3QLvD4an5s7yfDZqCBqQ6zv-xgA@mail.gmail.com>
Subject: Re: Re: [GIT PULL] fuse fixes for 7.4-rc7
To: Horst Birthelmer <horst@birthelmer.de>
Cc: Bernd Schubert <bernd@bsbernd.com>, Miklos Szeredi <miklos@szeredi.hu>, 
	Christian Brauner <brauner@kernel.org>, fuse-devel <fuse-devel@lists.linux.dev>, 
	linux-kernel@vger.kernel.org, Horst Birthelmer <hbirthelmer@ddn.com>
Content-Type: text/plain; charset="UTF-8"

On Sat, 12 Dec 2026 at 00:49, Horst Birthelmer <horst@birthelmer.de> wrote:
>
> On Fri, Dec 11, 2026 at 08:48:12PM +0100, Bernd Schubert wrote:
> >
> > As I said, I had especially tested with memfs_ll in libfuse and didn't
> > find any application that would not have worked.
> > As far as I remember the S3 name has 1024 as limit, but these might be
> > special characters those are escaped by the translation layer, to max 3
> > * 1024. I hope my memory is right. Horst might add more details

Yeah, I looked up the odd S3 naming rules, and particularly if they
are then not exposed as pathnames but as single entries, I guess 1024+
chars is what that needs.

Ugh.

It's actually not this getdents side that has ever caused problems due
to the fact that the vfs layer doesn't have any shorter limits - it's
the lookup etc paths that confuse some filesystems when they see huge
names and made assumptions that things will fit.

> I agree with Linus here. We can adapt on the user space side. No need
> for special 'stoppers' for this in the kernel.
> It is not such a common use case anyway.

I get the feeling that we'd probably have to make the whole limit be
per-filesystem, and I'm not convinced it's worth it.

                 Linus
