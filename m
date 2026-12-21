Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861338;
	b=PToU+5uHB9/UFBIJMR9432uLaSw3tSzbZsGrMxmOuYX21QmZ8qea5ICd8FwSQiWZvraH
	 q5icpVIW/ITNy/cfBaivUptsVqCZM+L4dYY3B2RQDwHT8R0YS9/LEXLy3LP/UDjtuw87p
	 biJVxJjfw6Zren6JSb3fjAdXmixZRwu1DflE3E0tk2ErWl6NI2olwH1d7aeAG5j7OYEK5
	 TzqgUQkYEhyPaBlZfKl9+bgf43MC2kAuj8dgmYPKEB3dT26Jf8U1An7wSbu91Dfo4JHC/
	 tk+u9RukLsfOu0FtF3EPWRmAU1iqKd62D9301YXVfcIoNd0a5QpXEL+nCdBVUGQG3+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861338;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5jsDEeILNu4Y0XTxPa3tJHZZCLi/lQx7y7863QJvESw=;
	b=jF2KLmdmfrNg2TxuSbtX2t79ik9uNA6DdD+SiFBPS8DdP/chOevmPHf/XEzAuHdWmYhZ
	 LBsRjzIvvMEhoP7Tsu3yEFTOc5nblvkoV2YNf2jiTHcpJQfBx2Dq01bCqKYwZMVI3bf6z
	 gn0yfOi4uEpN0qzof9oYlEOSxIllaYkO5/om6aaWoUwV4tOyeynQz1AHS4BbJF9J/HVxj
	 tAe9YlzQJ4DFwg4h2GHytcwlBzEpefbyY9eGO1WkiNiZgBQR06TZIH4xgdfOwD/UjmOod
	 GirZ72PUDJkvB58OLXA9bFWyh3cNd3vLdtUMEPmBxKDxMmTEDcv1q6JhlTIygZN1y4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=be3GMxqA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41FB1606A31A;
	Mon, 21 Dec 2026 13:55:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=be3GMxqA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3E431F000D9;
	Mon, 21 Dec 2026 13:55:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797861337;
	bh=5jsDEeILNu4Y0XTxPa3tJHZZCLi/lQx7y7863QJvESw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=be3GMxqAxHn6uJg9lRBHX21gVEjdOv1YT/5K1vvFS8DHpG2W/SqJW5Hy7cvXPmkkG
	 fe68FSlq3gPGnVO4jc6MsV+mWzh0JERM4DQ6cSRpfXNsI48dUX8H6xWGjtEFM1uLh+
	 MCUakIztF2gT2msh3tml+6pxOCGXZRiSeIlkTBa1glbTTTGOpFYdhp2gzKREU2pc6Q
	 Cusw+vxQPTgaZchthgT8oaOss1ITTOkF3OXgvWcZYvON/QWT5wHjozNYOW+aASNGdT
	 Zi6T5YOx2wjgru0hu7Ed0pCM644Gsm2GgfRrChRQnBahwXAsywKELn+ze5/7l+iX7H
	 Phzax9vzhI3mA==
Message-ID: <sashiko-outbox-281756@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 15/18] clk: mediatek: Fix MT6797 onecell IDs after
 common probe migration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Akari Tsuyukusa" <akkun11.open@gmail.com>
Cc: =?utf-8?b?b3BlbiBsaXN0Ok1FRElBVEVLIENMT0NLIERSSVZFUlM=?= <linux-clk@vger.kernel.org>,
 =?utf-8?b?b3BlbiBsaXN0Ok9QRU4gRklSTVdBUkUgQU5EIEZMQVRURU5FRCBERVZJQ0Ug?=
 =?utf-8?b?VFJFRSBCSU5ESU5HUw==?= <devicetree@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221134402.3672780-16-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
 <20261221134402.3672780-16-akkun11.open@gmail.com>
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
Date: Mon, 21 Dec 2026 13:55:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: mediatek: Fixes trailer cites non-ancestor commit
  2114f670b8f7
--

commit 376ae8046c393aba285ba66f0bbf0aa6d6fe6e01
Author: Akari Tsuyukusa <akkun11.open@gmail.com>

> clk: mediatek: Fix MT6797 onecell IDs after common probe migration
>
> Migrating the MT6797 topckgen, infracfg and apmixedsys clock drivers to
> the common probe/remove helpers stopped using CLK_*_NR for onecell data
> allocation, causing out-of-bounds registrations due to missing dummy
> slots for ID 0 and several unimplemented clock IDs.
>
> Add the missing dummy slots so all clock IDs stay within bounds.
>
> Fixes: 2114f670b8f7 ("clk: mediatek: mt6797: Switch to common probe/remov=
e helpers")
> Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>

[Severity: Low]
Should the Fixes trailer reference the merged commit in this branch's
ancestry instead?

2114f670b8f7 ("clk: mediatek: mt6797: Switch to common probe/remove helpers=
")
is not an ancestor of the baseline commit, which breaks automated stable
backport and regression tracking.  The merged commit that migrated
clk-mt6797.c is:

  Fixes: 9634d005cc59 ("clk: mediatek: mt6797: Switch to common probe/remov=
e helpers")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221134402.3672=
780-1-akkun11.open@gmail.com?part=3D15
