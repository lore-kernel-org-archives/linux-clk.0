Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683747;
	b=FpkkCUuv57lzQj/lOgSyNUZ1MRzEQWIpi/oQNtEnO0X3UupBMlyw1IBZnltcKt5EN+ld
	 2u26YCVTNiMsheU9cyvx64xrwmMRsjDYGlsyroR6jXRsPR06kETxjuWK/HTdKVnImIPvz
	 yRZdBTQb3z7mLcIqev421cPjm9rQuuDy1UElsxjVsLOTzrkwLnG5Cg3pLIAxf+odId+3G
	 jVprsoKrUr4tzcILIKqiEXUSle/B0ZFTsZfU0ltyfT71JavGEDYMOVWDAUiz2L/vv3sjO
	 xzwl7iY7TdG4vBCymXdDAY2BA6ugL+Z0QFjttCnnCbKni0LZp6nssuEcbRoL4FdtCBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683747;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=442CmgXEm4Gk/hXn7JKYAzUQGRGC3f56uss5FSiU+PM=;
	b=koS1OFxde9BSIVEZ/lsik/i3u/ijH5q4BvOFUOuttUwz02QzyMcobDweUSvcLo0hTxw8
	 To6USr26pDJZ1ZCfSV7fLBbGua+kDTdrYRePot5GQJ1tQuvHs5b7QxwbW/b+mD4SDBNlt
	 +DHPxHAeBrlv6uQwMP8ZMUhQUTyIAunYODo98IyUwzrZGqAzKwlw3khYGxrSX0EgIWVmo
	 0vmcaT6VutLM7TcBbYy/J8MSRftmXLkaKCg/JBqwiIOH23TaTcUGpQP6DHuajEUprofxJ
	 xUNw6gCgek93Nt9USr458EwG062Z9liryh5MOal5TN93HM/6iz7VgVS8uvvloyyW0XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qtw446eJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 749A0606A6B0
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 22:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qtw446eJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 044951F00936;
	Mon,  7 Dec 2026 22:49:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796683747;
	bh=442CmgXEm4Gk/hXn7JKYAzUQGRGC3f56uss5FSiU+PM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Qtw446eJbe0Ee/mMhLs1iqmUVYAUPaT6yqIOW6elx1j14Ab251UG2shiJAvmmKldl
	 lB68rYIrkYD5C5p6JlyPgFpgl1IZwf8C68ZfIsvHP3TrPR3aWzJYf0OWfntSQtcIUc
	 57BrFiHRy6khAdXfvyNTvD3pEMSurcKoLWWSzwxgw5VV0ElJ4D9+FFHUG+Fdt5X9/L
	 73JuZGB+ln6Gu5YVBkl/LOilcY5ogbS8+IODV0rYjqvqsJ35fmxca3bFrliWpazvUK
	 uDTUkfhj6x+niKbpoI3z30rrGVdh2Uo5R60ER+N13VqjkDbGTsekO5h9bBo/YUsnq3
	 wRip7I7IC3gzw==
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/3] clk: zynqmp: Fix off-by-one loop bound in
 zynqmp_clock_get_topology()
From: Brian Masney <masneyb@kernel.org>
To: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
 michal.simek@amd.com, shubhrajyoti.datta@amd.com, linux-clk@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, git@amd.com, 
 Beesam Sridhar Sagar <sagar.beesamsridhar@amd.com>, 
 Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261201064353.238312-2-radhey.shyam.pandey@amd.com>
References: <20261201064353.238312-1-radhey.shyam.pandey@amd.com>
 <20261201064353.238312-2-radhey.shyam.pandey@amd.com>
Date: Mon, 07 Dec 2026 17:48:57 -0500
Message-Id: <179668373732.43109.16915944340202119844.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=692; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=wFwnkMPr1aa/hi3+JNMvLddctnloRZqJ8rMqUhJrZ3U=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFzW/tenfvlo7Kre7on34hLrMfeWi7eyq+eqh4szr/7
 w+N/Qf7O0pZGMS4GGTFFFmW5BoVRKSusr13R5MFZg4rE8gQBi5OAZjI+x0M/1MPF9c+mfk+t11s
 JyNj1h3l17q/Flz1r2pKXHknpuVmowojw3fBKcKy4T8V9BTuNxtcPs5WPNcs5bxi9ewAnrVaU/M
 O8gEA
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

> The topology fetch loop iterates while j <= MAX_NODES, allowing one
> extra iteration that queries firmware with an offset of MAX_NODES and
> writes into topology[] past its MAX_NODES-sized bounds via
> __zynqmp_clock_get_topology(). Change the condition to j < MAX_NODES
> so the loop never issues a request that can overflow the topology
> array.
> 
> Fixes: 3fde0e16d016 ("drivers: clk: Add ZynqMP clock driver")
> Signed-off-by: Beesam Sridhar Sagar <sagar.beesamsridhar@amd.com>
> Signed-off-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>

Cc: stable@..

Other than Prasanna's comment, the rest looks good to me.

Brian

-- 
Brian Masney <masneyb@kernel.org>
