Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796026536;
	b=rgT47rWzerhwE78OaEUFdqQA1+32WXUB8qLkY5nVlDWwv23nZ6mrpRRwPJZCXl2Pd+Kk
	 UEEoshY6iUkCgDnonPh6Q/H6pRcTjFBJ/GIQY0wKs2BRNMNwNuNsUAcHH4ztEedkTcqCr
	 s7L/XebRUA7KKU3VOSQvPaEZLhYNbjMvhftpi/yGj8LM3mbyFV59rzhoI7HBYlEPcI0cd
	 jWE95Wt0gfsSRk8dij7hhXpZljpcmyCJhaBc8y7zDVv8zfHKaMDw/EUjx+4G7ubOFwWB7
	 gWcgzvXWH4Eqh4x92wPS3QVI49+XPxHAVTSk1EVqbdtFY0mPzhJrttmtU+r8CflkQmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026536;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PQ2OsbKN4UEqzTwJXQx8yySejsfAKW71TlvLiwfeMSs=;
	b=MP84z4q5iFGFrc7TREqvdxRoWNMHNrqyMK9C1NADz2+sb+z+4DsPfz1lrSLQLyCGBWNT
	 EuURF03mBwJCd9F8vBZxYHIF1KTQW4jX6LPfl28o/eu/LZk0PyBwH2NjDTqOzEY8b2NUY
	 uaI06hUq25QFpLfn9W1oiMMP3nmSRGDMOUIPFU6oSXVl5k9u+QtoRBHiMo89mbLlW3kc2
	 EUWuGrKMigvEkXS69F6to+UUwdEnZq+jAvoflJZ1vl0iAL0tFBGzEUyiQoqYPC3NDwBsX
	 25IMN66Grodz78HsjxEXU9e1DiWzM1fDgoh39E+NYUuQfpxGsxCaDn65hPfbg7dcUkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OWlKBgYA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11AF1606A31C;
	Mon, 30 Nov 2026 08:15:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OWlKBgYA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796026535;
	b=JUnSRw1qY2JO05h9WslWBzYOl6W/zuipdRPjDf6R0Txubwp/rdn1+Ep58U1oRe7DQaJm
	 guJhQiUgAVOcuRFUlyi2Dc/y/PWwSm58f3XzBgDmLvG3Ad4PbbH3Aq8SExZjPCLyRjMvc
	 AKK5zZWCdTqm1VMhF7dz0AJrjeRcabAkr7g0eTjsct/HaTkwDup/99shT0gDv0m/Lz7mn
	 iCARn48vF48gkzd30eUSaYAbx+lo/VnWwNvKiy39cm6bylTmhGt9nBfr/7M2iFK0HU/fl
	 jPE5xirNenOu0U/TRDQEx/iFqE+5M/DFLKkF47GnGGJHy4dtvd+x748fXlLNjocNuOA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796026535;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PQ2OsbKN4UEqzTwJXQx8yySejsfAKW71TlvLiwfeMSs=;
	b=2nj+za+K8LGbrytAK8v5xvlQoyohRk2ZsAkBPh0nK4mz/EKlsNYW1eLaZoREbT2fg8rj
	 wOOPcwN3WKMy+ALCymeO5io46uynQMum4Y0cYu52Lh6+RWGGfeImbj4Ff8SBBbuCAVjr6
	 5F/vmXl1aH/TOKoXzcYWOj1Q5MsxPQs7q7pm3Mfvwsxx0h/XG8bXqsLgMeXko+3SZgcpV
	 10ZdSNCbTNV+WZ3jwOpMqzUQQRH0bEpHmHPGQIn3LHcD/5p4QqoUOLoA/QcPpHQc73Rni
	 BNvm81HVBV3/E2yMMGpYn+f6Q7nq6kbhLrDy3qkCutmz7vamktYgAjmqzNjKdOOPjyw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 945201F0089C;
	Mon, 30 Nov 2026 08:15:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796026535;
	bh=PQ2OsbKN4UEqzTwJXQx8yySejsfAKW71TlvLiwfeMSs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OWlKBgYAIMZloz2Qh2/zXjKJh0L7VnHlYxsaZLXXgrRI1bu31MJULqpz1cV1jIvlH
	 7UgLOXq46osc7Uqv+J3Ff6uD4QFMnL3BRsOlm3ev4q80WcaRq3SvVgfL1ALJ7LXBBP
	 ZFIzRllN+qCvU+D3DmZg+plCq6UJ+B5G7d7R/vqo5i1v6aJsZnR5aaw91QBzeB/4dL
	 /GBGz6dOlKYOgX6kEz9N6sxeACWpTNlHN3gf9Mjz/LUrTF1sru7jrpI+xGZkmpCTyP
	 bry9oTM/N5zSBdieulLQvxsZc/5s9v/w7dyR3UikfKmKBhkAKAnJUjOZ/x4ZpQx0En
	 B8HzWLUQO6E6w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1D51E4E76B;
	Mon, 30 Nov 2026 08:15:31 +0000 (UTC)
From: Vyacheslav Yurkov via B4 Relay <devnull+V.Yurkov.EXT.bruker.com@kernel.org>
Date: Mon, 30 Nov 2026 08:15:28 +0000
Subject: [PATCH v12 2/2] clk: gpio: Add driver for GPIO-signalled clocks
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
Message-Id: <20261130-feature-clock-guard-v12-2-d0978ad15207@bruker.com>
References: <20261130-feature-clock-guard-v12-0-d0978ad15207@bruker.com>
In-Reply-To: <20261130-feature-clock-guard-v12-0-d0978ad15207@bruker.com>
To: Michael Turquette <mturquette@baylibre.com>, 
 Stephen Boyd <sboyd@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Brian Masney <bmasney@redhat.com>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Jyri Sarha <jsarha@ti.com>
Cc: linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, Vyacheslav Yurkov <uvv.mail@gmail.com>, 
 Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796026529; l=4395;
 i=V.Yurkov.EXT@bruker.com; s=20260318; h=from:subject:message-id;
 bh=NSFlITeFrpuAnjK/qorMGqHG/k1huU+MjWe6KZlVwDo=;
 b=GCVx4EePkV7BVEihB8lAU6MbF1PTqpbeX5Hzxat4QUzKYtdr8AQJ1g9oVIU/HvLGCrH3zqt7r
 i5UftDpR3XnCw+3zqmYkhVK4sVyPIAg8/Wefch9hqH2Ylp/sQtbgN4Z
X-Developer-Key: i=V.Yurkov.EXT@bruker.com; a=ed25519;
 pk=snJmgYVOKlp7aQtK9tWnEI7QTYxpPpJJvxdVsnxA7Fk=
X-Endpoint-Received: by B4 Relay for V.Yurkov.EXT@bruker.com/20260318 with
 auth_id=686
X-Original-From: Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
Reply-To: V.Yurkov.EXT@bruker.com
Content-Transfer-Encoding: 7bit

From: Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>

Some clocks are not under CPU control: they are generated and enabled
by external hardware, which only reports through a GPIO whether the
clock is running. There is currently no way to describe such a clock,
so consumers either initialize too early or rely on ad-hoc delays.

Add a "gpio-enabled-clock" provider for this case. Its prepare
callback polls the GPIO until it is asserted or a timeout expires, so
a consumer's clk_prepare_enable() succeeds only once the clock is
actually running, and fails otherwise. is_prepared reports the
current state of the GPIO.

Signed-off-by: Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
---
Our use case: peripheral clocks generated by FPGA PLLs, with the
PLL-lock signals routed to GPIOs of the SoC.
---
 drivers/clk/clk-gpio.c | 99 ++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 99 insertions(+)

diff --git a/drivers/clk/clk-gpio.c b/drivers/clk/clk-gpio.c
index df0856a39c8d..6ed2b1890c9a 100644
--- a/drivers/clk/clk-gpio.c
+++ b/drivers/clk/clk-gpio.c
@@ -15,6 +15,7 @@
 #include <linux/gpio/consumer.h>
 #include <linux/err.h>
 #include <linux/device.h>
+#include <linux/iopoll.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/regulator/consumer.h>
@@ -241,6 +242,104 @@ static struct platform_driver gpio_clk_driver = {
 };
 builtin_platform_driver(gpio_clk_driver);
 
+/**
+ * struct clk_gpio_enabled - gpio enabled clock
+ *
+ * @hw:		handle between common and hardware-specific interfaces
+ * @gpiod:	gpio descriptor
+ * @timeout_us:	timeout that is used to get a GPIO value
+ *
+ * Clock whose status is determined by a GPIO signal.
+ *
+ * Implements .prepare and .is_prepared
+ */
+struct clk_gpio_enabled {
+	struct clk_hw hw;
+	struct gpio_desc *gpiod;
+	u32 timeout_us;
+};
+
+#define to_clk_gpio_enabled(_hw) container_of(_hw, struct clk_gpio_enabled, hw)
+
+static int clk_gpio_enabled_is_prepared(struct clk_hw *hw)
+{
+	struct clk_gpio_enabled *clk = to_clk_gpio_enabled(hw);
+
+	return gpiod_get_value_cansleep(clk->gpiod) > 0;
+}
+
+/* The clock cannot be turned on, only waited for. */
+static int clk_gpio_enabled_prepare(struct clk_hw *hw)
+{
+	struct clk_gpio_enabled *clk = to_clk_gpio_enabled(hw);
+	int value, ret;
+
+	ret = readx_poll_timeout(gpiod_get_value_cansleep, clk->gpiod, value,
+				 value != 0, max(clk->timeout_us / 10, 10U),
+				 clk->timeout_us);
+	if (ret)
+		return ret;
+
+	return value < 0 ? value : 0;
+}
+
+static const struct clk_ops clk_gpio_enabled_ops = {
+	.prepare =	clk_gpio_enabled_prepare,
+	.is_prepared =	clk_gpio_enabled_is_prepared,
+};
+
+static int gpio_enabled_clk_driver_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct clk_gpio_enabled *clk;
+	const char *clk_name;
+	const struct clk_parent_data gpio_parent_data[] = {
+		{ .index = 0 },
+	};
+	int ret;
+
+	clk = devm_kzalloc_obj(dev, *clk);
+	if (!clk)
+		return -ENOMEM;
+
+	clk->gpiod = devm_gpiod_get(dev, "enabled", GPIOD_IN);
+	if (IS_ERR(clk->gpiod))
+		return dev_err_probe(dev, PTR_ERR(clk->gpiod),
+				     "can't get enabled GPIO property\n");
+
+	ret = device_property_read_string(dev, "clock-output-names", &clk_name);
+	if (ret)
+		return dev_err_probe(dev, ret, "missing clock-output-names\n");
+
+	ret = device_property_read_u32(dev, "poll-timeout-us", &clk->timeout_us);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to read poll-timeout-us\n");
+
+	clk->hw.init = CLK_HW_INIT_PARENTS_DATA(clk_name, gpio_parent_data,
+						&clk_gpio_enabled_ops, CLK_SET_RATE_PARENT);
+
+	ret = devm_clk_hw_register(dev, &clk->hw);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "failed to register clock\n");
+
+	return devm_of_clk_add_hw_provider(dev, of_clk_hw_simple_get, &clk->hw);
+}
+
+static const struct of_device_id gpio_enabled_clk_match_table[] = {
+	{ .compatible = "gpio-enabled-clock" },
+	{ }
+};
+
+static struct platform_driver gpio_enabled_clk_driver = {
+	.probe		= gpio_enabled_clk_driver_probe,
+	.driver		= {
+		.name	= "gpio-enabled-clk",
+		.of_match_table = gpio_enabled_clk_match_table,
+	},
+};
+builtin_platform_driver(gpio_enabled_clk_driver);
+
 /**
  * DOC: gated fixed clock, controlled with a gpio output and a regulator
  * Traits of this clock:

-- 
2.34.1


