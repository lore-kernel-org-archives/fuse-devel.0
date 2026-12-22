Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955330;
	b=Yxa6DM4vy/us/pL5IMdhncRf0E4JI/XNwKO6v8dkcUpNcSyPwETAvlIR/h9xXU9XFO90
	 jbUxhsTHIhHLooXj1NUtjYb6lMGTCLj1kfPPgJULXYlkeSOn49/1HmL54NnQxnZ2tqEPa
	 sJ2ylMJintLKP8Fqny2TvKRVC3PEOesRRhAcinv5dN4xy0sFhVM2Nif/MR8cyU0Mjru/k
	 iJ+Le5RSQR01VcoOiR+ABycYGTNpmIiDep0Umpa4CYqFVcJLnLksmeF7K8qSJQ7j8OTpP
	 M7hF6xpG0AGrb3P/AdkwIcszaqtlPVjvEEkGfFSkGjL6bCkfaUzVrhU0uFqcFqh/tnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6oSFC14z0LVoXOEvgbfPmZeBintHHS6sm6IYq89EzZc=;
	b=I/0XwAoFY4JNfYcr1cQE2trn1doRg97cDpiFbUEpqv/b5K0iwciRdgYhQK8bTMmutJdy
	 bS3FfRXGRVfQzpgmDzjZvGAJXL/DPwdkhIUrgfhZAY1NW6z+sF+5jI1xVT75ZeumIo+Kv
	 o0UJkkyQJDsFN+IGZ27PKsCxGkxue3uJUst7dNAA+OlsnoUbSXKF++i9U9g83d+cSt69k
	 bl+4viQK1x0x9TdgSanda7S5aoTPbMBzki3u8uWYnzXmJ/h/wXBnzkV7krCZr2gVk74LG
	 9kYAb6SGSp8ZAzlvb22d/x3jha/c1waMdWVWOSQml5BfBl7KFJiIjMMK4HvUPs1+MNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ets+8PNE;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 494AF606A333
	for <fuse-devel@lists.linux.dev>; Tue, 22 Dec 2026 16:02:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 494AF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ets+8PNE
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso230583f8f.1
        for <fuse-devel@lists.linux.dev>; Tue, 22 Dec 2026 08:02:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955329; x=1798560129; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6oSFC14z0LVoXOEvgbfPmZeBintHHS6sm6IYq89EzZc=;
        b=Ets+8PNELoFqCWsyDXmelYzJiqOVC5dxbSO5c+0rKH7XCVW9Gfw4fqo8LNMqhpvJ5Q
         1rRb9RGaLJghAPVzIgP6FjXTClMBK87N9Vuziu8/N4ECwRkabfOKWzAuXD2hhtUXMDb4
         uWcnbUjTOFerbi0EOFn9yuGfrL9BM+6zYkjtQX9y6qBz+z4JZnkOSHZ9S+rvOR/i4ryg
         CgBpLG9dzlTwty04Mll6wWGx3UeLO9mPiNzo0qnJ+JauAgWOQuXeYnzuFO7O2eHc7UQi
         8dceApX2L8TQH03jxoR//8uLYADxsR0ZPfqudK9Aqz3G/wPUPLuaKexZ0H1KdrVoXzyE
         Q0/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955329; x=1798560129;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6oSFC14z0LVoXOEvgbfPmZeBintHHS6sm6IYq89EzZc=;
        b=OHX0GJWfbXjbRV755uX8BzP9k0Mw3FYIPDo6B6xkx/fl6mHLxvBiWyr29Dc+WVZvfC
         6DMdmtY0QN0vqCvxfkf3jXmTtY5LF+Dwp9ZG+GCU8JLUc00cMbHxv4j3MeHVFQtZLflg
         NTU+8hISbEoyngpiYGjHIlNMMyGwidyIc5lvQlV0Pmgt/s+730P+LwmmIr3fgxwEhIUL
         FIuQiO49fvsZwIW478akvbmwXo9nE54LyYy+WMmNXk6+Piva6iy0WKFu0P4FF3yQstdm
         72zb8ucqznOoKmb77gtrZXtuIWHNcezYCcoO/twkkQ6w9nGeM8+FtfrxUtS3Imk+b0oP
         LOyg==
X-Gm-Message-State: AB4q+uHxdvwQZP4suGpkv8v4b7GSTiaQJXzxUanvXrSQRBS6IWB4+fs6
	Gedb0Ka8iSErwadGWoZmfGDMgIfVPq32YU9QOpwkh/STMojMyO65nfzd
X-Gm-Gg: AZFdTZe6YDGSB/CVfsuZDtx3F1iZB39n2PO9xFCzKTjwME8FJHZKo4k7WEnVNLhFLyC
	5duI0qaFyBzT1ccRYJMUCPvokAzsqszJzkpld/ZjDTwliZsL/hfxoor2eI8cQzSYMVRyGAOaIE7
	AL6bUP16WA1Ar8fy8cRkMpTYNhdt4AboV32ldyR8100gjmp3zuY/JX7gbU5E8d1gg0+LDJ95tkc
	GTncOfAa65yPeAT5d1+neP4YhPIKZ1ybtQQyJubdBv7ImIv+c6fp7cbXYPfE5QTxE9tvXqhvVyN
	Da0JpxenWw3GMJCSsF/MiFvMYT3D2WXeIZk84O/7RXy2+ZUt2IKrCO+KZLT7ugaK+8v+RCsP4Bs
	SmXbLDrNIIH0HrckyxXDOdGBkJ+5j9lwVZ1Y2cG2wHhrciPcLrozWR+ZwJxcNxYw0GM8/ChkNZG
	TitfjhQ9jHAnGGSLFulXqEOB3ezQEsQNzPhKOa5q3ZYa2Nbd13yc7RXwSkiNSGBRXOuO80KOqZI
	KU+fqOGR5RVIu9BVRMFGHmYfM3oAdWlq86FyVjxca3Q2Y0ph0uRuVVB8A4mvvFCQALR7GpEx0Hp
	VSU4oooO1e3CNJYEksUU0kL+aGxKs4TP9IvXcvpiQksogFGwWfmt8XtCogMTmlp6A6oTHYrez5f
	n9B+i6IpeLInhDRmFJsHRY/Bhq6/nYVjeNjGcVi0J/m+cPou+og6TiA==
X-Received: by 2002:a05:6000:45ca:b0:4a4:c39a:1d51 with SMTP id ffacd0b85a97d-4effe8b8f17mr3639573f8f.44.1797955328419;
        Tue, 22 Dec 2026 08:02:08 -0800 (PST)
Received: from lorenzcoder.home (217-149-165-214.nat.highway.telekom.at. [217.149.165.214])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee141a31dsm24994878f8f.29.2026.12.22.08.02.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:02:07 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>,
	Shuah Khan <shuah@kernel.org>
Cc: fuse-devel@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	Lorenz Barta <lorenz.b.barta@gmail.com>
Subject: [PATCH] selftests/filesystems/fuse: fix potential memory leak on realloc() failure
Date: Tue, 22 Dec 2026 17:01:54 +0100
Message-ID: <20261222160154.66330-1-lorenz.b.barta@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Assign the return value of realloc() to a temporary pointer first

in test_write() and test_truncate(). If realloc() fails, free the

existing content buffer and reset content_size before returning

-ENOMEM instead of leaking the original allocation.

Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
---
 .../selftests/filesystems/fuse/fuse_mnt.c     | 27 +++++++++++++++----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/filesystems/fuse/fuse_mnt.c b/tools/testing/selftests/filesystems/fuse/fuse_mnt.c
index 5d335fa5cf..52ce933d54 100644
--- a/tools/testing/selftests/filesystems/fuse/fuse_mnt.c
+++ b/tools/testing/selftests/filesystems/fuse/fuse_mnt.c
@@ -87,6 +87,7 @@ static int test_write(const char *path, const char *buf, size_t size,
 		      off_t offset, struct fuse_file_info *fi)
 {
 	size_t new_size;
+	char *tmp;
 
 	if (strcmp(path, test_path) != 0)
 		return -ENOENT;
@@ -96,10 +97,17 @@ static int test_write(const char *path, const char *buf, size_t size,
 
 	new_size = MAX(offset + size, content_size);
 
-	if (new_size > content_size)
-		content = realloc(content, new_size);
-
-	content_size = new_size;
+	if (new_size > content_size) {
+		tmp = realloc(content, new_size);
+		if (!tmp) {
+			free(content);
+			content = NULL;
+			content_size = 0;
+			return -ENOMEM;
+		}
+		content = tmp;
+		content_size = new_size;
+}
 
 	if (!content)
 		return -ENOMEM;
@@ -112,6 +120,8 @@ static int test_write(const char *path, const char *buf, size_t size,
 static int test_truncate(const char *path, off_t size,
 			 struct fuse_file_info *fi)
 {
+	char *tmp;
+
 	if (strcmp(path, test_path) != 0)
 		return -ENOENT;
 
@@ -122,8 +132,15 @@ static int test_truncate(const char *path, off_t size,
 		return 0;
 	}
 
-	content = realloc(content, size);
+	tmp = realloc(content, size);
 
+	if (!tmp) {
+		free(content);
+		content = NULL;
+		content_size = 0;
+		return -ENOMEM;
+	}
+	content = tmp;
 	if (!content)
 		return -ENOMEM;
 
-- 
2.53.0

