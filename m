Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796747764;
	b=0qvMHt0/7UdSA7y4Szhy4Ri6xUB7lsOBAxdPsZrdCOZUy/yW/Go5+o4oKy/e6yo/gzus
	 c9Zv9F6xYcFhgH1E0sZ+DLSJ6Z6QjmYIDYOF/4LvPDE4rJnhFbV50i1nKa+r7iP7wUoJu
	 jSPCi7/JumcJiO8/Rk1lEEm5yjzo2KrjGK38HVLXZWZcKB8XS/S/ywZuciuk/c3YB7ZcA
	 gJ1VX7NmMgwuY0r/q8QrdKTpVX4E4NbbR/GtKKfSw9CAqYFMJZs+8GweUcMR7YzRC9zn9
	 UEwkMj8kclmzos92+SpEPVCCtjf1hf7+ocSphLtUAQpfK/LtTQnxveLRB06qyTjXUwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747764;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xMT67eHD7TWDMeWgiNELwOV+EIpusY+P5TIZAyF8yAk=;
	b=kPB9TY1k3KDutU6xf3cVqwiwUhPdFY3h4sShzobTDhF2FU+vat0qnZWC0B1LRUzN+Hmh
	 IcpEOJGIRy4pkqm4sCt9pOC4L7C8eu62OWKYHdbcXgRvTHrDP9NSvQ8c1N6Y3gvER9Kbo
	 k8Mi3vgKmTkKjlceZQtUCKQj34j10APbw42MxXwmJrJLQZmDB0TCLEgqBav7bz2crXnAY
	 ERljRZZyCPPT45V0ycMvp43P9emGqnvk1FPbsaBnuQLXG4yaeDwlRs1nU9HAqHQ0I+Eg/
	 5n3RI9p/Kz8yVxusBQu62ke9B2+eI88HtlE/aa8IV5FipOOKCTJ7ooE08ME+Xvu0niQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eVXUu/W7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3536606A691;
	Tue,  8 Dec 2026 16:36:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVXUu/W7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796747763;
	b=DpnBbGYOtK5CLjfDlRv55PfV0Q701N34I6EzYMxq/HhSOriV1/NrlKnCecAsxVhXl4h3
	 eiKvvNJDOfBNY7MyX7olHS3UZE0o2IuYG6CNqEIw/UCc3xccrIfWyx4+4PutDM++9uUmM
	 IILeE9uZRFOetCBjnPu53cy6GjMDvVTC0ZEJEeHK8+r72HpsLnzACDU89m9I/hSgPGES5
	 AtxkSTxRI90a/+kw7MdWGkKdKyK/7sfZOl79ZjfuXaQE2vDmPn0lLcU2wQ2AUiufrg+TT
	 kth7/r1bAbddFCqnDn1fxrp7xTQv3lhNV7IZZSbAgsIHonSMCmUhwpF1nLOcT2KD9Cg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796747763;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xMT67eHD7TWDMeWgiNELwOV+EIpusY+P5TIZAyF8yAk=;
	b=02vtwTZr358M370bFem6lJnUst7/za1T03V/ubd5hEqcl5BADK6qaSRlNr1TSBAKodQM
	 EU7x8IegdZNRpFJIlcgkGRalP2lWcTQpb9LN+Czxqx1FPdvamBu67GWZ/jRFN9XgnwDAH
	 cjnmzgudg/gg3glnH9V+qL2OXLBmwMi+nVMn7m8o2uqMD5XVc4nwlBui3RLTy8yqVy14e
	 7fdDcOu7Jl0lHAnoe+dgR34nyqnzVDySHJKVsAqSdJX9L3utyOk6Zw5siJbn2E/s+Y9UN
	 betBkTXPegtQE1plsIoV6MQeRaNhU9ECKq0xmjEu5HYBeCpxZ4amRrnaP6U8+1bBUfg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E03841F00A11;
	Tue,  8 Dec 2026 16:36:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747763;
	bh=xMT67eHD7TWDMeWgiNELwOV+EIpusY+P5TIZAyF8yAk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eVXUu/W7DuKJFXd1q1tomCxPkvUjA/YB+0GCqehE4S7kyAsjuES7g3mQN5l/yvaZs
	 x/w175OdY+0PJaSdTh4qiRqVKCRhHhZ7sYPXFvptY8SkpKcvhfMilnuwnbT8UMkf8Q
	 20Mby8PVbo1JY5Q8e7ba++6ZXBhOAU/qMxvXexVo6CnLK33juRlikQJEQCAQz8jIii
	 zVkPMLIATp9jxn+Hu3dAV0ai4SbXhCYmahEmdX1fF1J5F596zegstQAsbgSNbE94JK
	 yPh2SO2JsCURLviQy2k9tBYm5MPb0hcFCfClSX8TvBmuyXk7jAbLqtk6+THomhgHHy
	 KHB76ZApnN/ow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7197E5142C;
	Tue,  8 Dec 2026 16:36:02 +0000 (UTC)
From: Kyle Hendry via B4 Relay <devnull+khendry.reliablecontrols.com@kernel.org>
Date: Tue, 08 Dec 2026 08:36:01 -0800
Subject: [PATCH v5 3/3] ARM: dts: renesas: r9a06g032: Add #reset-cells to
 system controller node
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
Message-Id: <20261208-rzn1-miic-resets-v5-3-ed858a6ece8f@reliablecontrols.com>
References: <20261208-rzn1-miic-resets-v5-0-ed858a6ece8f@reliablecontrols.com>
In-Reply-To: <20261208-rzn1-miic-resets-v5-0-ed858a6ece8f@reliablecontrols.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Magnus Damm <magnus.damm@gmail.com>, 
 Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Kyle Hendry <khendry@reliablecontrols.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796747761; l=804;
 i=khendry@reliablecontrols.com; s=20260813; h=from:subject:message-id;
 bh=WWyo4QGHfN4nIjzzAN5Okr3IhbwMhhhW3P0Osmvu8I4=;
 b=MhGirIinUgA3lotMRJGW4GEv4zqLLkCsJSxf6IyJE8f8QKdK5C/s5nGBlMrHRZMKBIN/4KrbB
 KicmcI1V7yHCq6+zp+6KoP6Z4kEo4i6kBG0Wz6cMzHl+GCm4xj18naW
X-Developer-Key: i=khendry@reliablecontrols.com; a=ed25519;
 pk=gbK6oghz3qBlBiaGCsEzALLOtj5VklmsuolHQNhDV5M=
X-Endpoint-Received: by B4 Relay for khendry@reliablecontrols.com/20260813
 with auth_id=946
X-Original-From: Kyle Hendry <khendry@reliablecontrols.com>
Reply-To: khendry@reliablecontrols.com
Content-Transfer-Encoding: 7bit

From: Kyle Hendry <khendry@reliablecontrols.com>

Update the rzn1 system controller node with cells for the reset controller

Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Signed-off-by: Kyle Hendry <khendry@reliablecontrols.com>
---
 arch/arm/boot/dts/renesas/r9a06g032.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/renesas/r9a06g032.dtsi b/arch/arm/boot/dts/renesas/r9a06g032.dtsi
index 5455dccfbdd0..f2bf087f7ad2 100644
--- a/arch/arm/boot/dts/renesas/r9a06g032.dtsi
+++ b/arch/arm/boot/dts/renesas/r9a06g032.dtsi
@@ -146,6 +146,7 @@ sysctrl: system-controller@4000c000 {
 			compatible = "renesas,r9a06g032-sysctrl";
 			reg = <0x4000c000 0x1000>;
 			#clock-cells = <1>;
+			#reset-cells = <1>;
 			#power-domain-cells = <0>;
 
 			clocks = <&ext_mclk>, <&ext_rtc_clk>,

-- 
2.53.0


