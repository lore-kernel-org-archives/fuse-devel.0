Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.78.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119860;
	b=OYdWPZcFOKT5gWY6Mf6m/zDGi7wItc6vMk+zbq77S6oQqI9h9fXsJQQR/5otdNLNpW3F
	 Ed4dViolUGCZu464QCgwOR1EWC5+Okkzj9fYJ/hqYNpwTZrgHg7COz3UE3XOPCH8ucJOT
	 ifPlmm88ecgO/eC8IwFBnyXv0z8qsCo15bWgiZaD3dQrhdrM1mE3+FDaolc9KLE4G1PKo
	 H1Ae1uAsM9QiED/xiigW21gN5QWDPHRyePvOwNo0wteVN2dT9ZPm2H76ywFeNMUZHl/XL
	 peZW05eW9b4I+dxVpDYQpfYInTvpEJqjxEJ3XScrYZNeiSvkKg9SUtBy7On+W0VtC3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119860;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Info-Out:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-JNJ:X-Apple-Category-Label;
	bh=FwJJdQA95zsKZzsjo29KMaFlCBBRzJU9YFOs+icc2Ns=;
	b=dt4eFUhFM8rswAk4NeSZEZhBvgSzwpiw2pOgoQj6oNJ7kVaFtNpDE1uwY5/kRWCUddvH
	 94qTmY1FQv78ga4MZVUk6ouhLnOgl+mrFZ/HWjtUSFFPSC9PTF07a1lcSeAGTaapYGOU2
	 L8DXFpuxkcz2TFjzE5FKA2LI2+f2vDtBB3xfUef6RW3FqPZvlc0s7DkrQd7bHaWh/BqCB
	 2Km1LugelmR2gJTSfSzevTqLTTPk9HeF1SNZGXSL+GAxNZi00cuHVCj9kBZkMUN4kfEAL
	 zICMNOC12zsBkQofruOs4RW7zPT9VaOsUiwYAmKam7+daU3myalWm08zvKJ6dRduF1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=W6sICGHR;
	arc=none smtp.remote-ip=57.103.78.221
Received: from outbound.st.icloud.com (st-2004i-snip4-11.eps.apple.com [57.103.78.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A958606A330
	for <fuse-devel@lists.linux.dev>; Tue,  1 Dec 2026 10:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A958606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=W6sICGHR
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-5 (Postfix) with ESMTPS id 3963A18002D7;
	Tue, 01 Dec 2026 10:10:56 +0000 (UTC)
X-ICL-RepId: 01a23116-040f-726e-8b31-c8ae36f98fca
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1796119858; x=1827655858; bh=FwJJdQA95zsKZzsjo29KMaFlCBBRzJU9YFOs+icc2Ns=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=W6sICGHRsrMhdicYW8hIKDEN+/xbNa+Kt06YACf5zyFz8niiT4kn/9dnAZe7A/J9FHwXW/H7s5XCT6IKQEb0WeDdbpqtklWme7+TMZCTOgD8McyiP9Ysy4ArgQ6WIh0lW0mYEdqdV1u/gvujx7O8s9/xtNxog59gcM5mWxu0EK1K4dv/cRXvuNwGBOp1mjXG9LFhQj56XW28PNXYzequkugtwIo1ULf5ILgA5DcrGl8H1hO6/LVUJTwnB/DmGDn5JGzkChSMvI9dcXVwQqfye2PucHhWYJqoP0YLlOvm7dWnCvT5oZxFsn4u12cc7wapJRwTuk20hDiXDyMlx38yXg==
Received: from fedora (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-5 (Postfix) with ESMTPSA id 1BD221800114;
	Tue, 01 Dec 2026 10:10:52 +0000 (UTC)
From: "Yuxiang (Kurath) Ji" <kurath0307@icloud.com>
To: joannelkoong@gmail.com,
	miklos@szeredi.hu
Cc: fuse-devel@lists.linux.dev,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	jlayton@kernel.org,
	"Yuxiang (Kurath) Ji" <kurath0307@icloud.com>
Subject: [PATCH] fuse: keep a write-back error of the data for fsync and close in setattr
Date: Tue,  1 Dec 2026 18:10:31 +0800
Message-ID: <20261201101031.2981145-1-kurath0307@icloud.com>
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
X-Authority-Info-Out: v=2.4 cv=AZQkjHXG c=1 sm=1 tr=0 ts=6b0e9d31
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=KCK4-79IMmdzQhB2:21 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=O1aR1u3RWL4A:10 a=VkNPw1HP01LnGYTKEx00:22
 a=4Xuvw5ty44FKcjjuTMQI:22 a=u51xplLbJFFac7_6oUtg:22 a=v3ZZPjhaAAAA:8
 a=kR2e7WB4fnRnEPv3jr8A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfXyJyLy6aFQr4a
 Fzh2nNNRLcXy5o5tC9djBoqxi+GH6Gnef22BodWnmsjt8NU+MqzJM9/C+wj8oNiFqhCiHouQW8+
 H+DK+yLWSzwPogWShvmXZOrnWKeCfpw=
X-Proofpoint-GUID: ZRY7M3N92_bjeCvMSqOoSt5kGqIrwsiP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfX9hfefq/Lno6d
 tBws338lFmSL5+PKXWJmzQQG7CXJb5fWEiDu8EFGloaeSXz4+k+pEBqmyzMmlNBWX26JOplr8QT
 9i1bofDVe56rkB43/P23rF54xFhvLDuUUEji5AZs6FzJc6fD1OVUDC1JAbvk7dtUDsm2PkfVKVP
 s0UDzENXEuP0F8G24N373ePTG7SAzLchCncmGmgL/xuNgy3qCppZxDxr2QFqNYEwuMHbQ/36gs5
 DB64lewPMaT/tmmWZCKqgV8c50IfPZ5C83C2B8gLSocQ/QwXVCYLaJ1b6CGHrSwhoOnXjlKJupt
 hHHIcHq3YaS+QlHqdf0OsGwUD3noi6orUG/lHLVWAUAVbhlNwuHrHfj8ofMVg0=
X-Proofpoint-ORIG-GUID: ZRY7M3N92_bjeCvMSqOoSt5kGqIrwsiP
X-JNJ: AAAAAAABc/gNuMzaZzVHj6ckWSxjtJmgNn1VLhwHTPDWuw8+8UORqBppxItnuZXr8KNtAc
 GC0U/5nxxVcZNPOkg2vF3h25FLk44SUY8aRGJN7S32+kc4YBb6g/E0eDkbwJ4aKDUFeM+y
 sM75ukn84ZI5IjZMVgIbibf5ER8EHgM1QjKtpjqoH3pMOQcEc5Ay9eB5ZPwjNLPCrkOk5a
 8FO3Gxa5HkoxMUE/NZ/jjT++Ra7XMeLH30Pm0zhR18x13Tzt31v1u1LlbcM2kY07kft+Hi
 o5uvWOArawoEgAd3HZ1faFMCxgSwGEw8K8XNqXsu5at1V/uqr9+dGKzxo+0N+hPVXB8j2j
 pj2UeIbKVhKSIKGvErTYBEfOZ41pj+7+POankYt+nSySW6hkMDHhD3Ypo+WULQiMG+9z8l
 oKmlCOf1ta10jYeJn8BwYysWy69OXCOzLSW+weJVwvpp9+QHgJ74gjc9eUD+7MplTAKZoX
 r9bzgxN+dUHrx9pMjDGcExSrPz6kFoJL0lN6hbC3yHLqVDGE2f/lj2Oyk3mzIWSdi/gK8q
 BBNW88BVsdnQD9nSvmLujJj7VU1hetqiOyzEC5ejAWQINudAwkd5cR5UIO/6STD4c/63NQ
 JqAqW06JMWZZDjmJLbKs9D8iFTshX1jNJQZ9xHVqMIqHRMGzdg42tjvhjgflZDf7cqNYKu
 ckiNcipJ5mABk890VqRK2jgquQOHjD8gGujwuVITlZrNpjDy8mT/qs/Ti24ti9MueCeomA
 SxRi7nM4qroa/L39ZEoisKd5j98/GmpL1r/gFionHdwx+pe3LC+BvxizuQPtyPKA0r3FdN
 V0aQxVInbYWb3F3mxya4kXx/2ZYIb8DkyB7Nf6oP0wohcaFB9pp52uS1x5rqL6uB6bvDgj
 FD1JNWOEgqr8doyusTf9BOpJV7fPCZuy7biaW34yxQLsJt4XEBvbnQQQfpGu4Hzj/Zj46I
 9gWaFZc6c9Xyneq1fCoyR6lpN7/sJm3VCwfhSTIZSY+qnBpFcQuUMUXHZNeLOd3srAp205
 XHmKUvIyDIMN8b+zjwLtKqMphWIMsJoAJSM32cviDnDcblnSFwwbWYcF50IRaWXlXprwi8
 9twnWfj2hsRwK+jd7kWZo8jTjcJfmYCywcxg4LMOtJucDwzKvBZNUXGpHUNfYDcqY53FcO
 faJ45Bu8B4SV4qlaWPy/fbkofGhejppcESHYdC5TZYiU0w5V7U7KZ5ZRFU8t1AMJfaHK8U
 5OY9qCgp7JKTCjy+K8rHOKK7aYKjsnuT3tAKHmyyUetqEtOvGeSXFOTgktgBEBm6L/oFxo
 5yoCpzFX7tc5w=
X-Apple-Category-Label: MjA0MDYyODMxODY6JGNhdGVnb3J5JF9QZXJzb25hbCw=

Before a SETATTR that does not truncate, fuse_do_setattr() writes the
inode out.  Since commit 0c58a97f919c ("fuse: remove tmp folio for
writebacks and internal rb tree") the write-back of a page ends only
when the server has answered, so that write-out returns a failure of
the data and clears the mapping's error flag, which fuse_flush()
checks: the call that sets times or mode reports the failure, and the
close() after it returns 0.  A program that treats a failure to set
times as cosmetic, such as mv across file systems, then takes its data
for stored and removes the source.

When the write-out fails and the mapping recorded a write-back error,
leave the error on the mapping and go on with the change, so that
fsync() and close() report it, as they did before that commit.  NFS
made the same choice for getattr in commit d19e0183a883 ("NFS: Do not
report writeback errors in nfs_getattr()").

Found with a test FUSE file system that fails write-back requests, and
reproduced with fuse-overlayfs over a full upper directory: since 6.16
mv across file systems warns about the times, exits 0 and removes the
source.  Building the commit above and its parent showed the change.
Assisted by Claude Code.

Tested on v7.4-rc5 in an x86_64 KVM guest with fuse-overlayfs 1.16:
futimens() and fchmod() return 0 and the close() after them returns
ENOSPC; mv reports the failed close, exits 1 and keeps its source; and
the writer's fsync() still returns ENOSPC after a duplicate's close, a
child's close or a child's exit that follows the attribute call.

Fixes: 0c58a97f919c ("fuse: remove tmp folio for writebacks and internal rb tree")
Signed-off-by: Yuxiang (Kurath) Ji <kurath0307@icloud.com>
---
 fs/fuse/dir.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/fuse/dir.c b/fs/fuse/dir.c
index a04d93d5f..895cd0e0a 100644
--- a/fs/fuse/dir.c
+++ b/fs/fuse/dir.c
@@ -2212,7 +2212,19 @@ int fuse_do_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 	    attr->ia_valid &
 			(ATTR_MODE | ATTR_UID | ATTR_GID | ATTR_MTIME_SET |
 			 ATTR_TIMES_SET)) {
+		errseq_t since = filemap_sample_wb_err(inode->i_mapping);
+
 		err = write_inode_now(inode, true);
+		if (err && filemap_check_wb_err(inode->i_mapping, since)) {
+			/*
+			 * The data failed to reach the server. That failure
+			 * belongs to the file's data, not to this change of its
+			 * attributes: leave it on the mapping for fsync() and
+			 * close() to report, and go on with the change.
+			 */
+			mapping_set_error(inode->i_mapping, err);
+			err = 0;
+		}
 		if (err)
 			goto unlock;
 
-- 
2.56.1

