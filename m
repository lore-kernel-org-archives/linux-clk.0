Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413351;
	b=gG3yzyW9ccD5GrBjY8Z1bHQsSup1TgEGSqeH1teJgjRIbd7qgFmMVunQd7GnhoDdCO0g
	 ZuzM9ERt5Rt/qiVdYszoXTVxGHtX7sHDrmG2NN/Z6fTD6w44n1orZR0Bv1AQJTUjuhSBn
	 JidyzZ4mlmN/l5BNo3RLOliaVxwgWo1axkKx9mPYmV8P6Dzq8C1JShtv4jmupBnsP8cK5
	 GgsVC6PtOGTljR8kq8xL0mujN40sBO3tm1/vx4uPPqR0JhgkLckQWxHrvv2O4EwUaTBDs
	 MDHnP5WBkHdqUVkt75h07yLu9qTux4PgJiFles9KUaLltQoBS7tl9XT9NICs2YJXUEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413351;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VUo2JF3B9t0fZOWtUB0LudST2u5qNbDKkB7Sy+JIWMU=;
	b=CNGB9f+4rV2FQeTlQF6xPXGwBrLC5yar1P2rLNVTrt3cwvG1DWv4xJ0Nkn3tBuZQ9Rxl
	 tE3N7WPuO1CelA0lImb6MI8rjui/VxzHKkLzLJzAo4mOH9mLcSK67J3zvZGhKKHkCP6bv
	 ryEq9Ru47Z8lo5mSsPex+0ZnNmn0kANqTwBDQIM6BfUtH/tRXq9nsm8h/LdgPJvxk7B+P
	 6xUIdcGovSy+DXdO0iOiJMDxAQSUGgOVGy7pDV7oAgiidAkqLZeUwDMjfEvq5Wq0mYYFU
	 ZSoW4w6HYhUaHw5Z4Ug5y+G9WvLYD8bI5uDLCPaKLaKN0fix6how9P/R7tcWTzA/Y1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oCJRRDZD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50906606A32C;
	Fri,  4 Dec 2026 19:42:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oCJRRDZD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D54B81F00936;
	Fri,  4 Dec 2026 19:42:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413350;
	bh=VUo2JF3B9t0fZOWtUB0LudST2u5qNbDKkB7Sy+JIWMU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oCJRRDZDbMIKrtm8FE7xy+VuVC0xwiPud0vKarGhfYoxUXz74137PF4j90PkuepkG
	 EMyVrbHaxHFosHmEYNL0TX5g5OSsTp6haLaa1OYKg6vE1PrAzFvlOkTmZlYXjUfaDp
	 vXkb2HzapFQL/BWfUnDGRNt5jmPyYfoyl93BwfolR+BuqQIWe2S0ed2A9gUlFY4TDj
	 sFsSsWlVC45CEeW1cz61ay7rWeqRoBN/auA8DsDmjrGAp6VjSqKk/RX4ziJpqzWKVu
	 p+RusNVf1C1jzE01Yy3Rb1FY4Nw1A8+EDPb4EH0GmD6jIZOwAy8que8XJDixBLTuYW
	 SeUsmdL77bCog==
From: Bjorn Andersson <andersson@kernel.org>
To: Stephen Boyd <sboyd@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Taniya Das <taniya.das@oss.qualcomm.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] clk: qcom: gcc-eliza: Use retention for PCIe power domains
Date: Fri,  4 Dec 2026 13:42:05 -0600
Message-ID: <179641334340.1124094.5813334646139021365.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261011-eliza-pcie-gdsc-retention-v1-1-9349dba7e0b6@oss.qualcomm.com>
References: <20261011-eliza-pcie-gdsc-retention-v1-1-9349dba7e0b6@oss.qualcomm.com>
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


On Sun, 11 Oct 2026 22:59:35 +0300, Abel Vesa wrote:
> When resuming from system suspend on Eliza CQS EVK, gcc_pcie_0_gdsc
> gets stuck off when powering back on, preventing the system from resuming.
> 
> Use retention for all four PCIe GDSCs, as on SM8550, to preserve their
> state across suspend and allow the system to resume.
> 
> 
> [...]

Applied, thanks!

[1/1] clk: qcom: gcc-eliza: Use retention for PCIe power domains
      commit: 06a90c2879a9e04294a37baebfc768c3ab338d83

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
