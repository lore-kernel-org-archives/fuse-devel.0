Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797302187;
	b=WZft6nJZbwDEluP69HXsCZK9KC0qloxVKBdH7TkyHT0LVbTa48TSPKA4ByUJjS2nOh0O
	 TNMiRMRCT/vzaZ5Cuo44mzTNYzFxGnSYvaQ8FIYgTk3vKv5E5WRm2g0+hODu0Ki8Iefss
	 3jW3GGgQ4p26H3a2FOjzXrHu8VpjHyAAQ/wLhDf3Bz2CXyBD+Px68cIOBSYNBydWa5ICl
	 F0RE6z+aBy23ULA0eIUUrtUUMU741MCxj2oPxjE039Mp69rCn/iVksDlnVYMZwyUDkHrR
	 vl6z2C6Jzfw5OYBxDn3Syknl4mz7cZISgOlVT2QVWj3F/+cM0PqQXIXWLNCVC+xqp2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZfLM3Y+j1wRqP0cHFDgLJ2oVCVIi+yPmFeY4+JH1MkI=;
	b=x71QHDFedRzlrHgDXs5EIldvZxHSzB/VOI+n5gNZYbKnV1jXQDwPN66T0bs24l2Jh9X9
	 fiHCmUkS4g3EFMTXMiYQSXnyTbCIwQt6q5e3ACgrkrS1b1nbV35+aKIgpRXpRJ/VpSPrW
	 gwQkhS9eXVf7GYrphb+tLMhY64mbuyqUhB9IZDY9+chah5+jmZbYD60vHJhnnVj0v0F5h
	 PjCVf6AaoOkFKpMEdglcGz2z2oQdn6p9peFxDqZMG2FV50KZ8oPRYPl6s8OBiq8JvDL2c
	 bBzQ8yv8j/i8tJRCJOWvX5KgNQGCRfM0vO3h47djnPDvoaQz5PyaBtY/gDgdR4EymrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dlatZrbw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 362BA606A31D
	for <fuse-devel@lists.linux.dev>; Tue, 15 Dec 2026 02:36:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 362BA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dlatZrbw
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-49412eb1474so107575f8f.3
        for <fuse-devel@lists.linux.dev>; Mon, 14 Dec 2026 18:36:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797302185; cv=none;
        d=google.com; s=arc-20260327;
        b=lJEBqJvxC/V2puK1VJRjneXQZJotpInJoWses+sxDi5Q3+J4INxd3lcu7+j36WqykN
         ROFkq/fdCWL/79TBIcQZRzxbFQ3XzRp9IoU468LRL/j/M9N6K7EbGS/2+MD9N6ZSzxxn
         1Xp5mxBmo4DCvpk9hrGjbbE+5I3+WwA+9vBAcrk0soCZniGK8XO0c/WJVVvhlbTjvD02
         u7d+kmswPep1UxQK5lBRScLRFeLTIXlElZmXRep8/goB1vQ517Fx4+lidTHXEEsXG7gf
         lHKGzXt36bQEYA7uUCPQ4kQdM1y5UkNVGL34fzDarBhrMUGK0261pnirL56ngJActj0l
         eA1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZfLM3Y+j1wRqP0cHFDgLJ2oVCVIi+yPmFeY4+JH1MkI=;
        fh=F/q//EqAUqITfa47QPDurxC+6LPGYvXrryd9BPLNezU=;
        b=hHCTzYWc4CTYAOruJkSDu0rg+w4Yb3jXt1tnKzBMKMec4MZA4D31z+Pd4hUV9cAJOu
         jIn+og32hu6hPT4Ywa1IYg85vI8JvKcr016Sf1iZs8D5IOOg90DF6MPnPb8AFjE9fnQl
         m6HHbP+rOw+fyMr1jVNCcXxnyMOMGmWVEI/0ggBp4qQgReiYfwoljy2d6MbB8GcdY+vL
         7hRJtlnSAlBm9bYeDqLL+vXvSnwHxARNOQcYJLP3BmaB/mkWpCID8v72dAe7fMJkp5+t
         0NSpmKwf7fSQ8XkNc2jivjRaK2+DpL58jaFDefyDhRtU4SL9ODaDp8m2YlIIFAc732Wi
         VC7g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797302185; x=1797906985; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZfLM3Y+j1wRqP0cHFDgLJ2oVCVIi+yPmFeY4+JH1MkI=;
        b=dlatZrbwhvEr/YZxfkxaY1ZLpO2d6x2EJFKjPq8kK3jjM4oEsTgQWhlfxj7fu/OR3m
         rLVR0QdKbKjT9s2F6TX5+hk8AQu0rd34eeQVdM4IDssScslEc2N+wchhFOKCR6C3YaHD
         +bvnmoenzVAx+5hlutGcBHRAIXPsaHRLkQIZKjs/PptpTCKsKPk1OYvzyiKkQeV9hio7
         UMe8ssk6PMpaAUZiE5nfA5fOMv66jWZBhbR80S43fCCOngU/5uVq2152CLEEj+Rqr10f
         g2uYRNNLA3n+qeJKQGXw+0oTo1feSkVkgrIVBWlXOLxYqjAf6VCwp8jBP4vFyCsOgRic
         RKwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797302185; x=1797906985;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZfLM3Y+j1wRqP0cHFDgLJ2oVCVIi+yPmFeY4+JH1MkI=;
        b=I0rTrU54ReGEYKcarvF7GVUJA8o8YR11LheH0xKOqoplv85Kiz5ERvCfDluW7zoPj3
         d9Sw810h3362GuCd2J3XcSiU5FPbTJQeMvE6da66DntYNxpL9yfCnUHuHWnAJRzFgNyH
         hMw2RYMSSxEBDXaXb/LDNA9TKYXqmhAj2+jSwrEMq724mdKb+Kht49pdf6pU568Lw4v4
         sugSrnyb1b0YOZLlfysAYwhGso0kHePz32xdirPTT8yZx5FnVrDWswTnVDEiHGfi8w9B
         Vwn29as7OMjQIELR2NLFnhwkdDxwwTOMLzIij+MEt4kqw4L3qh39vtiEk588XkLuKg/r
         hsEw==
X-Gm-Message-State: AB4q+uFy+Yo0h5OYCtz201Y740OIX+V5Csbg4+IhVKGcJEXLIJTPGxci
	UFL390CKG3iEmhuWBxFvVfbSAx2fzuVXOyA5/ksIxq7fCov69czyX3Dblrl9oD8GFXG1mhLFgEc
	ZKnlZMZBEqcqocskSeQ4qaPUvmSo5MwY=
X-Gm-Gg: AZFdTZcENCBCMZdGmimYjpGzOqrytKIe7whrQbHMLCCnbwejwPBt7MjknLnHq8gBzKY
	yG/u/r17GHdVmjhNrgsWdiwHrgJ8IVNLa51nAjjrohfM3WzBwAzIWgBsp4deMesNINAVCrY6E0s
	QIgByaEeT9sJ/mZoQnalvhgzDU0e8aqJcKi3gwW0IgcsXILrR3DdNQGvUHcivlPPe3aXLEQJfQa
	QVwc0f8fTNvuOR8G4kBqEYukzWC+2LU7OImuc/pe0vjletowC3vKahP1b6pmiS5EWu17bQd5VbK
	4kFLozmlK0212vEBhOjj0w4e+2A7Aoo+fRbQL19BYAHkr6EU8Ha7TNpE7DGHQu2QIeY5Eqtvi9k
	ydMUD7SKJOyV+DQdEGTESz/ZCxxQqoEuAEuiOAyPwvDbrmvKSNXLjjSdIBygOeAVFcJ825K3AFn
	w/QVnWX0kZjABwtlGK9Xk=
X-Received: by 2002:a05:6000:178a:b0:4bc:9b4e:62a0 with SMTP id
 ffacd0b85a97d-4e9240c7e5bmr980911f8f.32.1797302185619; Mon, 14 Dec 2026
 18:36:25 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261208-fuse-fixes-for-7-5-v1-0-eb4f38af7c76@bsbernd.com> <20261208-fuse-fixes-for-7-5-v1-8-eb4f38af7c76@bsbernd.com>
In-Reply-To: <20261208-fuse-fixes-for-7-5-v1-8-eb4f38af7c76@bsbernd.com>
From: Joanne Koong <joannelkoong@gmail.com>
Date: Mon, 14 Dec 2026 18:36:13 -0800
X-Gm-Features: Aa3M54qL1t8mgcEwh0ZgAJj7xxSF5yNsFD_pw7MnWBoTXfvMU15nWVJNahnM22w
Message-ID: <CAJnrk1bKOMCeJDUHTi=uFuXBt9VxO_GHqWuC-3LR=UDve92pew@mail.gmail.com>
Subject: Re: [PATCH 8/9] fuse: {io-uring} End zero-copy requests on buffer release
To: bernd@bsbernd.com
Cc: fuse-devel@lists.linux.dev, Miklos Szeredi <miklos@szeredi.hu>, 
	Bernd Schubert <bschubert@ddn.com>, Luis Henriques <luis@igalia.com>, Shuah Khan <shuah@kernel.org>, 
	Christian Brauner <brauner@kernel.org>, Miklos Szeredi <mszeredi@redhat.com>, 
	Pavel Begunkov <asml.silence@gmail.com>, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 4:26=E2=80=AFPM Bernd Schubert via B4 Relay
<devnull+bernd.bsbernd.com@kernel.org> wrote:
>
> From: Bernd Schubert <bernd@bsbernd.com>
>
> Prevent a silent data corruption when the fuse server accesses a
> zero-copy buffer after the application's read()/write() call has
> returned to the application.
>
> A zero-copy FUSE_READ or FUSE_WRITE registers the application's pages
> as a fixed buffer in the fuse server's io_uring. The fuse server fills
> them with READ_FIXED from its backing store, or stores them with
> WRITE_FIXED. With direct IO the pages are the application's buffer,
> else page cache pages.
>
> - connection abort while reads/writes are in flight
> - read() returns -ECONNABORTED to the application. The application
>   handles the error, but does not abort and puts other data into
>   these buffers.
> - Fuse abort does not stop the fuse server or its io_uring immediately.
>   {READ,WRITE}_FIXED still accesses the registered buffer, either
>   overwriting the new data or storing it in the backing store. No
>   error is reported.
>
> Solution is to add an io-uring ref counter into struct fuse_req, that
> has a reference for the ring-entry and the io-uring buffer.
>
> The selftest zero_copy_release checks that read() does not return
> while the fuse server still holds the registered pages.
>
> Signed-off-by: Bernd Schubert <bernd@bsbernd.com>

Should cc stable be added here?

> ---
>  fs/fuse/dev_uring.c                                | 25 ++++++++++++++--
>  fs/fuse/fuse_dev_i.h                               |  6 ++++
>  .../selftests/filesystems/fuse/fuse_uring_test.c   | 34 ++++++++++++++++=
++++++

Should the selftest be split into a separate patch?

>  3 files changed, 63 insertions(+), 2 deletions(-)
>
> diff --git a/fs/fuse/fuse_dev_i.h b/fs/fuse/fuse_dev_i.h
> index a8eba46a3e51..256e9ea50d90 100644
> --- a/fs/fuse/fuse_dev_i.h
> +++ b/fs/fuse/fuse_dev_i.h
> @@ -81,6 +81,12 @@ struct fuse_req {
>         /** @count: refcount */
>         refcount_t count;
>
> +       /**
> +        * @uring_end_cnt: fuse-io-uring holders that must drop it before=
 the
> +        * request ends
> +        */
> +       refcount_t uring_end_cnt;
> +

What about storing the refcount in "struct fuse_zero_copy_bvs" instead?

Thanks,
Joanne
