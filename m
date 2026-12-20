Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797770292;
	b=oQ47RRqOcTzawtbNkSpk2viGJ63ihGTFnr0jjZxU9ZyGcMca+RkprF9i9nI5hvwd4lok
	 BXSruTxss2kYJcnxtKxjKrpQExpLjjthNXbKbKL/7CXKfre0YplU6YnhcJ0TVXKoubwu8
	 p7SY2MPeqeJtT6GLTTNnYj6FimOk2elaVGX845mjqgxyNLMyZnCDJf2cir99Lffe9nSL5
	 1yP4r4mePyVoX5Ifsf6PNLP1T7EdOQefmyUEkLAn8nuPPwt0zNpKEuS6/+59HxebjkmTj
	 +GdOG258/nMYtKwoSuMk/esv4Ley6QwAEkyth2U4TIBeNiZz5GtKwQI5kzi5rIQ6FmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797770292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=e3WwLyGhdovbT5BMjf7tY1hsmumH5h6PMoAY/P7zSVQ=;
	b=yRorqZ2/unPGdAVCezohtIt+uL9avCP6mjchbQZPKPP0lZOpMqsbhU+zbvTBdQ7GKuKV
	 4N3Pco8WgZciSUwtI2fOnyIIyEZW5vkbKsMD8MguVl0Ely+tYVtOR2ClZf1Llpp6CpwKj
	 hsa7ntlQRY7NDGXSJfXj++Gf1TRAjk0Reh+appeusZ6g10PV4p1LECFRbuo8s9IjEqaW9
	 ttzyTYvkp9xhgy7qpiusQgeUqexBofbX9SGLzEwaCM0fF+E5o7nPorSNhUyY6NIG0cN2e
	 bsOwCIUoJ4Bds6Y16HR3ztEHNJPQd3KhMgsNhaV2h1EMENcNgsx3K84hmwD44KD7I6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OHr8jDXk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4925D606A325
	for <fuse-devel@lists.linux.dev>; Sun, 20 Dec 2026 12:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4925D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OHr8jDXk
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-681ed7a1f78so234299d50.2
        for <fuse-devel@lists.linux.dev>; Sun, 20 Dec 2026 04:38:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797770291; cv=none;
        d=google.com; s=arc-20260327;
        b=Csq8u38DEB+fAKi1zXGK8bYr70v/j5DfIl+vG7fYW3PF5GMQSMoQz3K7+7RfdbuoPj
         8dSNkzr5WlHzbaKJzVb6GuGHLvFnlH8MMpROp3QhQ/kNhjTjjRcHkwBgqvCJasWo9a9S
         TZM8UMnyfwurbwuiwRWwrd/gv2oibtwm45hd9XsIjb+ugc5fJ5pd8DkHlnyV9cHiG5QV
         oVRKX+3i04oDcy74fT7ish/g8mWGcGR4OaMcgN5y2bfAbK3dYnEvwx4z7H1rVThrtPM5
         SbgiPGyWmh/zCYt1DD37ESv0UnS2Wa18zaubr6brTJKLKoKD6rP5W7rYUzreQQgmQsis
         1o6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=e3WwLyGhdovbT5BMjf7tY1hsmumH5h6PMoAY/P7zSVQ=;
        fh=UGQKu2tFTy2V5ltI+AGgatleJEIZIc2LEok8YRKX1ek=;
        b=CDkyWf/Sbm3rcpwZ53vz3cvQJR6/cY5afTptJLtlZDH06Rs51gRM6blXHV9C0bqL10
         zZPJ9CHE7LvLUAfDbOYk0gCYVi0M68DHbKApiqUd2/y5XTJBuWC38SDtEpYXZ+ftftAA
         nPo0yBK3g/TOJ71biC09Xd51L9FIK1dYI0y6DBqenW3wrWeC300/oYOGD+YzfLb8D8Cy
         Gi+PfIX5EBRQqcnxOBpneZhBtOObf/GBOpN1GwjuDfI8K37PsYVoaWJL1PA/0E8Qzu3t
         WnvBe6NRJUGMm4JxieWaWkZx3VhgTek6b1jckEpLYH6oZRYsWkOMSseZ4UgGauVc6bP+
         r20A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797770291; x=1798375091; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e3WwLyGhdovbT5BMjf7tY1hsmumH5h6PMoAY/P7zSVQ=;
        b=OHr8jDXk+Ysh5p4NDRNGaWauVMTqZWTEWu8l0P7GlLcwU2E0PKUw8EiPbGjzWMkiV6
         rOdb8TjbcGJWpI1GbrK25rU8nsCLI8UEu7h1jas2UBDA+6mgJ+xykQtEL3y0zsIfrPIY
         g38xuUe2x8ZASo4GSIPfKUIw9OiBWx02eR8IBkH5Ws24uf1oxBcIZDd5E0sQfYV/A6gc
         onSJ2qLSjdehFcCtxf3ZeaXGLdzKOi9fpaH95LIlXtxDDpIQyxi8nQHLLjyHn9yiIDbc
         FyMKn0LtsPRJ3hYGsRtOCJpexLK8vHvMm574NHXjm5HKVKxWbG0oYI1TuBvmw9SLRi/S
         547A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797770291; x=1798375091;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=e3WwLyGhdovbT5BMjf7tY1hsmumH5h6PMoAY/P7zSVQ=;
        b=zduGZW+KHpkzVx8/i3561HN5+l8XBFE7ERe/SLS4gA1I8pz55QcLb8zR/MyVTOMnML
         2gYKbRNVDHy75ckyGbWbJokYwUrgRIHI4yQcesoy7xpAygtoxifBQX/4vf63NcyoCGLR
         phI0rYFsazZjub4IZylNg6QQhb/MHNvivoYgEkDOD0rfNVBaZtVeiWVL/DmkjW1tSQud
         Rogkrh248CuZrqU8JnuG5VZ+pMeqB4tKsiBJbJIR4ZQ2XibxJEq0beDfV2oPeUef7E3v
         85DeunvM44Mica3HR47KEb9xEKrhFGdikxWjzHqjJYEyEr06m20lTirFE4W4/YsxlXMm
         UQpw==
X-Forwarded-Encrypted: i=1; AL+hErF5Dis4Y19nbDtXeTIhifZEEtiNRK1e1e4sfAM98vw95Ysv77VOCVlwTro7Jr6rV4Cb9P0icKaZLMEy@lists.linux.dev
X-Gm-Message-State: AB4q+uGH/SURdV0QJXnVMz7dJvo0sbf6UIFe/g/MHZHeaZzA9fiYjDDN
	401sZbgkM7OU1HEN8zA77awiBukx9wXVXTBwOq7PMk7eR67bLRHsDxK29rmm0J3DlT5KzGcwemT
	2/Th8e01OV3LTEnoREtz4ggwZeZX/m2M=
X-Gm-Gg: AZFdTZfbdkON6jc/T9OyKLw0oNWOvwLIsE52s73U76StqdMVz1loJ99VBJ7QX0tCXyd
	1fHfx0H7bSOJ7Ic7QWxcDwA5vtl1qxnmBPzobh6E1FxV++o6kAyoL5pAYUMHa2fMHpAchL1IsRm
	xV7vxbACvcFGaAh4TGvaobrGj7aedvltN20HMKVYLIQsu/cKvRXbTNh2HEQ1vPKBg9r6H3mzNVe
	NZsu0sFI9s48IbwgUZIISaKF7Ze3uL4rzvyaxOWr1Hj8L0eqHNsliK8zLtC0UlSJAwHf692c3zN
	YFcMcuy+2ul0BZgxTWj5jJqo2TovSgXWMEW7eSTdaVJPNwdSZclzNjvaKxut9V9F9Z+HqF0u34x
	0iouAO+snyKloXG86rqfPyLWt743ZxmKuK4HRwJpylffJ/zVPru0seongS1IHkLYv3FqzMyOfBH
	jBnM3gBnNuS84kWvwP9Jt+ynMmZ8oldYDx2r/1
X-Received: by 2002:a05:690e:484e:b0:67d:a4fa:86df with SMTP id
 956f58d0204a3-681d9e9f6cfmr722677d50.99.1797770291302; Sun, 20 Dec 2026
 04:38:11 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 13:38:10 +0100
From: David Fisk <lord.xidious@gmail.com>
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 13:38:10 +0100
X-Gm-Features: Aa3M54qNhvX1j4BSAKChFd4SHb8bUDwJ9dFtNWMAe3wC5WJrGp2HbqtPGTGWXXQ
Message-ID: <CAJiLh+2fK3XZn+Q+YPfnDLK+f5MhGFU_PkQFRUZMzHgL1xnR+A@mail.gmail.com>
Subject: Re: [PATCH v2] fuse: check the file's errseq cursor in fuse_flush()
To: kurath0307@icloud.com
Cc: miklos@szeredi.hu, joannelkoong@gmail.com, jlayton@kernel.org, 
	fuse-devel@lists.linux.dev, regressions@lists.linux.dev, 
	linux-kernel@vger.kernel.org, ericyunlinchiang@gmail.com
Content-Type: multipart/mixed; boundary="0000000000009a08b00663100397"

--0000000000009a08b00663100397
Content-Type: text/plain; charset="UTF-8"

Hi Yuxiang,

I tested v2 against v7.4-rc7.

Setup: fuse-overlayfs 1.13-1 (same package Eric used), a tmpfs backing
directory sized so a 1 MiB write fills it with about 4 KB to spare,
then your calls.py from the first report: write 1 MiB, then one of
futimens/fchmod/fsync, then close, and print what each call returned.

Unpatched v7.4-rc7:

  write 1048576; close ENOSPC
  write 1048576; futimens ENOSPC; close 0
  write 1048576; fchmod ENOSPC; close 0
  write 1048576; fsync ENOSPC; close 0

With v2 applied:

  write 1048576; close ENOSPC
  write 1048576; futimens ENOSPC; close ENOSPC
  write 1048576; fchmod ENOSPC; close ENOSPC
  write 1048576; fsync ENOSPC; close 0

This is an exact match to the table in your first report: the
futimens and fchmod lines change from "close 0" to "close ENOSPC",
and the fsync line, which was never affected, is unchanged.

To make sure this was actually testing what it claims to, and not
just passing regardless, I tried a mutant of the patch that calls
filemap_check_wb_err() but drops its return value instead of folding
it into err:

  if (file->f_mode & FMODE_WRITE)
  	filemap_check_wb_err(file->f_mapping, READ_ONCE(file->f_wb_err));

That builds fine but reads back exactly like the unpatched kernel,
"close 0" on both futimens and fchmod, confirming the test is
sensitive to the patch actually using the errseq result, not just to
a patch being present.

It builds with W=1 and no warnings, and checkpatch.pl --strict on the
diff reports no errors, warnings or checks.

I did not test copy_file_range() or fallocate(PUNCH_HOLE/ZERO_RANGE),
which the commit message also says this covers; this only verifies
the setattr path (futimens/fchmod) and that fsync is unaffected.

The test setup was prepared with the help of Claude, an AI coding
assistant. I read the patch, built it, and ran every test myself.

Tested-by: David Fisk <lord.xidious@gmail.com>

--0000000000009a08b00663100397
Content-Type: text/plain; charset="US-ASCII"; name="0005-reply-fuse-errseq-tested-by.txt"
Content-Disposition: attachment; 
	filename="0005-reply-fuse-errseq-tested-by.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: a75769f516a125a3_0.1

PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PQpUSElTIElTIEVNQUlMIE5VTUJFUiA1IE9GIDUuClNFTkQgVE86IGt1cmF0aDAzMDdA
aWNsb3VkLmNvbQpDQzogbWlrbG9zQHN6ZXJlZGkuaHUsIGpvYW5uZWxrb29uZ0BnbWFpbC5jb20s
IGpsYXl0b25Aa2VybmVsLm9yZywgZnVzZS1kZXZlbEBsaXN0cy5saW51eC5kZXYsIHJlZ3Jlc3Np
b25zQGxpc3RzLmxpbnV4LmRldiwgbGludXgta2VybmVsQHZnZXIua2VybmVsLm9yZywgZXJpY3l1
bmxpbmNoaWFuZ0BnbWFpbC5jb20KU1VCSkVDVCBMSU5FIChjb3B5IGV4YWN0bHkpOiBSZTogW1BB
VENIIHYyXSBmdXNlOiBjaGVjayB0aGUgZmlsZSdzIGVycnNlcSBjdXJzb3IgaW4gZnVzZV9mbHVz
aCgpCj09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT0KRVZFUllUSElORyBCRVRXRUVOIFRIRSBUV08gTElORVMgQkVMT1cgSVMgVEhF
IEVNQUlMIEJPRFkuCkNPUFkgQUxMIE9GIElULCBFWEFDVExZIEFTIElTLgpETyBOT1QgQ0hBTkdF
LCBTVU1NQVJJWkUsIE9SIFJFRk9STUFUIEFOWSBPRiBJVC4KLS0tLS0tLS0tLS0tLS0tLS0gQk9E
WSBTVEFSVCAoY29weSBmcm9tIGhlcmUpIC0tLS0tLS0tLS0tLS0tLS0tCkhpIFl1eGlhbmcsCgpJ
IHRlc3RlZCB2MiBhZ2FpbnN0IHY3LjQtcmM3LgoKU2V0dXA6IGZ1c2Utb3ZlcmxheWZzIDEuMTMt
MSAoc2FtZSBwYWNrYWdlIEVyaWMgdXNlZCksIGEgdG1wZnMgYmFja2luZwpkaXJlY3Rvcnkgc2l6
ZWQgc28gYSAxIE1pQiB3cml0ZSBmaWxscyBpdCB3aXRoIGFib3V0IDQgS0IgdG8gc3BhcmUsCnRo
ZW4geW91ciBjYWxscy5weSBmcm9tIHRoZSBmaXJzdCByZXBvcnQ6IHdyaXRlIDEgTWlCLCB0aGVu
IG9uZSBvZgpmdXRpbWVucy9mY2htb2QvZnN5bmMsIHRoZW4gY2xvc2UsIGFuZCBwcmludCB3aGF0
IGVhY2ggY2FsbCByZXR1cm5lZC4KClVucGF0Y2hlZCB2Ny40LXJjNzoKCiAgd3JpdGUgMTA0ODU3
NjsgY2xvc2UgRU5PU1BDCiAgd3JpdGUgMTA0ODU3NjsgZnV0aW1lbnMgRU5PU1BDOyBjbG9zZSAw
CiAgd3JpdGUgMTA0ODU3NjsgZmNobW9kIEVOT1NQQzsgY2xvc2UgMAogIHdyaXRlIDEwNDg1NzY7
IGZzeW5jIEVOT1NQQzsgY2xvc2UgMAoKV2l0aCB2MiBhcHBsaWVkOgoKICB3cml0ZSAxMDQ4NTc2
OyBjbG9zZSBFTk9TUEMKICB3cml0ZSAxMDQ4NTc2OyBmdXRpbWVucyBFTk9TUEM7IGNsb3NlIEVO
T1NQQwogIHdyaXRlIDEwNDg1NzY7IGZjaG1vZCBFTk9TUEM7IGNsb3NlIEVOT1NQQwogIHdyaXRl
IDEwNDg1NzY7IGZzeW5jIEVOT1NQQzsgY2xvc2UgMAoKVGhpcyBpcyBhbiBleGFjdCBtYXRjaCB0
byB0aGUgdGFibGUgaW4geW91ciBmaXJzdCByZXBvcnQ6IHRoZQpmdXRpbWVucyBhbmQgZmNobW9k
IGxpbmVzIGNoYW5nZSBmcm9tICJjbG9zZSAwIiB0byAiY2xvc2UgRU5PU1BDIiwKYW5kIHRoZSBm
c3luYyBsaW5lLCB3aGljaCB3YXMgbmV2ZXIgYWZmZWN0ZWQsIGlzIHVuY2hhbmdlZC4KClRvIG1h
a2Ugc3VyZSB0aGlzIHdhcyBhY3R1YWxseSB0ZXN0aW5nIHdoYXQgaXQgY2xhaW1zIHRvLCBhbmQg
bm90Cmp1c3QgcGFzc2luZyByZWdhcmRsZXNzLCBJIHRyaWVkIGEgbXV0YW50IG9mIHRoZSBwYXRj
aCB0aGF0IGNhbGxzCmZpbGVtYXBfY2hlY2tfd2JfZXJyKCkgYnV0IGRyb3BzIGl0cyByZXR1cm4g
dmFsdWUgaW5zdGVhZCBvZiBmb2xkaW5nCml0IGludG8gZXJyOgoKICBpZiAoZmlsZS0+Zl9tb2Rl
ICYgRk1PREVfV1JJVEUpCiAgCWZpbGVtYXBfY2hlY2tfd2JfZXJyKGZpbGUtPmZfbWFwcGluZywg
UkVBRF9PTkNFKGZpbGUtPmZfd2JfZXJyKSk7CgpUaGF0IGJ1aWxkcyBmaW5lIGJ1dCByZWFkcyBi
YWNrIGV4YWN0bHkgbGlrZSB0aGUgdW5wYXRjaGVkIGtlcm5lbCwKImNsb3NlIDAiIG9uIGJvdGgg
ZnV0aW1lbnMgYW5kIGZjaG1vZCwgY29uZmlybWluZyB0aGUgdGVzdCBpcwpzZW5zaXRpdmUgdG8g
dGhlIHBhdGNoIGFjdHVhbGx5IHVzaW5nIHRoZSBlcnJzZXEgcmVzdWx0LCBub3QganVzdCB0bwph
IHBhdGNoIGJlaW5nIHByZXNlbnQuCgpJdCBidWlsZHMgd2l0aCBXPTEgYW5kIG5vIHdhcm5pbmdz
LCBhbmQgY2hlY2twYXRjaC5wbCAtLXN0cmljdCBvbiB0aGUKZGlmZiByZXBvcnRzIG5vIGVycm9y
cywgd2FybmluZ3Mgb3IgY2hlY2tzLgoKSSBkaWQgbm90IHRlc3QgY29weV9maWxlX3JhbmdlKCkg
b3IgZmFsbG9jYXRlKFBVTkNIX0hPTEUvWkVST19SQU5HRSksCndoaWNoIHRoZSBjb21taXQgbWVz
c2FnZSBhbHNvIHNheXMgdGhpcyBjb3ZlcnM7IHRoaXMgb25seSB2ZXJpZmllcwp0aGUgc2V0YXR0
ciBwYXRoIChmdXRpbWVucy9mY2htb2QpIGFuZCB0aGF0IGZzeW5jIGlzIHVuYWZmZWN0ZWQuCgpU
aGUgdGVzdCBzZXR1cCB3YXMgcHJlcGFyZWQgd2l0aCB0aGUgaGVscCBvZiBDbGF1ZGUsIGFuIEFJ
IGNvZGluZwphc3Npc3RhbnQuIEkgcmVhZCB0aGUgcGF0Y2gsIGJ1aWx0IGl0LCBhbmQgcmFuIGV2
ZXJ5IHRlc3QgbXlzZWxmLgoKVGVzdGVkLWJ5OiBEYXZpZCBGaXNrIDxsb3JkLnhpZGlvdXNAZ21h
aWwuY29tPgotLS0tLS0tLS0tLS0tLS0tLSBCT0RZIEVORCAoY29weSB0byBoZXJlKSAtLS0tLS0t
LS0tLS0tLS0tLQo=
--0000000000009a08b00663100397--
