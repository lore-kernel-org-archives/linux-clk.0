Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796867025;
	b=fS8CzrByrW6o5zCkyNSaS6w4kPEe2YWUoTO+pzIRF4GpyVearSla1eYePZEbjXjOXlWr
	 0gMulHuRV1+0AJBLFV4XtwyJm1CMOio89RbW+r4CrAXG2POEKVgF3D5tPE+AwEcyV3BPx
	 I+hdxt4hFk5ZJlP3hcac+kmtskk1xf75bfI+C6Pwxf50DpUDBgy7EsOQbiiNzK8T+CY6M
	 Jp/LSC5kb+mDlYAtwmjHvJFIi9nhuuEs97TGStutOaAMUNceyaaxoSh0AKSyOst8jyxhm
	 p1RZGc+KbZt/Bkkm/ymoai7K3v7joI9oeddls5M1h0C8AbCuxZVCNRXjDAMRYQdxcDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867025;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=l5HwXlzRAXGTApmw52DzYdosMsKaPMuikNFBN5GZA4Q=;
	b=VYtib+EjeiLRY+yrCw0xmthLSmOv+E2t70KPuQjM6OjrElDumn3gGoTvNhZAUXhPzjPV
	 7wSIAcQxjPBiy5r12L080hRmafC0GWa1ferMJEqvfrrkDQ9cRZq0nIJ30wrTSBlOpnJCe
	 /A0RdfwJiQVuethsVgooZzxevRRgbTlrs9eux1B+4L+FXCNul1kgv6AURcqTHVv9t4fr+
	 mxuNmmB1skC75mt+hAQQeOcF9DbxqxPvWESPRNprkqcRUilxr9xwhE39PZeiVVgzDWyqX
	 ehjAe+SQwF2ZjGazK0LDnSNJBvdtVSPxie1zcqjSZhTjdLn9DwowPPfsfSwgaHFyP6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdmLJJzN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80572606A31A
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 01:43:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdmLJJzN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 925421F00A07;
	Thu, 10 Dec 2026 01:43:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796867025;
	bh=l5HwXlzRAXGTApmw52DzYdosMsKaPMuikNFBN5GZA4Q=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=DdmLJJzNaFOwBYVv3pyJFGJZqEm2ivJf3j1XLei/HohjoiTsZ2vNY662I2EyIRaBP
	 Bl8+gfC6bIi8XiULVn/98D0viN0EMEg5DSIIGeShCTs+5dZS5wO4MJVm4xqGHGe2Qw
	 7ZLXo5Z43HspopM0dq3zY4K8lFHhowroaW9z0usk7ekVQ7t0PhOHfxHFaAVK1AhoVl
	 SgwLt+jhM2pNnc0/pURssHrxfiDWp4sXUnOf6g2ZAS18P/qhHe5/uwdO93H8oDbbEG
	 MVx8M5l7bwlopm+X7m+/VaAxREBztkA0ivJHBX9D+rcHqgRncMtSBJBaR+H3qim7XO
	 p9Ha4XByTPVkg==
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
Subject: Re: [PATCH v2 1/2] clk: Skip parent enable when reparenting
 unprepared orphan clocks
From: Brian Masney <masneyb@kernel.org>
To: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Brian Masney <masneyb@kernel.org>, 
 linux-clk@vger.kernel.org
In-Reply-To: <20261208-clk-orphan-reparent-unprepared-v2-1-d961c19c6cca@gmail.com>
References: <20261208-clk-orphan-reparent-unprepared-v2-0-d961c19c6cca@gmail.com>
 <20261208-clk-orphan-reparent-unprepared-v2-1-d961c19c6cca@gmail.com>
Date: Wed, 09 Dec 2026 20:43:31 -0500
Message-Id: <179686701165.360995.6777692436715784037.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=1552; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=KXjowPLqiHoGGO0y92ORIIRZCjJXw5lrqrEXEYz96TI=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLKlmI9MeHxy+bZ1jbWvfRgF3XrcXbbz6Zk8cUyTl513b
 ttybXfNjlIWBjEuBlkxRZYluUYFEamrbO/d0WSBmcPKBDKEgYtTACZiUMPwP45NZ3qeoNFxNV3x
 0sM8CV92TgxfL3lcViDj3TL1uFUH5jL8s91ln6kaMONULPOKKX7tkdU/2GY/ufPnTMGUtBan57t
 6eQE=
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

> Commit 99652a469df1 ("clk: migrate the count of orphaned clocks at init")
> reverted commit f8f8f1d04494 ("clk: Don't touch hardware when reparenting
> during registration") so prepared or critical orphans migrate their
> prepare/enable counts to newly registered parents via
> __clk_set_parent_before() and __clk_set_parent_after().
> 
> When an orphan clock has prepare_count == 0 and carries
> CLK_OPS_PARENT_ENABLE, however, __clk_set_parent_before() still calls
> clk_core_prepare_enable(parent) and __clk_set_parent_after() immediately
> calls clk_core_disable_unprepare(parent), even though
> clk_core_reparent_orphans_nolock() never invokes ops->set_parent() and
> has no prepare/enable count to migrate. On platforms where a parent clock
> is active from the bootloader (e.g. continuous-splash display paths) or
> lives behind an unpowered domain during probe, that redundant enable and
> disable cycle needlessly toggles hardware state during registration.
> 
> Only call __clk_set_parent_before() and __clk_set_parent_after() when
> orphan->prepare_count is non-zero; otherwise update the software tree
> directly with clk_reparent() under clk_enable_lock().
> 
> Fixes: 99652a469df1 ("clk: migrate the count of orphaned clocks at init")
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

Reviewed-by: Brian Masney <masneyb@kernel.org>

Jerome: I'm particularly interested in getting your feedback on this
since you worked on this problem before.

Brian

-- 
Brian Masney <masneyb@kernel.org>
