Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797556940;
	b=kzn+Qd2mWKpt8RQxaw6Q8/leHgZeVh/lDxGuqh+PGaDqAggQ933/KLIC7hV0uwK2POwk
	 BSZCuia5m7ME3fy5xJa9+ct52JXzCTn6IjAF2ciXqaedftTULjn0kMiHPUryDlToLhLnT
	 QtsVvUNgVPMW8IbYQsPwmPqGsLXo45Udt7tUp/skr+jnJhYUWQuvfntDz56/60DckgfbH
	 e1ICiZXIbpZfTABg1AkklHV0f4LOOPsjRofG/ywJ6GGd8+OMJci7a6qF0W86knDe43IA2
	 xy0k8QA+Ljkx/Fg6OP/ZeVHJU9nCoR6gAO/HhbH1v1PXy0gh+xUeS9TUKPd8n8ie4Pw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556940;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=FFSCatuGW1Y2F2wg0K+KOsLZCKlrmHgP8uucqyvyWQo=;
	b=AZeB4sm6ZpiRt7Tsgl0raPl3vkgDGMuJElT9a20HeK+jBNTWvf2nUiZf8TLgHMW/lX54
	 zMNTI4oNREdlB8Gzy44bDk+HDdiBmhQEE/FrZwgf84ATWcjIEvPBfDpWj1d3lX2Az0XCG
	 TRsryM7I6jNYNmaRJ+htUo5GM/J2PILLvYvPKl4BWqA1gaizvDmr7/cfSNcwLikmBdR7D
	 aK8yBdLnyQJ8QYc/1amBVyR9gczBpWY2Viq+jhl7nYR35tDnDPKOS0jkwryOvG1p7GgEX
	 MU39RN+s0Ov8axDxojSiaUt077ZnlCqJ3Nt5OcjBAi+ztPMahvpZHmaedoPwN9p/9Xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jY2bbsu9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFA59606A334;
	Fri, 18 Dec 2026 01:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jY2bbsu9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797556940;
	b=0ym9IEfhpN+S72JdLLQWMc/f8EmBizfRjnh5+MW1F/k1hK+D0E6+g87OByDiVt5FEPdO
	 ycLtPwsQoJ1yiljr2Nf1RelfX16aiRNabjp4Yo7m5vLWRPAJKH0SGatCSPo8UJW1v3vP9
	 wH3htqTd5WwXK0Aj/f6pxdZcmMGWOAXNDPp8GKrTSP+B3aGavwFZ+1qkWSsEgWhyFxMzJ
	 Ab2PdF4D704G+IkM76dXgDNhU8e/L6jrsOMBkFnYOzZd8Ayl3gj85caQKAoy5FitFklFg
	 PQSzY+SI7mwHjfBMdDohWXDaAXNC3fdhxXM+tpC/RhaVCLzF7cMWdsP6aWpl95z+cBw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797556940;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=FFSCatuGW1Y2F2wg0K+KOsLZCKlrmHgP8uucqyvyWQo=;
	b=0DciDROtIe3kixlWz4C5CoKH3xr5C3EQ/DyOuE1xrG9Ry52U/VmpD6/qaboVs3z2xNmJ
	 UteGe2s0iU6RcgN/+b+6LZI6wT3ehTvPrXZi8oqq/th39QmMgg/3+7RqHc0skHMYike8W
	 VPflt2umuGt/s1GG8/S5cB5jrcQfQeG+BXGDBrwAQnYZKmlHpZBdbMh+7eKUO9WrliTwx
	 zR8MfcCbHSbz6xxNeiNc/iqemPqVVXVwdzcbYc1xFR7DRbCghhcN8W8YWvvqV7kSUaU5A
	 I3PG5vxrqQlpAX/p+6TVTVtSsqVRydDcqUOfKlb8OWgoiTzqX14hqID0LrCQIAT6+1g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C92B41F000DB;
	Fri, 18 Dec 2026 01:22:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797556940;
	bh=FFSCatuGW1Y2F2wg0K+KOsLZCKlrmHgP8uucqyvyWQo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jY2bbsu9XXcP66GDrqspy7Anr9NZrz6ZcXY/2nTacRP9F4kcgm/U1uRyAY27F3Aqx
	 Itq9Wo65qh1cJyCQ5CyaIJRn4rfuCIC51LNsjoA6WaUSb6IzQw9x4Qxh8i7rBRpCAG
	 EomgQ5T26ICZDTtPM/gaakdrFwPgLiphtREnb7/ZFDCVhs+tWeAdjBa/UYswB8JK3h
	 WeV2Y3W3uehi5V6344RDpmZ5TauP8FCv2oMm1Eqz9JJ42eurkqqVDhwqlPsU+YYUff
	 n/C52HL/tekrEvrW3N5iKYRNzOZmtpLkln3BR6OF571NOlkfwmH9ps/2sA9GlJgrVJ
	 9mxJLFmZ1t05g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 575C042261;
	Fri, 18 Dec 2026 01:22:19 +0000 (UTC)
From: Rudraksha Gupta via B4 Relay <devnull+guptarud.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 17:22:19 -0800
Subject: [PATCH RESEND v2 2/2] clk: rk808: Select the clock function of
 CLK32KOUT2 on the RK818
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
Message-Id: <20261217-ppp_connectivity-v2-2-4bcfd79647b2@gmail.com>
References: <20261217-ppp_connectivity-v2-0-4bcfd79647b2@gmail.com>
In-Reply-To: <20261217-ppp_connectivity-v2-0-4bcfd79647b2@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Lee Jones <lee@kernel.org>, Michael Turquette <mturquette@baylibre.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney@redhat.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Rudraksha Gupta <guptarud@gmail.com>, linux-clk@vger.kernel.org, 
 mfd@lists.linux.dev, Martijn Braam <martijn@brixit.nl>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797556938; l=3455;
 i=guptarud@gmail.com; s=20240916; h=from:subject:message-id;
 bh=AB/REPrKQwCaER0csbHJmCPgA3kejMvsRW9pmLEewoI=;
 b=bpoF5wYcFjFVjtqNYyd7xUDNal98vYHPT739NcIQm7kj0U0lly+xcl1kTGTZ4ZQN8tNEaFRST
 gM7ramb2l3YDT8HDZV1s2xYrHpnclRdkHG/oI5JVj72nlahK3N0DHL2
X-Developer-Key: i=guptarud@gmail.com; a=ed25519;
 pk=ETrudRugWAtOpr0OhRiheQ1lXM4Kk4KGFnBySlKDi2I=
X-Endpoint-Received: by B4 Relay for guptarud@gmail.com/20240916 with
 auth_id=211
X-Original-From: Rudraksha Gupta <guptarud@gmail.com>
Reply-To: guptarud@gmail.com

From: Martijn Braam <martijn@brixit.nl>

On the RK818 the CLK32KOUT2 pin is shared between the 32.768 kHz clock
output and a recovery function, selected by bit 1 of RK808_CLK32OUT_REG.
CLK32KOUT2_EN only takes effect on the clock function, so the output can
be enabled and still be silent. The datasheet resets the register to
zero, but that cannot be relied on: on the Pine64 PinePhone Pro it reads
0x03 once Linux is up, leaving the wifi and bluetooth without their
32.768 kHz reference.

Select the clock function when the output is prepared, so that it can
also be given back, and report the output as prepared only when it is
enabled and on the clock function. The bit is not defined on the other
variants, so give the RK818 its own clk_ops. Boards that never take the
clock are unaffected.

Based on an out-of-tree patch by Martijn Braam & Kamil Trzciński,
carried by Ondrej Jirman.

Signed-off-by: Martijn Braam <martijn@brixit.nl>
Signed-off-by: Rudraksha Gupta <guptarud@gmail.com>
---
 drivers/clk/clk-rk808.c   | 46 +++++++++++++++++++++++++++++++++++++++++++++-
 include/linux/mfd/rk808.h |  1 +
 2 files changed, 46 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/clk-rk808.c b/drivers/clk/clk-rk808.c
index 5a75b5c91555..4aabe0234769 100644
--- a/drivers/clk/clk-rk808.c
+++ b/drivers/clk/clk-rk808.c
@@ -71,6 +71,49 @@ static const struct clk_ops rk808_clkout2_ops = {
 	.recalc_rate = rk808_clkout_recalc_rate,
 };
 
+static int rk818_clkout2_enable(struct clk_hw *hw, bool enable)
+{
+	struct rk808_clkout *rk808_clkout = container_of(hw,
+							 struct rk808_clkout,
+							 clkout2_hw);
+
+	return regmap_update_bits(rk808_clkout->regmap, RK808_CLK32OUT_REG,
+				  RK818_CLK32KOUT2_FUNC_MASK | CLK32KOUT2_EN,
+				  enable ? CLK32KOUT2_EN : 0);
+}
+
+static int rk818_clkout2_prepare(struct clk_hw *hw)
+{
+	return rk818_clkout2_enable(hw, true);
+}
+
+static void rk818_clkout2_unprepare(struct clk_hw *hw)
+{
+	rk818_clkout2_enable(hw, false);
+}
+
+static int rk818_clkout2_is_prepared(struct clk_hw *hw)
+{
+	struct rk808_clkout *rk808_clkout = container_of(hw,
+							 struct rk808_clkout,
+							 clkout2_hw);
+	u32 val;
+
+	int ret = regmap_read(rk808_clkout->regmap, RK808_CLK32OUT_REG, &val);
+
+	if (ret < 0)
+		return 0;
+
+	return (val & (RK818_CLK32KOUT2_FUNC_MASK | CLK32KOUT2_EN)) == CLK32KOUT2_EN;
+}
+
+static const struct clk_ops rk818_clkout2_ops = {
+	.prepare = rk818_clkout2_prepare,
+	.unprepare = rk818_clkout2_unprepare,
+	.is_prepared = rk818_clkout2_is_prepared,
+	.recalc_rate = rk808_clkout_recalc_rate,
+};
+
 static struct clk_hw *
 of_clk_rk808_get(struct of_phandle_args *clkspec, void *data)
 {
@@ -134,11 +177,12 @@ static const struct clk_ops *rkpmic_get_ops(long variant)
 	case RK809_ID:
 	case RK817_ID:
 		return &rk817_clkout2_ops;
+	case RK818_ID:
+		return &rk818_clkout2_ops;
 	/*
 	 * For the default case, it match the following PMIC type.
 	 * RK805_ID
 	 * RK808_ID
-	 * RK818_ID
 	 */
 	default:
 		return &rk808_clkout2_ops;
diff --git a/include/linux/mfd/rk808.h b/include/linux/mfd/rk808.h
index 7ffc904c864c..e3cb586d34a0 100644
--- a/include/linux/mfd/rk808.h
+++ b/include/linux/mfd/rk808.h
@@ -1051,6 +1051,7 @@ enum rk806_dvs_mode {
 
 #define VOUT_LO_INT	BIT(0)
 #define CLK32KOUT2_EN	BIT(0)
+#define RK818_CLK32KOUT2_FUNC_MASK	BIT(1)
 
 #define TEMP105C			0x08
 #define TEMP115C			0x0c

-- 
2.56.1


