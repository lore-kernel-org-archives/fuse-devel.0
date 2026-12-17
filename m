Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550865;
	b=4FZH7azjLde7ExVjtMD3XdETtTC1X2bQz8Y8r8K922Vbe8srGhJWsNzbNedyi4a5Sdxj
	 2DLWCGpwArwcNaoxQOlGEhAKUy1Gi+Z6Im2ABv8G9rCKq8LhLemBxqNNfwDhViPvLntce
	 Kj79HApr8PJwjJ91oIek+dbRu3X/5FDquDv7VlWj4HC6r8CveAIh2BYhnUdBzpj5UVKbm
	 blFNd26L6V1+F6W3bH2hfIzdDmTbCvBO0YHmGcoOU3Tz64ox+jJcqjFqDKi1dpvaRbEIH
	 nFRxz9qBViSKa2vnD6DYtO+FaiHU89QuTVzEkSa1e1pEh05BI7OBs06+BTCzshrP93w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RmraRFsORPqBZdVGy6qOLVKBJCMkB+cX244nyrHTdtA=;
	b=oniFFYAnaoQtH43TE5VqKAgVaNf2HRtVkkz4Wz+pPJWq3X6eiLutqCyj1qqz2v5Hz4P2
	 0QXIDc75aImcqp8XxEneRw2pBXPYfyGt3LUGJEdS7HlG0UWjv0cfGzAptrI/4Ga++XMm6
	 LqDCqa4XTMBUHEMmfHtdgJ9sXa6MJNQRFXqGnJImPF827fpEdDI8L04SUpReYneA/EvfP
	 5KZI9j3hrEX6TQsf3RWx2qQA29rQ7py6h6gNBWlor3tM4w9Zya7TmLBvbM//PIE4G/M/t
	 D+yOiFSSV8DffbeDESWrZIjOdbSz77hrrSqmzCrhOkehiOSF+WYhOi7SDRe0jXqhlvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rQvXrUxK;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB3EC606A32D
	for <fuse-devel@lists.linux.dev>; Thu, 17 Dec 2026 23:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB3EC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rQvXrUxK
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-15ea896ddc8so1673444c88.0
        for <fuse-devel@lists.linux.dev>; Thu, 17 Dec 2026 15:41:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797550864; x=1798155664; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RmraRFsORPqBZdVGy6qOLVKBJCMkB+cX244nyrHTdtA=;
        b=rQvXrUxKWYdZz724jNFRV+hQ3ABNnFPtSKvC8tX/YXqSMeZxNFfHQL7PgtDjY3CQmP
         cds8fjQzmBk1Tz2/PLH3iQKRq/TEO98Rhongr4Bz5jkQdqJosGwG8MulT6ybKvODCkYg
         Ue62y+RSOJKUEMS5fIkhKWseiy0lUF3qju65HTHOLkM8fik6iV1TSogAbBG5/ncVDNhJ
         5O1IyFHsP46Kr/5CxKAs4n/5LZFDc/bZW3wdUmuVJdg5lO/gJHbyObJNo1MGy1vuwdRU
         dXurpsrqoeQVi7AZ5ANAmDXPU07o0U2t6a0FX5R8dkjTsGh5ZMfakYbJAS6EGwm/DX6m
         QG6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550864; x=1798155664;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RmraRFsORPqBZdVGy6qOLVKBJCMkB+cX244nyrHTdtA=;
        b=zVOP6pgmFjHVwy9C/ygKDabsFmn/B3IwDRkAElUCrj6NR8PRgUXDwb91Y06KJU5Ryj
         Ma4GTZovp78KaLoMte6qxNQSwsOg5rCvHzCcVqZLKzaNtmps0kU46VsnU3k7DySHq33i
         tbvfVW/VnhVhRUB44YJbwOIvp1T/wbrm/coudPfd7FrqqEicJ7lhRs1s+oIWHuh3h8kl
         REeft1HegYBWzoVfXUKy3EA7CgxE3PxrrsN5XzrRajs29OWG8e8rEO2bU3aLTX4a0VwW
         PX++9lDFaabiFbdgrI94XF5FYvkWlHosKFFDWp3Yvsp/Q4gsaNXn4l6whrKUQmcUGQBe
         Cg3Q==
X-Gm-Message-State: AB4q+uETyVPMRbtKFaDRQ4Klqa4Rw9ghk08caBLW3JwwqOQC/7XvI4Kw
	RIvXO6SrcAVZWWDvWaFhBokBhrKE87UdAYQSSrQ4CVdjT+GP3960cxiH
X-Gm-Gg: AZFdTZfJN04jZiMw0GeGYe0DKtwgqRTrkyia8iH6T7PpVBU8u+tRhArAiXejKrP9des
	TaYvB4nUtM0mke64cxWDTjSHMZso9euSnevaddcFVPtCjG95J+9N7MyoMLxe0VzGzaqcoof/UAu
	NJ/DTcrUKrpOeH1SaZVV+8t5UBeTR0WqRV/Nus2EzfZzExP3YXG5hpD8oRUxxyz2IOhaIp/dqDV
	W6Lup+RanaFyr7ggKEHuQ/cSgKZlq7aP6GCeul4yTkESi3GHitNdUyIhmCcCn9QsMVmNxn8e2HY
	fpMTvMIlinvcc6UqrjRRxvp+3bADcQ7nIJ9L8qhExRAxlJ109y766ITlpzvWOqW7Qf9ZTT4haFQ
	3YkP3wnMAr5GzcktC1hX6tLzck6+PyknTncWA9fzmyKKg1+C+yFgGizRNM64bsY2tTyIJVkY7Jb
	Hf/T4+ytzpZ7qdk4MqLlZnI06OcikOdcyrZQvKL7d5PsT8Ju+j83aWylMRXuJ6vnwfm6XMy/j7S
	jIDhrqO+h0GSpsB/dCIihpA44OdVDABg+stSOtVCNRJiqbkhnbZUQHk4h9hD0e2ZRYkcA729RZv
	4Z5EJl0TrGvFgpnUqtrB5J/6+ROL5mtAIPynlaZS9J4NVOhHZYb84i7384Vc1ZsfX1laLUUSg8L
	hTusDIR6PyQ32Rzr7PaAYWzEOMqZ9
X-Received: by 2002:a05:7300:a145:b0:387:4c40:b7a0 with SMTP id 5a478bee46e88-38a725b3710mr4172747eec.14.1797550863719;
        Thu, 17 Dec 2026 15:41:03 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a77fadeffsm5002586eec.29.2026.12.17.15.41.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 15:41:03 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Bernd Schubert <bernd@bsbernd.com>,
	Joanne Koong <joannelkoong@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Cc: fuse-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Luis Henriques <luis@igalia.com>,
	Pavel Begunkov <asml.silence@gmail.com>
Subject: [PATCH 1/2] fuse-uring: reject interrupt-bit replies to COMMIT_AND_FETCH
Date: Fri, 18 Dec 2026 07:40:48 +0800
Message-Id: <20261217234049.29580-2-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
In-Reply-To: <20261217234049.29580-1-fanjingbo1@gmail.com>
References: <20261217234049.29580-1-fanjingbo1@gmail.com>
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

fuse_uring_commit_fetch() looks up the request by commit_id before
fuse_uring_commit() calls fuse_uring_out_header_has_err() on the
userspace-supplied struct fuse_out_header. For a reply with
oh->error == 0, fuse_uring_out_header_has_err() strips FUSE_INT_REQ_BIT
from oh->unique before comparing against req->in.h.unique, allowing an
otherwise matching ID with bit 0 set to hit
WARN_ON_ONCE(oh->unique & FUSE_INT_REQ_BIT) and still return 0. On a
connection with negotiated, active FUSE-over-io-uring, this lets the
daemon trigger a kernel warning (crashing hosts configured with
panic_on_warn=1) and have the malformed reply accepted if the output
payload is valid. For a nonzero reply ID, a valid negative error such as
-EAGAIN bypasses the comparison with req->in.h.unique and the
interrupt-bit warning, completing the request with the supplied error.

FUSE_IO_URING_CMD_COMMIT_AND_FETCH does not support interrupt replies.
Reject replies with FUSE_INT_REQ_BIT set before processing oh->error
with pr_warn_once() and return -EINVAL, remove the WARN_ON_ONCE(), and
compare oh->unique directly against req->in.h.unique. This completes the
selected FUSE request with -EINVAL while COMMIT_AND_FETCH continues
fetching the next request as usual. Also clean up two stale comments
that implied fuse_uring_out_header_has_err() stored req->out.h.error
directly (fuse_uring_req_end() does).

Fixes: c090c8abae4b ("fuse: Add io-uring sqe commit and fetch support")
Cc: stable@vger.kernel.org # needs adaptation for 6.18.y
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
 fs/fuse/dev_uring.c | 23 +++++++++--------------
 1 file changed, 9 insertions(+), 14 deletions(-)

diff --git a/fs/fuse/dev_uring.c b/fs/fuse/dev_uring.c
index 460776cd6..c3a0e9dc2 100644
--- a/fs/fuse/dev_uring.c
+++ b/fs/fuse/dev_uring.c
@@ -615,7 +615,7 @@ static void fuse_uring_prepare_cancel(struct io_uring_cmd *cmd, int issue_flags,
 }
 
 /*
- * Checks for errors and stores it into the request
+ * Checks for errors in the out header
  */
 static int fuse_uring_out_header_has_err(struct fuse_out_header *oh,
 					 struct fuse_req *req)
@@ -629,6 +629,11 @@ static int fuse_uring_out_header_has_err(struct fuse_out_header *oh,
 		goto err;
 	}
 
+	if (oh->unique & FUSE_INT_REQ_BIT) {
+		pr_warn_once("interrupt reply through fuse-io-uring not supported\n");
+		goto err;
+	}
+
 	if (oh->error <= -ERESTARTSYS || oh->error > 0)
 		goto err;
 
@@ -638,20 +643,12 @@ static int fuse_uring_out_header_has_err(struct fuse_out_header *oh,
 	}
 
 	err = -ENOENT;
-	if ((oh->unique & ~FUSE_INT_REQ_BIT) != req->in.h.unique) {
+	if (oh->unique != req->in.h.unique) {
 		pr_warn_ratelimited("unique mismatch, expected: %llu got %llu\n",
-				    req->in.h.unique,
-				    oh->unique & ~FUSE_INT_REQ_BIT);
+				    req->in.h.unique, oh->unique);
 		goto err;
 	}
 
-	/*
-	 * Is it an interrupt reply ID?
-	 * XXX: Not supported through fuse-io-uring yet, it should not even
-	 *      find the request - should not happen.
-	 */
-	WARN_ON_ONCE(oh->unique & FUSE_INT_REQ_BIT);
-
 	err = 0;
 err:
 	return err;
@@ -1168,10 +1165,8 @@ static void fuse_uring_commit(struct fuse_ring_ent *ent, struct fuse_req *req,
 	req->out.h = out_header;
 
 	err = fuse_uring_out_header_has_err(&req->out.h, req);
-	if (err) {
-		/* req->out.h.error already set */
+	if (err)
 		goto out;
-	}
 
 	err = fuse_uring_copy_from_ring(req, ent, issue_flags);
 out:
-- 
2.53.0

