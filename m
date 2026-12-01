Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138348;
	b=xKsHg0oRz8K1RSdpKv5C9juPTU6k3RjZNNK2SshEvdcgriAIqz0goCjg6DpIg9fojrgO
	 4SWHqcVmsehkXjYIfc1X1RDO9nOH1zvJRJnONJnyyXF1FdNV/oc73gf2snO6GugCcutJ7
	 W+yNKZ2u2uxOrZ+fCVNabjVvybMQ9IsdiQEacEs+jam/N12Gww/lVBIaQkRLUDB5ue+Gb
	 bPWTlF3ZN2REQUDqTH7M/tTqQazei1my8tYdyq22fRF1UN28ic4y76ixv2aW+45X6SjoX
	 DVg43gT+IZvEKm/r/8cVjvYEWQSfx6SrU9Y61ZpML2uYPlwFixaMDb/qQk+t8PYPn8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138348;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:
	 MIME-Version:Subject:From:To:Cc:In-Reply-To:References:Date:
	 Message-Id:X-Mailer:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding;
	bh=xeaOYopVZP87LQqrAjR/Jkdx6EkuI52HsrO7qzwnOTM=;
	b=IEbiYUc4yxj5AJJbpCXlw9QHMqrk4oI/szdzDbYl8t+RmMCZldpYNGxgvXtvEU8kpYTr
	 2Wan0PjhZtysBa4gBfPzYKt9NKSw/NBsdFkq4Q56kjRchU/wqvnKJwAOBG6KilLsrt8st
	 5srnC+3JKg/kD1RSo4oaMFX/4HczTxi6bKn085Xrse1IsXCK6yzf309a2Rumk6fBaRw5k
	 VNOgcxEzasjxLbQ5Q35rlQwKXt9JS2f5FzjkgWC+Zv5fL4SFAGHcTZGKKvM6iOEIvHUd+
	 aUgI+Bb8VtrSKXc9bQMGaoecK9v87CQubVMbM0y9FNBwowUOqEV3a6ISqFLRMAv0b9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f3k0QD46;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AB08606A327
	for <fuse-devel@lists.linux.dev>; Tue,  1 Dec 2026 15:19:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AB08606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f3k0QD46
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796138347;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xeaOYopVZP87LQqrAjR/Jkdx6EkuI52HsrO7qzwnOTM=;
	b=f3k0QD46XdBl5AE1GvRT5x8W4Qedw+phZ2rd6pivCXJbDgdCSYz5xJ2fTCsSpjRS/GXNhI
	n3Ntm/MFCPYqXXrRoOE2qCGjCtV6JbRs8t+l1otZK6lwKqmxJb1g7KSU2EHTY6CHEN3fzi
	IY5X8tCBd7f1djxycjsv0uYqEVpEoRQ=
X-MC-Rep: binary re single
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-193-XNygjmS_NmuSWjZFQ-3dzA-1; Tue, 1 Dec 2026 15:19:05 +0000
X-MC-Unique: XNygjmS_NmuSWjZFQ-3dzA-1
X-Mimecast-MFC-AGG-ID: XNygjmS_NmuSWjZFQ-3dzA_1796138344
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4ab855a8c21so9657352f8f.1
        for <fuse-devel@lists.linux.dev>; Tue, 01 Dec 2026 07:19:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138344; x=1796743144;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xeaOYopVZP87LQqrAjR/Jkdx6EkuI52HsrO7qzwnOTM=;
        b=oNrPM+/ex6XWQdKwKfdNgjz9RXC0lH28/iZuKp54Ey6YQ//NzULN+2uw29w5QvfxOW
         2IUEog75ia38MVRTYK0atW2Pw+ew59GOXzXjgJQntrhSCGsVGq76wrW+oVfLJDKneo90
         AmbNHRAT2sk+f2jlrOxdw3DHm/sgzKL2f2FKBiFIG21hl/kgS4xR622iPCzKDaYyKJOY
         VPEVuf5B7jK3ZWeYv8/3BFHW0domhFPBn/YWpEAt5llj8EdJIoOE2iCpwvChlH7xN9bE
         1F59N/nyrgeK5OCZu4/STl4MSP2M1+8kQcG5w3jffBctqLWVPX5s2KR16HvYCyonRCTM
         oa3w==
X-Gm-Message-State: APuU4Z/BsVlEIoN5AnbwnPU2w3b/bzvyz9xCaIEFV7AJTUQOT0uE+Yno
	R7CO4EAybfjK8YrLYfW2gNfWk8m43Pb9fij9yygO2eigK6ZXBEAIL4ocuXaUSuePb9SC21QXTRW
	b2gyb6LNnViAn/ubqgMWvMlb1Z1xbVJcsh1vmv5BZaYlUjc0dKndWZ3BmsoIOvdg=
X-Gm-Gg: AZFdTZd2u15W1tmbL0WwEbxvIgOJK1zgFfD7lBeYsKhwsLoPiPKIU56iY8IqFlvxVIt
	PvdJfsksBaxvaesEvxtVA5gWkvbKDSFm30EecXSAD6yElj3nQCxhme1rYZ41Xy9WnFso+MjzS8Q
	XRMK+krgxECwsdx3tHMtQzjDIAkniTayP1YR44R3/I8Mg8Rg77Ev9AoEpgA/TkgbL85z3Hl0CZG
	lkdN+F9Upyp1ycjVz4SXtxrhA4Zr6ObJ+k7PTS+8wb9ElMNSCKhvYV6rzKK6sFjcy1yhJHouP5c
	zYdZ8ZDtzL2hNzyBkySACbqrH3C/Dk0foW1/TYk18m3Zo/7noz04eN+ELlICOiRPk+iiUfD60Hp
	jYuyXYsKhIyXMx3xvjkz8OeVuGLX9fyEMcIoFhLOmDBCa2f22OfgzrovGrGHvRYYE6rk44F6hKg
	nqASae41rmdfHwTrMg5TnBOSZK2yjVZOAN
X-Received: by 2002:a5d:4dcc:0:b0:493:d5f0:4e68 with SMTP id ffacd0b85a97d-4abb45c819bmr57199393f8f.36.1796138344150;
        Tue, 01 Dec 2026 07:19:04 -0800 (PST)
X-Received: by 2002:a5d:4dcc:0:b0:493:d5f0:4e68 with SMTP id ffacd0b85a97d-4abb45c819bmr57199365f8f.36.1796138343813;
        Tue, 01 Dec 2026 07:19:03 -0800 (PST)
Received: from gmaglion-thinkpadp1gen8.rmtes.csb (cm-93-156-206-67.telecable.es. [93.156.206.67])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf630esm73527823f8f.16.2026.12.01.07.19.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:19:03 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v3 3/5] virtiofs: retry request submission from the
 worker on -ENOMEM
From: German Maglione <gmaglione@redhat.com>
To: Miklos Szeredi <mszeredi@redhat.com>
Cc: fuse-devel@lists.linux.dev, virtualization@lists.linux.dev, 
 Li Wang <liwang@kylinos.cn>, German Maglione <gmaglione@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>
In-Reply-To: <20261201105855.430993-3-mszeredi@redhat.com>
References: <20261201105855.430993-1-mszeredi@redhat.com>
 <20261201105855.430993-3-mszeredi@redhat.com>
Date: Tue, 01 Dec 2026 16:18:57 +0100
Message-Id: <179613833795.1067704.8827562194240627552.b4-review@b4>
X-Mailer: b4 0.16.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: dHLOWiUdurvvElvBcNRM-c4E7IyDV6tcjd2Hwq1Ad0c_1796138344
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

On Tue, 01 Dec 2026 11:58:51 +0100, Miklos Szeredi <mszeredi@redhat.com> wrote:
> virtio_fs_send_req() enqueues with GFP_ATOMIC, because it may be called
> with fc->chan->bg_lock held.  The sg arrays and, via
> copy_args_to_argbuf(), the bounce buffer are allocated with those flags,
> so under memory pressure a request can be failed with -ENOMEM even
> though nothing is wrong with it.  The buffer is as large as the request
> arguments, so this is not limited to tiny allocations:
> FUSE_REMOVEMAPPING, for example, can ask for just over 4 KiB, an order-1
> allocation out of the atomic reserves with no reclaim.
> 
> [...]

Reviewed-by: German Maglione <gmaglione@redhat.com>

-- 
German Maglione <gmaglione@redhat.com>
