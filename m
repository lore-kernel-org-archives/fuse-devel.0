Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045325;
	b=0oQkXBM3KSsHm/93/0iI+A1e/CN9PE8GfIgI4k1rWHM0zElXkSTShWyJlZTT97iwYUVI
	 nqK9d9p3telPg5FgJl5BFMwL91st5Yo1uHzjPAhBj24Tc7fwyYhpE6vx/iE1X0d0/YKAy
	 CE6fyTATnS4w6ZuWFxNa2jaZcNrssy7DyxQhH0s1CKmB0gdnSU0juDxspEbi2X4YH00zn
	 C2cPv3Oy6gOYa5JK5pZRVAobVANNINlEGSuMeFdCb5MnWOLmKjXIln2w01FuXrrqSRBNW
	 RB+76rHD/4DFAcg5knFazWIu9SIPk66SiAXdQcGYns1O/JKGr2FhfvCgzgI3TMLdXEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=akbhSvnHGqPZT30KrcSqrO51sdkA26+LIW2AMEyE/xc=;
	b=QgVtPx16PHS0suUA5iM1UGbZfoqZwUlrHsRNEKTaQgJlGYWvEf/LKyeuMcoAp260Pt16
	 BgQoSaLNBgrS8ytO7VECA5fFx06EvjThSPrbD3zrEQdykj/9a0H5TuvuGmcRDIsdA9Ph1
	 wKTACuSpIGX1CtG+nZzocJ/M/9F9qMeGuOb9SNz8mNHjM9ne8CEsN0YGz6LmtAfAAHnq8
	 MWpBwkkiF+qOK+7jp862aiX5qbvW/f7647bTsR36PAdVtN7n1xYQM70tkXdQZ49d5LCl7
	 eroWmmlg8lRcyMTyISy2ZawvkUW5i09z9QX4sEoqKUmdsbIqWKC+2mAa+mbuk3H0Jpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uNlF1iyR;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BACE5606A333
	for <fuse-devel@lists.linux.dev>; Wed, 23 Dec 2026 17:02:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BACE5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uNlF1iyR
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d60183f9so1963226c88.1
        for <fuse-devel@lists.linux.dev>; Wed, 23 Dec 2026 09:02:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045324; x=1798650124; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=akbhSvnHGqPZT30KrcSqrO51sdkA26+LIW2AMEyE/xc=;
        b=uNlF1iyRfD5dZe4ubBmHZHdImY2fC8Evtgx82pFLF6PIl5GqENruBG/7diqxhj6AC7
         E/TeTTy6x2FFsbYZ9S1f8zwZUUrEoATGvqJue0+K979SXnvY8M0JsKKVcpc0ZzcMZCxF
         IogejWgavO6Fv4zetEyiqW5WoA4jVU61EefklJn1CBPd7vR9vMWKz+JKScmH1eIGUrqV
         k9A6+8n+TbeWAubPZHrZWSFAVGR4u9I1zwAglIOhC9qhsC5Ikn0jRST3PwLrS9P/r3yQ
         FmeZZMJVOGqYQL8yabKQIZOP6SWothaGh3lXe0og2UQLxOJaqCM8Nbx9HQnY6rCZTB9s
         sXTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045324; x=1798650124;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=akbhSvnHGqPZT30KrcSqrO51sdkA26+LIW2AMEyE/xc=;
        b=mt/Gu9Ev5C8uDMfndnsAfRo8dLNcl9fKKbkK/wSluX1fK8Vuv3auy4G1wdK5ZypnJa
         WFvLYOa+neXEwFDEY3GTeXyrTD6DGTqgvktOez7cHSgwvDQdjHeQDvuIDIXzYs3PJibx
         YHsL1BIzjKqLDSUdHOML4LCkuwebHd6xAaheXWmvwtWOs2zkQSB0KWlMagjTjUZwbchB
         d1ae7yOqVCzGeGzV4Q8pQB2vz61R99OyHFCA6rYG18ePKqdos514O9D8MZAJUKe+RnQ8
         T/XgmQyJ5QXb+KvmCR/ksNC6H5yQf5K3arsFAUt6dZU3c3Zt3TOnVwCOyoJynuYHM+8e
         c1Sg==
X-Forwarded-Encrypted: i=1; AL+hErFHw+0qus8eHDSLG08PW01t82ot+QRG47SCyR+hQXjXWvAlgBK0kPofl/SLg9uOXaeaCrgyYLESJ3l3@lists.linux.dev
X-Gm-Message-State: AB4q+uFKeTcR+0E3hZB70MrCFlaMXwPNA9ex+KMYo7CZJcyBKoACmU0c
	AmNEsNGLeYZYg76AO0qqey2ZFsjwCqMe0QY5xHiHl8hZSjj0zWDpGXDeCtHexKshQCM0c6Z6
X-Gm-Gg: AZFdTZfbGJvFBcIIRACzZkr71n8bid1yBIi30gQYjksJrpKPfu4Iofrzg5IbqkM2UWS
	oj/k2a1MTRmnZisANpqp3ltndWdgFAGP4QW9LbUJaZPQuGfU53GsmrS86BKNxB6w1ulva1qXHrt
	a1ULxt+SLTvpETiRkYlGDt/rrPEMJsAJ+sHbJVO8rgPiydIvJjKfx6OR+noWxLmOcrkrFaqse1l
	Ptc/Bg4d9mVY7+DTtahXPVGJbECVFE7KHg0Qzg6CG8SJgbW/MuCTT4JM5DaPt/SA8qsBYcnEjn0
	46FgfzID+dislZbc76LUSW03MW6cbccR270QGabmtd0JOz3OyCSfG9/WcrwRBzb3PLYY2uPyRKX
	yUSByKCHufSN0DeLtdrCbLeMASF5GUnNW4ilF5a+PJo9h1/7daqTzSKB4kwKeRt2eVa/fhlQInI
	6RMhcAXPrfXs5NcpNPms4hY529UVe2qwXCWakLg1q1zOfxLtkrU16rq1kIHkbQPpXbqQrkAx5Ev
	TBuYp5mY4we33v1z7phsS/j0fHsi5V4sN4Z8JDG0PrOBhXhkzaXi7ocb26bHUC4MGKuBG96ciUA
	0uTQ/FLqPbxaK0ghVfFIk3M2e+bYfmJnBMVuFCQ4eEyljpu8jGUVFZZb52+f7WmxvVZshMtr+lo
	T3EvwsbKhxKgw8qc=
X-Received: by 2002:a05:701b:2410:b0:1b7:8093:dd49 with SMTP id a92af1059eb24-1c9b8c277bbmr5388728c88.22.1798045323762;
        Wed, 23 Dec 2026 09:02:03 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm43744032c88.5.2026.12.23.09.02.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:02:03 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Jens Axboe <axboe@kernel.dk>,
	io-uring@vger.kernel.org
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	fuse-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] io_uring: defer request file release in completion flush
Date: Thu, 24 Dec 2026 01:02:00 +0800
Message-ID: <20261223170200.76021-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

__io_submit_flush_completions() holds ctx->uring_lock and calls
io_req_put_file(req, true), which can invoke __fput_sync() and block in
a file's ->release while still holding uring_lock.  For FUSE with
writeback cache, fuse_release() waits for writeback and the FUSE daemon
needs uring_lock to process the ring, creating an ABBA deadlock.

Use deferred fput in the completion flush loop so ->release runs after
uring_lock is dropped.  Task work still runs before returning to
userspace.

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 io_uring/io_uring.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index e04c869..43e2353 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1249,16 +1249,20 @@ void __io_submit_flush_completions(struct io_ring_ctx *ctx)
 	bool drain_done = false;
 
 	/*
-	 * Drop the files before the CQEs are posted, so they're released by
-	 * the time the completions are visible. Not for requests that are
-	 * requeued or still referenced, those aren't freed below.
+	 * Drop the request file references before posting CQEs, but use
+	 * deferred fput here: this runs with uring_lock held and a
+	 * synchronous __fput_sync can block in ->release (e.g. FUSE
+	 * writeback) while the FUSE daemon needs uring_lock to make
+	 * progress.  fput() task work runs before returning to userspace.
+	 * Not for requests that are requeued or still referenced, those
+	 * aren't freed below.
 	 */
 	__wq_list_for_each(node, &state->compl_reqs) {
 		struct io_kiocb *req = container_of(node, struct io_kiocb,
 					    comp_list);
 
 		if (!io_req_shared(req))
-			io_req_put_file(req, true);
+			io_req_put_file(req, false);
 	}
 
 	__io_cq_lock(ctx);
-- 
2.50.1 (Apple Git-155)

