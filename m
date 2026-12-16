Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.72.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425243;
	b=wmKpSPA1zakITZy1sq8i6Kt38XQUmE74FhGrXq5+YX2FIXpgsuZNPQ6d0HnlatQY46BW
	 XVrRWadBF1Iu4lKFF+T+mz1n9DqY/GMWVrOYlM0qEurRlzJ22sP488TMDBNtUdVIs31p+
	 qlHf22MM+j/GnE+kojzj6Ac6xXV6k/nHDdsj+ohdV86hWLd06Qlya2uEq3yNrFYgIRC6c
	 9ZNntp8KesGh0FXrpRf68pUgrZyYIsOGhgxAdtpwHDbLwO7+xZCOTumbyBijtIX6Y/V2l
	 QGstfCZggNhbrHutmgtlPJO+89OT6MRDC8fBC9nSp2Fsw4IbPMnB8JwqFBuGP8p40Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425243;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=VxMhXRRHjaKZ/0yo5OuKZLWqcNNTdfgiMLSp70VsG0g=;
	b=BjH+2y5RKzquZ8naHiXK2Lln4/Relu+Mku7CZvUx39B+f9393I7gmX5GITzR+ZTBKJjp
	 FZsqqkk4NXoqFGQO3gQ2dQMOHUjbvk1nwhnWbzI6N2soCwnDFwByKy5umiQTY0zwCS18y
	 3BYn6TIYN7TlwHgPL5IXjzg26ujZ1uyuWy5Yh86lZEeSnOEvITPe1MHD+0b5Sae2U8+lA
	 k6KyRr86Vq8v7mCrMue8b9aM3rFHiQ0I/N8uWJ39lSuUnW08gDxUE+Lh/H1DvX+Qf4Psw
	 hvFoSWRUDWOAhJrMhikoMybaKFnJZ29y0LgvtB4Bs98S0FXd6tJ1BYUM6WrL2PmnECA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=wYoEceLb;
	arc=none smtp.remote-ip=57.103.72.15
Received: from outbound.ms.icloud.com (ms-2005h-snip4-2.eps.apple.com [57.103.72.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D9A606A322
	for <fuse-devel@lists.linux.dev>; Wed, 16 Dec 2026 12:47:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55D9A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=wYoEceLb
Received: from outbound.ms.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-3a-100-percent-2 (Postfix) with ESMTPS id 166EF1800237;
	Wed, 16 Dec 2026 12:47:18 +0000 (UTC)
X-ICL-RepId: 01a27ee4-932c-71d5-a8d5-dd39a543823b
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1797425241; x=1828961241; bh=VxMhXRRHjaKZ/0yo5OuKZLWqcNNTdfgiMLSp70VsG0g=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=wYoEceLb0bTQgTOJBns3s7mTfCOhKiO6kAcqNYfbKRmvZ4pYP/NhKUyernRm7TCTzIDoqApYlleNfK8Uo3125zFd2O5etH/6iQYUQ4gBmRvELqN9mQKvRdofv2RSbNqF9dts/of1ccWYmlRoQTwOKq3dk9RzU91JqZy2PFOW4iG01jGmJFXqYdVNjUY46B3xjMMdVeBLtJ8W+8BgKSPG0iPQ/VBIZJMh8vh2HZCP+fD6Hq3DFHJNW6kyutmBcTCh8+dvGwwlB6OcFywTygFUb+q4UgSJr1mFDTXCtiI2BMkQR5UlK2i0Qv+wpqiIHGYwtiIkX/Y3FmFd8NDduNE/0A==
Received: from fedora (unknown [17.156.208.39])
	by p00-icloudmta-asmtp-us-west-3a-100-percent-2 (Postfix) with ESMTPSA id 044E61802283;
	Wed, 16 Dec 2026 12:47:12 +0000 (UTC)
From: "Yuxiang (Kurath) Ji" <kurath0307@icloud.com>
To: miklos@szeredi.hu,
	joannelkoong@gmail.com
Cc: jlayton@kernel.org,
	fuse-devel@lists.linux.dev,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
Subject: [PATCH v2] fuse: check the file's errseq cursor in fuse_flush()
Date: Wed, 16 Dec 2026 20:46:58 +0800
Message-ID: <20261216124658.524628-1-kurath0307@icloud.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201100323.2958149-1-kurath0307@icloud.com>
References: <20261201100323.2958149-1-kurath0307@icloud.com>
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
X-Proofpoint-ORIG-GUID: GFkQo6VkTbjxLdLm4r6hpHcTGqJ_nfFJ
X-Authority-Info-Out: v=2.4 cv=Du/Da2/+ c=1 sm=1 tr=0 ts=6b228858
 cx=c_apl:c_pps:t_out a=kRaGL2Q7qLiahLf3O6OaIA==:117
 a=kRaGL2Q7qLiahLf3O6OaIA==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=O1aR1u3RWL4A:10 a=VkNPw1HP01LnGYTKEx00:22 a=wbbCu9YnSpm8ZdSLOl1R:22
 a=__9QxtVTdCNDNBp0H-tI:22 a=VwQbUJbxAAAA:8 a=v3ZZPjhaAAAA:8 a=pGLkceISAAAA:8
 a=qlH5jJQ--GXQXiI9uTkA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MCBTYWx0ZWRfX6rBYmJXg2AAi
 Ae5jqzHDczYoiKPSXItY33rl3gfACOnOIqZ8oe0d/N8sTzHL2bEYlcCeJxBJEe553B9skt5xKkh
 SfxeSYOdFD5NU0XM3n7PyYjs82rQFyz2drU1ezy8EZxAuTt0+OFGlQmjR2KDSyGgnKTnE8XlRZb
 1gHFEeQfRqqB/a6hgSha+QH8Z3AgUZ9uK0BvN7IY8T1LfYOFBCVdBIwOZ9AD+hJVtRfPfyZABBA
 IKJqN4bMH2aS6D3hIeUz0dY0rDRZ3yuFS30CEnKvlWOn+rW4zVF4gBiCQCSloZomuJrhXMOBXlA
 b8wr77Ae49jDPxGzBbgImEilUxaZVIw2lSekpKkLBTyx+Q/DDO3bKUg6Pl14+U=
X-Proofpoint-GUID: GFkQo6VkTbjxLdLm4r6hpHcTGqJ_nfFJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MCBTYWx0ZWRfX5vZCh+Oq0jrf
 mVEkjCrAn+iYQ/GL++/9eUFyYUGZDR+w85vP9DG3zSapdWDXnQigY54vke1cUwCl+7HPJIvUE90
 f2TJGBczkcDxTvF3WB+AtdoF3rQvpVo=
X-JNJ: AAAAAAABmIL8enU/OoFGMOIUVdUZKtRDTp+HKI7uGn4ZPWgZqy6QoTBl9aAvd01A+3Ltds
 Ww2zho8KP7mO2QZUUjQ3NfOTMuU1xkFqS2tB2KLOwTc90M+BigA58hN0kiDCBLk90cRdaF
 5Np0kjFIKKEElR3JAb4QPFNEMptSg3zIlvTVZ25P24z1UzSuXBu0WJsvMBTCeU5Du7wS0N
 uVyOTU3ghfaJuk0HFaerU6321NGBqNOS1or2xGLb8/YBAYlgAJ4wnwoIwgITp7DlIhTGhp
 EBVXLWiE4iLoKFiqk+4hcVKWleAj3FcBydpaZ7QOIbn/69FVZ2zkH3b60cC2KKzqft9C4q
 pavsWj8udsTUV/rXbQ1mtwUNeIbebvVpv6VRSVYQPgHTgB3FBuZ+C4ERVC08/58fOZxUL4
 Yj9CfHsKbC4ig1ongA12hsV401im7IHTW64BGbSSFU5mHNzZc9Lv7GPTMCGFBxZhPZWJYX
 4gntlvfQwaRw/aWh/SkVzNL0LNpEHk7ha471ZMqXk2e1vMa6TQpRTjnXoYR1Y38XeMRBHC
 hYgrC2PSzVmjzDAhLyBC0rQx03FkZ7DozxrMOGauKZmK9sRB6giv1B1Z4LCPrBuFJ0/VEr
 jn3i4vh4zVJ7e4JJqJeo128W6DRXm6evLfnF83ek+Tfpd8oILIR5pBHIJzc/Dt8aVBTn+E
 4nQz2FcF6a75obbKdI+GTjQ/W5oOehrDxNV9WibCV+N1IOr1LS4/e+jdLAXobrzHDBbCn1
 N2lSjLKKO0QOx8xNWeKRRcVWVQyz4L4gRRO7oCrOcsQcNm48q0c4HhkcBez9AGgiKOht/C
 F2dAxy693ft2Yf5mz8soBW9+3hNFtUEb9V5z+lq54rr4fIMe/gZgeRmfvVIux/NtIqCQJ4
 MwUcNFzoZYtymt8t+zk+BNN8dM00VaDP4c8RQQDA+StReQ13+K/hxJZpIMRGXd4eOV/E/u
 5yguHrr2LcH6QfFcfea/W9Vkder2VsgvvTyJRCeW+FlLozNg15nrh6DNY+NkgWrf4MfwoA
 z6ZhVp2GufbDDsXNsKeMRrV+OdyS9YoLsCQcnkCNUXUpSlqDQb+BvDA8a9gV7nzqqfAJa1
 P+eN09Y4nDsg7b47U0aVeKOqiOOK3kRDoQlZhZofVknlUTWI7Fo7P4Lb2vKunidI8RmsuS
 Wb3hpXzFbOFIJCKoTrCArrpatRYhbfe02aYBQ7ySB2faSBL8ezgm/v250a6N9J3nk/+PYq
 BNrmZPcChXYaotkks4NQiz6xPTq8Vt6OLt045rfID4GZ5TOMU+t4YJmPKVe6EVuKdXXFol
 xxlNZbAVrcuHw=

fuse_flush() reports a write-back error at close() through the
mapping's AS_EIO/AS_ENOSPC flags.  Another call whose write-out waits
for the data and checks those flags clears them, and the close() that
follows returns 0.  Since commit 0c58a97f919c ("fuse: remove tmp folio
for writebacks and internal rb tree") the write-back of a page ends
only when the server has answered, so these write-outs now take the
error of data written just before them:

 - the write-out before a SETATTR that changes mode, owner or times
   (fuse_do_setattr()), for futimens() and fchmod();
 - fuse_writeback_range(), for copy_file_range() with the file as
   source or destination and for fallocate() with PUNCH_HOLE or
   ZERO_RANGE.

Before that commit the same happened when background write-back had
failed before the write-out, and it still happens after an fsync()
through another file.  A program that treats a failure to set times
as cosmetic, such as mv across file systems, then takes its data for
stored and removes the source.

Check the file's errseq cursor as well, for a file opened for writing,
so that close() reports the error whichever call took it from the
flags.  Check it without advancing it: a duplicate or a forked child
shares the file, and its close must not take the error from the
writer's fsync().

Found with a test FUSE file system that fails write-back requests, and
reproduced with fuse-overlayfs over a full upper directory.  Assisted
by Claude Code.

Tested on v7.4-rc7 in an x86_64 KVM guest with fuse-overlayfs 1.16
over a full tmpfs: close() now returns ENOSPC after each of the calls
above, after a failed background write-back followed by futimens(),
and after an fsync() through another file, where it returned 0; mv
reports the failed close, exits 1 and keeps its source.  A close()
after the writer's own fsync() still returns 0, and the writer's
fsync() still returns ENOSPC after a duplicate's close, a child's
close or a child's exit.  A program that checks both the attribute
call and close() sees the error from both.

Fixes: 0c58a97f919c ("fuse: remove tmp folio for writebacks and internal rb tree")
Closes: https://lore.kernel.org/r/20261201100323.2958149-1-kurath0307@icloud.com/
Suggested-by: Joanne Koong <joannelkoong@gmail.com>
Signed-off-by: Yuxiang (Kurath) Ji <kurath0307@icloud.com>
---

Notes:
    v2: check the file's errseq cursor in fuse_flush() instead of keeping
    the error on the mapping in fuse_do_setattr() (Joanne Koong); this
    also covers copy_file_range() and fallocate() (Eric Yun Lin Chiang)
    and a failed background write-back.
    v1: https://lore.kernel.org/r/20261201101031.2981145-1-kurath0307@icloud.com/

 fs/fuse/file.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/fs/fuse/file.c b/fs/fuse/file.c
index c64b2a8b5..2780322fc 100644
--- a/fs/fuse/file.c
+++ b/fs/fuse/file.c
@@ -492,6 +492,17 @@ static int fuse_flush(struct file *file, fl_owner_t id)
 		return err;
 
 	err = filemap_check_errors(file->f_mapping);
+	/*
+	 * A write-out made for another call (before a SETATTR, in
+	 * fuse_writeback_range(), or for an fsync() through another file) may
+	 * have taken a write-back error from the mapping's flags.  The file's
+	 * errseq cursor still sees it.  Check it without advancing it, so that
+	 * the close of a duplicate or of a forked child does not take the
+	 * error from the writer's fsync().
+	 */
+	if (file->f_mode & FMODE_WRITE)
+		err = filemap_check_wb_err(file->f_mapping,
+					   READ_ONCE(file->f_wb_err)) ?: err;
 	if (err)
 		return err;
 
-- 
2.56.1

