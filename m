Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797378523;
	b=Bk5rnLlNjbGmRKvt2Db8yEELga1nUR4LSDhYeqVKsaGKf74fp9katUzZgg06pjNk7A7/
	 wUz4NM729PdZ/Bqa1HNAN4HGp7SHyeAjIm/Zxws30MSrOqG4ATaokRH/SmUgP1Ceup6eE
	 E/k/HSV+bLXJxIHABZs05Nyd8QYilMMusPt/7KwOuwbZcIf/7zNNdaRFHTP7Yo5DayUR1
	 a6kpnYLgrl4H01eONrorTMVTxiP8m59XouuTurNqxfWYUTfTUuO/sy9ej8kj9U9p+zx6h
	 +vjt8jBAWVykUGceud+X8b9QDHl+6WbDXnBQ65cAuM9C9ZXNXZj9Plv0IDkRbejQ4Tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AwLS5GHeUZ5dykTqVRpiDjROrao0cjU956GwXTOYJ34=;
	b=OaHeL9YWtiQ0FqacPhDUKUNfmzywOz9qnyObhXWJwDUHuZ2KOsXP820td9M1cchruUAX
	 3s31w3hz6qus8Rjy+BHMMfHIa5E5gJDzBtrZwA5Bfz15dA14V8fBreQ4+10dSPulrKHgg
	 Z5nUrtixVly9THxFuJR1yhTJgqYnMLK7QneGg2D9pU5J5hEvPiQQrAmfAgb+mov3/Fgxy
	 hrg8VedBVzJIu3/dwBihDY/xDufEEUS+IzreMnAmZRGq6HnLBfWpGPiHHOaK5fLREU1i2
	 86WjhmeNxMZhA5Fb6qgvbPCP9MGqYt4AiW9rbvCXcpZrtzOUtZ8UZYYTV64xN+7Gzvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lO6lY78j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79098606A321
	for <fuse-devel@lists.linux.dev>; Tue, 15 Dec 2026 23:48:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79098606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lO6lY78j
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so12244805e9.1
        for <fuse-devel@lists.linux.dev>; Tue, 15 Dec 2026 15:48:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797378522; cv=none;
        d=google.com; s=arc-20260327;
        b=Bze/n9i7tnsp0FWFNeiH5e0TTCfPTH/bI5q8Xk0ZIVhODBSdhCdZJ46HtGOJ9JR/OV
         uBXVAB2vrX9xRD2OaXkkMDF/ZzBPG4ZXz8tbWmK+PRAoAr/b1zOC+i0Ie/V2Zy8nv4Ys
         OCXRt+3kJOrlxOb6X7Nk4JGqxkgCGo2LUKNqBoyQa/Zd4clx5VQtjI/hNKb6kJqbfD/r
         O33h6BP2QKoTulkjINT6dbL6EA0wGJ0nx1jdAYf7bzAGHspTVMCat82ZtMgR0Jo6eJrl
         /c+J+4VlkRBbzcwGVm4q55d3iLg9JJ95sf5ocP0OMj68DUPbEb2ElD3LBd0ZfyL/eIXz
         seSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AwLS5GHeUZ5dykTqVRpiDjROrao0cjU956GwXTOYJ34=;
        fh=L8lESFUSgBnksKmX7jSqxOhxZjw2Xn1zTbtRAkX5FKk=;
        b=nN3Qaeh8VkSF6naJ8ztb5EomTRr9c3+SbmGERdf3zxRYeILE7xQG+tGnZeNb6G7cds
         cDmtQgOm1XnHCOz5W3F+cOp8Y4L3rTytrPdLZdOF8nwSaIgoYw/sZcGZkLAeENyvWkAU
         x01rJRS70SeH8SAzXL0M6SS/pbkx0W89p1/gK9i2M5J5I5+vGFL57mgEdU/ZHQWia8Ti
         +9pAkzgWPs89KNu6re/qyp5M/V2a6qBf6qcgbNK6+4MFlLg4SVBvbFSVEImeEmbNqPGd
         HF0L/1Jm+wrFBEkrTH2Jg+wr2RLWySgUS9fOZj9PvLfuB3wp80Tq1Q9xd5ySuu7BmNPV
         mqQQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378522; x=1797983322; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AwLS5GHeUZ5dykTqVRpiDjROrao0cjU956GwXTOYJ34=;
        b=lO6lY78jFdESWpKHK52f1GRGNg9sC/VLzYn4kMTUJHCvjtMsAIdzQKOs18kiyqVBXz
         HkS9qGTodaf3H9Ad19iUEW9Aom4A5YEp8d0yCgSfGB+5YegSEcRMW6nApue+YQqJhjGH
         GoVId3+gDrzJsW6342gf5E29wJtHSN/lmeE7GU3g52MwflRjvyKw6SVnSLwoKrCazAbn
         1/cAMlJXAMxTQf8hy3reAttBmyiDyIhL39JYpGMF68N92yXRzhAjbZq8c4NkSEwL7dfF
         1aN3i9OJHIvsfANPmFCMGzX9yAIYrNNQOk96YP9iqc+JPMz6mNuaw+LVb/YORigq5rAI
         /HRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378522; x=1797983322;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AwLS5GHeUZ5dykTqVRpiDjROrao0cjU956GwXTOYJ34=;
        b=yxsm+cFQA3rHPzMBy7FKPYiGR+xgplRFfcsg2cQJYnzDOD1I8k8MpYMlUwUPLPhYVx
         Fi+E8QT+0jCGc1fLo9VUYIHnnozFta/OhVwzn9uHdSKFQ8ZXfQYLOn8qwXZwmVE9M3rx
         VsipHJJOzmjEWquFwqcZTmwyMExrZjUqc63aPbGVsKrX3Cty4aHdDPUQMFk3s/UZG5x/
         hLnB93YazgrTO1/fLDCKFaiSMJn9nSVgeW9nkQXV9ofVW0TCXY6WUMoM/fzaX4+G6JD9
         JtOYwRQHppcwplfL3daWBclwhLZasV4povLqQuvG3TRcw4h/D5l7PAMH4GQBPB/Gfiu3
         2zXg==
X-Forwarded-Encrypted: i=1; AL+hErHw8fyI3YrFlG2/QB4AS/0iCVSOP13Zho6As0+nyipZLeX+a0RHTb3Tspj6sZLSMLxU4AKUNUZRfT4M@lists.linux.dev
X-Gm-Message-State: AB4q+uEGQJWuFU1kc6vp41mQbGaogm16NO6gPJGFYZ5YGqSvLTZ6ex9p
	aQ9ELf1Fc8o/M3CxmL9O2bj0pzf/XN0rqik76whm/80he7+7e65Q3Z1BeXNETWuJpjd4eFWjBDl
	+FpUYiDIXTpqid4gp2p4ArEbgif4hcJ4=
X-Gm-Gg: AZFdTZcMr25oFp0g/gZb1fgoxrM+ktNhRp/JYSDs6fh2KN+x7scUEusQ84lXvqICbLf
	AVWGCOdLpfD1ZXxXT9DW0A5kUMDt8dlstQFqwm3ufA0RP7R+3Qj6rJgUN4Ig7ncIRy7mNsqqhST
	W9Y4pj9ttLM4+q74W+2MF9zUqQ6EyjbHJAFzHzRChwg1wKKmUpzR9Xs/SJ+OZQGyJulsu+SLyo0
	9de426BiS7fcXJw8MY2SV67vJNfNfggkdAkKuZkbdrfWcv6oQ+OviSzPRalrFo39B1ml2VZY816
	5PczJXFGC4v3UiS0dKVe8bt158D/ZSaPoMfWvDcidNbMvtLrQgp47icK3JXZcIo81+ki75EIDJf
	SJRxU1nZn3uT0GBbqiZQvwzzPlhm0h2ExPD1Jr+lJA4s2QYdSpkgUWjgQPKAmsjPMn+nQoQrGuo
	PpVKKolfPE6xqY1BjUV2s=
X-Received: by 2002:a05:600c:698e:b0:4bc:1cc8:9500 with SMTP id
 5b1f17b1804b1-4bd936aba30mr10312345e9.15.1797378521789; Tue, 15 Dec 2026
 15:48:41 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210-b4-fuse-wt-eof-v2-0-9d4e15c43dae@exe.dev> <20261210-b4-fuse-wt-eof-v2-1-9d4e15c43dae@exe.dev>
In-Reply-To: <20261210-b4-fuse-wt-eof-v2-1-9d4e15c43dae@exe.dev>
From: Joanne Koong <joannelkoong@gmail.com>
Date: Tue, 15 Dec 2026 15:48:29 -0800
X-Gm-Features: Aa3M54pgnnjP5kmUa4PhIk5lDqahqVl4Vjbjo-NBXHwAZVZ-TpyJYfmviu4gbHg
Message-ID: <CAJnrk1bC9aVCUceP2FQ=K=GsbdJ50O3+AGqh1t7pnqKr9dCDpA@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] fuse: update i_size before unlocking the EOF folio
 in write-through writes
To: david@exe.dev
Cc: Miklos Szeredi <miklos@szeredi.hu>, "Darrick J. Wong" <djwong@kernel.org>, 
	Christian Brauner <brauner@kernel.org>, Shuah Khan <shuah@kernel.org>, fuse-devel@lists.linux.dev, 
	linux-kselftest@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	regressions@lists.linux.dev, Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 10:21=E2=80=AFPM David Crawshaw via B4 Relay
<devnull+david.exe.dev@kernel.org> wrote:
>
> From: David Crawshaw <david@exe.dev>
>
> Since FUSE writeback was converted to iomap, a write-through write
> that extends the file within the folio holding the current EOF can
> lose its data if writeback of that folio starts while the FUSE_WRITE
> request is in flight.
>
> fuse_perform_write() copies the data into the page cache folio, unlocks
> it in fuse_fill_write_pages(), sends FUSE_WRITE, and only updates
> i_size after the reply has arrived.  If the folio is dirty, writeback
> can lock it in between, and iomap_writeback_handle_eof() zeroes the
> folio from the old i_size to its end.
>
> Depending on timing:
>
>  - the page cache is left with zeroes where the write's data should be,
>  - the FUSE_WRITE request itself carries zeroes, as its pages are the
>    page cache folios and are only copied when the server reads the
>    request, so the server stores zeroes,
>  - a later writeback of the zeroed folio overwrites the server data.
>
> In each case the write returns success.  Before iomap, FUSE writeback
> never modified the folio and cropped the request to i_size at send time,
> so this window was harmless.  iomap, on the other hand, expects i_size
> to cover the data in a folio before the folio is unlocked, as
> iomap_write_iter() does for the writeback cache path.
>
> Fix it the same way for write-through writes: keep a folio that
> straddles i_size locked over the request when the write extends the
> file within it and update i_size from fuse_send_write_pages() before
> the folios are unlocked.
>
> The locked folio must be the only folio of its request.  The earlier
> folios of a request are unlocked, and fuse_send_write_pages() waits
> for their writeback with the locked folio held; writeback locks the
> folios in order and does not send a batch until it has the next folio,
> so with a big_writes request spanning a dirty folio below i_size and
> the EOF folio, the two would wait for each other.  So a request stops
> before such a folio when it already holds some, and the folio starts
> the next one.
>
> Reproducer: a thread repeatedly stores into the EOF page through a
> shared mapping and calls sync_file_range(SYNC_FILE_RANGE_WRITE) on it,
> while another thread pwrite()s a few bytes past EOF within that page;
> with a server that delays FUSE_WRITE by 200us the data was lost in
> 493/500 runs (the selftest added in the next patch fails reliably), and i=
n
> 0/3000 runs with this patch.
>
> This patch written with an AI coding assistant (Shelley using Opus 5.5).
> I reviewed and tested it.
>
> Fixes: ef7e7cbb323f ("fuse: use iomap for writeback")
> Cc: stable@vger.kernel.org # v6.17+
> Signed-off-by: David Crawshaw <david@exe.dev>
> ---
>  fs/fuse/file.c | 37 ++++++++++++++++++++++++++++++++++++-
>  1 file changed, 36 insertions(+), 1 deletion(-)
>
> diff --git a/fs/fuse/file.c b/fs/fuse/file.c
> index 993a1d2b315..6bf9bbda623 100644
> --- a/fs/fuse/file.c
> +++ b/fs/fuse/file.c
> @@ -1287,6 +1287,15 @@ static ssize_t fuse_send_write_pages(struct fuse_i=
o_args *ia,
>         if (!err && ia->write.out.size > count)
>                 err =3D -EIO;
>
> +       /*
> +        * Extend i_size before unlocking the last folio, so that writeba=
ck
> +        * cannot see the newly written data beyond i_size and zero it.  =
See
> +        * fuse_fill_write_pages().
> +        */
> +       if (!err)
> +               fuse_write_update_attr(inode, pos + ia->write.out.size,
> +                                      ia->write.out.size);
> +
>         for (i =3D 0; i < ap->num_folios; i++) {
>                 struct folio *folio =3D ap->folios[i];
>
> @@ -1305,6 +1314,7 @@ static ssize_t fuse_fill_write_pages(struct fuse_io=
_args *ia,
>  {
>         struct fuse_args_pages *ap =3D &ia->ap;
>         struct fuse_conn *fc =3D get_fuse_conn(mapping->host);
> +       loff_t isize =3D i_size_read(mapping->host);
>         size_t count =3D 0;
>         unsigned int num;
>         int err =3D 0;
> @@ -1334,6 +1344,22 @@ static ssize_t fuse_fill_write_pages(struct fuse_i=
o_args *ia,
>                 folio_offset =3D offset_in_folio(folio, pos);
>                 bytes =3D min(folio_size(folio) - folio_offset, num);
>
> +               /*
> +                * A folio that straddles i_size and that this write exte=
nds
> +                * the file within is kept locked over the request (see
> +                * below).  It must then be the only folio of the request=
:
> +                * the earlier folios of a request are unlocked, and
> +                * fuse_send_write_pages() waits for their writeback with=
 the
> +                * locked folio held, while writeback locks the folios in
> +                * order and does not send a batch until it has the next =
one.
> +                */
> +               if (ap->num_folios && folio_pos(folio) < isize &&
> +                   pos + bytes > isize) {
> +                       folio_unlock(folio);
> +                       folio_put(folio);
> +                       break;
> +               }
> +
>                 tmp =3D copy_folio_from_iter_atomic(folio, folio_offset, =
bytes, ii);
>                 flush_dcache_folio(folio);
>
> @@ -1366,7 +1392,16 @@ static ssize_t fuse_fill_write_pages(struct fuse_i=
o_args *ia,
>                 if (tmp =3D=3D folio_size(folio))
>                         iomap_folio_mark_uptodate(folio);
>
> -               if (folio_test_uptodate(folio)) {
> +               /*
> +                * Keep the folio locked until the reply if it is not upt=
odate,
> +                * or if it straddles i_size and this write extends the f=
ile
> +                * within it: writeback zeroes a folio beyond i_size
> +                * (iomap_writeback_handle_eof()), which would wipe the d=
ata
> +                * just copied, both in the page cache and in the request=
,
> +                * while i_size has not yet been updated.
> +                */
> +               if (folio_test_uptodate(folio) &&
> +                   !(folio_pos(folio) < isize && pos > isize)) {
>                         folio_unlock(folio);
>                 } else {
>                         ia->write.folio_locked =3D true;
>

I think ideally we want to limit how long a folio stays locked,
especially across server round trips and especially with large folios.
The EOF folio having to be alone in its request also adds an extra
FUSE_WRITE server round-trip for writes that extend beyond it, which
if we could avoid having to do that, would be preferable.

imo the cleaner fix is to have iomap skip the zeroing for fuse. afaict
iomap zeroes the EOF folio beyond i_size because block filesystems
write whole blocks and anything past EOF in that block would otherwise
end up on disk but that doesn't apply to fuse, as FUSE_WRITE is byte
granular and writeback already guarantees nothing past EOF reaches the
server.

Or another option I see is to just update i_size in
fuse_fill_write_pages() before the folio is unlocked and roll it back
if the server fails or shortens the write.

WDYT?

Thanks,
Joanne
