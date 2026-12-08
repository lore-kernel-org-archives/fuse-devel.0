Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748085;
	b=IUHF13NCAx/eUOjJ6Gysme3v1HOId1UG3kuWjT2T8EL4gkBt9xScuBuQLQt4vibU+h59
	 XOr+U+79O33XbXawnC3JUbXBZCa+c8EzILyzh10pfgBISAROQxQjlWczuX/QsTDU0mMnW
	 Fk2dQtGVtF+76OTOd78iSVgwtCB6ZkzmskUmRI2mO2wkepdxsSQ2xBTchhiOzrpoRdkQ9
	 vZjG9gfMuJctFORPvJvaIeiqssZ4ymBV0QDZSFd63/NCd2SrS3K60klDAl0H3dDN0YsHT
	 S04ZfinyJ/2xOpPtMsnRLHTNu20gwo2fy7177KeLm0pD23DhmfaeUy7/CB4SGYrhlPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748085;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=kMOdsXV7RMR7Pt887AAY2ibbReS/Yy/2qY6e2x4x3B8=;
	b=U5umiNYNN1nvEUBVtmMbd/mUBlPdcf1sW80SGJg2Mme5bS3xWX0bRzCZ+5OThpu63qU4
	 q5WYoIQ/IInc0kWjz6rEGHroGgoCGYqPyu0+UMl+a65p8gjX6NVGpLs9Ca+H3NviCmIIq
	 cvdNQJp+qaDByl3s1f19GMkjeD+1eWK+kYoLB3rPNlNA7YlqItmZ9Tc51F+5nT2SvUmFM
	 slqglgX5NM5TOECOEOYJ3q85hHhUbfQD+PeKpMLOlUI677c6hHpF7SW1ryJL7Y7TjFAdE
	 UfaUQ08bB5Ge3EXkr2ZgQONZ39LuGR17us0VYWLSkk4dz+dyVtQz4YDfn6O5SrFWZPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RjyRwdbE;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9227606A31D
	for <fuse-devel@lists.linux.dev>; Tue,  8 Dec 2026 16:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9227606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RjyRwdbE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796748084;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kMOdsXV7RMR7Pt887AAY2ibbReS/Yy/2qY6e2x4x3B8=;
	b=RjyRwdbE6rZ/hglayoNK5QIviNrSlwKl6tCxNKKl3/0FL62ReMJqg7v9r3QabzgKEyDn3x
	611vkJLehhqIutSNlPSrRwBG8iTbVpzQa9oE72vYWq6c+HCfPlfE8URSsdcQwZtRQaAmpO
	iIQL1WolwGJqsRArgH1h1ZIWsG1eaIg=
X-MC-Rep: binary re single
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-470-sUduSq99Nme2HfFWi7K5Zg-1; Tue, 8 Dec 2026 16:41:21 +0000
X-MC-Unique: sUduSq99Nme2HfFWi7K5Zg-1
X-Mimecast-MFC-AGG-ID: sUduSq99Nme2HfFWi7K5Zg_1796748080
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bb64c99bb8so43358665e9.1
        for <fuse-devel@lists.linux.dev>; Tue, 08 Dec 2026 08:41:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796748080; x=1797352880;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kMOdsXV7RMR7Pt887AAY2ibbReS/Yy/2qY6e2x4x3B8=;
        b=r9nECmkWaUUEeY/0yH4ArNnfgiUFMd1/8RLYcBZUp/gExmDj52sTEKLAa5LCsr0ebd
         +/bu69HNyTtvQ/RgH/o6L2i46uAaFL52DC0XqhFeQZJHP1Dl2a1vAARGI2bxTmUYMKCB
         N5y2gVr2crNOEqO8heXzme7fE+gyPPMza2tBgTnhMTHGRVbZTDJuiqPCceIzBKq4h9lC
         XxGJLyCFT6YLzV5J4BDg3z39epZ6afhiaIfeAm2IOzRzi4lH+vR8QfkZCMRyq5tM/QDn
         r66GoH034pYQpG44Zf6DzDSWNcgZIBL+5MbtGh4CApR2jD4v1g0164gHTcxhv6dq2h9v
         o5Qg==
X-Gm-Message-State: APuU4Z+sc4FCCKkRZzMHs6ykIr4gQWSP7Rfw2dPkpiFs1MAYe+AStDbl
	4L9WmgHfCBvqT0fdrEWfxG8kyVarrj5SoNebY7zarsWpSj/PlE7oawe0FSTnx7NbEMFIvf2/Xrb
	7sdURkyw0YZ2J2vFSMikfkRGUjyJUeHoRLLFSg6VDph6G3YBjRuzsoui6u6JpB7mDtmdOGTXswt
	uKlyWsWAyGAUZBDRXOVM7Vol/vjSQB+7bi1V0PRzuPmTpC3Xc=
X-Gm-Gg: AZFdTZciIKuQCdsKzA8HmImBmWm3cEtiWgqwIbZa3IHWwDgRbYglaSLgvPBnnZ6GRCa
	rUd5GoNrOGFPU4ibhC5RXcrUSCOgE/9KGq+2sLmRQmuPY4sClCfGAVg2ctg7Iapn0HMsJKjib32
	4q3VHulXnc6TM/ykGjmblpKrLnUeZJchJ/Y6px4JsUCguT47SYm/7mR1dHRgGJlxEnPXXyhY3Ed
	Zb9L3++cVLxLQ3hTUJ5/HN/YChXSHUyPfrNSIlB91LDVRL6fCDGm9JcLvuW0ZPrlR0My0MlVkZ6
	0FqlOrLnBaOOGS3l2TNFYMXpB+SSxWFDO4kpZIrzuhZWnO4GuebbkGj14G6h2l3RAFR9wFXZf93
	tdmVeRvElyvyEoNzXVAWMloB3R38O+joSnLKTW+/GXKksux8kGXrBqokS8neQsNyZP8JiBZ59dd
	jCvFKr/GzSTSOjdxLq0WjIiRKDlPgwU/23XdT3xxE2FeU=
X-Received: by 2002:a05:600c:3b04:b0:4bb:6118:4c9a with SMTP id 5b1f17b1804b1-4bbeb8cf058mr288019895e9.30.1796748080231;
        Tue, 08 Dec 2026 08:41:20 -0800 (PST)
X-Received: by 2002:a05:600c:3b04:b0:4bb:6118:4c9a with SMTP id 5b1f17b1804b1-4bbeb8cf058mr288019195e9.30.1796748079670;
        Tue, 08 Dec 2026 08:41:19 -0800 (PST)
Received: from mszeredi-thinkpadt14gen6.redhat.corp (188-142-154-113.pool.digikabel.hu. [188.142.154.113])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be63ddsm113329f8f.19.2026.12.08.08.41.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:41:18 -0800 (PST)
From: Miklos Szeredi <mszeredi@redhat.com>
To: fuse-devel@lists.linux.dev
Cc: John Groves <john@groves.net>
Subject: [PATCH v2 4/4] Documentation: fuse: document extent map passthrough
Date: Tue,  8 Dec 2026 17:41:11 +0100
Message-ID: <20261208164113.1308905-5-mszeredi@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208164113.1308905-1-mszeredi@redhat.com>
References: <20261208164113.1308905-1-mszeredi@redhat.com>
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
X-Mimecast-MFC-PROC-ID: nDMIx4BNVCL07_B9ng9NoEZDlGmnDZ5CFcGWR7XAtHo_1796748080
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

Describe how a server sets up an extent map, what the constraints on the
extent list are, which operations are supported and which are not, and
what error each unsupported operation returns.

Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
---
 .../filesystems/fuse/fuse-extent-map.rst      | 139 ++++++++++++++++++
 Documentation/filesystems/fuse/index.rst      |   1 +
 2 files changed, 140 insertions(+)
 create mode 100644 Documentation/filesystems/fuse/fuse-extent-map.rst

diff --git a/Documentation/filesystems/fuse/fuse-extent-map.rst b/Documentation/filesystems/fuse/fuse-extent-map.rst
new file mode 100644
index 000000000000..bc818b681266
--- /dev/null
+++ b/Documentation/filesystems/fuse/fuse-extent-map.rst
@@ -0,0 +1,139 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+===========================
+FUSE Extent Map Passthrough
+===========================
+
+Introduction
+============
+
+An extent map is a kind of passthrough backing (see fuse-passthrough.rst) that
+maps ranges of a FUSE file directly onto ranges of one or more DAX devices.  I/O
+on such a file is performed by the kernel through the iomap/DAX infrastructure:
+it reaches the device without a round trip to the FUSE server; a memory mapping
+of the file refers to the device memory itself.
+
+Files backed by an extent map are called extent-mapped DAX inodes below.  Note
+that virtiofs uses the same ``FUSE_ATTR_DAX`` attribute flag for per inode
+virtiofs DAX, which is an entirely different mechanism; extent maps are only
+available on a plain ``/dev/fuse`` connection.
+
+Setting up an extent map
+========================
+
+The kernel needs ``CONFIG_FUSE_PASSTHROUGH``, ``CONFIG_FS_DAX`` and
+``CONFIG_DEV_DAX_FSDEV``.
+
+  1. In the ``FUSE_INIT`` request the kernel offers ``FUSE_PASSTHROUGH_V2`` and
+     ``FUSE_HAS_INODE_DAX``.  Extent maps require both: if the server is offered
+     only one of the two, the feature is not available and must not be used.  To
+     enable, the server replies with ``FUSE_PASSTHROUGH_V2`` and a non-zero
+     ``max_stack_depth``.
+  2. The server opens a DAX device (an fsdev character device) and registers it
+     with the ``FUSE_DEV_IOC_BACKING_CREATE`` ioctl, supplying the backing ID
+     to associate with it.  This requires ``CAP_SYS_RAWIO``.  A backing ID of
+     zero is reserved.
+  3. The server builds an extent map with the ``FUSE_NOTIFY_BACKING_MAP``
+     notification.  ``fuse_notify_backing_map_out`` carries the backing ID of
+     the map itself and ``FUSE_BACKING_MAP_CREATE``, and is followed by an
+     array of ``struct fuse_extent``, each pointing at a range of an already
+     registered DAX device backing.
+  4. The server reports ``FUSE_ATTR_DAX`` in ``fuse_attr::flags`` for the
+     inode.
+  5. Every ``FUSE_OPEN`` or ``FUSE_CREATE`` reply for that inode sets
+     ``FOPEN_PASSTHROUGH`` and the ``backing_id_64`` of the extent map.
+
+Steps 2 and 3 can be done at any time before the open that references the map.
+A map is owned by its backing ID rather than by an inode, so several inodes may
+share one map.  It is released with ``FUSE_NOTIFY_BACKING_REMOVE``; the kernel
+holds a reference for as long as a file referring to it is open.
+
+Whether an inode is DAX is decided when the inode is instantiated and is fixed
+for its lifetime.  A server that reports ``FUSE_ATTR_DAX`` inconsistently for
+the same inode is simply ignored; the new value only takes effect once the
+inode has been evicted and looked up again.
+
+Extent map layout
+=================
+
+* ``offset``, ``length`` and ``addr`` of every extent must be page aligned and
+  ``length`` must be non-zero.
+* Extents must not overlap.  They need not be sorted or contiguous: the kernel
+  sorts them by file offset, and an offset not covered by any extent is an I/O
+  error.
+* A map is uniform if its extents start at file offset zero and are contiguous
+  and all of the same length.  A uniform map is resolved in O(1); any other map
+  needs a binary search.
+* ``FUSE_BACKING_MAP_CYCLIC`` makes a uniform map repeat after its last extent.
+  This is how a striped layout over several devices is described with a small
+  number of extents.
+* A map can hold at most ``FUSE_MAX_EXTENTS`` (1365) extents, which is what
+  fits into a single notification.
+
+Supported operations
+====================
+
+* ``read(2)``, ``write(2)`` and their positional and vectored variants, served
+  by ``dax_iomap_rw()``.
+* ``mmap(2)``, served by the DAX fault path, including PMD sized faults.
+* ``splice(2)``, which uses the generic copying helpers on top of the above.
+* ``O_DIRECT``, which is accepted and makes no difference, since no I/O on an
+  extent-mapped DAX inode is ever cached.  This is unrelated to
+  ``FOPEN_DIRECT_IO``, which the server must not set; see below.
+* ``copy_file_range(2)``, as long as it does not extend the destination.  The
+  copy is always performed by the kernel, never by the server; see below.
+
+Operations that are not supported
+=================================
+
+The size of an extent-mapped DAX inode cannot change.  Extents can neither be
+added to nor removed from an extent map, and tearing down the DAX entries of
+the inode would need ``dax_break_layout()``, which is not wired up yet, to
+avoid dropping entries that are still pinned by in-flight DMA.  Consequently:
+
+* ``truncate(2)`` and ``ftruncate(2)`` fail with ``EINVAL``.
+* ``open(2)`` with ``O_TRUNC`` fails with ``EINVAL``.  If ``atomic_o_trunc``
+  was negotiated the check happens only after the server has processed the
+  request, so ``creat(2)`` of a file that the server reports as DAX fails as
+  well: atomic O_TRUNC is not meant to be combined with extent maps.
+* ``fallocate(2)`` fails with ``EOPNOTSUPP``.
+* A write past the end of the file is clamped to the file size, and fails with
+  ``ENOSPC`` if that leaves nothing to write.
+* ``copy_file_range(2)`` with an extent-mapped destination never uses the
+  server side copy: ``FUSE_COPY_FILE_RANGE`` is refused with ``EOPNOTSUPP``
+  regardless of the range, and the generic copy used instead goes through the
+  extent map and is therefore clamped to the size of the destination.
+* A server reporting a size that differs from the cached one, in a reply to
+  ``FUSE_LOOKUP``, ``FUSE_GETATTR`` or ``FUSE_SETATTR``, is violating the
+  protocol and the inode is marked bad.
+
+An extent map is also immutable once created: a ``FUSE_NOTIFY_BACKING_MAP``
+without ``FUSE_BACKING_MAP_CREATE``, i.e. one that would extend an existing
+map, is rejected with ``EINVAL``.
+
+Further limitations:
+
+* An extent-mapped DAX inode has no page cache.  ``FUSE_NOTIFY_STORE`` on such
+  an inode is rejected with ``EIO``, ``FUSE_NOTIFY_RETRIEVE`` returns no data,
+  and cache control flags such as ``FOPEN_KEEP_CACHE`` have no effect.
+* ``FOPEN_PASSTHROUGH`` and a matching backing are mandatory on every open of a
+  DAX inode.  An open without it, or one naming a backing that is not an extent
+  map on a DAX device, fails with ``EIO``.
+* ``FOPEN_DIRECT_IO`` must not be set on an open of a DAX inode; such an open
+  fails with ``EIO``.  It would override ``FOPEN_PASSTHROUGH`` for ``read(2)``
+  and ``write(2)`` but not for ``mmap(2)``, so part of the I/O would go to the
+  server instead of the extent map.
+* ``FUSE_WRITEBACK_CACHE`` cannot be combined with passthrough at all and is
+  refused during ``FUSE_INIT``.
+* ``fsync(2)`` and ``fdatasync(2)`` are accepted but currently do nothing:
+  neither are CPU caches flushed for the mapped range, nor is metadata synced
+  to the server.
+
+Error handling
+==============
+
+An I/O on a file offset that the extent map does not cover fails with ``EIO``.
+
+If the DAX device reports a memory failure, the backing is flagged and the
+inode is marked bad on the next I/O through it, which then fails with ``EIO``,
+as does everything after it.
diff --git a/Documentation/filesystems/fuse/index.rst b/Documentation/filesystems/fuse/index.rst
index c03c8b7095ed..38acf15d15bf 100644
--- a/Documentation/filesystems/fuse/index.rst
+++ b/Documentation/filesystems/fuse/index.rst
@@ -12,5 +12,6 @@ FUSE (Filesystem in Userspace) Technical Documentation
    fuse-io
    fuse-io-uring
    fuse-passthrough
+   fuse-extent-map
    fuse-caches
    uapi/fuse-uapi-io-uring
-- 
2.56.1

