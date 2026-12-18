Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597608;
	b=rH8N0Fs03VcJNyjuXLYUP02ciDBkjogRYvzy+KeWMiLfTP6BkIHYZxBOlS17DsSFJY7f
	 34d7a75lsmO578h/CKoW1cM/61SGxCcqHmxWKfCZU6yLloFfJ/O9JwcABd2Km8u4w1ZQy
	 yKF+v5b0xypNpU6wgebzRuMFc409AZNKGZg6yGFzXq7SzHt+NRYKYWHYiNdxv/5byS/S+
	 5Tz3Np+BPBQWJFuPu7t6Oh3fjNKkqjtO8xSkvykDe7QuhhuXZ1LYn1f9yTS0kCPxn4w64
	 rss29mDyGYG/gubFlxN1wCVVdAb4Mq5jBt5opY/teiW7JdNHjNobOntgZYHS3Rx+wwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597608;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=QOS896gHTRMfmXxG7ohTIXlF9bG5s5SVRlsSa9wFG4U=;
	b=lDqCgEUOFqLy6tQUbPu1xyWUZ+hTY+3y61LCYtjQbQNQJMsKmQAVodSUOQ+5YDR1SG/r
	 qhZwr1jeXmlvUKQTacCgQWhUyY0P6bEV+Z0FFVSPx3G9aWwme3Gd+5hVAdw/BDxpM6nQp
	 zkG5r8xRSlTzR57CVr+o+oSp1rgUPOhWv3NXICvIlEX4q/mpCC9/x8kYhLn1aJuHiNlws
	 bofb0y4VewlvQ6y6tFjHjPRu/ICHI6c1APtzGFVHFIEiU6PiDdOzHFPftOfdIXZ07lVx9
	 9Q0ZrtbdupTgaFi+XBM3MhslBpeyby54WAKL4WutoLuLvhRs+i/hOFHwZzDYE27EQ6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gcbK3BkV;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 312B5606A692
	for <fuse-devel@lists.linux.dev>; Fri, 18 Dec 2026 12:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 312B5606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gcbK3BkV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797597607;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QOS896gHTRMfmXxG7ohTIXlF9bG5s5SVRlsSa9wFG4U=;
	b=gcbK3BkVjbTyZMZfna/qWqnmp5oU25qQiP64r5ZgUlSeLRG23hX6RnDPFH4XYH6Kvrzqhv
	8+fdlT5p1iNvCvHfdX+a04CzddNi8yi2QIrIpOSA5gT7rBfAXa0+hmji+CAwsRyiOolkXy
	Q/9EAkzqXXnWxxHLvLYMAouaWeopEok=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-596-khfW8voQO1GVhONtPfq1iA-1; Fri, 18 Dec 2026 12:40:05 +0000
X-MC-Unique: khfW8voQO1GVhONtPfq1iA-1
X-Mimecast-MFC-AGG-ID: khfW8voQO1GVhONtPfq1iA_1797597604
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4deca7972c7so1793350f8f.1
        for <fuse-devel@lists.linux.dev>; Fri, 18 Dec 2026 04:40:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597604; x=1798202404;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QOS896gHTRMfmXxG7ohTIXlF9bG5s5SVRlsSa9wFG4U=;
        b=N4c0TQGi9NgSuDpfuLnMB2mcFkWuG1OjYs4F0JF6pmb/nk4A2TW0y0CrfPiWtmT3NV
         StbZEyY4u2DfQyGiVqCIjp+OcDycEltWJvILOq0dRjYfJQym0GGbJvylZrkWQkJcEDyi
         QkJkzV9DGljakaAA2J2VjZX6Q/N8dp5jI+LAzMNXnyw91VGlKVkI6wrohmg/Tfd+ntfL
         5wojihV8hAOFOXWSqvspms793NHM08UCZ4mjdpl0WAEz7r/tqqAsuELuIPu3aESRd0cA
         AYjgpV1AbemHv7olzpSmzNYCT+rx0kDlQwgzlSJTPbZFxIqIPVAr4cabFjtO5dS8HZ3A
         RzyQ==
X-Gm-Message-State: AB4q+uEW2y5R2fxEpT7E3TJ9cDPmEf4XvG2JNHr18INKPyN8oqexDZuV
	ktV5YqfjzIviHDZxHN0vT8ZiQ91NPFi/xAqzwAG2L4/6mvWRhCgFZp2s/7TBWz8dzzWF9HqEpOD
	kngDVogQqMEqcHl47Mvq7+9/IrrkFjCDi5MXWh9pg3SmGqn693Huw9n8IrfN4tgEhXa7IadhDvS
	Fc5Xj9TdTU24PD4ogJM5TN3YWZKTlAopaiBvBbCKPwdlIsK+M=
X-Gm-Gg: AZFdTZdE/cudiHzF7psG70W88hI6v8VHdC+NhytCm4yxXbi0EQ1J1rLvgGEA3/CYGnz
	r95ut24jnn+AYdSg+fKETqvKiHBkqGgZylxlyDxwI0bRTRzXqvxg3oik4btvOSSvfnmB8Ygea6i
	+4rqa+n2NxJY0QcC14c93LAJg/yDjLmHRVM0JNEltGjtKwgyg1ez1pqhl3QG/6ZHOomQJDEGzkD
	hpDA3N9iU+5K5KGoZl9Flm8KR4Nj4WcrncPy97ZuzBPTTDVPYzbptdIdwb0T2ndbwxzqhExaqSd
	pUAVbQLwUgJJUFXyzEcAY3nvBwBgwQgb/F7gmW3Ox2d7mWfNSMto37roJJ0fwuVKl46KU2qPguy
	BQwPrgYD26XlXe/oGxMVfdcdY1c9GZmIcsoVRH3DYWCyl+8Uhfrmx7d5lMM6A5eKMVmlZFRjTrJ
	LPpvXsp4PY3diJP3W0295i17g2g0hpwB/b+den4lZ21E1qSw==
X-Received: by 2002:a5d:5d0a:0:b0:4ec:c9bb:3842 with SMTP id ffacd0b85a97d-4ed71b4aa41mr3032599f8f.48.1797597604423;
        Fri, 18 Dec 2026 04:40:04 -0800 (PST)
X-Received: by 2002:a5d:5d0a:0:b0:4ec:c9bb:3842 with SMTP id ffacd0b85a97d-4ed71b4aa41mr3032542f8f.48.1797597603885;
        Fri, 18 Dec 2026 04:40:03 -0800 (PST)
Received: from mszeredi-thinkpadt14gen6.redhat.corp (84-236-2-109.pool.digikabel.hu. [84.236.2.109])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eca70db00bsm9169217f8f.1.2026.12.18.04.40.03
        for <fuse-devel@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:40:03 -0800 (PST)
From: Miklos Szeredi <mszeredi@redhat.com>
To: fuse-devel@lists.linux.dev
Subject: [PATCH 8/8] MAINTAINERS: add fs/fuse/dax.c to VIRTIO FILE SYSTEM
Date: Fri, 18 Dec 2026 13:39:55 +0100
Message-ID: <20261218123956.502621-8-mszeredi@redhat.com>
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
X-Mimecast-MFC-PROC-ID: 6i33UbCmnPlzrex5ZTTn4jx7CxyBZJKvqYw2n7l1Q7k_1797597604
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

fs/fuse/dax.c implements Virtiofs DAX (VDAX); this feature is virtiofs only
which is codified in the VIRTIO_FS -> FUSE_VDAX -> dax.o dependencies.

Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 38fdab4554c6..322b7ec0a442 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -29684,6 +29684,7 @@ L:	linux-fsdevel@vger.kernel.org
 S:	Supported
 W:	https://virtio-fs.gitlab.io/
 F:	Documentation/filesystems/virtiofs.rst
+F:	fs/fuse/dax.c
 F:	fs/fuse/virtio_fs.c
 F:	include/uapi/linux/virtio_fs.h
 
-- 
2.56.1

