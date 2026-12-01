Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.75.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120265;
	b=KD0inTvrtiDMyFnuPW9KfhzVTIX28EQ6Fs6gYHtFvdlrDm8p7znRK9JNNoP328m8HRSl
	 MgQOldwePBaa6kR6rYZeKJkT+/a7qNe/B5sA6XO16RcpAaAIDNVn6KnAfQTBsTW+sUfiG
	 Apgu2bUUzrAYJZLkazz8xwHlHlGetD81DkpZIfnIJBShWX78J+ePCyt2hNcmeVuKxAgp/
	 00iqwMqdIESEYeexUpaBSr5zVgc4pl/oJjKvR1mjYKSlfM8J4FMDyIMlC1Km+meYQEwqu
	 McIUNhWodTpQz+YHT1Pj2cMrt3MWqt5jfEvLMsrGcd5PZzo5eCoYqQUSLXMKFtajDJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120265;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Info-Out:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-JNJ:X-Apple-Category-Label;
	bh=T64bK48rMeq1hu+JLyhsqWvMft8v5RlGtYxZ8v7yQXY=;
	b=Pm6jzIxsBTzCHV1ZBJVCdH9rLhL5tb2QEA0ken8HKFOxUfFKYXOdx0xV5G/sS1DuYtlp
	 n/XuSFQc+qsI8KYGKGPPtLXt0NdKErkb3zJQrI5l2gpz9dXgky3OZDjPO0QH0BqH1NTgb
	 CylvJkdRSKpL/i0Nv5TE8OJyT6hckDhIXni6SmTzpYjozDjzW7QmVkPKipz9BjPxsdnzj
	 a0+Hkfq5KVIr0k583A02sBwiEfrwemR/9CMYqvZMuY7IVb5JyoYkEn+UxrHjSD8mALjNE
	 bYYMy0JKGM/NRlbW9ewmPFJh2uo5GZHRU08/ZMeN9jVJh/TzNOOaNUZZJQaJ4QmMQXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=Al9mj9p9;
	arc=none smtp.remote-ip=57.103.75.106
Received: from outbound.ms.icloud.com (ms-2006e-snip4-3.eps.apple.com [57.103.75.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB86F606A31A
	for <fuse-devel@lists.linux.dev>; Tue,  1 Dec 2026 10:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB86F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=Al9mj9p9
Received: from outbound.ms.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-3a-60-percent-9 (Postfix) with ESMTPS id 69DE81800235;
	Tue, 01 Dec 2026 10:17:43 +0000 (UTC)
X-ICL-RepId: 01a2311c-3ab0-79b9-9e42-470b0846fc8d
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1796120264; x=1827656264; bh=T64bK48rMeq1hu+JLyhsqWvMft8v5RlGtYxZ8v7yQXY=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=Al9mj9p9f1eFabTTw39WxyMdys5h0tCnRdaxhE9KrhWtKq75zs0fjyu88MayXst4jWc9bMSeKUGYKoaoTjVaADSpOGQ4vJNi9guomqN3qs1as8wNRsgDQrWPVdPbeUNmfU9U2nDE3GZYvxYdlpVUNH5eT5WfieT3WKYsBL7KuiKtAIVHE007gJT3MeVDOoZvwhJyAAkEFMhe5shuykGe++ra31QOlEByq67Pw2sjG7e1k3Brgs/0SgzcvzF073bax36yVOjyK9mkV1fZ8Lsp/c97sa8lzcYU+ad/KFOQhkClsZKoByN11ky6JmGUI1Fbks7ESvD53IkNqa88yEDdVA==
Received: from fedora (unknown [17.156.208.39])
	by p00-icloudmta-asmtp-us-west-3a-60-percent-9 (Postfix) with ESMTPSA id E7A2B1800203;
	Tue, 01 Dec 2026 10:17:41 +0000 (UTC)
From: "Yuxiang (Kurath) Ji" <kurath0307@icloud.com>
To: miklos@szeredi.hu
Cc: fuse-devel@lists.linux.dev,
	"Yuxiang (Kurath) Ji" <kurath0307@icloud.com>
Subject: [PATCH] fuse: report a short write-back reply as an error
Date: Tue,  1 Dec 2026 18:17:28 +0800
Message-ID: <20261201101728.3004780-1-kurath0307@icloud.com>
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
X-Authority-Info-Out: v=2.4 cv=Qt3LTlyd c=1 sm=1 tr=0 ts=6b0e9ec7
 cx=c_apl:c_pps:t_out a=kRaGL2Q7qLiahLf3O6OaIA==:117
 a=kRaGL2Q7qLiahLf3O6OaIA==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=O1aR1u3RWL4A:10 a=VkNPw1HP01LnGYTKEx00:22 a=wbbCu9YnSpm8ZdSLOl1R:22
 a=AAKO-It69yxVJjVG_j8g:22 a=v3ZZPjhaAAAA:8 a=dM1Q49ZuJVxnAkP6v2cA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfX2QgDGzqjxRzF
 MKPTmyVd1iRhKTzUDkij4/4adhxo96kxr+SdylURtyiAktBQ0tfAiMo8XEMZnPNW7eFuqUrP9yI
 +hIYFGR2JSoniBwbwMTEDX2lZgphbyM=
X-Proofpoint-GUID: 6uzQ8JsMQl_gCBrvQPVafo9FXejox1qz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfXyDWhvmXV15/d
 1JydV8kr2fAMv6eedIAdzNChyILZVrDPYmUhFZBKVRo/84oMPwg9H8br7oq396SjlumtkNS//Ok
 kz5O/Nsf23Sr2VAVf33heDre/JiKQI0RryMFMIgqa0kxSGSRxkxSbAVnwfZe1RRQLfnPpCNr9Br
 juGo24Rx0m4K01ykehapUvD8a/9WoZPtEXsir2tycg9kI/oHM6ZCZlbGlVf7mMZ2O365PwY1BLX
 9TPvi1MxcSvXrStLoFD3sq58qBZ2/2hetq1oEOgr0NuQsbBTw0hVUXGdZpL3fk6xatzR63MeW5V
 c3Dx+/s9gs8kpNkSHnkF/l3Xyh+tq11+SJlf6s9pp8GHTeb4lPXU0lc75MCva8=
X-Proofpoint-ORIG-GUID: 6uzQ8JsMQl_gCBrvQPVafo9FXejox1qz
X-JNJ: AAAAAAABH7Q07wrYDhrmbC4OuKhvecWadKkXcOKeMw6LVoUl42LUJ0TVHVbD+rImHooxfA
 79x+WS2qI/lusdodMq95YwF3aUN0mzCpFhc5uhZ2IhwCNoKYTHQktKmJVuQuyk+PXLtIXv
 LeJFDrI+LuY+PP/jdy4RB2zt19nJ4NfuXOjTI51CoEOh58KUlBte4s2bVh1Bkk0EEWbB/g
 4n4BOHnOL+eeKO1FHlw/HC40bBV3LLK9+3c5IXCRvpwqiZFFqEqIT0sUao7r13dl5E/qJV
 H8ZScakyU8CI/b9vLlmSY7Y+FVP1o2rV5sE5VLlmCuTJYNHPItSMadIwQEIxtwBC5X1f/I
 ViV5U7EPNMDFLaAHQ6H6cBfp0BZG3yk2CKUU6Jx3aoenA/NIrROFSLTVMPefercrkI4da0
 bBvKgC83UuVFtVFs4PRFhh2x8X5lpta2CMBZgyaPaOGcXEUby5DdXuZ8VNHNC3vqBIYeox
 e6KsuSdY34YQhmWHpmHhfU7hF7P3rhiHEbBD8gkAmC3vn4anO+fr9CYT5IKqiNaKWDqMLV
 h8ybDt0pp91c2GNBe9/DDpT4ib8ENyn5CWGoBdN3xSDwtMIffP+QejZ1ZCzXjcQskygKr+
 89rT4kTh898uHkitBSwrkG6DkGjNXbw3XCZQDw2NtNPDmKiPUpnug1isV2ajneweJ4s4Ec
 gmyXwIchfMexJ9N9MHyX0j0QfF6n8obtqEnMQ3/w3A7XliVEvUKg5tAOZkwHED1NoFnp5o
 AkGpoXgPbjJS6Bbnjm7xBTwNZ3zhpItjnHaH9jt02bGyWXwulfhsbGY1NBHgAujtEqJuoA
 bfD5XICoxBf/5cBzZpnPYNdzy4mYkT855Bp5KSanKjilSmH+o1eBtNm0cmJ9HoDGfm+DXA
 hRg399CcMV1PlP5UCxkAjZIAqm7ogg0KgIpWKNuFMlmo/YFcNRZtRFW5R2f+NLmMLgegxq
 CJZpaO29nQBjanbzrb8nri/VfhPKdVquht7u3tvLKg6UrkKnxe01oB6S8C7oKqPb1UJdRk
 dvpPJIxYr3XtxEzZwl4deZtzCadzC+coxu3F0Fuk3/x5jCWAxLec568sWd6I48jWvXNsVN
 HIGh/RhirxZJwyD+2kYZhDGRqyWmysCeOwaV6kMCGY9V2KyCDN3/SMcybu7tjPvjXqgayO
 k3xs2ln4FhcZxO6bWr6QHyVznnV0TabyydVwxzXyDvd9UwLZtRk5t1BPqKXJbpbwJfk352
 Q7OB0DzZscFK1SrXqNpIJOeFkw==
X-Apple-Category-Label: MjA0MDYyODMxODY6JGNhdGVnb3J5JF9QZXJzb25hbCw=

A FUSE server answers FUSE_WRITE with the number of bytes it wrote.
For a write-back request, fuse_writepage_end() looks only at the error
of the reply.  A reply that reports fewer bytes than were sent ends the
request and its folios as written back and records no error on the
mapping: the rest of the data is lost, and fsync() and close() return
success, so the process that wrote the file cannot learn of the loss.

A server replies short when the file system it writes to fills during
the request.  fuse-overlayfs 1.x, with the write-back cache it enables
by default, replies with what libfuse's fuse_buf_copy() returned, which
is the size of the part written when a later write fails.  With the
upper directory on an 8 MiB tmpfs left with about 512 KiB free, a 1 MiB
file written through the mount with "dd conv=fsync" is kept at 512 KiB
in the upper directory while dd exits 0.  libfuse documents that a
write returns the number of bytes requested except on error, unless the
file is in direct_io mode; nothing in the kernel holds a server to it.

Treat a write-back reply whose size differs from the size sent as -EIO,
as fuse_send_write() already does for a reply larger than the request.
The error then reaches fsync() and close() like any other write-back
error.

Found with a test FUSE server that can reply to a write in part, and
reproduced with fuse-overlayfs 1.7.1, 1.10, 1.16 and 1.17 on kernels
5.15 to 7.3.  Assisted by Claude Code.

Tested on v7.4-rc5 in an x86_64 KVM guest with fuse-overlayfs 1.16:
without the patch dd exits 0 and the upper directory holds 524288 of
the 1048576 bytes; with it, dd reports "fsync failed for 'mnt/file':
Input/output error" and exits 1.  The data is still lost, but the
process that wrote it is told.

Fixes: 3be5a52b30aa ("fuse: support writable mmap")
Signed-off-by: Yuxiang (Kurath) Ji <kurath0307@icloud.com>
---

Notes:
    The reproducer, run as an ordinary user (tmpfs and fuse-overlayfs are
    mounted in a user namespace):
    
        #!/bin/sh
        # A file written through fuse-overlayfs (with its default write-back cache) while the file
        # system under the upper directory fills is kept short, and dd, which calls fsync, exits 0.
        # Runs as an ordinary user: tmpfs and fuse-overlayfs are mounted in a user namespace.
        set -e
        work=$(mktemp -d)
        trap 'rm -rf "$work"' EXIT
        cd "$work"
        unshare --user --map-root-user --mount sh -c '
          set -e
          mkdir low back mnt
          mount -t tmpfs -o size=8m tmpfs back
          mkdir back/upper back/work
          fuse-overlayfs -o lowerdir=$PWD/low,upperdir=$PWD/back/upper,workdir=$PWD/back/work "$PWD/mnt"
          # Leave about half a megabyte free under the upper directory.
          avail=$(df -B1 --output=avail back | tail -n 1)
          head -c $((avail - 524288)) /dev/zero > back/filler
          head -c 1048576 /dev/urandom > data
          status=0
          dd if=data of=mnt/file bs=64k conv=fsync status=none 2>&1 || status=$?
          echo "dd exit status: $status"
          echo "size seen through the mount: $(stat -c %s mnt/file)"
          echo "size in the upper directory: $(stat -c %s back/upper/file)"
          fusermount3 -u mnt
        '

 fs/fuse/file.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/fuse/file.c b/fs/fuse/file.c
index 993a1d2b3..3ecf2e3aa 100644
--- a/fs/fuse/file.c
+++ b/fs/fuse/file.c
@@ -2064,6 +2064,13 @@ static void fuse_writepage_end(struct fuse_args *args, int error)
 	struct fuse_inode *fi = get_fuse_inode(inode);
 	struct fuse_conn *fc = get_fuse_conn(inode);
 
+	/*
+	 * The folios are ended as written back below.  A server that wrote
+	 * fewer bytes than it was sent has lost the rest, so report it as an
+	 * error for fsync() and close() to return.
+	 */
+	if (!error && wpa->ia.write.out.size != wpa->ia.write.in.size)
+		error = -EIO;
 	mapping_set_error(inode->i_mapping, error);
 	/*
 	 * A writeback finished and this might have updated mtime/ctime on
-- 
2.56.1

