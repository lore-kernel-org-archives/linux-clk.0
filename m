Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267065;
	b=Eus+fE5EH6mgQv8tHqy/AblFjumGSO8MIM0HxzhUPcgNaFRDzi3Db7S0WLumyJSDn4ev
	 shiOwh+HdKQntdaWLqVmDsK+VMUi+aiyNq2Y/8MXzYfd3YtEuZVPMHQpy6Sf4HnC00e4A
	 GArjyz760WwIsE+c4x9vAyuNOOUqQob4R4TBsMZ4iSvId0lPXaO895ICIXl4ggYmq+WJL
	 bQMqLA18LaBj36kq50HDbPWepST60LUd4k2qYvVUbkBupZvsbS2vWyXAH8mfPStY7kf5p
	 ubpIQ3ZIfqgjs3wietLatyHliOSbno13lAKJwksThQ2qmww1YDL+fgZENnmIJeaNdqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267065;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=e/y28tr+WBNyiOHNJ7RLbGubW70OqYf17RLSMGGnVG0=;
	b=Aeub26y4+UO0/k4sX/jkiTllAt7Lpqhfun9hTMjC3Vsr/aWidTT/rvlqXS+tTT5tQFOA
	 agH1eLaS5r4Tk/9vCBwX7dBpuQrJzfKnpfX3KcsBjSawjfwjB2Dnl35B0uOkAWn2afcpB
	 iAR+E+dSUWDe3xpj7fitGkq04bWYPP4+7R61/etJACXusc74LZzmO5cLvF4Fh/US39SKm
	 cmiIYcU4HPQ5/goQ7RfieEhTdbBuIMP/RtTNf5ghXxZAnqw+5pRcgr+UhOeL26LTM/v0e
	 IkvmP1aPjHXrlzxtSERWEDofp1XCmoXBfVH/82xt8iRq0rgOGqzDMTZ1ZZ96E82xEaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AmBwC1qh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C9D7606A6BC;
	Thu,  3 Dec 2026 03:04:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AmBwC1qh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C1C21F00924;
	Thu,  3 Dec 2026 03:04:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267065;
	bh=e/y28tr+WBNyiOHNJ7RLbGubW70OqYf17RLSMGGnVG0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AmBwC1qh3MCTxU8yHcvK6KY4RxKm3yMJyU3VXS4Q6/3MMhCuHzV+frBFDfXbBsmlx
	 p22iwZuPgwgO3SIJ/cYD5N/8GtStD9+UX4+CCRs7YNYze9yEhBBggTGse1Wj21zZi1
	 /83iBhC2UPphPHOU6opTXFX2BX/BbnlQINkBt9g9UfGSGsTNM1ams2no/tucrWR7rJ
	 IzgCEbI/+UpWaUb/4BZV+FQ2W08sLIZNcAwu11Ru/KDHesTOH7s1uk3gAgH0aZgYzC
	 AH9ken8ff4FFM8m+CvP/9PXYEhYi4Fsf1tAFDLe/A6aFInPWPK4oK2I2JQB6g5m1A5
	 UFR3URGcbu2Yg==
From: Bjorn Andersson <andersson@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Tobias Heider <tobias.heider@canonical.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org
Subject: Re: [PATCH] clk: qcom: glymur-dispcc: Stop mdss_mdp and mdss_ahb clk_src from getting parked
Date: Wed,  2 Dec 2026 21:03:51 -0600
Message-ID: <179626703005.392760.139632945517046385.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261123-glymur-dispcc-park-v1-1-d636ef8e04f6@canonical.com>
References: <20261123-glymur-dispcc-park-v1-1-d636ef8e04f6@canonical.com>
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
Content-Transfer-Encoding: 8bit


On Mon, 23 Nov 2026 21:48:29 +0100, Tobias Heider wrote:
> Parking disp_cc_mdss_mdp_clk_src and disp_cc_mdss_ahb_clk_src at 19.2MHz
> kills the EFI GOP framebuffer. The EFI GOP framebuffer should keep working
> until the msm display driver loads, to help with boot debugging and to
> ensure display output when the msm module is not in the initramfs.
> 
> Switch both disp_cc_mdss_mdp_clk_src and disp_cc_mdss_ahb_clk_src over
> to clk_rcg2_shared_no_init_park_ops to keep the EFI framebuffer working
> after binding the glymur-dispcc driver, following the
> precedent of commit bc27dbefae6e ("clk: qcom: x1e80100-dispcc: Stop
> disp_cc_mdss_mdp_clk_src from getting parked") and
> commit 5285b0467578 ("clk: qcom: dispcc-sc8280xp: Don't park mdp_clk_src
> at registration time")'
> 
> [...]

Applied, thanks!

[1/1] clk: qcom: glymur-dispcc: Stop mdss_mdp and mdss_ahb clk_src from getting parked
      commit: 5d382732bd5a6b9ca5a9873a84c2f138a1577d28

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
