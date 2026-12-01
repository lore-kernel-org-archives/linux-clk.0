Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129002;
	b=qy4QWZMXsy2xa/hMaEaKnCqmsirMG4QVRzNgOrbdJTRTGfFR8goF9wai4ayEftguJHUj
	 hlX5bh0+AIiBHr3lsl7nsqDWxVMqwyIztTX2iLo0966YSiX/NtCz2Jk8GFyqZl+2vzsy5
	 Qs43cyYqJT7b+ZcyHd2vu9PfZDEDX7sZbYDYkKkU2X+Cfbt7nafMBNAbnfBt2eGiwXTnB
	 NtQah/indQxEwMNoWldQRAgYup5P1HpMBLZGd+GmadTWQiTRXql8PTKpnnow1VzmAXAoX
	 N0SV0XsB1aybvaHBq3Q3laT5ErOr4TJs2xBY1wx7MB//rg4uaFNrFAVVRkqCLJDrkMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129002;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=qOxhFPGAHLuUVfAJIeqFj/W+yjWNOqQYxh80C4p9raY=;
	b=D7m6g9+PU+Pm8UwCchQNLte8eutUOQyAVL4MDF9NGqOQbQdimsOnubrvt7/fzoTONnLv
	 mU53zCOPQTe226LYnHej1S2DIbJFUSd1226oTSzCwr2YGat5o6mMKvntGwtEwr2MNGuVA
	 7PcDJWXX0B1odwiTOqQ4SmCbWNX5wcnGZiAeaSptsIt7xDfZyA4i6bgWDvn8hlbvP0mfu
	 AKBOqI21lLoq0asoQmRgE0wAnppd33DJXPudXEucpfnhtzWN2YXVSSRTZMIZRO/O+yw/s
	 F3CtIl9umffWynbZGkJ9DK3vkeVrIuUPMll9A/0d8Gmq/n6W+dmwsogQDsFXI1P4Iuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0Ey1Ycz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 569D6606A327;
	Tue,  1 Dec 2026 12:43:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0Ey1Ycz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BA4B1F000C1;
	Tue,  1 Dec 2026 12:43:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796129002;
	bh=qOxhFPGAHLuUVfAJIeqFj/W+yjWNOqQYxh80C4p9raY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z0Ey1YczF6Fomb8i1qmVlIU4nIBPwYsSZIr7OjfbR73nNVAuN2teko07Fw9qVzkQ/
	 eQ2jOov3vR2CLb+72jNz4cYBr3JVaMQbugtVDKQGBofb9l8ghlC/I9j/DfCoCdhAYY
	 kCdn8Bh3ZjaXAlMvbZ4oieW4jLpmdac3jOXTDPmNgARDChwc5Y7pYGhDG7QAjh4qU/
	 h4ymtY5MzIhpMSTaFPimx3RtMJzDIna3kj8uhT6+JEcLOc/RbJpq6aRablUnARyXh8
	 owonHbkOrgmZBJ3mpXUfLm3Gs4FaTDxXevLXI4+UGIf8WAzSrEuZ9expwgPorDXGpY
	 Fz+pI5KQM+z9g==
Message-ID: <sashiko-outbox-243301@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 3/8] thermal/qcom/lmh: Switch to match data for SoC
 CPU-to-node mappings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sreeshankar K" <sreeshankar0910@gmail.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261201-sm7250-v16-3-ff2a373e16d3@gmail.com>
References: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
 <20261201-sm7250-v16-3-ff2a373e16d3@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 12:43:21 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] thermal/qcom/lmh: commit message names lmh_soc_map instead of
  lmh_cluster_map
--

commit 45213d820bf8917087383ba68615081aa9109d3e
Author: Sreeshankar K <sreeshankar0910@gmail.com>

thermal/qcom/lmh: Switch to match data for SoC CPU-to-node mappings

This commit replaces the hardcoded CPU-to-cluster node ID mapping in
lmh_probe() with per-compatible match data containing both algorithm
enable flags and CPU-to-node mappings.

> Address this by introducing an SoC descriptor structure (struct
> lmh_soc_data) and an explicit mapping table (struct lmh_soc_map)
> associated with of_device_id match data.

[Severity: Low]
As reported by Konrad Dybcio on v15 [1], the commit message refers to
struct lmh_soc_map, whereas the patch defines struct lmh_cluster_map.

[1] https://lore.kernel.org/r/e6a3b908-3387-4fe2-bfc6-f762ef8a9ca0@oss.qual=
comm.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-sm7250-v16=
-0-ff2a373e16d3@gmail.com?part=3D3
