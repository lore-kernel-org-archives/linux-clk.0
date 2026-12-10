Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912756;
	b=Fj1yi7dhSv8Z4+t5i5quuVjUZx5LXfWWkgbce2l52rH62EBJ8m1uOCny8f6nBqy4HPla
	 /mKPXwI04WJ9+nnO1TwbluQtaX2KdTk3hteE+TYZucsZS75qHs2h/QpWrEcxWZrOyxyl8
	 CpMDfZl+Ik5ykpslKA9GyLlWnduFbx1Z9/mtAChPUjgTMCZMZrJTBk0lc7CGeaNyZ6rml
	 ickrl6Tb/fiad2ssEiUf9Tx4pAjwrvadDpGVy+t786cismjPjVdCyQjJVUN12jzMeRL32
	 PNYU6IszhBtP1mT5iWTxaxFcogSluplJFMaBoiZs7ppoEzzMsUZRVEsf/8xKN+YnXew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912756;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Jfe5YfJmH3UYZBnJD/9mKXRC8R/gYBSXgtc5K3yLywg=;
	b=rcgiEEp6LC2p3qPoIslxlydXr6O6DvyB5zzY/xN0gPnb2mKvp2eJeHK7EMMtuwa3pZXQ
	 sUNn6gZhjcHNXK34fgDF/N6oiiARxI9HX5yJiBi5+3WUBCOD2pwZwGLBbhLN0l44lUe5y
	 Uz4uPFnv+yGw4nGNRganJheLbFJgDlUzI6SkxiUv7hiHlX75IFajjIsQvIecFDY6Izcer
	 uQRGl4pP5wNLogGXAsS1a4c2pQtN5QXB/AfAfCz+V6FKUmhPdYaptydMqZztcuLXLllSh
	 SniF/aPdNRVGzgXxKDhWG72hSO5sk+wWbCdsKihLRDnr8mq4YAEmN8nIHga+6+i6BCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H5R+8yub;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB33606A31A
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 14:25:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H5R+8yub
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E60131F00A07;
	Thu, 10 Dec 2026 14:25:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912756;
	bh=Jfe5YfJmH3UYZBnJD/9mKXRC8R/gYBSXgtc5K3yLywg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H5R+8yubU0RMQcXKQYnLh2oJQssxhqHmNyG7KB0PMLzQIQbXEPXLAuvuw//YxI7BQ
	 fGDbHx+5asxN9OnFvbOXhr+6E1Nel3/DXxONIQHtwmMCuptQyVpohuqKezCm1b3kVs
	 RQA9udz+0dejMtn3VHNMZSf9IfioHoLhTLT+K1nnSR78s01K8HJPaA/ahREZ3qgG5x
	 56U8Otr3dpup9pDha0/pthBnbUzTNFn0u9UX+8UHEFFEiJEy9QklMVbxd6tkHRY0uy
	 OmsAbwYFs6bnFFkH13cdLSIWDmXXAlzbzK0O6CsFruIr5chPtp00dFCOunm0AZ3JqJ
	 XiQn4IwKCDLqQ==
Message-ID: <sashiko-outbox-261277@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 4/4] clk: Search clocks of ACPI device with its
 companion device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Cercueil" <paul.cercueil@bootlin.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261210140456.147872-5-paul.cercueil@bootlin.com>
References: <20261210140456.147872-1-paul.cercueil@bootlin.com>
 <20261210140456.147872-5-paul.cercueil@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 14:25:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: commit message contradicts clk_find_hw_dev() and omits
  acpi-clk filter
--

commit eff1ef1930cc70ffbe4ce2427b22c368f3080a05
Author: Paul Cercueil <paul.cercueil@bootlin.com>

> clk: Search clocks of ACPI device with its companion device
>
> If the device passed as argument to clk_get() has a companion ACPI
> device, use it to search the clocks, if we can't find the clock using
> the regular path.
>
> The argument for this, is that ACPI clocks are registered to clkdev
> using the companion ACPI device's name, before the regular device object
> is created.
>
> Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>

[Severity: Medium]
Does this commit message still match what clk_find_hw_dev() and
clk_find() actually do?

The message describes the ACPI companion lookup as a fallback after the
regular path fails, but clk_find_hw_dev() passes alt_dev_id into the
single weighted clk_find() scan.  There, an alt_dev_id + con_id match
(5) beats dev_id-only (4), and alt_dev_id-only (3) beats con_id-only (2).

Placing this in clk_find_hw_dev() also applies it to clock parent
resolution in clk_core_get(), not only clk_get().

The patch also changes clk_find() to skip wildcard p->con_id =3D=3D NULL
entries whenever con_id starts with "acpi-clk", affecting all callers
including non-ACPI lookups and clk_get_sys().  That change is only noted
below the "---" separator and is omitted from the commit message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210140456.1478=
72-1-paul.cercueil@bootlin.com?part=3D4
