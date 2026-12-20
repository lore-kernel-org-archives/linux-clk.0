Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808744;
	b=xZc7GcbtdVqLd0Q6j2hhfXUWBW7zhS5pj/PFlJ96M/5AOeC6KaNOJ1jLzvQRfCURQf9B
	 AsKrbPuRJAuoaFG1vDjkuirwkdQ9W4zqo6KAamFIHeDdzTRnJIrjY1XOWbbcn3OAHv5Cj
	 M51LgS/tRv5F5LJY3EeAFmC3lqp0G6h8sUufdZOhYTdmV2IQ5hf4NS7z3Rdh3MMsgW0zL
	 4xiop5+gIsfu6+mlWRlbjFBBhjTFlYmpr4EiLX67S7XiHsHB7POnxG/bJG/ApylXHerUR
	 ydj6T2ZMbkuf2oLbNU3sAz4LdE+uABzB/DLGRaRXMrcVj4UdHn5Ka3wMnYan4jjVuOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808744;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xkCqym8FCp8ktPe4D4ohbRyK27U83dVnDXIwofyVPiQ=;
	b=mxHEXPi2yeC2fQ0PWoZRxYdzJvCln1OcY+FlJeis5quIJAfHJO8++7R2CKZIpAEeI+Vi
	 GFgOxIJiKR1MJkS7IOvyXx3Kqxt/+rJmz5NBbELooOrJLY5d4lvOtQ5VTFiJ+J2ujZomg
	 Dq89SF1UuJzWyhOHbeTvEll3iZnFFjymTDzDckB/hh3CuKlpNh0ZMTAzDwvjpg2O4zOsY
	 IVu8tg6Z9FnsrQ7wsGzkD1d6It6zZvbRu/rfgxC4J3/RxdK8CwRdrXN6PfGmpq7kxhXiw
	 DrulL7ny5E8Vaew7moWpicKlGCfl17s66FAtMiVtUKbK6gDwvasHBxDahbzpbJldW+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MiVV5ZVs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C0A9606A333
	for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 23:19:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MiVV5ZVs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E890E1F000DD;
	Sun, 20 Dec 2026 23:19:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797808744;
	bh=xkCqym8FCp8ktPe4D4ohbRyK27U83dVnDXIwofyVPiQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MiVV5ZVskuQxsjJBg9bjMQ5c58VWTcH6w4sI03dWjz/56kfqCrT4WDonriFCFoiQ3
	 nXmWm9mK48GmR2khHFNz3sIZmJcPjgZzLhLRgPWJLMCqBBTK2sO2mXH0y8Cx243GrL
	 dFJ//NYq40EnRAu5sO9O6FXStROK2N19iFEhA0wXCinIAIQqlb+E2WE/qCu90ns7Tx
	 5+zt2Oji+Cc9kDLriSogg9sz/6WP7TfZYHNCnLzLz4aeQyUcG8mzVNlA63kn07pOGL
	 CswcVNMfYys4mFlTzrhROgdGdl6dckdicKWgdi6N6g3XjA/kMicsdAZqKKTKu0Fmwx
	 iav05Q6aQ3TIg==
Message-ID: <sashiko-outbox-280709@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] clk: mvebu: unregister the CPU clocks before
 freeing them on error
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261220225839.275525-4-rosenp@gmail.com>
References: <20261220225839.275525-1-rosenp@gmail.com>
 <20261220225839.275525-4-rosenp@gmail.com>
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
Date: Sun, 20 Dec 2026 23:19:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: mvebu: commit message wrongly claims clk core points to
  freed clk_name
--

commit d3d7893c0d70eabeeef0d0e340de33ddbb46301e
Author: Rosen Penev <rosenp@gmail.com>

clk: mvebu: unregister the CPU clocks before freeing them on error

This commit unregisters any CPU clocks registered so far in
of_cpu_clk_setup() before freeing their memory on the error path.

> When allocating a name or registering a CPU clock fails,
> of_cpu_clk_setup() frees the cpuclk[] array and the names of the clocks
> it has already registered, but leaves those clocks registered. The
> clock framework keeps pointing to the freed clk_hw and names.

[Severity: Low]
Does the clock framework actually keep a pointer to the freed names?

of_cpu_clk_setup() allocates clk_name with kzalloc(), and __clk_register()
duplicates non-rodata init->name strings via kstrdup_const().  Only
core->hw remains pointing to freed memory, so "and names" can be dropped
from this sentence.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220225839.2755=
25-1-rosenp@gmail.com?part=3D3
