Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629438;
	b=beM3Oi7/De9l55bzvyCY+ZvjzE7AEKHHtvheuRkusHC8JDDedYZTksv1o/YxJSpZyC0P
	 q2T4cEaznsnJt8YdtDZbsjFLqgw5pUD9Uw7n72D5zMwlIOiIZKpLRYcW1sr2qj5E/QXbP
	 gp8IgU0HfxXBgzljQRf/bnT6927IAoSOBMYKouIHqYQquNCmWUi/Lh5r0/yZ7zGD4vMOL
	 KsDOBYSRA9yuWRQdJD/M6CYauifill7caABxchcq+4CPB83mzFCRA1+qjzWKYK724cjWV
	 XHN4U3mykipzP31m3mQD27TEs6qeuoLwTK0Yi7gVQC5x2M783GnotmBuJUdR3ql8YUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
	b=SVfRN4JX6JVVuL5mibXf6/Cv/PRJc9jRNuneXIQO2IoNTSN0BF3+25+oxrVG1x4O0Yn+
	 HYlkXPU/O9klT+U1rRMqauRU7SMKp+e95Ex08K9RJYrTS6HufFyEyxn+d7PNw62RY+1D6
	 TQUVCvjTixCmlmGtfeHMGv09/HXi8RIL8oaGVGxFE41wO5zJu/sid6reHK3/N0dmlfT8w
	 GosTBygzQROD9WhzP44DIrq1bMQ8RrJCFlbfudr/D0U4iOKiMRhENMD3NV8hFjDXGu3ge
	 WdvfeCSTLryIesyD5EhJPiz2EQqcjIeZm6H6KYpb/jxWQ9DFSzyLe/7Y3BcYVWW2d5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=eFAExAjZ;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4537A606A32D
	for <fuse-devel@lists.linux.dev>; Fri, 18 Dec 2026 21:30:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4537A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=eFAExAjZ
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso2754712a12.3
        for <fuse-devel@lists.linux.dev>; Fri, 18 Dec 2026 13:30:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797629437; x=1798234237; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
        b=eFAExAjZjYg910rnmNQLY4dhax1lS6n50dBAPf6lrgBaTGQF+DASwKsmzETS8yceXf
         jVeVFt1KX+JhyRfSTkpPHf66b0LL0UL/Bsjx1pTkz0wgv/5kAYnwjM9DJhy2KkM5IQvK
         FwCETnrk75WzHClccji0BPq34xF8wEzkjglqM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797629437; x=1798234237;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
        b=HdTCEq7MAbAtGBAB6qtB9iU2qNG02Nzib56HoytqSRs+mjO3qrMyyaTVfcB3cIhx1f
         T1xI/kWFNoZ4eCGMGXz6fbeY3vbTM1DdtpNj8DubSwwztcUTDhE2QYQgmJyjdyhvdj8x
         2MTOjl7+XbUwfFkS8BtUlAO728fkj4S2gwt+xxSUbrqASbBvUguGYOZ3zya6vnTLU9M0
         KB7Y4irez/nTcMgcXm36EpI8DEeXWhSHaw0QKZIYY2mfEJyyRAAzX93xtgE1pfWS7ryz
         PbQ6aHmPgEhmP3N84/fZUnKOzaemJpPZkCxWcDRUciLHdldGI6gQvOn9GlKJgSBn+And
         rPlQ==
X-Forwarded-Encrypted: i=1; AL+hErEXJ1PLARd+BPgrUBKUmdtiBIAtMudwsUrVzP411qmL+/KfPRORsLlJyYdMyU8/8OqL++50TourGpqT@lists.linux.dev
X-Gm-Message-State: AB4q+uGW+0hCnxuDGFVUL/lOqZ1uXW+Wf3AJdCMzUpkH/SVG6vRNT3j2
	mYcY9CCr62dRn+eMTikCDWRn+PqK3tMahqqgQ/Pj8g5vgFlSHlz4btTANXBD8Mv2CYk64NsxHiY
	OxUK16Aihyg==
X-Gm-Gg: AZFdTZe7t2gn5xAz3dojcsCXn/xZE898B3kGNSEjQdOeu050rgn/1tu/KobQaR+NeWG
	TUvNMnfuWnTxBaxFCJP4CFOZhUWC87FXOlGDYhg40I0s+4eEtEzaQH0LgLH8WUcCz9MLPYPfdwm
	B6+E9ERLKzujvstB4ejE7TYWRVpV87cc6q2aUi+9OFRkySywgBqMs1T3ynzvQvT82KZzVhpZzrO
	USJgZWQrcKWmm1P65LBeYDCzi7J0l0JN+UMRlT+Hyw4fdJ4yly+nTGzcLP9zKbPNna8fkaO8MBQ
	joDBBoz3+lHMJ1IeoV3dRcxo1kNXaOyGmsk0b7S2BBXgulldzXVzMALUja7AY23G3ZUiWjYCwIa
	a8czOFw7CVnLnsD6trNNfDSo5VxL/coWME5xt0NHk4l6vRHsUDBV5B2ChDBrsnnMn9A0MdqoABv
	7PErSO/w6v2wpxsfsMsJZ5h5qzf1MJXCTAPj4GvOCVjKNh8+1cNNe9hvwPDQzfbKAEcz14OjQWy
	llXMUZI7RJFR13bGES8QRDrrluGMT5+1uea8f7p7EyfFI04XABmvK/ZEq8BIXExvbQmcLJSWp6w
	WOuim6Ffj/2ozrBjA+yPQvlz3fe+Jnn3yGW5QHuI/ROkeCrq5gMNX6VAhIH1lKsDNP5hP5k7LCy
	Pxx6MKRZPCW73rTSv2qrgHSykC6dm1/wDmTmdD6C8UVfr75c=
X-Received: by 2002:a05:6402:248:b0:6ca:2927:b669 with SMTP id 4fb4d7f45d1cf-6ccb0911e0amr1880825a12.43.1797629436583;
        Fri, 18 Dec 2026 13:30:36 -0800 (PST)
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com. [209.85.221.41])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d7f8bsm4215652a12.31.2026.12.18.13.30.36
        for <fuse-devel@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 13:30:36 -0800 (PST)
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ee2f54783bso461066f8f.3
        for <fuse-devel@lists.linux.dev>; Fri, 18 Dec 2026 13:30:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEBzp0uPwPYwGcUeU4zZRilHhQCc4e3LZvWzAGvbGX3g3NL9n7vwJrHwW6sVg67KV6nM4zgk9PDJC5q@lists.linux.dev
X-Received: by 2002:a17:907:6611:b0:c55:8f4d:238a with SMTP id
 a640c23a62f3a-c56bfb6d884mr301170766b.20.1797629073768; Fri, 18 Dec 2026
 13:24:33 -0800 (PST)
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 18 Dec 2026 13:24:16 -0800
X-Gmail-Original-Message-ID: <CAHk-=whK4EJaJQ1KbJyA0XcqAaPSOL3K4brea-aaN5Cc=AXQrQ@mail.gmail.com>
X-Gm-Features: Aa3M54oq-DiUr7NryTE_EqPtk81NjhyN9a2Qm-RbfbKQCzHEVkyxFz70_Zha22o
Message-ID: <CAHk-=whK4EJaJQ1KbJyA0XcqAaPSOL3K4brea-aaN5Cc=AXQrQ@mail.gmail.com>
Subject: Re: [PATCH RFC 00/83] pipe: don't sleep with the pipe locked
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	David Hildenbrand <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
	netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-unionfs@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, linux-mm@kvack.org, Jens Axboe <axboe@kernel.dk>, 
	stable@vger.kernel.org, syzbot+1f49e6ed8370198296d4@syzkaller.appspotmail.com, 
	=?UTF-8?Q?Ahelenia_Ziemia=C5=84ska?= <nabijaczleweli@nabijaczleweli.xyz>, 
	Kir Kolyshkin <kolyshkin@gmail.com>, syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 11:19, Christian Brauner <brauner@kernel.org> wrote:
>
> But anyway, I'm really done burning my fingers on this and I think it's
> at least worth throwing it out there.

Me likey.

I noticed one small oddity, but even that was minimal. I obviously
like the pipe lock being a spinlock (as discussed earlier), and that
nicely cleans up the watch_queue side too.

So I'm all for this.

            Linus
