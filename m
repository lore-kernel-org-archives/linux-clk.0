Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189865;
	b=CzFJflewrqSPQzdxUhSPn9L4hA3FzxxCLEoaj6R1dwCRjrWAm9yOhsNDSCvX3hRAWEXQ
	 8Flv06FhtbG2fZj1NeLrVKTZIuJGtw+mOJcUTXcbNmT56oIw8v99xDh68BqEBh9xuGSbR
	 C0aPe+Kwah5cZkw+BWRPEFGBb+yPus+T0d5h9ruOJf5vxM6p8wGhgik8pMH72IMyEHq7m
	 iZeszCB1F2Nc0+mRc5sF9ImK6kefFJB+kjFrCER5Fi9nVYK7rJWw6lxxybaXbvEJxMH1Q
	 Jm1KNWEQutPD3sXm9YeBemgYVoZB9eCF46kN+7m8Y1h0ripeBxC75yaeL+ViZb1Aocw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189865;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zG86lOBr+UsN/+2Zf/C4sAJ6j+uQQCudpOf8JzK8x38=;
	b=4hxWvq2Hd9Fdm+e6qhGdVjR+OI3oAvz8ULn7hAGql3KP2TZ9wHksqoHOacc2MOcazBNM
	 9BI846dpTWZaGQ7U9OpPsabzODDdGnCd9p+NdG42i+6M12Q/gG+82g45kBHwRICabbxYi
	 HZW8tdIIoHd5b1PFzQ3Q8B6FCUlIJ1A1u5Rencz6QT7km1DgX+BDpG+FIyVcyDuKg2BqK
	 4mlY7z/CfMmHvgN5ey9ng23RR3K0kPB8ji92TRySIK9WIKBFk5p+rsnb0l4r+UNIS12ET
	 ZzU4rs/62krJFydswsiGFqeKSjuFgAGJCueoDvLXw/FKPKNmOH6V2/hh7nqcah5ZmKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KMOC9oN7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCE5D606A31D
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 19:24:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KMOC9oN7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 433A81F00936;
	Sun, 13 Dec 2026 19:24:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797189865;
	bh=zG86lOBr+UsN/+2Zf/C4sAJ6j+uQQCudpOf8JzK8x38=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KMOC9oN7eIEfHotFagBoDVsuGvsed83g1Thks/oM1CD27pxZd7LxgEizDu4CbCVbg
	 k0WBRcVV166ANaNMwFkh257hC4frYPoHHTBmjhEJX65ShpsICWgKWONHCjFpT0H0hX
	 2gIm/Jwh+oKfjthW5cbgu9ytCzOD+x6kDn4RpXZddUa9lovjuRYirQuHRBQ0qcBdW5
	 DBWjs+2CGfqZCQore0zj28QVmtB1fPcTJBWXv8TTAjvT3W1dY9l8kRugyea5VLJ5g8
	 Q9NHMLSZ3AIbYFaYnEMq32XRQiIUwB69HwWTkMk6jNrRbfdgAgWjXBoOvJ0r+h+0av
	 O8fNN8nX73mlg==
Message-ID: <sashiko-outbox-267184@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] clk: don't enable parents when reparenting an orphan
 clock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yong Zhang" <zy349931@163.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261213191456.29032-1-zy349931@163.com>
References: <20261213191456.29032-1-zy349931@163.com>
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
Date: Sun, 13 Dec 2026 19:24:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: Fixes trailer cites fc8726a2c021 instead of 99652a469df1
--

commit 49bbca5f6394e1a4301533f3d4599506807b564a
Author: Yong Zhang <zy349931@163.com>

> clk: don't enable parents when reparenting an orphan clock
>
> clk_core_reparent_orphans_nolock() uses __clk_set_parent_before() and
> __clk_set_parent_after() to migrate the prepare and enable counts of an
> orphan clock to its newly found parent.  No clock op runs there, the
> hardware mux is not touched, yet the helpers enable and disable the old
> and the new parent when CLK_OPS_PARENT_ENABLE is set.
>
> That is unnecessary and can fail: the parent may be a PHY PLL that has
> not been initialised yet, so clk_core_prepare_enable() returns an error
> and the matching disable then warns about an unbalanced refcount.
>
> Only enable the parents when the mux is really changed and leave the
> orphan path to the prepare and enable count migration.
>
> Tested on the Xiaomi Pad 6S Pro (sm8550): the DSI PHY PLL is no longer
> prepared during the orphan reparent.
>
> Fixes: fc8726a2c021 ("clk: core: support clocks which requires parents en=
able (part 2)")
> Signed-off-by: Yong Zhang <zy349931@163.com>

[Severity: Low]
Should the Fixes tag point to 99652a469df1 ("clk: migrate the count of
orphaned clocks at init") instead?

At fc8726a2c021 ("clk: core: support clocks which requires parents enable
(part 2)"), orphan reparenting did not call __clk_set_parent_before() or
__clk_set_parent_after().

Those calls were added by 904e6ead02dc ("clk: migrate ref counts when
orphans are reunited"), removed by f8f8f1d04494 ("clk: Don't touch hardware
when reparenting during registration"), and reintroduced by 99652a469df1
("clk: migrate the count of orphaned clocks at init").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213191456.2903=
2-1-zy349931@163.com?part=3D1
