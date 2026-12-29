Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528208;
	b=QWy/DW58KAaX6iPwBmsNSmqA8IBWspkxFFxRzlOSW1anNYeI8ZYGwL3FkgIstHRlp/8J
	 xtELTgyrBo/bGgmABe4bOunhv6gDQ6I93za/GFBXJEOkOxWhrptEOHPQ54PRSfcVPcSFa
	 691//EqkKDArCoV8V8xX7F6jdkgTNXIoX6I4UkQXk3wJ6FiGiedGnDkFIuplRuyiIW9w1
	 2FiB+fqmoXHCatnn032q7DHnJzU5zL4p7sAHGjySJKNWQmdU/KYOMCU5ADU5p/xsXFw++
	 8FO1Pkvdi2pd0qSY4nA+heEWCwUYY+xMUSMeEIWqisdsuiabEKS8yB9lo3eboQOfX4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528208;
	h=DMARC-Filter:DKIM-Signature:From:Date:X-Lms-Return-Path:Subject:
	 Content-Transfer-Encoding:Cc:Message-Id:X-Mailer:X-Original-From:To:
	 Mime-Version:Content-Type;
	bh=VKzZvxlcSDdncWNFAfTIq6NlFgVNwUB6PILLktb8Mpo=;
	b=AOjOjwGhGUrwn1zBO+gRRp7ngj20Q9OGV72OQXN5D4plnHi4570gS48W/s0r0BMG7FZ2
	 124muAv+HUNSs+iiQdWnqs6mfCi5VKRJsdAgfMcSAqWX7sIDBefBzQi3nvR/ySJJkdzam
	 QN2JQyBzOJqX2IUiP6TXfXB1seBfGFtRj7Q0pXhTAeZFtlyzu48V64+QzsaC+/44u0nD1
	 UpAN3u7xT69HAAKNh3/HQlV+FW1ThmGQI2oJXrnxS3VrR+pVI49ZvmiqReFYqihd32xz+
	 BM6KLIoVoMcnkKCFTjyFLu7qw0swah/jifF+GKn3oEb9r19RnwCsr4gobC8aEv0Yw3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=clKlJGOk;
	arc=none smtp.remote-ip=209.127.231.114
Received: from va-2-114.ptr.blmpb.com (va-2-114.ptr.blmpb.com [209.127.231.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3122606A682
	for <fuse-devel@lists.linux.dev>; Tue, 29 Dec 2026 07:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3122606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=clKlJGOk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798528202; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=VKzZvxlcSDdncWNFAfTIq6NlFgVNwUB6PILLktb8Mpo=;
 b=clKlJGOk5kyRT3eBXvXUfqIvFdF6wNsXxm0YJbp5H6AiCkcDLWMAlvKomFTJ8u2gwI9Ebz
 lwJpX7bveCDvSKKB6UxExbKgg0aU7fQxxbTQwAXoDlK9Duy2ZdqjkkCmYqmM36xHNgQt0u
 Y92YfprtMCshTQXy+bUsErJr/8sDB1g+lOhY3oSZqrqdOS6P5SvPQ6+xV0bmeQSkzIDoaF
 PFxDUXzmwnHQcDgs4dNayK/ACBidWL4U5Sy0WWXY94LJ+LASkssaxXsWS6OcHJQbI72eur
 fuNcF2TktqeOotec7Nrdtz5xwa3vAEoIoxRn2We7n4Gouibfo7GZDjB1022pHw==
From: "Jia Zhu" <zhujia.zj@bytedance.com>
Date: Tue, 29 Dec 2026 15:09:56 +0800
X-Lms-Return-Path: <lba+26b335cc8+7cf253+lists.linux.dev+zhujia.zj@bytedance.com>
Subject: [PATCH] fuse: use FOLL_PIN in fuse_copy_fill()
Content-Transfer-Encoding: 7bit
Cc: <fuse-devel@lists.linux.dev>, <linux-fsdevel@vger.kernel.org>, 
	<linux-mm@kvack.org>, "David Hildenbrand" <david@kernel.org>, 
	<linux-kernel@vger.kernel.org>, "Jia Zhu" <zhujia.zj@bytedance.com>, 
	<stable@vger.kernel.org>
Message-Id: <20261229070957.34283-1-zhujia.zj@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
To: "Miklos Szeredi" <miklos@szeredi.hu>
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8

In production with lxcfs, containers occasionally hang in D state on
exit (request_wait_answer(), waiting > 0 with idle lxcfs workers) or
lxcfs crashes with SIGSEGV.

fuse_copy_fill() fetches userspace pages via iov_iter_get_pages2()
without FOLL_PIN, racing with fork() (e.g. lxcfs scm_init_pid()):

  T1 (read /dev/fuse)     T2 (fork)               T3 (same heap page)
  iov_iter_get_pages2()
    -> P_old
                          copy_present_pte()
                            wrprotects P_old
                                                  writes -> do_wp_page()
                                                    CoW P_old -> P_new
                                                    (copies stale req)
  fuse_copy_do() -> P_old
  returns, sees stale req in P_new (-ENOENT / SIGSEGV)

The new request stays queued in fpq->processing and is never delivered.

Use iov_iter_extract_pages() to pin user pages with FOLL_PIN, matching
commit 738adade96b2 ("fuse: Fix missing FOLL_PIN for direct-io").

Fixes: 334f485df85a ("[PATCH] FUSE - device functions")
Cc: stable@vger.kernel.org
Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
---
 fs/fuse/dev.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/fuse/dev.c b/fs/fuse/dev.c
index e6a9aab17b2df..b4cde7632013f 100644
--- a/fs/fuse/dev.c
+++ b/fs/fuse/dev.c
@@ -1014,7 +1014,8 @@ void fuse_copy_finish(struct fuse_copy_state *cs)
 			flush_dcache_page(cs->pg);
 			set_page_dirty_lock(cs->pg);
 		}
-		put_page(cs->pg);
+		if (iov_iter_extract_will_pin(cs->iter))
+			unpin_user_page(cs->pg);
 	}
 	cs->pg = NULL;
 }
@@ -1068,8 +1069,11 @@ static int fuse_copy_fill(struct fuse_copy_state *cs)
 			cs->nr_segs++;
 		}
 	} else {
+		struct page **pages = &page;
 		size_t off;
-		err = iov_iter_get_pages2(cs->iter, &page, PAGE_SIZE, 1, &off);
+
+		err = iov_iter_extract_pages(cs->iter, &pages, PAGE_SIZE, 1, 0,
+					     &off);
 		if (err < 0)
 			return err;
 		if (!err)
-- 
2.39.5 (Apple Git-154)
