Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795955574;
	b=o4pIdUPrXRvDHPyV6Yx3Pp/oIZHc0Lue9/Kj/DkyPoIn9FUQVzPyQbn8roMYBE4O7+i+
	 zuQc2iBhYTVH77GbBjMQhLf9EbwUSAmO6m6bAJlB1XWEkgzThzOzoDn+TM/3jZvVnm3j2
	 9oTKDnE7nsLLvyynhN9cBFC9C7SceA0uKN/5vbaHOY/6+kntx1h1hPkEGNDDmFugbeUXD
	 SprfKznIyHnNv4+kywnz01Qm/IWBIk3GfDJxDoWQCN3A8313b6mnfmpjlzzL5O549JSob
	 J8FciFUeEhglXDocF4tJTNZOXVkgtIhQHlgRKjX//edtZaJXUkvdh+VUQKqiB5HnA8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795955574;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=107069gqMKSgbM6B9Fsqe/jWgsBDx0b5IFQyEGcWY88=;
	b=QKgiebXe4Tw3tLe1rejgtHmZwN6GTAD7tJEPr4zBrcP85jmnXsI4NkptSur5mk/ayxK0
	 cM3yIUd6SSXsX0qqxRhths8jSB+qS9G0dwc3mtRufzhO/UAY3PkVJvpvO+yxL8SFzeV27
	 hy3bKZHc7+kWwFV6QPIPJpR2d+QU71CZXTprmALZJJtTj7PidD5rfkYMsXXLWGKkJ9700
	 6U5VimkVMFA+gRY82fOD9z+4yy02mT7vYr2F25EBu3Dd1W/F30LI23GDGdGIHrFbm72SP
	 ds4pmYPZcTPHL7SX6smpCTa9f1+8cRMZtdMzUYKnn+kroL+JpiXeEtHFlMXbVeFs2QQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JWp4qIk1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9421606A32D;
	Sun, 29 Nov 2026 12:32:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JWp4qIk1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795955574;
	b=T9+QSfCHST+kNXfOu4V5U8nndYcWmnICUinJNROdC36F8qQICiyKYEsXnvo2lgEl1iVR
	 +TgHO4xiAzVqHoRv1MoAbO0S4OsR/HoMEiCWt2DZWP74Jdq8BJaBhT+2bGXRvuz5wGy3p
	 md5kAfq+a1oHsl636wRXQhReVSMn/2KFalR178DAAaNs90jOU1oPG5cx47BecP/prZqvv
	 cUGXkPNSWo3l0TlgHTERN2gt9TcXQNJSzYBQkk2MqmUWiOorSGhuczPDIiuqIX7a2Cqx/
	 hbcJIZdBBoDR9gnxdNi/K+tiN0xXpmH4NP/zw/Qg+sQz/lLp1PSPpeL3DZp+GwmAq3A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795955574;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=107069gqMKSgbM6B9Fsqe/jWgsBDx0b5IFQyEGcWY88=;
	b=fxdyRqhspq4pf/SC0j5/nQ01Hj/5xpHMsJzYgJMnLQ1Hk+k/vzB6qlt0ajjI8ePnMXQf
	 a3iWgFes/AFxOpRy1dX4/W8reMdNDvKcxIwbLqKWr9HUYSbH5sojnA5KPT4pwlHr1O1D4
	 KkyUZy8g8DMWuV5hxRjTI9wlydL/eyhARX1WEhaFuSCtLcapuEZIcwbYzhdqMJu/xrueA
	 frQo1xdIfwJHZaZdGoudQ/Z+G5SC7c4Pm//Q+pmUlomZNu32m3Yur32ED4T5RB8hUNmTa
	 a3yShpOUcf6VrhseKQLeA9/tNfxRKaLDPYlwQHcyLYK1vZXafFyfD1BtFbsSB8b/QEw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0F21E1F00897;
	Sun, 29 Nov 2026 12:32:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795955574;
	bh=107069gqMKSgbM6B9Fsqe/jWgsBDx0b5IFQyEGcWY88=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JWp4qIk1KqbLIKOzUxbJVz1nztmtQ+OEW0pD0WKS2AAwEJOVwGqar0J3pNFM6eNMt
	 edf2L9UgAFQ0Cx4BHwqofsr2fywVgoh0nYrnYdCiAu5taP7q85Zp1JMph8byTwhk6w
	 Lp7W7XVkNPz0wUGNSABfpGQ4KEmmpY4WRQmPW9ueeAP+xTRghwVTELci8hVZn0/yVK
	 TWfmgrIhgIpy+QuKyxe3pOsBl6W+z/WtqSMXgH4cScX3Ff0pnpI5td1S9gH25PynAs
	 JqcNOWWnv32/E74b9F5+adVSmeBLKSo32C7HjW8n2H9tCEsJIIpW5aErcsLmdw91Xr
	 lY1QlWwP6iA0g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5CC494E4B9;
	Sun, 29 Nov 2026 12:32:31 +0000 (UTC)
From: Cody Kang via B4 Relay <devnull+codykang.hk.gmail.com@kernel.org>
Date: Sun, 29 Nov 2026 20:32:26 +0800
Subject: [PATCH v4 14/16] riscv: dts: spacemit: k3-pico-itx: enable the
 DisplayPort output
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
Message-Id: <20261129-k3-display-v4-14-ce6cf7988202@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
In-Reply-To: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
To: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Haylen Chu <heylenay@4d2.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Yao Zi <me@ziyao.cc>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 Guodong Xu <docular.xu@gmail.com>, Icenowy Zheng <uwu@icenowy.me>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Sarah Emery <sarah.emery@canonical.com>, 
 Ze Huang <ze.huang@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>
Cc: Cody Kang <codykang@vsit.ai>, James Morris <jmorris@namei.org>, 
 dri-devel@lists.freedesktop.org, linux-riscv@lists.infradead.org, 
 devicetree@vger.kernel.org, spacemit@lists.linux.dev, 
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org, 
 linux-clk@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795955545; l=2172;
 i=codykang.hk@gmail.com; s=codykang; h=from:subject:message-id;
 bh=pgsMxWqCbTWfHSTUaQy95LeYWORQU+tAnM5iy8Ksy20=;
 b=ZNna+HoS4/1zlJG595PmNWNeRU8wD9VQvVyjFxnS0WSSjNvZXc0PwS54uY87V8yUL42zKqveo
 RuWWbUwnSR9Cdx+JnfLuFz6OMKOk8rUYJUn/siyLi3h8Sq2EwPXh4S2
X-Developer-Key: i=codykang.hk@gmail.com; a=ed25519;
 pk=Osn6/cs9Su/mHHw4P19cmVc3v2FMQfiWahjsN0vEkuk=
X-Endpoint-Received: by B4 Relay for codykang.hk@gmail.com/codykang with
 auth_id=895
X-Original-From: Cody Kang <codykang.hk@gmail.com>
Reply-To: codykang.hk@gmail.com

From: Cody Kang <codykang@vsit.ai>

Pico-ITX brings the second DPU's output to a USB Type-C receptacle,
as DisplayPort alternate mode. The mux and the PD controller in
front of the receptacle are run by the on-board EC and the SoC only
gets the HPD line back, so there is no connector node to link the
output to. Enable that DPU and the DisplayPort controller it feeds.

Signed-off-by: Cody Kang <codykang@vsit.ai>

---
v4:
- sort the DisplayPort overrides into the file; name the pin group
  child after its group
v3:
- commit message: the output is the Type-C receptacle's DP alternate
  mode, not a DisplayPort connector (Icenowy Zheng)
v2:
- no change
---
 arch/riscv/boot/dts/spacemit/k3-pico-itx.dts | 11 +++++++++++
 arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi | 11 +++++++++++
 2 files changed, 22 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts b/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
index dda420900aa2c..b32bd23c86ddb 100644
--- a/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
+++ b/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
@@ -6,6 +6,7 @@
 #include <dt-bindings/gpio/gpio.h>
 
 #include "k3.dtsi"
+#include "k3-display.dtsi"
 #include "k3-pinctrl.dtsi"
 
 / {
@@ -239,6 +240,16 @@ &combophy {
 	status = "okay";
 };
 
+&dp1 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&dp1_1_cfg>;
+	status = "okay";
+};
+
+&dpu1_crtc0 {
+	status = "okay";
+};
+
 &eth0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&gmac0_rgmii_0_cfg>, <&gmac0_phy_0_cfg>;
diff --git a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
index cb4f4f4e33aff..7a3b357dd9537 100644
--- a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
@@ -11,6 +11,17 @@
 #define K3_GPIO(x)	(x / 32) (x % 32)
 
 &pinctrl {
+	/omit-if-no-ref/
+	dp1_1_cfg: dp1-1-cfg {
+		dp1-1-pins {
+			pinmux = <K3_PADCONF(24, 6)>;	/* dp1 hpd */
+
+			bias-disable;
+			drive-strength = <25>;
+			power-source = <3300>;
+		};
+	};
+
 	gmac0_rgmii_0_cfg: gmac0-rgmii-0-cfg {
 		gmac0-rgmii-0-pins {
 			pinmux = <K3_PADCONF(0, 1)>,	/* gmac0_rxdv */

-- 
2.43.0


