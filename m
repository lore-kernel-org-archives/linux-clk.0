Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843618;
	b=bCYEa0ot0oDMaVo3d3MeYFLV68O+5shPrWiGs+vpKvpAoHnzbS12hH5Z5d0C9hnWhqCT
	 NcU5a5krGdBXBBwcX18kmj5/wxWO2xkufmgh4y7K7Qf0PZPw5Dl4k3FV5tkgOnAWaQy5W
	 +W42Ux+umnRvpZ0rNq7MKHAnGtUrIlboIW2zq6bcFgbWhFSNF6ruBnkKL/I81lykAZ+lf
	 InQ9lRZXQDMsjbVp5t/LiDRkwTXOCJv3SQaG0ztfmPZFfwiJWzVD9ChA/gxOHwjNFsT/4
	 XEkVYlZVhhYyPRDAngZmfG9QRU5/5/543hxASCvuZ2s9t51b3Za25ow3viuL4NjTJIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843618;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Gf3PMWmXFmcqiVYXe9oFHJWfJEghXu/6SoIEUIDhhME=;
	b=xnHb6D2roBV7eRR6q4JCeVUrXbF9pdyhi2UNs7KvZw145Avk4uLOPsUHwgNfvNYzQquC
	 LUAN8ZcBlocEWHUsDIYQGFmecsouMIcD/q0CLmYcJtlsijfN2HoNtccJkborbIIRCuDWT
	 LBtRGK8485xwtjc+rGXH0cLjx31G/Mnt/bJIWJG0e5FI+iU4pUVrawUMYQKiWIzCmadQY
	 lW0Yg9f7zpumRbtOLG5TmEzT9mW+ZRjU5S8JXlaxOwvIaydroygMAFw3egDBu7/59DtIv
	 2+ezoGt00Pk6Y/JLIdlCyjVA32bs8SAQZEIyX/U7kJ+ZCk210bKOaK7Oa988yKvLl9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9T2w2Ap;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEC7D606A325;
	Wed,  9 Dec 2026 19:13:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9T2w2Ap
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96BC81F00A18;
	Wed,  9 Dec 2026 19:13:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843618;
	bh=Gf3PMWmXFmcqiVYXe9oFHJWfJEghXu/6SoIEUIDhhME=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c9T2w2Ap8y05D6SLAMkfxlA9u6Oikcq4G+LdkmB2eEEtJKsGU6H2yNUb52AKgl59P
	 BHW7iGdoi4KvyMb7B+ofkzggY5w6iQcFwGW3ZBxKi+xIst7L//pe9wpujpHS9l2uke
	 YQlEoE5R/0/r6B8A+WGBEzs4WSXOzDHX2XbkOKOWaVu8yJTQRct6nQxReRo6qaDMgr
	 0n9TJ0twmmrrrLdtJEME5FnQ57SVycjINx5rz+Dimb5Knf607T5T5/vm42CXe93H2C
	 OhZMNEG2L9KxfUcCRZWZEgcIsj1f934HCOKy9wWybBBxBahI608XTEtDe98BMkq8dU
	 DHLxu7JHE4Z9g==
From: Bjorn Andersson <andersson@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Zhongyuan Zhang <zhongyuan026@gmail.com>
Cc: linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Subject: Re: [PATCH] clk: qcom: gcc-sm8550: Do not turn off USB GDSCs during gdsc_disable()
Date: Wed,  9 Dec 2026 13:13:23 -0600
Message-ID: <179684360153.665079.8174277956264220681.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208-upstream-sm8550-usb-gdsc-v1-1-2c458c26e366@gmail.com>
References: <20261208-upstream-sm8550-usb-gdsc-v1-1-2c458c26e366@gmail.com>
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


On Tue, 08 Dec 2026 18:41:53 +0100, Zhongyuan Zhang wrote:
> With PWRSTS_OFF_ON, the USB controller and USB3 PHY power domains are
> switched off during system suspend when USB wakeup is not enabled. The
> controller comes back with its flops retained (RETAIN_FF_ENABLE) but its
> memories cleared: on resume in host mode it issues a DMA write to an
> unmapped address (arm-smmu context fault on the USB controller's stream
> ID), xHCI reports a Host System Error, and every device behind the root
> port is lost until the cable is plugged in again.
> 
> [...]

Applied, thanks!

[1/1] clk: qcom: gcc-sm8550: Do not turn off USB GDSCs during gdsc_disable()
      commit: 3a553cf01d88d4a11897348b8c854415b1ceafad

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
