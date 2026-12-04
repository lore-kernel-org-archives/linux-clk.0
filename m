Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427407;
	b=0uIOIfUu7uCKaJOxHiLFdDOAJvMQSeA4uQ4JPc99ZAm//n9NZrAb0Shr9SYzeS5Wd+vh
	 Y4pQWhfwbCpEctSzY8Bz8eA7XPvp445q5nTsSRaaCti7FJ2RKIb/8ZsXXKGkFiAFDSG7q
	 X9qaa8VekDtOzS3j/rnJadQJmgtVpgYL35Akmx5JGTe2IMVrpQovmnROZ6Q8+W2g3B9+8
	 Q9y/tXXhm3RIXbuNdA755UrTHymuNQomN5P4icAtjt0I1TFI8uRd7dStytkQ48zvaXk2/
	 poSFStFrubwAa4vO4DcwYyAIvN3zza9bdxvzV+XhfjXPAFrePBFGvsbRN21hF7udUzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427407;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gp61CSb1saqh0pTj2pMTnOQX1qhgrWC5vSEt78nx6Tk=;
	b=UQqzjaouC7puVOzVhxJepjiX2VMN0lDAiPSLJQduZ8G9dH+XxJ9YnsZpL5hTrgrkzgSd
	 tqOif7eIOeAxsIuk7hwH3as4XVUxb8vyfnaKGGAx3wYZaYwXsoxftP/Qs4tlU4+FTBCGa
	 LwF0JCBlIGZe3C2x6aWV/BLgPZtKPeFYkf4/xs4+mM9dmCWupwuQiQP0s1qyvsVtK7yKb
	 SzglcV60DY40ZA8Apo2VSdRmA1D934HLb4zOcaDt7ExMvZkD4PuwtXDtfkNNM/pWHu6uP
	 FaMSY13lszIlMYRTaOkAUkquXJokc++eSME+tnDSAiaVRU7UNkUTFsZvoZJRnBtwcaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhoiQonj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91DB6606A32F;
	Fri,  4 Dec 2026 23:36:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhoiQonj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 770C31F00936;
	Fri,  4 Dec 2026 23:36:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427407;
	bh=gp61CSb1saqh0pTj2pMTnOQX1qhgrWC5vSEt78nx6Tk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mhoiQonjGAhHjhZmPckHRZMdrgkPEOpHkTSZkX+zwFljPKXHtwNTc2JErRiTviWPi
	 xEoBGbkOuV8AmjisicSbWijes9US4oKUKMBvd96ZkA2m5gtOMUFcAepcrY2fcXT1qC
	 XZ+51HB02AI3I6dynBVJh8CoXwZ57aLdUyNZSjeWlGzz9T4qGUkp9U0rECrpdMaJxV
	 sMWo1eal2dDoskcKne6Dn3yR7sxfZ8Cp+KDJa1UbweyFySuXzSmEN4E596AyUA55K7
	 3LVQiOyQvNUCENUVC17WKxU9yKmsmm8bwqCwATHpKVUsgjfNDiGSUMOCXDKozYK/4a
	 x53EPLN64Wy9Q==
From: Bjorn Andersson <andersson@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Fabricio Akio <fabricioakio@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Craig Tatlor <ctatlor97@gmail.com>,
	Taniya Das <taniya.das@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org
Subject: Re: [PATCH] clk: qcom: gcc-sdm660: Use floor ops for the QUP SPI clocks
Date: Fri,  4 Dec 2026 17:36:07 -0600
Message-ID: <179642739343.1649732.18114426051226675212.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203-sdm660-qup-spi-floor-v1-1-4836670e274c@gmail.com>
References: <20261203-sdm660-qup-spi-floor-v1-1-4836670e274c@gmail.com>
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


On Thu, 03 Dec 2026 22:29:17 -0300, Fabricio Akio wrote:
> The QUP SPI driver sets each transfer's speed as the rate of its core
> clock, and the SPI core takes that speed as a maximum. These clocks
> round a request up to the next rate in their table instead, so a device
> whose spi-max-frequency is 26 MHz is clocked at 50 MHz, the rate after
> 25 MHz.
> 
> Use floor ops for them, as is done for the SDCC clocks.
> 
> [...]

Applied, thanks!

[1/1] clk: qcom: gcc-sdm660: Use floor ops for the QUP SPI clocks
      commit: 4c2e4f42d53e425b90f07dc4c78e7b89aa2e0081

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
