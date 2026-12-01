Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138364;
	b=RFRf6nKqjYiN9FodDSufimkGt7jmTfpGB1DdzZcHvvZfcaRTORlGvZGYW7do6mb+lM7b
	 M3/tguIJOmzrtmCbIiQONlTp656+Dj61FTSdcYMxrwJo4/av2QNB9/pGs02UHIiDzKk8A
	 /ZFLUTYgGLmFt5MHVVjuVsYugNcrO0x3lsa4qNvsw22iI7WZTNRNdXPSFNftXogU1kgKa
	 JWP+Vt2czAT6oUMl+1O/ww5MHqguQFNl50pmVdFN6r0/uFZVNtmVfjry9p/psFhDYyjIg
	 LlWSgBOeEiS7dVvd3wE1yCamUntIa6xxigGEWC2Qe0mE6tSNck7p/ObWVD0YoRa1MdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138364;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:
	 MIME-Version:Subject:From:To:Cc:In-Reply-To:References:Date:
	 Message-Id:X-Mailer:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding;
	bh=A1CtKvSZ+1Gzyz+QVvnTaSstVdEL/D5BubpMRl/GLsk=;
	b=HpAdlFhjCmKjFUm1NxqAXaLIXk6q1ybwfY3UOW9YNj+hYhCz9C6NykmBGP+txoqpmejD
	 zuvqeRdpOB+JkK6B3+b8cgAwRShnk9pmUdlzG19WcarLBRbnrM13wUjf3qpkgsEtkRazL
	 5psokRRGzS8f1dO1sm3EzPM9KF5OFFDyUsO20sOQznDl3oAZ2JzhydSU4zXaDu6M1390k
	 5/w8Q3en6/AP6Lv8ZWDX8BoCfk78+eiluCFbLJjvwkIyYX884ZDOpPjtYyb9CuI3uq7FP
	 C2Oa57Ir4AZBlzL9MwNeE/VkiKaVcrwzd4NYGJ1u89vKCb6jXIzvxi75enbicA+Defw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LRMSunJ7;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B0B2606A327
	for <fuse-devel@lists.linux.dev>; Tue,  1 Dec 2026 15:19:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B0B2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LRMSunJ7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796138362;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=A1CtKvSZ+1Gzyz+QVvnTaSstVdEL/D5BubpMRl/GLsk=;
	b=LRMSunJ7qa6MZj1dwQ/efBjXmSzfzFAavanwvqwS/KfqP5Xunf4Z4C/tYc8lv8VXdfbv9+
	xzesvuc4yk4g/LMR62Q91dcfOY2Xw1OJBRDt+jCx63xhzJEwr1g152tupUNhfAJ+pw6LHo
	biLHl/zokLr1bPwfOlBhwt12Fjlzwy8=
X-MC-Rep: binary re single
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-459-bL0Vst56NOCSFmu5eIDUmw-1; Tue, 1 Dec 2026 15:19:12 +0000
X-MC-Unique: bL0Vst56NOCSFmu5eIDUmw-1
X-Mimecast-MFC-AGG-ID: bL0Vst56NOCSFmu5eIDUmw_1796138343
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bb66fc3aa6so99667905e9.2
        for <fuse-devel@lists.linux.dev>; Tue, 01 Dec 2026 07:19:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138343; x=1796743143;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A1CtKvSZ+1Gzyz+QVvnTaSstVdEL/D5BubpMRl/GLsk=;
        b=I8miZUowU5abDxx62VuzxnGWrn+NPh2Zmchx/hMJsPFE9qxHdA2p8qnpxBpO3nnOU3
         kUAOLx3ElAC5LGJXdLIv+zh8bYbpJxp1mtbKBNsPh9XkT/f5VNN1alfnRtJrDgSlDwbo
         DL7E0UM3gW39oSz7BaG8Ab8XDFMZHWnGFlYTkHd5Thtxft61DZveaK3ByRl4gR6ngauv
         gfaAOXVTjkkEeL8EG1nDwPvzp93BokPy1M8mfJdS2r5l5uGezSoYMAgMiRFUHMF9jKnM
         ld45OSu475SGENgo6dAqbmzVsVqh7qzD0S17By2Dkj+Guq15HZ61z0Z04e7kyTDVs6iE
         Sicg==
X-Gm-Message-State: APuU4Z+X2TyXGP4ic+lBptihQ5wPdVlZ22kktOZVaW7TxXmMYYYZMZpt
	QYQWJiZADkSnuYtYCiUwMeUHmerzRwB+2oPdKgrXga5AJKhriYMkDOK6uWw+ryVfD/4jeY7afde
	fsmdwK/aX3mbYvCUr1UpUKp67iukZmKdwF1qbRXF4/VAZhMze8GHWgKjoQNrSOys=
X-Gm-Gg: AZFdTZduZdLWqNLTCQ2sx7KgBegBTlrA/BpdkD2nPD2+GzEBa/U4IeQ1Df2xHaCGrDf
	DFxU8fujQTEZn5fXPdUep3h+rkm9kCdLEa3+zDONTd1mHzl5OS9taY1e3O5OCiSUcaJADBfq+Eu
	2C+tT7DVgNPo/kzzd5rQACgOm/odql5ysc2X+jkOcT8Uast3GN05gTAAyEABijnQwyzKeWUZICo
	O3CmCjqj70123snwKy+2TIveXC9/ohcd9rcbvDWZqnCasghPAVtTZa5be+payzxXuWWAz89AC0L
	ed8SxO9IRyJ+sImXxvmL4/wm0k7zpilthTU/kutb6o4uEa5TqyesiOy+5R2usr6joDkb+P7Hq+y
	0GC164gp3AJI0FyRGb5IRHDhp/SUkUOJIT3qMR5TE9+r2L7eK+2pgoJk2m8i72ZDHE2QSgJ09Dl
	a67vu/pxY2TdfS1l6O79DBQdcuHFuZR0lx
X-Received: by 2002:a05:600c:6749:b0:4bb:8508:7fb3 with SMTP id 5b1f17b1804b1-4bb8881c3b3mr681898495e9.11.1796138343135;
        Tue, 01 Dec 2026 07:19:03 -0800 (PST)
X-Received: by 2002:a05:600c:6749:b0:4bb:8508:7fb3 with SMTP id 5b1f17b1804b1-4bb8881c3b3mr681898225e9.11.1796138342845;
        Tue, 01 Dec 2026 07:19:02 -0800 (PST)
Received: from gmaglion-thinkpadp1gen8.rmtes.csb (cm-93-156-206-67.telecable.es. [93.156.206.67])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf630esm73527823f8f.16.2026.12.01.07.19.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:19:02 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v3 2/5] virtiofs: don't abort DAX removemapping on
 allocation failure
From: German Maglione <gmaglione@redhat.com>
To: Miklos Szeredi <mszeredi@redhat.com>
Cc: fuse-devel@lists.linux.dev, virtualization@lists.linux.dev, 
 Li Wang <liwang@kylinos.cn>, German Maglione <gmaglione@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>
In-Reply-To: <20261201105855.430993-2-mszeredi@redhat.com>
References: <20261201105855.430993-1-mszeredi@redhat.com>
 <20261201105855.430993-2-mszeredi@redhat.com>
Date: Tue, 01 Dec 2026 16:18:57 +0100
Message-Id: <179613833794.1067704.12912022843400389556.b4-review@b4>
X-Mailer: b4 0.16.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: EfFxkO4cQqvNPXeRWpa_pkCYavWdeRkhOuwch5PRBM8_1796138343
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

On Tue, 01 Dec 2026 11:58:50 +0100, Miklos Szeredi <mszeredi@redhat.com> wrote:
> dmap_removemapping_list() allocates an array of fuse_removemapping_one
> entries to batch the FUSE_REMOVEMAPPING request, and returns -ENOMEM if
> that fails.
> 
> The batch array is only a convenience: dmap_removemapping_one() already
> sends a single entry entirely from the stack.  Move it above
> dmap_removemapping_list() and use it to remove the ranges one at a time
> when the array cannot be allocated.  That is slower, but it cannot fail
> for lack of memory, and it only happens under memory pressure.
> 
> [...]

Reviewed-by: German Maglione <gmaglione@redhat.com>

-- 
German Maglione <gmaglione@redhat.com>
