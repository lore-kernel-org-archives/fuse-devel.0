Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597608;
	b=4prMs0mxKSWeR240lwj4R+SNfxahCUiFdu/n0B7KudoHUdx3gZrnDZzsZva22IUfW2xJ
	 A0iC+YEYUDT9jPdT+gutCgwf7nmsoBO/sQ0z/Ndm/BPZpJkdtbstOo3KkM32IQUVDR9gH
	 vpo7CPjx3fVCdzRXhHs3On2kIgrgetyg3TfZ2oKnMdWhyyG2xLjCeibhA7vMzcx7o2AIz
	 L4TxN7LzvphmqwyfAbiyaaONZp+cetrJL/MVI6z/3gMgSmwYdMRdYFofsYzkI9/VxN8Zf
	 3VxEYPmEGg14rMnuaUnhzOahg6UhUi8323f2iLflCqqrKcgGTt6pVSQsTSUj4tgFfeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597608;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=EO/j0MvGxcOJbukMPS+k1ZbistEhYeKYqXlsAjjTXY0=;
	b=BkAUWqxknvhBP/sQBERAmQHUJAKNy1RwZohtQSrND0wQ4rxldazvOaUDvB5h4nlIQkS6
	 lNk6V88palZ3MAkW000uMyHcGC1gF1A+jb28Av/+ioQhLfa6qobTa2X2yg09ydRall4cK
	 4obuLMF9HtRps9s3LYeIeyFFo3iN7U+gXWiAle1ORnuVSbxwpybEubE0Lw5lzsqMdBVjR
	 BiOttzEIzSIzt4VLlCGpd04BLf1qn8e9IhkoQy+9/+kp5Vo+Koz8vHH3u1ER6xI1vbp/0
	 yXkUS1MOH6ijmsoBWo4HOI0UNPC5NZO35I2uUcurPg9IubKOQXRmqEt3YdCVJ0typxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gCW8a9KJ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7988606A691
	for <fuse-devel@lists.linux.dev>; Fri, 18 Dec 2026 12:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7988606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gCW8a9KJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797597606;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EO/j0MvGxcOJbukMPS+k1ZbistEhYeKYqXlsAjjTXY0=;
	b=gCW8a9KJfMGz2fckQ+GZmMTgiPPkruacmeK2TNqrE0OpsBODSBf8L4+YxiyiO3wtLWf6wr
	VLjCxLnsW2DaxiUA2zfG4ePaPOz3rgri7Y8Z6QTtVJnu/8MJKOuOWeMaijDXp3mZtg2v94
	DxRB+VcK8oK1eyrdD2QDDhBmo/0e+Do=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-647-jqkuHpWBPpi5fI6yRVCwvw-1; Fri, 18 Dec 2026 12:40:04 +0000
X-MC-Unique: jqkuHpWBPpi5fI6yRVCwvw-1
X-Mimecast-MFC-AGG-ID: jqkuHpWBPpi5fI6yRVCwvw_1797597603
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4bbc86e1eb0so1560651f8f.0
        for <fuse-devel@lists.linux.dev>; Fri, 18 Dec 2026 04:40:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597603; x=1798202403;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=EO/j0MvGxcOJbukMPS+k1ZbistEhYeKYqXlsAjjTXY0=;
        b=Ffa+S4ikDedA24BmFJ0TKgHDjO5pj0OeMzLb3ogoKruWWDtCTs1ihfpCU7bH5+xRNX
         LrVrohowdQHSAaOs1/PbMMKm6AijrZ4X/FgcjbWKK1ciy6qXJDyB7dfJ/bzVWym2iq1J
         EmMXdZte8G5DBTIajvNdlNIOxOM6kWRVW0Ztlqof9awzKpvDEsXF0W7N11RTv+hbsGDH
         wdiDRw4nd6soHLDGUuAqN9Z0djKzLhXfV9TggejIC24/igD2gAezpDu1zhvrl1myfMof
         au6TjdsKuNOk+upy7SYq7tKvh4UaCAq1OixRvv4Diov0YH6bf2iCF7df39AErQtjlBlw
         Pztw==
X-Gm-Message-State: AB4q+uHceoz4zq/l1LxXtkR9ujOuv4lot1gLS343gUK0Qwp9QTYRfAqe
	m4lSJzasKYaUZCglf7udH4dWjbqu/7w1BUKojSf0ACqalCikboEKXjNAtH1VylizWtQBobthOV7
	SXYL6Vr9tdfYMNmjDrerszCJCOy3wV4HqMNSMthtxzqKAAeUgl6Jug4CKMqkR4kXlGbS/kLX5JW
	bvMdCzM32qmuX8+aogIGIfCqY2KiSqBHxly/sXHc1KZ6ToxWY=
X-Gm-Gg: AZFdTZdz+ofVTH/KaD/jJT/TabuEz5zRjlon2C7aB0S5L73qzauQzAveDrP61igAGIV
	9HZ0WN/58OkytVKcyZ66EH5mrVS0nDRLXw/X7ERMEw3hydD7URTBd/h1L8mkmQrUGq7GrxQcUpu
	NJbztHfSIVjw0oOo+9Ojb4caKxSCsA+ts/lnRS7XxnWl2UWNAI8jhCivqRZTy4T+SGe+W6kwdHZ
	OXyEtePlwE35ju2aquoNoZy6EklP/p8tgGUjetKAI/TmehQktCoDqresS/iV18cG7zeZ+CBus0g
	+b7xpOOZNFIU++/HjL/R+ZpfWZpLlk/0kFlqHXNDivzcTNrQdxjxVqDGMUjg81JnmxwyxA0IM7A
	EqNHqZVGoJikKTf7+F+Le4uerUwj9AV/JH2wVpxLRiWVrdHJiPCVZYtTRERGPAq9TaBdN1NOl8E
	IUy2x7bz//PftOTw5NO85jhXhh6fUsK0qkfpTV5udYxRaQCg==
X-Received: by 2002:a05:600c:8b51:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bda5f3fc16mr33794885e9.6.1797597603514;
        Fri, 18 Dec 2026 04:40:03 -0800 (PST)
X-Received: by 2002:a05:600c:8b51:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bda5f3fc16mr33794535e9.6.1797597602980;
        Fri, 18 Dec 2026 04:40:02 -0800 (PST)
Received: from mszeredi-thinkpadt14gen6.redhat.corp (84-236-2-109.pool.digikabel.hu. [84.236.2.109])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eca70db00bsm9169217f8f.1.2026.12.18.04.40.02
        for <fuse-devel@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:40:02 -0800 (PST)
From: Miklos Szeredi <mszeredi@redhat.com>
To: fuse-devel@lists.linux.dev
Subject: [PATCH 7/8] fuse: check for bad inode in fuse_page_mkwrite()
Date: Fri, 18 Dec 2026 13:39:54 +0100
Message-ID: <20261218123956.502621-7-mszeredi@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218123956.502621-1-mszeredi@redhat.com>
References: <20261218123956.502621-1-mszeredi@redhat.com>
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
X-Mimecast-MFC-PROC-ID: LF0psMNfxFZ34oZr7opjAfb0pymsNXe18ytdrUTBFOc_1797597603
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

fuse_page_mkwrite() is the only I/O path on a fuse inode left without a
fuse_is_bad() check.  Every other data path has one: fuse_open(),
fuse_flush(), fuse_fsync(), fuse_read_folio(), fuse_readahead(),
fuse_file_read_iter() and fuse_file_write_iter(), as do the writeback
paths fuse_writepages() and fuse_launder_folio().

Accepting an mmap store against such a stale inode and discarding it
later is worse than refusing the fault, so return VM_FAULT_SIGBUS, as
other filesystems report from ->page_mkwrite() on a hard error.

Closes: https://sashiko.dev/#/bug/linux-db075ae1-a791-40ae-ab61-c15a74387086
Fixes: 5d069dbe8aaf ("fuse: fix bad inode")
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
---
 fs/fuse/file.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/fuse/file.c b/fs/fuse/file.c
index e2e2c6ef886c..26bf3e4f018b 100644
--- a/fs/fuse/file.c
+++ b/fs/fuse/file.c
@@ -2440,6 +2440,9 @@ static vm_fault_t fuse_page_mkwrite(struct vm_fault *vmf)
 	struct folio *folio = page_folio(vmf->page);
 	struct inode *inode = file_inode(vmf->vma->vm_file);
 
+	if (fuse_is_bad(inode))
+		return VM_FAULT_SIGBUS;
+
 	file_update_time(vmf->vma->vm_file);
 	folio_lock(folio);
 	if (folio->mapping != inode->i_mapping) {
-- 
2.56.1

