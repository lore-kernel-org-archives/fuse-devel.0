Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796115843;
	b=C0Rpr3O8S3Xb6dkbIKwwzVqD7lmqt4xzVMC9MOkFVJ/XyQtcHOfD7VDWTMx2urUbpfSN
	 UcPWRA0X9OEFo9eW+28INDaRT+Q7ijbD60tlLshIwubSLjx37qLX2reEPpz5171PeS/UZ
	 quFNeAY2SoCU8DTYnDlYWN3Mrybp6so+TrnSyORT45JbUp9eX4e2ypwiYvyrzmBJ9nxBd
	 EbE3MXfyfJUW0A73s0kzLfu6SVGLjjXisY0WN8agfW3V/JBa9JJWcv+2itpngGDo3R7GA
	 aXdC+BmIYeEtseuxeYkC8Zwe0IDfbtvpW9oXU/dNlfinhZMkZuVVx4j8gqToRUPLSGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=cNvH5w+zTiAeDzco4C8hwCeFMBddDy8DHCsVV5nzHPc=;
	b=tWlRa8wfblwE4O1VNzJOByB5tLSTaE/70tg16sq39JJ6LuQIaPij1jdLtQKefzqs1VCu
	 +Mjm0hsVm0sI/XV7mPDQCGhkURNBu+gJmaPsZSAxSEMjXqJIRB1WaNbq315e2GrBW/kBE
	 xQv0CfQ/vSw6ropIDtjuTxx8u2FNe7PGH/EAGcRiAZcdmflSvRbkbU3ULVkmib1FMQapA
	 mwvD1hW0n5cQLT3Go39HLt5qBn1NtmdbjQAeoVQQg+tEDoxtm22a1YL/UYbyKP8bRQ9KK
	 OjUqGir8e8crmBe0bOKvE2h12IQ7tmFEup4Z+auzQLNsVGu7Q0YeSGRBrYcOlj3b1UQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szeredi.hu;
	spf=pass smtp.mailfrom=szeredi.hu;
	dkim=pass header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=OC3eCBoJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AC29606A32C
	for <fuse-devel@lists.linux.dev>; Tue,  1 Dec 2026 09:04:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AC29606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=OC3eCBoJ
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-9496473b511so1364370485a.0
        for <fuse-devel@lists.linux.dev>; Tue, 01 Dec 2026 01:04:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796115841; cv=none;
        d=google.com; s=arc-20260327;
        b=FGsQ+pzOvwQmzOn3kCkDldWhGNFVKOZXVAz0lz55CO/1GXC2NTKZv6VCGXwussI+48
         ln7S5CqxI1LzjhwlGbHrTm9+sx0DCPeTq2cnQEN6H3VY0j5X2APNxkWbi2lUGghZVbu+
         4IXFeN3Ar0gq96IgNzjpdb6tFSNiDIXAOZUvmM5VqRW4aD1zqz3x75twAAIsVIqRJQcz
         7FdKDsS0FB3i7nVjUl4DmJ5PHnK5xV62+TD+nMDfbZ6ob7loWXz5Gu2SqphchBL75Py3
         ADMk1Icg8kORU5EzzbT6mZTSEkykaA0IbRuf8se/FIVzbNAD5kZtjqWLG7nJqnPDYXhk
         qiAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=cNvH5w+zTiAeDzco4C8hwCeFMBddDy8DHCsVV5nzHPc=;
        fh=CB7Pn9ys0Be9XaAtLP9z0w+X2fI6i/Y5VDmp/DithJE=;
        b=WFxa5OGqjyYD3Qb0Qjqx7MrWTpqnOvLmank6J4Xhrf79nKU4GGX6/4EtEjnwPZ0CZ5
         hgcf2yuM5BVYPPebjS5EN0ve5jhwIR+xIwtrhhwoA3oxwakaaVjDPibZutsnSQoREtdG
         eAu5b0/RjFO7lTDc8UgLr5S5l3xlFl//mQwDg5IG7RFkZu/BBQW4k2y56Z+xNMX9t4sw
         5m0jXUwnABZvpm1ZaFoCqHsYTZeYWNu/RMRISEJ95bwpW8ojzollMiYYADNZJ1ND35CO
         8nxLsdcGcXnCcEIEgP/CcJxCzycIyqD/8TuqP1I/AY1YR6ml29XRNd2NRPILc9Bhqbj0
         /hvw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1796115841; x=1796720641; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cNvH5w+zTiAeDzco4C8hwCeFMBddDy8DHCsVV5nzHPc=;
        b=OC3eCBoJuGySFRdc59pKIuGs9y4N8XhsGFzIUXZ63HkZMK/SHBGPYZwbcz/7rJ5N3W
         lUXoR1ZdI77lzhTxZclR1k+JjuMlbKTC01UVHVLkQHqy2L1zaiOSvaJi7gANCZxaYHz9
         NKguaAy93haxhgK6kgHRiVPh7AaIHcy37zEUs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796115841; x=1796720641;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cNvH5w+zTiAeDzco4C8hwCeFMBddDy8DHCsVV5nzHPc=;
        b=C6kK5eTZde7V+sgtffnQFUJLyr8K+Euk/0XIKkRUBUd7Hv5ubLt0ckKgyzPjcCIggc
         SQ2RspgUU7UE3ICqJH6ZD+P7JByie7wU3sreTwlCf11aLiuAXv72wOD3GTxnzOwZeqVN
         clDtwvtOefv2ly7duYa5MRvufsyKxn45YvbEjNvLyjTUVPGfWoLSZ7U28ImlXoljtoLy
         jzmB7rOFXfrODu3Nu5v1OygvOZBsvuXpq1JwPuTjwYAuUrKv0l75+FUTVCSMOO4UHbf3
         CwwG8MhvZIPsjm4m3BGkIybG3Tqtgw3Chy36SFOYcfjbvSWwTJo136vBloTZUMSs+e11
         iRCw==
X-Forwarded-Encrypted: i=1; AL+hErHwScRa9Fn5iTYYOSK2jr58FOhmEH2u3f9+aKq66186AY/Yhu2z4HuKhFAinj5Duvy4O+0QOPOJFf6X@lists.linux.dev
X-Gm-Message-State: APuU4Z+719TG1WcTEzTdqqVOjL9lyGpC6kSPf4JEJBLgKraRSybfJ6m4
	hXboT5FPiMR4xJyKfq0L34yyOp0SvaFQm6rdEFK2sxDT5cWh5PxRx/IBjnDfUPFIiBRA0JUjyLE
	SH/f8HgtoQ1S45IWLg8/vjJ/YQMQAjFL/B5B0qT6yvw==
X-Gm-Gg: AZFdTZfKL8Mk0gpvKw7IdoAYHdhD7O2WJ59HjkSQS5uQ951Swx2Ag3RzHQL1aMrQ3Me
	aHsSD9wNcdmjzOpzfk0yWVsxLwtjxOC5tbnNAFpqrze5+XnQLCQn1t3FW++jRFXKGQszXOe9/Nz
	UwWhr1rS3akHUdu00RXvbNaAE3KfAUsZFCMTBCC+rGJifA363JEtHhQzTzDoIkMkqabeZZAmqMJ
	BYh/h50uPZuQ1O9xpHlr4ziEnyUIi7+8KebQmn7GgfwWRPbLlwDiDVNGsJYDa99xJyzOfEsYrxh
	m4OoLmsV8B9KUhhzXxmpSWPszMvMx4x3nsGe73mO4JehTsFyhh25QQLksBulghHBjoeszzXacy5
	XTP+ZbLIjVp8kawlKfIvQQaKB9IoprGZPy+5gmA7u8UwzMoe/HWWGpQ1cnRFZ7VYS2TkXew==
X-Received: by 2002:a05:620a:2585:b0:949:7058:dbcb with SMTP id
 af79cd13be357-949b35723b2mr6701275785a.14.1796115841057; Tue, 01 Dec 2026
 01:04:01 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130143728.326871-1-mszeredi@redhat.com> <20261130143728.326871-2-mszeredi@redhat.com>
 <19f7d367-4ca8-4c4d-a36d-0e365059ba39@kylinos.cn>
In-Reply-To: <19f7d367-4ca8-4c4d-a36d-0e365059ba39@kylinos.cn>
From: Miklos Szeredi <miklos@szeredi.hu>
Date: Tue, 1 Dec 2026 10:03:49 +0100
X-Gm-Features: Aa3M54qnq-1J-XSvFlo85kAd2aPNCzPo6wArZmEfDWyikovswE0sJujbVr4f2vA
Message-ID: <CAJfpegtRBD4wejoUbF_6xeV6dK5ENoYg=xDV8xDbiYnf3hprtg@mail.gmail.com>
Subject: Re: [PATCH v2 2/4] virtiofs: don't abort DAX removemapping on
 allocation failure
To: Li Wang <liwang@kylinos.cn>
Cc: Miklos Szeredi <mszeredi@redhat.com>, fuse-devel@lists.linux.dev, 
	virtualization@lists.linux.dev, German Maglione <gmaglione@redhat.com>, 
	Stefan Hajnoczi <stefanha@redhat.com>
Content-Type: text/plain; charset="UTF-8"

On Tue, 1 Dec 2026 at 09:11, Li Wang <liwang@kylinos.cn> wrote:

> With the current virtiofs implementation, these ranges are reusable even before
> the server has dropped the mappings, and failing here wouldn't permanently
> take them out of use. Perhaps we could update this comment to reflect the
> current behavior.

 Fixed up comment.  Thanks for the review.

Miklos
