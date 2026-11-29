Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795955581;
	b=evwMj7SR9SDmBb7t4f39TmKLJ/y4j7SGpqYu3dewJv2t6/XEwe3RUAmELXno5RCGrXVw
	 XzP1kIRaT2TFJ33jVSGlnJ0VmL1jKaT8prfjS9zTH6r+5OMRbHAGRjvSzdL3QEOmT9YtL
	 97Yalk2VdK0nEKR/i2fxl1i5tahIOSXxQLIxCCj/4YToX+XBvETLNNc9SEvRP0eHmFTk8
	 NfhbhnOsDwiNRJYVl70bJFewSCSDFwZcySln2VGEsikwQeRucdWhDi5fMJK8X5SgXc1Vl
	 hXL1jfXbyK4TzJi8WIBWUXyI43NkLpv307o+QDxJlRbcb5cYjwGnx5Du2RQKnU+Qtnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795955581;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=xO+cBHxUG5JartQW0qXagPrUjqUvTuuWD3KmZfl4teM=;
	b=RnnYyx1sBkyh8xX/9gxLvZzvl2L4DIX5J2VZnTNRz3mp90MeRISjRrEgtjra7gxUray1
	 cnDT3c/rJuN6BE/G0ufsnIxIN/i8ORNkyRf1in5Y+PncFzBA3lHdPy1AjXEjRw37mUagj
	 8I8I4x418M3shN/MSkoTNc1L/mOCc/hEH3egHYuzFXaZ0Frwmz7psvukjiUU+WFvhSBT0
	 0GhuAb+2XiPAep8Tr1Yehc+R3ClxzCXaMC6yLOimDeCrp+0yzizIm+Bah91RWqMi1NaIt
	 q2+GSCz7X1VuaPhpvV/5IhIOLBhSDxizSpxE/BWsNEdZ2BQBcmlL4v3BQqkH/KE+YOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RB6jkIs3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5919D606A69D;
	Sun, 29 Nov 2026 12:33:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RB6jkIs3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795955580;
	b=eqF2Ys2a4DFh0Y2EVF911yJMHc1rnKiycyIFA3d4sjAQ6lo++IBEwoY7LslpWp18H3or
	 +cCMXD4WxKdHrajnXR4d8oZ3JFzNPVL5ght0LuF3gkCYAmhyj3ixY2LjlTXEL4yFPJ3CK
	 H6dioIY2idSmS6yOZV6Nxc+cn10bvA9K+0WU13Jcjz+Yq33ybLONfeMOugRsLK4uUNjzC
	 sZPpriz4UpZa5zIfyNzD8B+v8d8/ArVt9XeLTz13IfBEE4PwKJcbn/byv54vlys9rWXK/
	 QzEJNaYwM+yXmFFJgrJv6X9BA9yNtHykXJGKbVaEjbra6UpN1hmxSxiyXXDIF/I1E9w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795955580;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=xO+cBHxUG5JartQW0qXagPrUjqUvTuuWD3KmZfl4teM=;
	b=lUCDfdi2/Uv7fUpfW7MKWw1ivx5JyYtQiVkTWIdYqGGOW1waWZWDw3QoTxHhayn5EnD5
	 ywnzyM1S/B2nB71sa2ymbNSSaRXyzWPCP2MgeT7pQPjkzRDdtFwbTugLgjpffXYNsf72M
	 6hzVx0m1UzdQHLcQRjQAo0ycaoTfgbARl07AK7vBMtsqBQl7R2+b+nnGxlL1fYd6hQcWX
	 /w4DoLfjclKUGBvl89Qyk05zm7akEbNJjTHXeyr/XzCSwlfebue6i0YhtCoXT+4h5u85z
	 kaWcswJi2defzWZzp7pi+Rob+yGFuymkoD4OJBc8JR3ri3cA7VtN64Yy7j9Um166jvA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 80ADE1F02814;
	Sun, 29 Nov 2026 12:32:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795955580;
	bh=xO+cBHxUG5JartQW0qXagPrUjqUvTuuWD3KmZfl4teM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RB6jkIs3AQf4GGj42AoM/dwlFgCZERw/YIQoqfUGwzMQqmH8bI3xQ7cN3TRUclAsV
	 8XOKBSn+65wvrqCDLaxJTUt40Df1sEEQuyH//FVqvPIHCFMipyE90CxdsCkAaoGdek
	 zq9GqBhTdfjKuHqwxcfdaS1e2yXDQLPWne/5K0LL5R3oLs0v95dDu7AmL4DdocRxhn
	 87ywjtqZXtwPEpU3Agn6UyhXHBjDNprGt7c3fmJfCJM7LkHZHR2ml+ftjJTpOxIdtM
	 0JRKai07ldq/3O6XKrej3JEowoL2slushvA4r0zSHIhCrcZG4PFCKilz1rpXLjoU3x
	 Mv+XmusUuHu+Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9FE324E4C1;
	Sun, 29 Nov 2026 12:32:31 +0000 (UTC)
From: Cody Kang via B4 Relay <devnull+codykang.hk.gmail.com@kernel.org>
Date: Sun, 29 Nov 2026 20:32:28 +0800
Subject: [PATCH v4 16/16] riscv: defconfig: spacemit: k3: enable display
 driver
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
Message-Id: <20261129-k3-display-v4-16-ce6cf7988202@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795955545; l=1139;
 i=codykang.hk@gmail.com; s=codykang; h=from:subject:message-id;
 bh=QKkF4d/VwnIyB/SU3j90dAWMUkLbKv3OeAphCoYRcyk=;
 b=FKExomKGxpiFVSWPhZ8EzHlRbgQsvse0psoFoit8pRjEI9GoJXmcG/qy/5crqOZlNBcuaJNdJ
 ZOez7t6XvqnA+qWF5pvx/F7m/VmGBkeQFErDiAu2Za6lYDrV/NjggXg
X-Developer-Key: i=codykang.hk@gmail.com; a=ed25519;
 pk=Osn6/cs9Su/mHHw4P19cmVc3v2FMQfiWahjsN0vEkuk=
X-Endpoint-Received: by B4 Relay for codykang.hk@gmail.com/codykang with
 auth_id=895
X-Original-From: Cody Kang <codykang.hk@gmail.com>
Reply-To: codykang.hk@gmail.com

From: Cody Kang <codykang@vsit.ai>

Enable the Saturn DPU as a module, matching the other DRM drivers in
this defconfig, and the DP/eDP controller, which is built into that
module; the DP PHY follows through the controller's select. Enable the
display connector driver as well: the CoM260-IFX ends its DisplayPort
output in a dp-connector node.

Signed-off-by: Cody Kang <codykang@vsit.ai>

---
v4:
- SPACEMIT_INNO_DP is a bool now (Guodong Xu)
- enable DRM_DISPLAY_CONNECTOR, which the CoM260-IFX DisplayPort output
  needs
v3:
- no change
v2:
- no change
---
 arch/riscv/configs/defconfig | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/riscv/configs/defconfig b/arch/riscv/configs/defconfig
index 04ae305d5511b..7fe3d44155569 100644
--- a/arch/riscv/configs/defconfig
+++ b/arch/riscv/configs/defconfig
@@ -192,8 +192,11 @@ CONFIG_MEDIA_SUPPORT=m
 CONFIG_MEDIA_PLATFORM_SUPPORT=y
 CONFIG_VIDEO_CADENCE_CSI2RX=m
 CONFIG_DRM=m
+CONFIG_DRM_DISPLAY_CONNECTOR=m
 CONFIG_DRM_RADEON=m
 CONFIG_DRM_NOUVEAU=m
+CONFIG_DRM_SPACEMIT=m
+CONFIG_SPACEMIT_INNO_DP=y
 CONFIG_DRM_SUN4I=m
 CONFIG_DRM_VIRTIO_GPU=m
 CONFIG_FB=y

-- 
2.43.0


