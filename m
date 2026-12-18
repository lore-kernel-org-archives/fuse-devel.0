Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628343;
	b=fKYmkJ+hXPJRt0sxPZ5V5ss9xflUyXWs5u8U8NHGsV5REIGKreq5uZ/H4+nSn//cHfqi
	 nB5Ru2Rs+mf8DXG0TwLvshZq5HZ/xDfTicuKXmy8Wf28s3kYKsHg4m6vFdJSPEloi1deE
	 tFX6h29AKjV1T4jfzzv/0v8qzzS2+g8JeaFnoG054O6ADtEK8LInnSEB5NkUqygcdkgCU
	 /LjsgLXWPrF4dq1hkcchi9EWxZqEmpmE3zVm4ABx8ufFw0H3fCmOPW1PGOvv8uQCgbOn/
	 MGpz6QkrQFkVjG0zNeKf8g/p3h9z+wGZs3WTnlWLHuRxohGrlVs0IFBLFRnzPgFiXJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
	b=JkXaJOA7VB8Eroos2BsQlZUWssC41W3c6MGJlr9EIkpDlr3jN8DPOhQOzE03XTB+C0v8
	 oMLMP84ZdNkLLKx/VfZyp2d63VTc6RadspymCdvCLrB0LS9445ab/zM/Vi7coYFWf6reI
	 rqyVvfntPrl2025RtC0ot+XB+NuYU7UIPBSItbtxGNBNvmRSb1SdHCA8u8oFcCeNRXiK9
	 uW4Hu/1waQFMfj5V+SMB7LHCzWKnam++99KcsSBH4dtTH/NRh4k37BdemPqvDXFd5K1YS
	 O6Pq5VAwUhzjd2UIu4fZrLU1KOnY/jMK92YT4HuFAmgGKxle0o5GuPvE+dbYFCUsOAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=XKDyo6b0;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD68606A68E
	for <fuse-devel@lists.linux.dev>; Fri, 18 Dec 2026 21:12:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FD68606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=XKDyo6b0
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso422478866b.3
        for <fuse-devel@lists.linux.dev>; Fri, 18 Dec 2026 13:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797628341; x=1798233141; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
        b=XKDyo6b0vGyUth6XbbGSZaNrLdhSWjCTCOmlkGTcdvMs17jJbSBdp33uqNG8sagbBE
         efxS/ys83EyI1GsZ3H7kKqjj/IZytwJzxsTNiNafwgk2RxIV72uXVHAcBmHoNgC9k968
         4na2xFPUQfHeYzaz3Tj5xSmjjQRKqYxFjHju4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628341; x=1798233141;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
        b=p5iRmYo01EM5HdReclYaUDAtpILoLhOO4PXI0LTkelkNH5MgH0GDsZE6k8SXeGXVaT
         sdKamv8SEaPxKGVT7SByb5H6vi01or37I1AuuHLyhOp6izRtIyLrLChj4BMjTRJ2yA7d
         hFEMNbDHzXzXDnkGBS3kipcqRIMYngWEizC4ei0H2yRCh4LZR/3GnKas0rKi7AUADMIA
         YAb3xxEZmCuUoMDKdZKmV5yvdxGn3R52d2c4f5Zq/kwEIcHt5/CmXm5XYaZiZwcJ58am
         MiiSjTHkIJl8pvxsOft8jyRAXALxM9aeNrL8gwhuux8qjMotf0eyxa6EMqbFnVKWV8k3
         I1Pg==
X-Forwarded-Encrypted: i=1; AL+hErHA6bAm4jBudOCaB372iDZZ3HurXjkHNrNE0wGym+AlbZ0RKjrOxofxQSwS7xjWmgy8HUg1gKKq6qWn@lists.linux.dev
X-Gm-Message-State: AB4q+uHDs4KKOaYmtnL7l+ylcdeXbEQSXE8VEZgP26LBXo7wAe60rPYF
	1TzttUGjYQUhOX3fNR0E+ig0Anh4XD/T9Bi2KcvywRNahXaQhqZDUYqeisWFGJpIvZvBp14KwKZ
	KkxijLg0=
X-Gm-Gg: AZFdTZcahgxeqtWhDiowxWmOQNnSunjhHI8JlzFqySm6vB7jKTlaWbRh9aQqP3zL+MR
	fpCAUkRzdGJ9EkOyfZyxbkbhL83eEQ57A0GtG/xMVSPkNnwdKaC7a8NZ9uzKMusa7Drkr9cEZry
	Fn+33/2GH2b/srTaNufEJgULsahCyhAQ+d5rCdMH0+OtRqAeizAL7UTanY3LOpSQcNMtuektXse
	PhLQWUY40cDrOtAYWobGsvF5IRfbnniAgOc5YWpu0wTLJrF+MXlqvskD7aR+uOyu3ZoK40c9r80
	huglbl1d3VANgf7ZRwxS8G+wkn3xnlscBqVFnBi8FD8oKcZpBCmRQcdsrh8RnTPoxbTJ3ubpKC1
	XkDTlkTXG9HpShIYY3uYbCMxcYyG6rwTEi/qTFGkJ2LfGD8ZePGeZl5MQ1YFJCg0cmxuhAqt/hB
	hzI+N/3iERplmatsU2eLpSr0stOdcOLZjXtxeicSd80Em2sU1wh5yDhFKs+wMZAQ1mZ0xDAbWp2
	Cng5jDVsxfelFHhl2aO8VDPWD1mJQgwy5k0u89Der3wYo7IVMaGqcLAKTw1eQUMI0Nq233C3T8s
	YpdsAFxRS68z9X4Iz+Py7I3mzHc2TAcxOLx8zWHiYjWJzEHWFC5VnkxhPajLa2SFtVso8adopLm
	rUtGMIQ488AIse00MNeiKR5pZ
X-Received: by 2002:a17:907:3e0e:b0:c46:d493:501a with SMTP id a640c23a62f3a-c56a35bce7emr520775766b.22.1797628341454;
        Fri, 18 Dec 2026 13:12:21 -0800 (PST)
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com. [209.85.208.53])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90dcbsm283249466b.28.2026.12.18.13.12.20
        for <fuse-devel@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 13:12:20 -0800 (PST)
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so3053920a12.0
        for <fuse-devel@lists.linux.dev>; Fri, 18 Dec 2026 13:12:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFqfpFcOh0jMXQSRlRW1cblGcMNTlm+dbzg3y/wTF+C+ERJE6wLKjRBmIKTxua6SYKL7ynSkOcMEZ39@lists.linux.dev
X-Received: by 2002:a17:906:99d2:b0:c52:701c:eab3 with SMTP id
 a640c23a62f3a-c56a3781140mr474633766b.43.1797628340420; Fri, 18 Dec 2026
 13:12:20 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-38-363587629cf2@kernel.org>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-38-363587629cf2@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 18 Dec 2026 13:12:04 -0800
X-Gmail-Original-Message-ID: <CAHk-=wjMxktsdQ=_9e2pT4V814rPpK4eM6Y4s-SznC5qgBFCyQ@mail.gmail.com>
X-Gm-Features: Aa3M54o95HNiAYG1zexdfcRGdsuHP8w27qUlDj0SQ9b4LELZMjN_mhH_6d3haMs
Message-ID: <CAHk-=wjMxktsdQ=_9e2pT4V814rPpK4eM6Y4s-SznC5qgBFCyQ@mail.gmail.com>
Subject: Re: [PATCH RFC 38/83] splice: don't hold the pipe lock across ->write_iter()
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	David Hildenbrand <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
	netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-unionfs@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, linux-mm@kvack.org, Jens Axboe <axboe@kernel.dk>, 
	syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 11:22, Christian Brauner <brauner@kernel.org> wrote:
>
> +static inline unsigned int pipe_end(const struct pipe_inode_info *pipe,
> +                                   unsigned int end)
> +{
> +       /*
> +        * READ_ONCE() as a watch queue adds to its pipe without the pipe lock.
> +        */
> +       unsigned int head = READ_ONCE(pipe->head), tail = pipe->tail;

This reads really oddly to me.

If you need to read the pipe head once, then read the pipe tail too,
and use the

        union pipe_index idx = { .head_tail = READ_ONCE(pipe->head_tail) };

pattern and get that head and tail atomically like they are designed to be.

                Linus
