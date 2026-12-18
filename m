Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597607;
	b=QQU9HQVbJa+942OK6r5sIHg092YB7ALUn1L3/xjNW+Nb303KtBk+iv49t/7heqoheT0D
	 ceIA3JgmQQ3FflaVxuoOBplHY05LSA33/xMJ6bhLMUvQ0pEwPr/5N4jhxe5b2FvPnMtZx
	 dY0ObsSUBC5ffpDTX+NCL/FMZh7hc+btyx1eYwat2uSh1xcMYsTLcovAUa3i/b9Sx1RZf
	 TJq0YcGefF6U1xWWeGrT+NrJEyO8EO8cRUVjY880iagsHpG3jQkFtQ9BNS+MrN/MoDNLX
	 zWilW0Rn/fNr43CqgOfReiWtw+/DJeBpUWz6kfNuZ8Q+lLekTjxendHPj0cs++GwncQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597607;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=BGYohDclUttElZGitXWeE4alSOl8uTRXKYsFtXE8qoo=;
	b=lrP1GoFN42HcbPqCQZb06PNWMdk/xGi2Lxlyft4gcLHv5eXtU2sW+BKQencXuMsuQfck
	 6pFCFo7596W9mMDSNJLlCpjFB/PECGEBQhrGNRWqeTsRg02/K/EJXKw/HvWGWDYVUNWk/
	 vKrqyGk9rwhSCEIdVVRjSQSxm52zi+iEjQ5l5nLuZgF69mdeqE1kHhGgkZbyy0QgcZu0h
	 SzZJgHPAueXNqAUp8d5uRAL7IMRJAm8wK3ObVkjM8C/8RDG1S5QYCd1kBn7tCKMRVVGcz
	 huHVGsGGODJ3TArpq1klnUuWUtuARsEGLlVyMTEq0FDQ+QWStcGEkZKQGRsC440shRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Hubv7yG/";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B60D606A698
	for <fuse-devel@lists.linux.dev>; Fri, 18 Dec 2026 12:40:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B60D606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Hubv7yG/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797597605;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BGYohDclUttElZGitXWeE4alSOl8uTRXKYsFtXE8qoo=;
	b=Hubv7yG/PZqUWY2F/mquHGKH0XeFHyI4LoLjZUvjPOt1oJloCWXxxDaE0kw3nhe3lt7Laz
	0Mv/cbSxPaltDrr71pJhSeFq1FrF1elIIvvTGqtWsZPCJIId8wWHH8qKZOd3oSkcyIQRox
	pP+Xd6g80+5M9JcOecH2NNEgZdlG3AA=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-154-A4l2nOlhNLaw8XF-KEtpyA-1; Fri, 18 Dec 2026 12:40:03 +0000
X-MC-Unique: A4l2nOlhNLaw8XF-KEtpyA-1
X-Mimecast-MFC-AGG-ID: A4l2nOlhNLaw8XF-KEtpyA_1797597601
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4ec47f25787so832433f8f.0
        for <fuse-devel@lists.linux.dev>; Fri, 18 Dec 2026 04:40:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597600; x=1798202400;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BGYohDclUttElZGitXWeE4alSOl8uTRXKYsFtXE8qoo=;
        b=YH/BwtbGFE/8wtxmcIPwFlzPLJPnxxPUF0m26NOrCjpwH0ZU3YZrN5a8QK07+acBfh
         Z04ano07r8M7Sfaok/SlOy7dRLMzrM/4gyStRrgb9RO72GGvQdKi85bKfEo2MTziwADy
         7CICktyqEkCfTPMB3IeDK9DaK24JF6dFxPb02gO4aU+h1htUA4zwnYjVujem66pQLO36
         KsbuutKQ+jSjgKQtatl8wi9BDcHrci5gDJLlnOkKqUm23mPH2eEIsv0eJChnC7iJHqZ0
         42XfMZxz1fLTzFFd5ZXp61XV4XA54RI6feZvP1m+owzug2lxmDuPMqCClik5/4/q1zzK
         U3Kw==
X-Gm-Message-State: AB4q+uExqhcicV0OQz/DhXgGfRMmvJsgF9B1anDDPhkhVYO/9nfuYRHk
	K/HJ02ZvqTTUFojI+lUlJSJZTjwhdeGLdP72rcoykYPxfrj7R45AO4bYgbcx27mLrqyWc6zuTlo
	/IOyGywG5B/k38zu7HX17ZD0aODig0kmcUllnQiRfhR8cTsGZ/AFg0AAz27M5+sXSoKH9lW+LnO
	QgDWa8q2/DHVNQ7mLLnPJnEFN5JHqn6bc0mrxxRY5ltH1bdzk=
X-Gm-Gg: AZFdTZca5BVClAGLOaWi1R3yh4TjtnlGz/Ycldj/YjXC5wRgDoPmrGibf+Sc29vi2x9
	SKKD+JVm+3IjJuSUc6fMRHpz9gm7a1uAu7A/vXMUS2yWz0pNudxXMcpw0yzJ9foa9TGCxCwMtfT
	IK2Y6vtxRn/IQUrShkajgovA7f1LxR27qLQilMux/unjLd+7pjR178QF8KtYQtn6FxPmdmYw5UF
	f6lCVGjaHIlzlOjfOazoqXZGSVN6EJXAW+nnMwTd3ty2jCrMPkS+TaLZb4OOSltNLt8VlpmSRrX
	kdwLc/drj/V3WlsD/fnwVNCAi5CvVABffFB52iNTLo2Q3vWqZTjipUmadjGC2OSBj4rOzTO7nsd
	iSmin/JF3NYUrD4+KFqRC6wba1YiD9WIejfgexUulOxw++rTNwlu+hxVsWtXtO1yEqJFEJodeQL
	1CIhYEyNR71eCkjqi0m51+xLujMwuauwKzUvelW0fb59ckCg==
X-Received: by 2002:a05:6000:260f:b0:4d5:a2ed:6764 with SMTP id ffacd0b85a97d-4ed71b4aa2bmr3840104f8f.46.1797597600665;
        Fri, 18 Dec 2026 04:40:00 -0800 (PST)
X-Received: by 2002:a05:6000:260f:b0:4d5:a2ed:6764 with SMTP id ffacd0b85a97d-4ed71b4aa2bmr3840047f8f.46.1797597600203;
        Fri, 18 Dec 2026 04:40:00 -0800 (PST)
Received: from mszeredi-thinkpadt14gen6.redhat.corp (84-236-2-109.pool.digikabel.hu. [84.236.2.109])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eca70db00bsm9169217f8f.1.2026.12.18.04.39.59
        for <fuse-devel@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:39:59 -0800 (PST)
From: Miklos Szeredi <mszeredi@redhat.com>
To: fuse-devel@lists.linux.dev
Subject: [PATCH 4/8] fuse: report short FUSE_WRITE replies from the writeback path
Date: Fri, 18 Dec 2026 13:39:51 +0100
Message-ID: <20261218123956.502621-4-mszeredi@redhat.com>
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
X-Mimecast-MFC-PROC-ID: 2-IktNh6mOQRDalpmrQQMOZC2bh1D13SKIQLx8GXIFU_1797597601
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

A FUSE server may answer a FUSE_WRITE with error 0 and a
fuse_write_out.size smaller than the fuse_write_in.size it was asked for;
a passthrough server that forwards a short pwrite() from its backing
store does exactly that.  The other write paths all look at the returned
count: fuse_perform_write() turns a short count into -EIO so write(2)
fails, fuse_send_write() and fuse_send_write_pages() reject an overlong
count, and fuse_aio_complete_req() has rejected out.size > in.size since
commit 8aab336b14c1 ("fuse: verify write return").

fuse_writepage_end() looks only at the reply's error field.  out.size is
parsed into ia.write.out but never read, and fuse_writepage_finish() ends
writeback over the full requested ap->descs[i].length, so the folios are
marked clean and nothing resends the dropped tail.  write(2), fsync(2)
and close(2) all report success while the data never reached the server.

A short count cannot be returned to the caller on this path, since the
write(2) that dirtied the folios is long gone.  Redirtying and resending
is not an option either: the resend would carry identical bytes, and a
server that consistently shorts would spin the flusher.  Fail the mapping
instead, which is what fsync(2) reports, matching the cached write path.

Compare against ia.write.in.size rather than the sum of the folio
lengths, because fuse_send_writepage() may have cropped inarg->size to
i_size and in.size is what actually went on the wire.

Fixes: 3be5a52b30aa ("fuse: support writable mmap")
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
---
 fs/fuse/file.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/fs/fuse/file.c b/fs/fuse/file.c
index c64b2a8b5e04..b5fc63193375 100644
--- a/fs/fuse/file.c
+++ b/fs/fuse/file.c
@@ -2065,6 +2065,17 @@ static void fuse_writepage_end(struct fuse_args *args, int error)
 	struct fuse_inode *fi = get_fuse_inode(inode);
 	struct fuse_conn *fc = get_fuse_conn(inode);
 
+	/*
+	 * A short write cannot be reported to the caller here: the write(2)
+	 * that dirtied these folios has already returned success and nothing
+	 * will resend the tail.  Fail the mapping instead, so that fsync(2)
+	 * reports the loss, matching what the cached write path does in
+	 * fuse_perform_write().  Compare against the size actually sent,
+	 * which fuse_send_writepage() may have cropped to i_size.
+	 */
+	if (!error && wpa->ia.write.out.size != wpa->ia.write.in.size)
+		error = -EIO;
+
 	mapping_set_error(inode->i_mapping, error);
 	/*
 	 * A writeback finished and this might have updated mtime/ctime on
-- 
2.56.1

