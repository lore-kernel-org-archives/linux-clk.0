Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269744;
	b=QFwmrcTj1NiqM9W6nz3f/jEQl55ujnU4GQS81f2cJgE++SVVx2XzF5d/YsD8oWEp2W/5
	 XRBmmJ4SPTBEabnospIcMt232rz+mIcevLUOxOZ5JFRd3EDRGBcAEZwA4VvBwObNucEal
	 CpxvbS29ZdPno3bzXOeTt5ToSnOx59NH95nC4sw8mmTxg+9gU2v5d7Li09w0fLF37WCxd
	 usFR7zFbrd7Cj2umNMvuLTHtBl1a2TTu2kiOhpnOeQJvg7U9rrCT8BuE/ibKEubRnawPV
	 aZVehhgBVyMpDswwUsjIITKhJsTwyFa+Lc/lpLMPdL/t0e6US8VT4WhbNs2y3EtzjAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269744;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1OGEHzRJjTUlJ5I2GOqhYVcVE9XvCIfL/CX5NdhB43E=;
	b=nyyhC7OsAqYUiyoRF3AFzaO5sD/l51q870cmixoy1gp/PPoATYw8y+EfHAPmeqFVtlWj
	 YlJuE7jhtiziYFdldhOXWTRV1suHhVHRj5jv1YjtSEO+ltg4V+yfxjdahN5Pp7BD5EgRt
	 Akj+AT9pZ3m1pwMvgjlblcsig3B31JR4L0HJZmtT/uQZxrJBvAh3cT3xvNfrFrbnwXjnV
	 V5Je2tzMYWmnsx6yzS4DByreTSxhHM4ZmT05gmvRjOLMLI1FMS+1Y6sUfWiWzmgaone9S
	 U4LiD3eMqvsiBVlV77VhjsVN7uyv+DQXX1z+HG/YHSmIy4/G7kQDSXbC8ZUCj4pWJnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U2Eem9Wm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E51D5606A68F;
	Thu,  3 Dec 2026 03:49:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U2Eem9Wm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94B1E1F00924;
	Thu,  3 Dec 2026 03:49:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269743;
	bh=1OGEHzRJjTUlJ5I2GOqhYVcVE9XvCIfL/CX5NdhB43E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U2Eem9WmMj1jCuTETGz8kqASfENG+eAK8+nDRmmDNxVlWrLZgnXe7OUmhZAIH0xH0
	 rO4b5c8k+pqWxxhMJTuC5gwDZxTT5mv3Wg6MlewglicEshQ00STxv1F6mTvO27Zgtk
	 sCaET3IEWtwZZqNQqD/SpiIpNsOgtwCdAfk4ae/jO1ic+/CykcwkuPKvqDvv9lW/wh
	 mlDYS8b4TPTze3Svl5KOSGY6vhhNSBWBssmYXVSwzomcMVqtHSESyXHOyuGSPSh05o
	 wsk8ZAtaCi63rvEY56ogFc3N7ryKgvRIytvXrcgrgpGivjDMJ/sHfV82vJJ/6x5djO
	 rFK05A/NA6h8A==
From: Bjorn Andersson <andersson@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Taniya Das <taniya.das@oss.qualcomm.com>,
	Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: Qiang Yu <qiang.yu@oss.qualcomm.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: [PATCH v2 0/5] Add RPMh and global clock controller support for Qualcomm Halliday (SXR2250P)
Date: Wed,  2 Dec 2026 21:48:32 -0600
Message-ID: <179626972580.564856.7802941155052286252.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261116-halliday-clk-v2-0-28208928da36@gmail.com>
References: <20261116-halliday-clk-v2-0-28208928da36@gmail.com>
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


On Mon, 16 Nov 2026 21:24:18 +0000, Stanislav Aleksandrov wrote:
> Add the RPMh clocks and the Global Clock Controller of the Qualcomm
> Halliday SoC.
> 
> The GCC has the clkref_en gates on the outputs of the QREF block, whose
> supplies are shared with the UFS PHY. Patch 4 lets drivers built on
> qcom_cc_desc register clk_ref clocks next to their other clocks, so
> that the GCC can vote for those supplies.
> 
> [...]

Applied, thanks!

[1/5] dt-bindings: clock: qcom: document the Halliday RPMh Clock Controller
      commit: 46653387085fd0278ca5db65a56dbebcba27ef49
[2/5] clk: qcom: rpmh: Add support for RPMh clocks on Halliday
      commit: 98032aa6f852e180e15c25d6524836e21293b649
[3/5] dt-bindings: clock: qcom: document the Halliday Global Clock Controller
      commit: a22bd550656a48914e7099dd3884233803a821be
[4/5] clk: qcom: common: Register clk_ref clocks from qcom_cc_desc
      commit: bd5d4cb7ebeeddd37254ae5754c34b59283b1ede
[5/5] clk: qcom: Add support for Global clock controller on Halliday
      commit: 5a1d8fd8370a1d2609e3721ce3a16472b40754f5

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
