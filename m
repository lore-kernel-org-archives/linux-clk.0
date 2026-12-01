Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796089233;
	b=dIUtKc3yf3tKahcUJB32JmAFsUQwZhk4BHuFE5FWz8xMvP5/P4GucX7Q1Lnmcy6VTvmk
	 5wHmbndaQ7qBJE1krpBQ9PX7hqGdf2rUhGKTMVcSS0hHbnCfJDwxGON79AqaXMgQEP2zg
	 +aIb5P9rTf7hchSE8XqpSGbd09sz3IoMOpY2zAwqcl2eBUjmYwQqHLjd2FbUt8RU9tJU0
	 Jz7wR0weDLlYET2BJ0Qg3l2cCjpNZDIwf2jyeI41x+EPDqQ2h+5ydZO1nV98vqa3HeQm+
	 UORrlJReAMYJbLg3Sgfv1rgK8iPFwe2YZE2H7PHpqgDjcesuWLGNh76O6Gil1yPJYKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796089233;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+NBS3VXB6Ic/kd631IbC6MRAHm0nhV79XHQZEBuQCKc=;
	b=KzX9qYE3WPirKrIZ8nefgWSpXRTJShOd25aXHrThf7yNhf8I3GWG1EjkpeAJJnDPyDu0
	 wEzsh+Ct8g02Gf6ICmO9xaJOlWJIef1TG9/38TDu6GRR6u8zANfA/BsbxMCnUW+xF3h+m
	 8XjYX/TF/qgri2g+wyg+aKlws9+29KI8f9pQNyS9gR1kq4Y6eLpH2YMAlWAFkba2wuJko
	 vS3vlCAVagFsigEPYO0QHVQCz8ojviS+Maxiq5K/tO/xwBXqcrKKA4blEzjNuFXOdQLit
	 KSGHpMAQNQD/ODb3k33JP2j4Ke9EksT0jVxTUjZkhigi3SDaGS8YoRwj/S6oOa80u5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GPkczVLr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CAF2606A31A;
	Tue,  1 Dec 2026 01:40:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GPkczVLr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A54E21F00893;
	Tue,  1 Dec 2026 01:40:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796089232;
	bh=+NBS3VXB6Ic/kd631IbC6MRAHm0nhV79XHQZEBuQCKc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=GPkczVLrKLherDLSqJREt1IECLb6QJIyx59rar6aZU2e6/EBSLXoxDDEHOyKeij5y
	 Lk8kALv4j1vC8CbZY85nE85/37yMNhnYcdHoYpDFHhRjRGSOwdhGv/xBnVb9xPUOWL
	 YaaRy6rD3YbsbLBLaKF3xPz0e6iZcJ3v7qIjGqjtMLf+Z0QxFREDcJlZ9wQE7IGaUz
	 E395+d6KvB9WbsiUMJV2M4ElPxzyQVWcBpBDh1yoHgxyATpQJc+oRa7H7gNpnfn1Aw
	 m3LKDZhLC1/6ekH54m1AQpLtE7/GXIFfkhb7Ict95nuR4//Tv/TtscsLZC/svIAvTP
	 JvOuJgGmtTrSQ==
From: Brian Masney <masneyb@kernel.org>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Gabriel Fernandez <gabriel.fernandez@foss.st.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Gwenael Treuveur <gwenael.treuveur@foss.st.com>, 
 Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261106-ups_mp25_clk_update-v4-0-9e32b817c38d@foss.st.com>
References: <20261106-ups_mp25_clk_update-v4-0-9e32b817c38d@foss.st.com>
Subject: Re: [PATCH v4 0/8] clk: stm32mp25: add Cortex-M0 D3 clocks,
 ETR/STM and USB2PHY1 STP
Message-Id: <179608919406.389845.6290993565155672815.b4-ty@b4>
Date: Mon, 30 Nov 2026 20:39:54 -0500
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
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=1818; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=fawbP1CPpVPLpetBvnAGS9EajmalRA5JJf0jZXSH3QM=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLL5VFvPc8xIW7ZHVF1xrtZLi7xHyZsLF6m+njx5X22+w
 UODNoEnHaUsDGJcDLJiiixLco0KIlJX2d67o8kCM4eVCWQIAxenAEykrp2RYUa5GUvStnn7797c
 m8L9wbXAMr7qiwfb13jff34vRHfXaTD8j153NSliSqnBmk1W91Sur5olk5d8i39Sirisq/fLSzc
 9uAA=
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087


On Fri, 06 Nov 2026 17:16:30 +0100, Gabriel Fernandez wrote:
> clk: stm32mp25: add Cortex-M0 D3 clocks, ETR/STM and USB2PHY1 STP
> 
> This series updates the STM32MP25 RCC bindings and clock driver:
> 
>  - Patch 1 makes the driver define the number of clocks of its provider
>    (STM32MP25_LAST_CLK) instead of taking it from the binding header,
>    and drops it from that header. That value is not part of the binding
>    ABI and would have to change each time an ID is added. This is
>    already how the STM32MP21 clock driver does it. No functional
>    change. The driver and the header are changed by the same patch,
>    as the macro has the same name in both. The driver patches 5 and 7
>    then update the number of clocks.
> 
> [...]

Applied, thanks!

[1/8] clk: stm32mp25: define the number of clocks in the driver
      commit: a0aee064ca01c1de61793aabeac6384f86b5c5ea
[2/8] dt-bindings: stm32: add kernel clocks for ETR and STM
      commit: 6cc18c82aab2a9046cf559387dfa7f49f3b51852
[3/8] clk: stm32mp25: update register with reference manual
      commit: 2989a34c72075d901f69d057501931d2bc317069
[4/8] dt-bindings: stm32: add clocks for Cortex-CM0 on stm32mp25
      commit: 302e8ccb4e37a159625fa4f401561e5898dbe891
[5/8] clk: stm32mp25: add clock for D3 peripherals allocation for Cortex-CM0
      commit: 311280ddb4928771a9a101597838b8138952475e
[6/8] dt-bindings: stm32: add usb2phy1stp clock on stm32mp25
      commit: d5c3ebb4172c4914461432fdfc91490d1d031930
[7/8] clk: stm32mp25: add ck_ker_usb2phy1_stp clock
      commit: 0806b553a72944bd9e40ca5ea45fc2e4223a5af7
[8/8] dt-bindings: stm32: use reference manual names for ETR and STM bus clocks
      commit: 6de4a1dfad81f09dae27bca5e5d23f0d59986590

Best regards,
-- 
Brian Masney <masneyb@kernel.org>

