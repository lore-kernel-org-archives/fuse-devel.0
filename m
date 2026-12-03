Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320504;
	b=K9J1aiOxhHyeMgp9kCczbVOAZWyGnS+gOXi35m8uaFbtQwQciZ8VruRl2BrHE8EM+FIR
	 Uge76YxsyGvSUr3LMkAu4caKCI0ZRN+aoRbzCoXHC1EsX0YswDO2Q0WasXe+/RKMqHx81
	 pOrw5T5cvqqVxXBle2WKFykF8Ypjlo44kkDIgmd3ChVpDE427mDi6W1rgiVQLoK3agu3t
	 mq/qjHMJOj8fN86LyS1Le0xa6t9Loxd9LZi2ioqXlVl00jptcizbhF7wHNKJnLiktep94
	 8EuoLMKS9i2SD6IHFNOJUMuuwYb0f7uqfMTmPqWUnE06giStNctbWfJ5eek0BQ3PIaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uw4ZcTsYhhutPqZ9dofdhAUmVzrPvY63dVnZAUQ/GN0=;
	b=S9rXaC7tXOGfUMqp9Oy+eU7ksvJ3V/zyZ2TXT/kjXaqgBuWl+PsFvL0fPR7TMqJKyWhB
	 wiwyyo3w6XeHuhqMA804mokHEroHO4dNBnnPSG+LP3FWySpdkhhLhQTViKO/DoYpfczkU
	 aWLpRSvw3iY2GvzpYJcBtdMY4RVM+WHt0szM1HvY6cIOEb1vTjimuFaCG+OJ9LhSbCPtu
	 2fzGK6QTd1MMSPGJOSb0jqCjeBM+kz8aybrhqQr9rTiRZJoCU1jUXjYgYJsqCCJ+HfSc3
	 1COeCAhu9fME8RsS4/Zvl1nEzWv0LdeOStJhBB5TFaGFdiegc1zxZ5qEjG4dI4WJbrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wWLbX4bU;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B954C606A32F
	for <fuse-devel@lists.linux.dev>; Thu,  3 Dec 2026 17:55:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B954C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wWLbX4bU
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c516a192844so21551066b.1
        for <fuse-devel@lists.linux.dev>; Thu, 03 Dec 2026 09:55:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796320502; x=1796925302; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uw4ZcTsYhhutPqZ9dofdhAUmVzrPvY63dVnZAUQ/GN0=;
        b=wWLbX4bUWHFs9cVC7Fu0RiaFJZG9FHaHMj3i4PrH94pDJryZ+bkn4fTbRGZ2kEgnUR
         HcA4FJxXPLXsKLblWfaS14YyUlfYbbIDKI1U0PsfEzMo4TDFj59ry2i6AKquTreCIDqD
         nRJmapjQi/w9Cv/8PTFxAaJhgnv/Bj/VtcYM0WvW5sRJHYZ1GTz4tVk6VMYv/jBvmJy0
         U/68ltvWq/ffHbu0FnOt2jvXt4L+qpwmXIFVFryLx2rFrfe/57Hy88sjPSFzvDw0sAE1
         O9RMXqiC+bnvBBwiECZcEzvrLFaTIqtqvdvjgj3MhQzlVEIoHfmeIoTTkxDNiPzs7kiZ
         wXcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796320502; x=1796925302;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uw4ZcTsYhhutPqZ9dofdhAUmVzrPvY63dVnZAUQ/GN0=;
        b=sToINV7h+leKrUfyUkm5tBxTKQysVLrLrFWq9HX3RTvXfaD1ThZbjtT2wfKheEGeKF
         x8y3VjtQEDwmEuRhGUn08rGE5mfkWxKHTyQDRA0ifeCPn8FZ/LvdfQ8ejEPDDmBQZdIn
         Vt0zO3QR6SZeqtjhcpYJhTwrWk8eXqBAyr/J7ZRBQvjnbsrMqSu7Yc9NGv7m+hrdRYyd
         MaLHDrH3SpvWRtRXUAO6ShnFBD95vDtTOiwJmG19G0CUS8Mmmy+KOVBtN9Ts+6Vcp151
         Iq29TnjFcNAOlLgjXX9tvJqHgZk13prVy7cinXSIXLmGiLjXZ2FoyeSRncjgiN4UUt5y
         lbkg==
X-Forwarded-Encrypted: i=1; AL+hErHtuLTvnxwbSwXef/idH75SDQhLHcuAfxCww4C1zoDpNJiIqbEZyQf8ryaAyTzpiBneTkRz7DWfxzIm@lists.linux.dev
X-Gm-Message-State: APuU4Z81GUvothg3VI7fgYejpp46mOTdy+e7YYVE0bNkkwiBLQutzZ6z
	Su7d0VfzJaQQEAvL8Al4UsXpjH4HORffGY6HbZYAydJhHirnKosk+vXG
X-Gm-Gg: AZFdTZdzbpZFJ3XkVdn3g/LV1hVaO3JcTuBODERLJQXoyaYGA11HHXs96px1hTeySwR
	+hQ098d9nhelgtnKyLECG+eADEWl4XhURX08gTcBUZXoj4rzrb4ByYr1+HVeplt4MM5/wy6sxQb
	ZSQ5X+6IvXnnypYtgzUFUhZeGr9rnD4LyCZTwwPFL2QF7648cEqYKhvZFmweLRfRRiPKPO5IJ03
	ufrdMV18p7woq488IcbJyxMHRyQAxTdFQTd53pBs5RnvkvCyuxLs9QZcXqQpOCjryPZZhSoecYM
	ywd7gJ62sYx1a35gnk9FnHUXgtGOt7CiO9G/i2srTIjYBOuajlr9t8HR4WQqs01BaHp3tZea3MC
	2W5jNrsrQusDlaAprmO4tRv/ay9gbGdcUcXlzNQ7shNghY1aamUmhDVpIZ9PFxE403eLxTf0aDo
	bLngypjdVsxRLQXWnVvpm7YqAiCDUgpWU7gxG0lRRSoUC1RJlN+XLqUe88HAqtTzADJ/zTD6/ny
	ljksQ+DSD/DNbja6497jn/ptthwWfuON4JV/88gsWXck3h5Bj2iYuvlJBhhfGWsnEdQlHEFtwon
	2ugaCGXtfaCayn+diL4scKqcP05HaNyi1DOPUUz2wR4HKhSI4/fmwng+K0ZotzZsBV7GIhpxqcI
	+TIKfwcEd76g=
X-Received: by 2002:a17:907:3f96:b0:c50:4a70:b7f5 with SMTP id a640c23a62f3a-c51961803f5mr2492376766b.17.1796320501946;
        Thu, 03 Dec 2026 09:55:01 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b42fe31sm7967266b.60.2026.12.03.09.55.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:55:01 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>
Cc: Christian Brauner <brauner@kernel.org>,
	fuse-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	Lorenzo Stoakes <ljs@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Dominik Maier <dmnk@google.com>
Subject: [PATCH] fuse: refuse kernel-internal files as passthrough backing files
Date: Thu,  3 Dec 2026 18:55:00 +0100
Message-ID: <20261203175501.288404-1-amir73il@gmail.com>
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
Content-Transfer-Encoding: 8bit

The fuse server can register a regular file on a filesystem that only the
kernel mounts, such as a memfd, as a backing file. Such files were never
meant to be passthrough backing files, and some come with semantics of
their own, such as memfd seals, which passthrough does not respect.

Refuse files on filesystems mounted with SB_KERNMOUNT, as is done for
files on pseudo filesystems.

A fuse server that wants to keep the data of its backing files in memory
can create them with O_TMPFILE on a tmpfs that it mounts. Such files
cannot be sealed.

Reported-by: Dominik Maier <dmnk@google.com>
Closes: https://lore.kernel.org/linux-fsdevel/20261203020416.3569911-1-dmnk@google.com/
Fixes: 44350256ab94 ("fuse: implement ioctls to manage backing files")
Cc: stable@vger.kernel.org
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
---

Miklos,

FYI, Christian has already queued a similar patch for banning pseudo fs
passthrough files [1].

Note that I intentionally placed the gate outside the S_IFMT switch
to future-proof non-regular passthrough file types.

Thanks,
Amir.

[1] https://lore.kernel.org/linux-fsdevel/20261110-work-loop-pseudo-v1-38-4c998976c6c7@kernel.org/

 fs/fuse/backing.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/fuse/backing.c b/fs/fuse/backing.c
index 4e4fb810ddaa8..287a4b6e18526 100644
--- a/fs/fuse/backing.c
+++ b/fs/fuse/backing.c
@@ -138,6 +138,9 @@ static int fuse_backing_open_file(struct fuse_conn *fc, struct fuse_backing *fb,
 	struct dax_device *daxdev;
 	int err;
 
+	if (inode->i_sb->s_flags & SB_KERNMOUNT)
+		return -EINVAL;
+
 	switch (inode->i_mode & S_IFMT) {
 	case S_IFREG:
 		/* TODO: relax CAP_SYS_ADMIN once backing files are visible to lsof */
