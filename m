Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138350;
	b=KX7Yvdb4lew70NlZnrs7/z6XTxyhP/6aXbXwAyA+erqXlqEs+VlRMMaZqrVB6JVYjjeq
	 kJKFk0Nzh7J9ni4KDRVLIoevjSISf8V4mgVXcppTGoyMb7aim+CsA05+M6DovHy3vnygK
	 8TTAdDhZpxkWrRivcOV7rvi9ghugBwCMgm1iH6hgs6QeFjBEEDTEyVeRGq/VQ/7COVs9H
	 /uJrZWHp9dQnl6CPBazpVyBV/FVs8vtCjbCazUymXY/aqT+UxWI58H2E16xCxcPRdzLoc
	 cWjWZioIwiDmVADbJtERU9j8A1BoQSbI0GJTQ2pYagJiXVPRVyVwJFguGk+SWNEbGFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138350;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:
	 MIME-Version:Subject:From:To:Cc:In-Reply-To:References:Date:
	 Message-Id:X-Mailer:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding;
	bh=9hV2gIpWprmmI6Yt3/e+6W1WWa7c3pL+S+d2RxQYxmw=;
	b=rQz24vFun7Esr4g1XEIEDFBmbY9GC6vZhA1SaLLFdwPFsLBF48sSZaUIFvoNfhmczqgH
	 QsSrGj5G+6xShYg68b1OhKyUk0GsjyaJdhLbBiVWmOalRAv5gdLiHk/ZjTEhSplIYE2pL
	 1CFoJaw+9i17dJCSXofe1RiMuDVqVOaM7FtAUJLRuQmYRdEUJ/EYad19Tepulopry2kZc
	 iYlOrRddzKQReKXOcKtx468qfGxZ7aXuz5ns6JNJJK9agLQtowLf57yWHeYvzs+KIBp8h
	 Ox0FkJiiudMgEmpW1mgxMpGJjx6eragifevqI3ALscqSvSA2aLRP2e3GOxOWYrC7kVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bxEHolSB;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74093606A32F
	for <fuse-devel@lists.linux.dev>; Tue,  1 Dec 2026 15:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74093606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bxEHolSB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796138348;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9hV2gIpWprmmI6Yt3/e+6W1WWa7c3pL+S+d2RxQYxmw=;
	b=bxEHolSBqOfFN9dM9dH9C0uL84oS0kjlAfImhSl34xKbjx978S72cTl5RrBiJDgKOv1ny0
	1N9dNxFXCkWFmphYvcuYdgTUZVjNHnLbrjO96J+ps7IP9AFh3xTiupBZ/CIjfDelrlN58m
	gNZXtcy5+x80kC35Pxuath8UlkbGf8w=
X-MC-Rep: binary re single
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-668-mJA2POHIPsOcwPusL3OeOw-1; Tue, 1 Dec 2026 15:19:06 +0000
X-MC-Unique: mJA2POHIPsOcwPusL3OeOw-1
X-Mimecast-MFC-AGG-ID: mJA2POHIPsOcwPusL3OeOw_1796138345
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4beee84c431so3084901f8f.0
        for <fuse-devel@lists.linux.dev>; Tue, 01 Dec 2026 07:19:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138345; x=1796743145;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9hV2gIpWprmmI6Yt3/e+6W1WWa7c3pL+S+d2RxQYxmw=;
        b=vxKoMEgeezAyNY7pPGiyvYo3ad/ob+F+LI1DvNqOjSplprBwoGy0NKn76PQPDuAr8a
         xV6ZOjlTNPT2PEZ6dUx8wIGw7DT7UdfYhekzqsM3J0cVGKR2UFFTdiYUq2347Ot09J/4
         CHXJH37YecKwMQAyy0gOGgVzMP41J8tzQQesj0tZIRCm1vPWwkZCc+QzCgAVGj+aDnGS
         ooWkjhVTBXr/6TebFug4oC5Me+5WqZIdq5nj8Mai4a4aKewZIgSjCUo7usvXJ5IGTbDp
         9gbP/rda0nqiQ+5pZCBhNYbeATK23jyTai3vc5+sJcf746VWUf2D3U0pCZm2G8OE4VW7
         ZFvg==
X-Gm-Message-State: APuU4Z8h7we9yj69e12a5KSIrMj751uSbzM/JEaCFxT1dPydoFkMXDFk
	G+gABow8ofYPspogjmiZVtB+kMd4w+N032pqGVUPQCaj4cglwQovJ6CcF7PqU0hwx3vhh4T230e
	mhv2osw5XvoIc4jxCOID5FtM8hdlHZJAxaVMHktzg979c95WE5cPKpxUoAvkB3dc=
X-Gm-Gg: AZFdTZfS4H7OHqOZ4+GKq+aD3qzX2yQSVZn34FcpOoNOMtrLpC2+tACJ7bdhAoEphxE
	yUfQ9ohe7CqIUhXL4IofoOq0Uy1U1+ksi9gdeC6qyNvMuh5z+sYnYQjuc/2oyFB8gDQoe0UEzeY
	mP7DAJ+S1AZ/7gzrrrVEM/EyTRauO/9SDb1E/iZi45qhw1ssJvcKcAvUywliP3phTVCSrzJDe94
	R3Wsil4cijo2KKFMDEcfx1sUl9xJX0wTsx81x68nSsrwBqpAY4Gz0xxAet0zf4J56MqBd91ZY+D
	n0sxGZJ97lzSCT8a2tOBccFayotSlAyidnV4Kq4/72vYOtzUz2OznG2v/uikW2hX3tITeYzCGjP
	rsIf5kM9MYMqf/D4lH0Fp7uWf2mRNSKE24q+YFeKYCNO/jpidpU5aCBw2eKqgBYayhfbq4iHF8o
	JHsdSp8Y05vQfsAjh6I9dmoGYPPysScmZr
X-Received: by 2002:a05:6000:230e:b0:491:eb12:e151 with SMTP id ffacd0b85a97d-4aa4e01e2dbmr98665401f8f.4.1796138345153;
        Tue, 01 Dec 2026 07:19:05 -0800 (PST)
X-Received: by 2002:a05:6000:230e:b0:491:eb12:e151 with SMTP id ffacd0b85a97d-4aa4e01e2dbmr98665358f8f.4.1796138344788;
        Tue, 01 Dec 2026 07:19:04 -0800 (PST)
Received: from gmaglion-thinkpadp1gen8.rmtes.csb (cm-93-156-206-67.telecable.es. [93.156.206.67])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf630esm73527823f8f.16.2026.12.01.07.19.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:19:04 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v3 4/5] fuse: don't take a lookup count on the root
 inode
From: German Maglione <gmaglione@redhat.com>
To: Miklos Szeredi <mszeredi@redhat.com>
Cc: fuse-devel@lists.linux.dev, virtualization@lists.linux.dev, 
 Li Wang <liwang@kylinos.cn>, German Maglione <gmaglione@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>
In-Reply-To: <20261201105855.430993-4-mszeredi@redhat.com>
References: <20261201105855.430993-1-mszeredi@redhat.com>
 <20261201105855.430993-4-mszeredi@redhat.com>
Date: Tue, 01 Dec 2026 16:18:57 +0100
Message-Id: <179613833795.1067704.8288161093911117458.b4-review@b4>
X-Mailer: b4 0.16.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: L-fKmd6C-6siny3kME-Rq7nmDcVcMjRmL2GTJRaGQwE_1796138345
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

On Tue, 01 Dec 2026 11:58:52 +0100, Miklos Szeredi <mszeredi@redhat.com> wrote:
> The root inode is not obtained through a lookup, so the server holds no
> lookup count for FUSE_ROOT_ID and must never be sent a FUSE_FORGET for
> it.  fuse_iget() increments nlookup for every inode it instantiates,
> though, leaving the root with a lookup count of one that does not
> correspond to anything on the server side.
> 
> This is harmless today: the root inode is pinned by sb->s_root for the
> lifetime of the mount, and the only eviction happens from
> generic_shutdown_super(), which clears SB_ACTIVE before calling
> evict_inodes(), so fuse_evict_inode() never acts on the count.  That
> makes the invariant depend on eviction ordering rather than on anything
> explicit, which is a trap for future changes to that logic.
> 
> [...]

Reviewed-by: German Maglione <gmaglione@redhat.com>

-- 
German Maglione <gmaglione@redhat.com>
