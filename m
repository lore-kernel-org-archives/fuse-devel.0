Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038084;
	b=XNL5Dw99KxUlFfJDsAM1hrmBnEbawYu8n0OX2uCeyaLf2SUGa+iWDtB3C8xHRn/ltoLQ
	 Fjyu7D36OJuZndjVw7Vptp2Xf7P9BcGue/flJw1XI1Og4Dsw2K9SKp9OqaenIsWUSh8nR
	 I59dXZpAr55PPAKavSX/H+2Ju/mqSjSMordHRDIB5y6pCQcYhV9bS71nJjDnj0JPGpN9O
	 oVTSx1SpHpniAGXc0pRNKMn4qqfygpFiVT2bZhPr6qr32V5GV7iqOwI477CNq+DUvmbT5
	 j8tO3RGndKEbfmjx2c2ZbArK3lIoQBeyHuDquHMYYfPS/SmUVKADuBabRBzvOoqMzsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=mONssKHa8KidBVRPW8Mhv6UfZFzP2eKHFRCSHyjtSxE=;
	b=ReIONq9vPDRHbm0kodWEWuHtUDcAvD7AULHl8iVViihqHa3x086ZykpkCUVGYKqDDSBq
	 C2GG71SmZSelkElrir/uJpod3DQmAK4WstC9gWw07XQqs2Ka5QCuJSdkmv8NQlkluJC+5
	 0hKyqE/FDmFzqXOdz/qnPm/rFJ/2FXX2MfuYAjxTo7/tVsBNxkzqMcuP5Q3DmJA8Pr6g3
	 dYqVW+dxB7rv+jz736dhCA7N5hVTFHzr49bFG/Qlqz2PIzjCbL6zjGlj3tmaEE/l1fnNL
	 pbExWO1Qtzz3Awi9D/7RPzI908v94DKL8nU0X+9gv9YvdYXarltr4IWPOgO4I0V7ozQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sigma-star.at;
	spf=pass smtp.mailfrom=sigma-star.at;
	dkim=pass header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=Amy2miAY;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C66B6606A329
	for <fuse-devel@lists.linux.dev>; Mon, 30 Nov 2026 11:28:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C66B6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=Amy2miAY
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so84091255e9.3
        for <fuse-devel@lists.linux.dev>; Mon, 30 Nov 2026 03:28:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sigma-star.at; s=google; t=1796038082; x=1796642882; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mONssKHa8KidBVRPW8Mhv6UfZFzP2eKHFRCSHyjtSxE=;
        b=Amy2miAYA6mZ+6uYbabSelusUc4W6i9jtUJW2RvWxjfBCTqMvRtABGhYLwTg8zTOe/
         FCzpCM5QZgYPM1sIhCxvikmSoLGq0SQJOdlAaXl6Kdo8qkFyGRie9Jrtx0ApUHb6yX+z
         SePio0SjQJyD5nRA7XwfUB5vZ6FrNcFoKhzR5ekVStEjKepD2ymOQ+cmcFhdO+AVLpy+
         O4mtEr0pgEXHjSR8xsCv7hrh/0/FS0tbf6Efk8uI/drlxTemQ50Gg1mj5n475PhM4bP5
         gNSjC3xWYLwW5/NH3mTgHchlhwDQlxVs+bajQaEL2p05yhBLubOIGSmHx8JIjPUgbghW
         n2iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038082; x=1796642882;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mONssKHa8KidBVRPW8Mhv6UfZFzP2eKHFRCSHyjtSxE=;
        b=JrU3VcUqfrkm/9fhFEgQCVnMB14+Tp4IDggpKVhKmX2rVRXuUNo72AKcLmkP9Fb5fF
         spgmmTRn172jrCevf4130R3WoLO4XG/WvzIQ/fEGt2Lmz/pP+oH7fZjC8qGabQTwcvI+
         epGB6RSFh4h+DqeGRzma51I7mxbmepNx7cX8sU5jrciZil1GJzCCgvfShhfxASQLKgfC
         SLI+LhlVox0pxt0PAs9umOeFpoAxP4IgG3kpTMArdu0CkGHxUbhVMVcNWUicMpzz49I5
         4jt9+gM3jejAIgYEfpuSWEd3PPvu+tSECXN0zxtSeXzc9G5xF+3C4Iq2b5yhxHn2c0z5
         zddQ==
X-Forwarded-Encrypted: i=1; AL+hErHng5HTk+yraLz0Z7s0YS+1x/F8qETRpnhrXMyGbrutv69dKZwSxIoxd47ZMIrbxG6/xaSOUv24xWsi@lists.linux.dev
X-Gm-Message-State: APuU4Z/j7UJH98Yqhof1+llxQjWyWeHsLnSYWVizFebKHTPCIDMGocAI
	rUI2zVaFUbbvgbsVx/cxHT9q4v8uMJVQmYZe2Lsg32qOaIpAa6guHzrEuxSfwM+UonU=
X-Gm-Gg: AZFdTZd9Z+ECfI4I1IV7xRuSwLmi505oVF5XdXrvpyxyOA7J4p0DL5B3AtfFRkQ5a64
	ZikOfOLBjOAkK1NaBl70xuh4WfYu7D0+xCpr8KKfZqvWnwOXe833QTFAEOl2MQpFvP3v8D3IKB9
	cDBQvyY0HuQZuD/8CfTJCYQBZNXmVtkAxSeXWZMthIZAI94Pp5ORemflwcjdt5WyRS4cs+qgTRq
	JHTnP6ccQqul4ggyl2aUpSNZvy2nazDvEKCehT0zheWzbbioEqzECMwHd+z3kicvfhTxxi33Q5H
	Q5hHBRigSggo23zSYYbbJl18scg4VQ9hWw6ApaD/JWLaLnKQkY9arhE8dm8zHo2ZIp3gH9Rp1q+
	4RXAH8XNpXsIbcQeE5t7NKj5j2jkTmrhJZA0kHLqxav6GJiHL17yX6Fb9giUMnkG1PrGa/3un/g
	N1ahPMU3ZdKdist+sv0M1KMhB+5glUDvHyrLUlIR25t1UcVQMHrFopqRt6noYUHEk11qINPOjd6
	ScdoZYd/tPJuJYj5T5frbmUKXu7ssh6iDF/ahpUuTe8RVjOPSqztmVJHxMDCrSEliPvi0wHAHWk
	fZ2oWxltWOrxSuIu7Ou/17+Zo6iZFg/XzqA8Aj5YSCFDMUjYnjjHyn/F0AofYA7JLGGz9A==
X-Received: by 2002:a05:600c:6749:b0:4a2:d99:3171 with SMTP id 5b1f17b1804b1-4bb8881b52dmr611673205e9.23.1796038081851;
        Mon, 30 Nov 2026 03:28:01 -0800 (PST)
Received: from somecomputer (85-127-104-29.dsl.dynamic.surfer.at. [85.127.104.29])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm847699855e9.1.2026.11.30.03.28.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:28:01 -0800 (PST)
From: Richard Weinberger <richard@sigma-star.at>
To: "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>,
 upstream@sigma-star.at
Cc: linux-mtd@lists.infradead.org, fuse-devel@lists.linux.dev,
 netdev@vger.kernel.org, horms@kernel.org, pabeni@redhat.com, kuba@kernel.org,
 edumazet@google.com, davem@davemloft.net, miklos@szeredi.hu, vigneshr@ti.com,
 miquel.raynal@bootlin.com, david.oberhollenzer@sigma-star.at,
 upstream+linux@sigma-star.at, Richard Weinberger <richard@nod.at>,
 Amir Goldstein <amir73il@gmail.com>
Subject:
 Re: [PATCH 02/10] fuse: Add a public header for users outside of fs/fuse/
Date: Mon, 30 Nov 2026 12:28:00 +0100
Message-ID: <zbda5OkUTua-5INAeeT4dA@sigma-star.at>
In-Reply-To:
 <CAOQ4uxg_9wvd0KqX=DTUXs2Ky1500TY_YZ6YhrSbg8_9qZZ-nQ@mail.gmail.com>
References:
 <20261130082634.2750846-1-rw@kernel.org>
 <20261130082634.2750846-3-rw@kernel.org>
 <CAOQ4uxg_9wvd0KqX=DTUXs2Ky1500TY_YZ6YhrSbg8_9qZZ-nQ@mail.gmail.com>
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

On Montag, 30. November 2026 12:05 Amir Goldstein wrote:
> > A driver which implements a userspace backed device on top of the FUSE
> > transport does not have to live in fs/fuse/. So far such a driver would
> > need fuse_i.h, and with it every internal data structure of FUSE.
> >
> > Add <net/fuse.h> and move the bare minimum to it: the request arguments
>=20
> Why net/fuse.h? Why not linux/fuse.h? or linux/fuse_types.h?

It was suggested by Miklos some time ago:
https://lore.kernel.org/all/CAJfpegvN2KdMj_7T-OF1PAs8xZiU3f4233AvigaXwwRAsg=
QEjw@mail.gmail.com/

I don't mind using a different path.

Thanks,
//richard

=2D-=20
=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8Bsigma star gmbh | Eduard-Bodem=
=2DGasse 6, 6020 Innsbruck, AUT UID/VAT Nr:
ATU 66964118 | FN: 374287y


