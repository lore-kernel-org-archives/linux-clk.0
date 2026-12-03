Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269735;
	b=J236qJxP+P3vDPN4cP9PFKKn2FuBZRjwFW9ML4/GDnd6uUhHoiLMgs4IxMn1fkW9tWBt
	 +1ZB7esnPYhRipflPG67v43rOwVV2e6nxFIcH0Ps8Cs8Se2BLZVngWEYAGrW9PoiPaeYV
	 gIlcczplzts3+1qgSjXOa7iAh61+loHK9NQayRNIriFf5XBodwHAsMKzZNY/12Lsez3k+
	 b/2CvgD85ET+asAn9I9L8t1rFOwRJCEjytEgpoQUThsdUKeMmvRt+vOMgz01PSWWSJi5P
	 2YHNBvVnqIGxs/Ye//gohb6hofr0Bh0e2QJCnhjmuLS2H6vkXe9PL9MT6Wgm88n4RYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269735;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=z1ZPNJWv3F7dSNiXu+h5UKbips6EGoB+gynIdkp1o/Q=;
	b=qf6XpERmxcwu2TcqAbH8sgZoRrpYQQJMQF0pqsbFuMjjIAZp4RrxEKR9H0NVPrwNKhI5
	 KADcHjTvNbMA2d6qcgSimK2AC0plLaI4NmBvyEIXVj1McqzQD3KEWeTqKUP/tADCwLKSz
	 RjTmWbIEbQOs+oJD7YyYUma2zjZnPdXAmrCp97l5HKPS6lAxRzcGCB3G1cvVMYc+g7Pvk
	 OTZsrCLv0s1L4O4X8UrYnKJU9nrVw7qyMuXBugBdcW6qal/ssR8oaKqmbJcWpznqJ7DXK
	 4zcjntyfi6ZCCl/yM3t/Jie1Y7q2oCeUi+9SCBnseUVPCddHd44Sj1S9FehyDgny8Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOlPdv6I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F303606A33D;
	Thu,  3 Dec 2026 03:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOlPdv6I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 147811F00898;
	Thu,  3 Dec 2026 03:48:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269735;
	bh=z1ZPNJWv3F7dSNiXu+h5UKbips6EGoB+gynIdkp1o/Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AOlPdv6Ib3yGfjLqUKCgjlv+LwFJ58TuUDItBK3rX+BPPIANM/DT7jn1iSGLYNQ+y
	 /yVQF3viVZYe/O45dAahc/rVmeQJzkZd1V6btyfBXb2skoWtAAmuSZXz6dwlGqg+bN
	 jDYFFq7IrRRyjfJB/LR34s+OwtJnSDWEyVCLvOEvJbOGKUkYsJUsyqqBC6DSD/Hict
	 nGgDGX+W8bSQseJjgcONo1MrAyzdQr6ZrQDo6opPDBkwanYKHkNBallE1gpn+aLALw
	 mn4srm9rbk8kJ+/LeKslQ7RqF2uw6FSfTB5Lz8V0c5tnAsFlgd+c8b0mjIwfYpkn/F
	 p225fnyuCfFmQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Taniya Das <taniya.das@oss.qualcomm.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Tyler Baker <tyler.baker@oss.qualcomm.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v2 0/6] clk: qcom: add clock drivers for Qualcomm Seca
Date: Wed,  2 Dec 2026 21:48:23 -0600
Message-ID: <179626972535.564856.11604588601293204058.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202-seca-clocks-v2-0-31319fd8ccb7@oss.qualcomm.com>
References: <20261202-seca-clocks-v2-0-31319fd8ccb7@oss.qualcomm.com>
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


On Wed, 02 Dec 2026 12:28:02 +0100, Bartosz Golaszewski wrote:
> Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
> slightly less powerful cousin of the Nord SoC.
> 
> Add the negcc, tcsrcc and nwgcc clock drivers along with bindings
> documenting the hardware and update the RPMh clock driver with Seca
> clocks.
> 
> [...]

Applied, thanks!

[1/6] dt-bindings: clock: qcom: document the Seca Global Clock Controller
      commit: 363e61d127d52c993a289c676317cfdbc7c8c40e
[2/6] clk: qcom: add the Global Clock Controller driver for Seca
      commit: 74c233cdfeb7b0b2d1d02dbc8d40dae9ef1e3790
[3/6] dt-bindings: clock: qcom: document the Seca TCSR Clock Controller
      commit: 2606a05944a6185871a367a6202200e916fc7153
[4/6] clk: qcom: add the TCSR Clock Controller for Seca
      commit: a222eaf811c92a143a2fadc58d0a055c89017799
[5/6] dt-bindings: clock: qcom,rpmhcc: document the RPMh clock controller on Seca
      commit: b26745aae313a9b2030bdd82b760360e2ee3df4d
[6/6] clk: qcom: rpmh: add RPMh clocks for Seca
      commit: 7e7c44eaf47a824430ca1400653c3e7b0d47c075

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
