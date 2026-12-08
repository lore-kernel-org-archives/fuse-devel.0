Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748080;
	b=zLp+K4pugMwgHsZ+/2APqPjIugItPkm/ggmnlcq/y8efzEgpTP/BQ1I4r+fQBmCYaRpe
	 jmsgTV85BpBB/xRe94TGUvyI2NJxOMnb2LEj1q1yu7s6+HqTy1m/jl3hYdcdgqx8milN4
	 30S7ZybDjJmhtmZW3yiM4bTX0bfX4dxADacYsuBhq7Ltvnru+DxZCs1Vi3UBZtdH9dxvd
	 mrPT0Qgayw2AFozZFCPCaSIzt71GQ1VasPicdW473cFluk3i0Bzn8whiNeuY72L7wSKby
	 pHoq3/heiit5KAPkBRpZplbgu8exEbrB797s1WXn+XySv/BtWA8KZWYOf2yV64uG5bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748080;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=yKzngGl7+SXg956C7WBBVp/ENZLbJU8fcqiBWfitbhs=;
	b=jCNjTQSHMvPxXmifhlii38CmUK7ei84OSZ59cbynsBQ8y9r655QbZC7857jM4mNvGHrc
	 0MfZtNQS15avnOFj6+J/T5pQcdfQRuMMzzg9ZodEGj1k6K49zh+OGvm4MlTrOHSuWuwa9
	 ntgNNy4QQWyhejByc63NKOd3nA5GkVMC9Or406bvY92FUIYiFLmXRg06HjxKZHCOMotbf
	 MSlq0F+49xjud3xhJC3Nj4TNtwSuKZFbcabTnvzxe7eHnwe1H5w/hu6qMxZAWtruPoUDZ
	 SD3jbv1CTvZz3hMC8Z96uunhlSzV+N1DIbuVxGwJVd+rKAZjSnG2EyZkgSzIyJ2AIew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OGlXfl4p;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0DFD606A336
	for <fuse-devel@lists.linux.dev>; Tue,  8 Dec 2026 16:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0DFD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OGlXfl4p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796748079;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=yKzngGl7+SXg956C7WBBVp/ENZLbJU8fcqiBWfitbhs=;
	b=OGlXfl4pcnWF4lWfqpAYwrHEcsBgMYOo37DVZ7XonFAX5XWH0lsroG51CAm1ngMGeB9oLB
	qH8E0j6FXE651C7kf++XrD0kL7PBYUzR0XLQLwRm02s1sD2+BlcaAuf+qzA+J7vSEWglbs
	huD73+7R8eNmkRZ47vu7DsUfeiZmees=
X-MC-Rep: binary re single
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-164-y-HCL92DMbyRYlwoHA9Cbw-1; Tue, 8 Dec 2026 16:41:16 +0000
X-MC-Unique: y-HCL92DMbyRYlwoHA9Cbw-1
X-Mimecast-MFC-AGG-ID: y-HCL92DMbyRYlwoHA9Cbw_1796748076
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4d9d71cae48so23145f8f.2
        for <fuse-devel@lists.linux.dev>; Tue, 08 Dec 2026 08:41:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796748075; x=1797352875;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yKzngGl7+SXg956C7WBBVp/ENZLbJU8fcqiBWfitbhs=;
        b=NoUEBntCBqY0/df3Xn1ILRblaSXxPpAQTLTtAhVflHodfqpsDPUeZqNwJDqrNeSyNP
         sompNPTj7xkhfez/EQTJ+0QuQ9BNuOUWANlW0+ohn+D4AFywyskWkcmC7Kb1OSYoQxXP
         2pqvaSgHq9oWycR//LN0DV+oR0gxbYIS5a6EqD4fqloqr8n3A830u84EDlOETMXLKXuC
         Fw/bdTuvKQwgGd2girdlmbwJ67xIk8WrqEEpd4crs5kxQPQ0PAxQ5RZPq/AXHK7kLkzX
         zW1+vyrmz1QD58s0n4VMRBaBune+nNVn94a6dP5zUMLW/omZTR1NaonSbOStXM3Ljzxx
         KdoA==
X-Gm-Message-State: AB4q+uF7o6X6gzyp8VN4w+HzRSK5eT1QU9Qh9VIyo6dS4dgR6oPsHl1j
	yy5gt72/m5dnMYz5OdGBZbO9fLsouo7p/8KndHnpoCWRzOOXBzzq1due5/dzbQ4/AM5Bh5+rCwR
	v+zTr5eKy8yNwUB0kgJWlzXZWoTfjBrcOTy575TXlS6kwDN4QvPha9M4/tLCXlRJ35CIltL+i/x
	Xb7SQih8LnHpmFUCOnkMUdRgS9HHzaRO9kXIONt+yLzO4FzSE=
X-Gm-Gg: AZFdTZfz6q2F+TM5i50Ztb5e47OT01cLMVCXNAFeajuIg38Y9JWSWxsK2JdCE7azBA9
	Srf2HrblLLaE7rC++J3+6Tw2QNzvoBnjjo0Dvv+Bli200q/BKb/QH+vVqPnrChkJuq0d1vv9Hiv
	kfg44QJ3kpNHROjiUtLKs/DH7nnZCEj7nW2eqkJahFIjmYx0Wu0DRYGiJd+pzvU8QehmGcdSX2I
	eYYiLebQ0J+7sSe9zcU4P+EBSLwMBSANsJQZdAXAE7/0qAPgUFG8fS6KuLQw7T3QpKFDNoq7LCb
	kofRqBCHmXE5VTRpJmHuGUBQfLqjQ0r8ttLM8CznDkoCBxv7ts8ydx3ClKpcCEhTXlHOq0ZAzKd
	8774FyWd+TaTFq5M7/QbqRhxiydDWaVot+8vXS0JjzdQjzpjBRSy0orZN1LtFvFWRdYKl0CeXrv
	annhrzTCa1ZjenYWueZjfN2LefQpuDiWzRihOIsxnp61s=
X-Received: by 2002:a05:6000:2401:b0:4b7:8363:682 with SMTP id ffacd0b85a97d-4d1e89e5982mr29996384f8f.16.1796748075516;
        Tue, 08 Dec 2026 08:41:15 -0800 (PST)
X-Received: by 2002:a05:6000:2401:b0:4b7:8363:682 with SMTP id ffacd0b85a97d-4d1e89e5982mr29996312f8f.16.1796748074948;
        Tue, 08 Dec 2026 08:41:14 -0800 (PST)
Received: from mszeredi-thinkpadt14gen6.redhat.corp (188-142-154-113.pool.digikabel.hu. [188.142.154.113])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be63ddsm113329f8f.19.2026.12.08.08.41.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:41:14 -0800 (PST)
From: Miklos Szeredi <mszeredi@redhat.com>
To: fuse-devel@lists.linux.dev
Cc: John Groves <john@groves.net>
Subject: [PATCH v2 0/4] fixes for dax/ext-map
Date: Tue,  8 Dec 2026 17:41:07 +0100
Message-ID: <20261208164113.1308905-1-mszeredi@redhat.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: c_5mrM7Imx7xLWBZHA1uUZnCSPCnEXuZzXxhqsV9nuM_1796748076
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

v2:
 - moved okay patches to for-next
 - fixed a number of issues found by sashiko

Miklos Szeredi (4):
  fuse: don't allow changing the size of a DAX inode
  fuse: don't allow server side copy into a DAX inode
  fuse: don't allow FOPEN_DIRECT_IO on a DAX inode
  Documentation: fuse: document extent map passthrough

 .../filesystems/fuse/fuse-extent-map.rst      | 139 ++++++++++++++++++
 Documentation/filesystems/fuse/index.rst      |   1 +
 fs/fuse/dir.c                                 |  14 +-
 fs/fuse/file.c                                |  10 ++
 fs/fuse/fuse_i.h                              |   2 +
 fs/fuse/inode.c                               |  19 +++
 fs/fuse/iomode.c                              |  11 ++
 7 files changed, 193 insertions(+), 3 deletions(-)
 create mode 100644 Documentation/filesystems/fuse/fuse-extent-map.rst

-- 
2.56.1

