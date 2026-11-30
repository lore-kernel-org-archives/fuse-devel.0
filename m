Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796049322;
	b=ubYLCjKVYRI5HuJIT21PdQQHd1PG6/7Yy/cAiF1Q0dku0EpO2ePaqG9WTaH4GRkByF9f
	 OUvsu9BPKw+zqqUj1ZQOC44HmYRAYTWxWDtnUbOXy/je4QeUTKh80rGGCgqD7v9njnE3b
	 WvNmx8LCWRGuNda8L8Lxu+TgWWqZ2+ynQ1kXm35MdDDbIkI/VHVCmglUF07kBXGiAbjtX
	 N6pTj8A4LOWRcxWuM9e00+XJxEcGY5+OfBaP/zIuI78r8yI0jY9EDRD6X7j+5k2Tza9I3
	 80hYaiSFlKcO7V+OticddaPGlavVhL1rx+XjCZ5h2pkEobe7MYS3CKgDWh0bLhlxEVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=4xCkI1kQuRgP9cmRwv4xSn9RtZ1jY1llNc0mIUAQxdk=;
	b=26CNT8bkz+iWxsVQZFrwn6fcs1FJwNVWVt5SIFki7yxcn4ZmJOW7ftJQBGclq4O4S+6f
	 fqDCufhQTn3mm3B9Qnd6/RyO04CtUNtvJzofQDsE/Fgg0kmjYegT0LEHE5fM6jilVLcTO
	 zm0A714fLWJCT9c29wWhA3dN32B9xBg24GV0K234bswL32ur73AiDnHmj8h5I+cSiXAkc
	 Vumfvm3VLw8AEpFwOKJ8B7vgCCQ/J4ueskOrDWyyaxcRtnJuHH1pcKE4dQlweYWq7U5nQ
	 bBJAntTadC2E0x3df7VlSc3zCtlD2xzxONCBX4hb37jmLyMIfqN/YdNWlBoHHdjHMrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szeredi.hu;
	spf=pass smtp.mailfrom=szeredi.hu;
	dkim=pass header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=n8zENAQU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF63F606A320
	for <fuse-devel@lists.linux.dev>; Mon, 30 Nov 2026 14:35:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF63F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=n8zENAQU
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67921b515a7so10652532d50.2
        for <fuse-devel@lists.linux.dev>; Mon, 30 Nov 2026 06:35:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796049319; cv=none;
        d=google.com; s=arc-20260327;
        b=cusdFKYzIqLr3/orBzeMBs4wQpze6XdO4apKhKlqRZUX+DH07xfrY55RMcjBXTqVju
         M1ZB7ErGb3fhZ+Vj5mnWoraAQ98vhhYl5ZYikwL2Tv626Rwej17rJzpipDXMnVOPFSd8
         R0H0NsuKny5xIUaIgJ5wwEk5uyGgYFjd5S6YQyg9SiHqKLiKTAAma2hf1L6Ozd17XVSJ
         XfsurGR4Gt34H7dJwz0yfug2tEE98M5yxR3d/A12Zr6akedkIOd2sK1lj+eHOUSsNoHr
         6LOQhrkvoVe27exJVfbQfcSxS/kr1FVCVUeQWQFVrF6cgBglsq0AhgVml4enfQVg4Tw2
         5twQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=4xCkI1kQuRgP9cmRwv4xSn9RtZ1jY1llNc0mIUAQxdk=;
        fh=cgEpEncjiwD9hEBFCHxDgCgngxHzGFvQtxY7Yqttypw=;
        b=oZqUJ6+T3MZ02E81U+YyDW73UMhh/oztxna3GjZEJVwpjTsAFjXZkziYJ5Rf1P80r3
         DxUYjpdVRsgntW1NeJJj4Y/QKIOtQAWwkeDer8N1CPE+q57baGhPBxw8ikwO8MmWxZk/
         mTcpPDCYCBv5upNYGnb7lAb0fsD1URj2VTwePH1XqulOwipbLc/ArqDADEWEI+EJ1zpF
         EEFXE8zTowIhfgkx+zWA7X/u6tT/gEdeejfc9MiVLdaw46wyAkyvUAEoo0G9YHLFh1Vm
         rTPqPufUktLkDU9nY/E+47dueyd2z0UjljGa1Ri86twFyjrlpzAPXjQbuWz2gBwG35K7
         8XdQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1796049319; x=1796654119; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4xCkI1kQuRgP9cmRwv4xSn9RtZ1jY1llNc0mIUAQxdk=;
        b=n8zENAQU4fD9bYBllOUVixOMZ+EIsnaTuSqcj/6kkmkxq5DTp16PBUnFP5SIq5659y
         GhLJHq5Js7rZxgR7HoxKAgci8xGAOHj1QnC1rmyMRiYHp2P6k32m5epEFFCga9YWZUOi
         11MYNfY1RpeFEHO4qT2+FgYvmqOu7v0m1Hc3k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796049319; x=1796654119;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4xCkI1kQuRgP9cmRwv4xSn9RtZ1jY1llNc0mIUAQxdk=;
        b=Whm1t4uPpMZzWluoISamf2i3V1EdrPF1/u7QCD+rcE1W5y3j3ahlGZl70IusrVGZhm
         0xfXMvw6Bfn1/t0BMTNJh+vXNZULBg6I3UTaV1ou0Y6ifOl2jP4G5zkrCLMjwuA7u27E
         RNnxji0WDoRS5Oc4ncmPiLTnbeheaH4GBjXQpmnvpD0Ty/lrh11dssoBZSO9+KiAVrdA
         pQTgR2RaG4Kf1NyCrsQ79oCieSuYYTc2XffqFVvjn7KPUz71QJOY0ODtwVWTgi/yhUVC
         zYk1kZHWjSYTupOCPI/a1hgPHfQ1xqfO8FEJblDrMOCh7AFPljaS8Z3ImXL3mR7QRsGD
         FHHw==
X-Forwarded-Encrypted: i=1; AL+hErGunwd8jkYxKgsSzKmKA/GBShCma5w9wrZeAHoNUPGYYh4qUE6j/Rb72QhPYfGjJ8CSg28PB53ect45@lists.linux.dev
X-Gm-Message-State: APuU4Z8j4KL7Ysun15zpMGO9Ztk4BglXKrqs8qVkj3ti8YnE4/MgBTmy
	zzKl+Xtsuxsm7Nksc+PxIxGg3Jn25dDduL5Kr3Yt2vowJwmEyI5pdCHh7CSqDLKvggoUpW58d5m
	cBlUkZXqKPyDkGvw6MkMiVwEwiqozpY/x1fyAfJK00g==
X-Gm-Gg: AZFdTZc9WkRrpL817c4Y4PvxWnTaBRiYA7gvz59fh1l9bjQe0gz2KydAKBmFazwrgR2
	woIg8677AEqG68sI06jkT2MIbtIqpQ6BoITspqzgvgDvvZmSiv+yeQRfimYIfMf24P0Nm/7BwKK
	M8CapFjPj45350KzlpJ0t85Jscaw29zIx8nCckIzrNEK6K1h7oXQJpqfrmVxoAQwS17dFy+lmPC
	kkmCw3zQ0SUddFDEIUkeJJ6GkHYPbx+1xcloz/cqOlNtnXcf70aDdTNc6wqcEMrB1feQeNYO8Lh
	0Z4pTfcFfGUT78WjZTs6mn9Hi/YEhjTQNkfe8QsaKkQpJouBAV5meKwkWgnEiD3ixUAjnt8e6S/
	jl9i278N1pmCLcVnpERlxmZ0hRVTFySGl2uU3uGit/PvJMbLMGx/T2JA1vZ7D+/Eo6D7L/5U1fU
	EUXgIkXHkAQ1dJDlQ=
X-Received: by 2002:a05:690e:b87:b0:677:c6f6:8cac with SMTP id
 956f58d0204a3-67df40cf6e5mr13197791d50.0.1796049319416; Mon, 30 Nov 2026
 06:35:19 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261126144719.232329-1-mszeredi@redhat.com> <20261126144719.232329-4-mszeredi@redhat.com>
 <6a3d5a9d-9b38-4f6f-be4d-43515c72f8ac@kylinos.cn>
In-Reply-To: <6a3d5a9d-9b38-4f6f-be4d-43515c72f8ac@kylinos.cn>
From: Miklos Szeredi <miklos@szeredi.hu>
Date: Mon, 30 Nov 2026 15:35:08 +0100
X-Gm-Features: Aa3M54oXmvncvQB8g96Y6uNw21AZe_fnc8ODQtvtsbxtppB8bn1x0XQSpQpE1l4
Message-ID: <CAJfpegu8XnV8DjLqzEKDk=cOew-AG-6XLPJMfgZX51Yv4qp8gA@mail.gmail.com>
Subject: Re: [PATCH 4/5] virtiofs: abort the connection if the server fails to
 unmap a DAX range
To: Li Wang <liwang@kylinos.cn>
Cc: Miklos Szeredi <mszeredi@redhat.com>, fuse-devel@lists.linux.dev, 
	virtualization@lists.linux.dev, German Maglione <gmaglione@redhat.com>, 
	Stefan Hajnoczi <stefanha@redhat.com>
Content-Type: text/plain; charset="UTF-8"

On Sat, 28 Nov 2026 at 04:57, Li Wang <liwang@kylinos.cn> wrote:

> Therefore, even if FUSE_REMOVEMAPPING is skipped or fails and a subsequent FUSE_SETUPMAPPING
> is issued for the same DAX window, the guest page tables of the old inode no longer
> point to it. When mapping that same DAX window to another inode via FUSE_SETUPMAPPING,
> the legacy implementation (the C version of virtiofsd and the out-of-tree DAX patches in QEMU)
> directly mmaps the new inode over the same virtual address range backing the DAX window,
> and guest virtiofs only inserts the DAX window into the new inode's interval tree after
> FUSE_SETUPMAPPING succeeds. Thus, stale data from the old file will not leak into the new file.
> As for the latest Rust virtiofsd implementation, it simply returns -ENOSYS for any
> FUSE_SETUPMAPPING / FUSE_REMOVEMAPPING requests from guest virtiofs.
>
> Given this, I feel FUSE_REMOVEMAPPING can just be best-effort, without needing to abort
> the connection.

Good point, dropped.

Thanks for the review.

Miklos
