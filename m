Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795943762;
	b=b/kWDIgca0EFPuKp/VQmam+438xX/WZJ46s9vmUuHN1jVkAvM7f+gXB2UOFdbPWbVMGj
	 qlHs4C9hHqlj2+dwBQNMR/XThMTl+abyVobpoBGKT8tokadquLMnjAcwWZNzaVMU0NWwC
	 3JW0m5bGpUId/o6MD8p6uo9mtSojEIY+Y3khYUH640+AwBymDBNHEd1fum0C9bm+JM2bw
	 P1O9jHkt+pCVhgN4qSDq+QVL+igy65dX3ozyIqVc04X3N1eYSyMjMiGNwqh1QSTiTynBN
	 NCELhxlLX5P5/Z4XZfFz/sTyJi+Q3yKQIcQjmHYLUzi/L6rQf8/zUbWjGBubtLoBCVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943762;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=POe6alqR61Ck3BOyzIME7vNCPOS532pgS8OqQt7aQTg=;
	b=Zox0GXpUpNr5FbNzEE9ytFquxRj+CCt/O8cO4S00HcVd3p3wYILBnMaNpPeARFr/LCsU
	 Rqe75w2CNrAHXlYwvnciygUDEacTsRX884yvFeRbqikV23o0G3cKEF3dZgtQph/HwKNWI
	 ex85j/ZAWbd2tv5zLTAHi5K+tXjhEbsFZHCVApimRws6PdoS9YdRAI2NBWbeo6q3+om77
	 3SD4XQPCV10K6dR+hG02dsjelJVCR9RF4zjWuWZ8VQiJ6tz8Tniyn5NhUIP3IH/QzyLLy
	 1hFioyqwaU86VeFu3zNTurcRZS+Sq7TCsjIIcKUXWohYSSCmOL/kyWQqkKFSPIH8h6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pwr31A7B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 332E4606A31C;
	Sun, 29 Nov 2026 09:16:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pwr31A7B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E18301F000C1;
	Sun, 29 Nov 2026 09:16:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795943761;
	bh=POe6alqR61Ck3BOyzIME7vNCPOS532pgS8OqQt7aQTg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Pwr31A7BSFG42/TI8NVCxybsWAeIuvEldLexfbYWBZfm5QNYt6bH1YWypdIwdQ7VB
	 lH6VSn6+fMeTKm1UP68APiPQL+vye2twXhBkGV38LTrOn567BIoLG5xL/+NmOtfo1z
	 N4oWsm850pZ2/EYdPddYzKaPWhBfDYxenRjDQ5IoNbNd3LNOALF8G2nfHQHqw0bOcp
	 WQugUYsnxbAHWEjAz+l6ule1eP7v8zug7UQe4cZy1LuO0f6V4h9HzPv9d1f0fbwR9H
	 NQdNpNq9/Yrz3afeRH7nIj3dWxnkXPbg4Fm1J59HWZUjBMNV/5ub3pq0AlgarBUTfi
	 H7s4318w7bT6A==
Date: Sun, 29 Nov 2026 10:15:58 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Taniya Das <taniya.das@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Tyler Baker <tyler.baker@oss.qualcomm.com>
Subject: Re: [PATCH 3/6] dt-bindings: clock: qcom: document the Seca TCSR
 Clock Controller
Message-ID: <20261129-glistening-robin-of-might-a590ca@quoll>
References: <20261127-seca-clocks-v1-0-1781298e658b@oss.qualcomm.com>
 <20261127-seca-clocks-v1-3-1781298e658b@oss.qualcomm.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261127-seca-clocks-v1-3-1781298e658b@oss.qualcomm.com>

On Fri, Nov 27, 2026 at 12:41:32PM +0100, Bartosz Golaszewski wrote:
> +description: |
> +  Qualcomm TCSR clock control module provides the clocks, resets and power
> +  domains on the Seca SoC.
> +
> +  See also:
> +  - include/dt-bindings/clock/qcom,seca-tcsrcc.h
> +
> +properties:
> +  compatible:
> +    const: qcom,seca-tcsr
> +
> +  clocks:
> +    items:
> +      - description: TCXO pad clock
> +
> +  reg:
> +    maxItems: 1

If there is going to be a new version, please implement Sashiko
feedback. Rb-tag can stay.

Best regards,
Krzysztof

