Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178523;
	b=fgqol5aXnTEcyH/vz3JQEEaFBS1DHhA+zB4CDYIUluvOAZ2mmjpMxP9Dp/90QgMSd1dH
	 IhXxJB1RNmWgt/wNWneKxztBzHI3xeOddbt2sEv96TdpH0cJjdX83piCj9saqrWhv/MCu
	 MBtHvNk94mLVdF/J/CmpT4ph2ES8XbJ7LanmdABzIh1/+9n6wsbORnL9HPfCq3vny7G7B
	 ZfKbXdqZl9kYYIU4pJpDtrFm1N9iIXgbuRhzs8p0XtWgdLM7bb2NFbHoQJbYXvWzO420u
	 QxhdWo2SN5pTk0AXfesX8fG7jW3SYoKyDsV564WbpG4FrA+44Fj5WwxYwEb9vGd2Xwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178523;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qZU4slambaF+rTknJ4gMM0gOhUGbjkc2EjPnRs5ef84=;
	b=FjH5COhBhrUeANx5BgCcBz15+ySG06VYYjfk9gB9TlYT5bwNb6vKhnS/U2hVFX+A+T8T
	 z+wvEZDb+PM5PBDsEstr9qaI70Go7/354nJgzBm1dBhIAbGO4OC9mtc6v+GVcIdBhS+YL
	 QJFTwlRWjLxcKeaE+aNDCn6GhzTXIXG/j7k3zhrwXAou+KXewaAu8SkGjdLVi1W4VsvtY
	 ym3ndiks3zUx96ZqnJGnfZuowg0Mxurv+pSXRRsuwY4jSc5K9a3cE9u7+upwt3yNBJiDU
	 Zbh9gbqT6wghyCGssVRWmS3ZX+/BTYX0F7IiEFEkVslX9BgcCu/SF/xs7YEl5pLE/WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CkWLyPuH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBCEA60A3820;
	Sun, 13 Dec 2026 16:15:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CkWLyPuH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89B681F0156B;
	Sun, 13 Dec 2026 16:15:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178522;
	bh=qZU4slambaF+rTknJ4gMM0gOhUGbjkc2EjPnRs5ef84=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CkWLyPuHDnpwy4LRECwNm49x1slfSXWS0ZFHOgJZunZpG1ugoJXeI7RDwI2Ch8/gu
	 CHbdW5sKiN5qy+NXE8FwgehCY32h0OiB8Hu3yN+G1YfUVBzyhgS2NsrngSnKYa4niW
	 5uCHoJqlsqbVpCpJBZa8qijCE68vjxVpQPQ4S4y2vVZRfbaU+9K0kjPamIyWwcIoEC
	 UjSyHIX03Ll+lEHL7zKG5N5OCab6jh+TwzjdPuFhGdz0MHKGt8OkfmQ3npZcLbZJgo
	 ouJM2TX27N7NPoLGJ4Jgqp6csBxI4SrKgcE6qbUJUguXuh3kSCDiNqNuz8W/dPT8+t
	 eaDXAq9WI6ytw==
From: Bjorn Andersson <andersson@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: (subset) [PATCH v2 0/4] camcc-sm8750/eliza: Declare interconnect dependency for TITAN_TOP_GDSC
Date: Sun, 13 Dec 2026 10:14:53 -0600
Message-ID: <179717849266.1234987.3453862136081908954.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
References: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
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


On Thu, 03 Dec 2026 17:03:34 +0800, Wenmeng Liu wrote:
> The TITAN_TOP GDSC hosts the camera NoC (camnoc). If MMNOC is left without
> any client vote while TITAN_TOP is still on, MMNOC attempts a power
> collapse while camnoc may still be active. The collapse then gets stuck,
> and so does the MMNOC BCM, so any later bandwidth request through it times
> out in RPMh:
> 
>   Error sending AMC RPMH requests (-110)
> 
> [...]

Applied, thanks!

[3/4] arm64: dts: qcom: sm8750: Add interconnects to camcc
      commit: 8e5290b928cf8ac9d40cb398d57c388d7f815934
[4/4] arm64: dts: qcom: eliza: Add interconnects to camcc
      commit: 959c1c3804dcea7f4807fb99dea795d7130ed816

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
