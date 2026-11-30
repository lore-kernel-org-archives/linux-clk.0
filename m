Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796052948;
	b=h6dfoBG1yQq4c1VtwhNwD2WkAAA3GEk8PAwf/bDvgO4U9kJFIXSUOZNZjwQkeWJNRCkp
	 7qVN5CrVb7uzBV3LtmI+Kp2KXOPu4GtKFKNVmKU3c9RDzt6nLcOBy+XjYWCSpNXhu3ovj
	 gpI1s8yoaLSfj6pK+7uRdRVXZyZNt7YYQdN5aDKT9/zRSzYD39zNInL16dLJtPDF2Bsuc
	 lZYK96ZSxEd2tfwKaImT7LNFHmPian2BKCS1IM1LPCV91VLI3e9uVxdx9TQT2DCUDi2Bp
	 E3sdRstBqpZwVU1eJYLOyezlOO6FMEBFDm/zwVI6lcA5iyq+Qd1eyPYWpu1A3SAeeTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052948;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F/MVbWE/nzEllmJoCczHUTZ77HaNnAyLwGH51Z5xA14=;
	b=GtHI3apOfr5dIUe7ju0WLDNZkbXYD1g6goOiuNj2wfgn/1txe+1d+lxtUtC+FNjvZjR1
	 GkXid+B9/3n/VdiMH5iLkBs9cVoIP45g0U5BjMQaXJ3tOVdHRAV51NA9YCuKtU+acLf61
	 5uA2obINn21DrR2zGHzj8nli5NpH/NfXBpN8bpm3oAjYqTYjRzK7SmRQMQKreEemLwkJf
	 mJ4fOXQQ7gLl+DoCU5JdbHtqDS3ezWXiSuVKOoVUqgxhn7042Vnw6kvyiEnpiFmeRnFx7
	 7jDcl4KWqySSQwsatffeKf6ASaCdwbX1b/PaYPGjgEVQUczQyT1ezaRVNn2IbKspCaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lmsO537U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A6CF606A32E;
	Mon, 30 Nov 2026 15:35:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lmsO537U
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796052947;
	b=gqhcUjqezxKO8OtF6/w0gGUfei1SmWs8h9A0oCBNJgGvpx6nQ4DfzWQ17LZM3ViZjyou
	 qEqDnKNweQRYasYNhxvppWTQGHZoe/c8Pl0P/NNwZMUzTF+f6vcl+SDk9L1wgvIAJceQp
	 OKi9ig4J3QvzPjfZnRZF0hM0OGH1pMqnwO2KVdYnhb7FDDXOoiRKmx93sRzO72vNvHOP6
	 CY2sCCy25O+ZGbqsREC/oEBdO6zUNgft9nbYyySvksJ+HvOFPySCF6Cx9lbcr/lWZrGUk
	 sB5rUurp1UPI2E8f2gCKL2sLMn3FCSpG85JgTxiePxYSkmk51sMKSG4d7y5XOI8QQFQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796052947;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F/MVbWE/nzEllmJoCczHUTZ77HaNnAyLwGH51Z5xA14=;
	b=oJuafGSTR2JfaswL79ooR5A1GTR1aJ91zW5QH8/Of6wXrHTRzNcvN5xrY/HNcwr5n2k2
	 g1EyceN+Ctk4L8vbocPjCAGStTkSdDIi1DNgfe5XN3duZYuGEzZ9R11aIQzB5dY/Zi27l
	 lJVQ4hotA62Vm0uBKs3cO4et4n85WJw310HZqJeM2M2dtpbsyBJSkZ/mjfyX8fTdjsPmk
	 GAGUTcS9XFJ7dsA8ac55wmW5JqGvtZSkPVkUPQa9AGF0OZO23ewXGj9wuSSpOyMwHDwwm
	 2IKSxcSoevwhqUvaN1WM3DCP0VMPGW0x02Z33+wSDXNuIBWqUz1EvplA6/toMBaBhTQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6151E1F000C1;
	Mon, 30 Nov 2026 15:35:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796052947;
	bh=F/MVbWE/nzEllmJoCczHUTZ77HaNnAyLwGH51Z5xA14=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lmsO537UBRaZ/RQQLSmRD1LCZGnqD/YituAwP/gmjAkBMHWfkNXz7YyaX/33qtkqB
	 JICtQyPu9ZuszT0wjUsOia+O2ApHdnIZqtrXuBr2MdVwwj/7iY9lTlYwtc/h5KC7NU
	 roRKlzlOr8ZIhDL54bSybm3ap76SrnT/JjytNOF4G7A28VWAXKpqWWO0g/v8fijjEQ
	 6lNWXWCIsrOstMVsjmF/+2t8c/uJ/HdoemWh+45jksUAPfH8s0hiriHNMeWfPP9kim
	 4/lqDr8AsqdldxyIIEgStlyFpNygKT0IRukS6QzHPPOQ37SZKB8P/PmtPyxR47c2Sq
	 DDJaKBOxjInsQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DE2264E925;
	Mon, 30 Nov 2026 15:35:35 +0000 (UTC)
From: Sarath Ganapathiraju via B4 Relay <devnull+sarath.ganapathiraju.oss.qualcomm.com@kernel.org>
Date: Mon, 30 Nov 2026 21:04:58 +0530
Subject: [PATCH v15 1/2] dt-bindings: clock: qcom: Add LPASS VA CSR
 HeartBeat pulse clock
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
Message-Id: <20261130-master-v15-1-274a1526c9d8@oss.qualcomm.com>
References: <20261130-master-v15-0-274a1526c9d8@oss.qualcomm.com>
In-Reply-To: <20261130-master-v15-0-274a1526c9d8@oss.qualcomm.com>
To: andersson@kernel.org, abelvesa@kernel.org, sboyd@kernel.org, 
 bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org, 
 krzk+dt@kernel.org, conor+dt@kernel.org, 
 srinivas.kandagatla@oss.qualcomm.com, sarath.ganapathiraju@oss.qualcomm.com
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 prasad.kumpatla@oss.qualcomm.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796052934; l=2721;
 i=sarath.ganapathiraju@oss.qualcomm.com; s=default;
 h=from:subject:message-id;
 bh=DRay2zf2W+iUZ3uXswe/Ui/4wI7/rJwOyKRrUpLoIq0=;
 b=QFJLG9KRIlmXOT5BdTGEjlhppLsAo6PHZdQm3W4KslA+/3mVKnh8SAc7WIAyRb1S9ECtR03DN
 7xsXMdxbjgfBBbYxXwuyUpO5QKxDX3fWqhbUJudoOPBzOP60kDRzK3F
X-Developer-Key: i=sarath.ganapathiraju@oss.qualcomm.com; a=ed25519;
 pk=4p2FWGXM+F2sir13Lu5stw5aKX5trUymK/ttESvgxQg=
X-Endpoint-Received: by B4 Relay for
 sarath.ganapathiraju@oss.qualcomm.com/default with auth_id=870
X-Original-From: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
Reply-To: sarath.ganapathiraju@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>

Add a binding for the Qualcomm LPASS VA CSR rate generator node that
exposes the lpass_heartbeat_pulse clock on Hawi.

The HeartBeat Pulse, also known as RateGen Pulse, synchronizes the
start of DMAs and Codec Interfaces for the audio usecase and can serve
as a periodic wakeup source for the DSP.

Require the LPASS LPR and audio vote clocks to access VA CSR register
space safely.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
---
 .../bindings/clock/qcom,hawi-lpass-va-csr.yaml     | 62 ++++++++++++++++++++++
 1 file changed, 62 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,hawi-lpass-va-csr.yaml b/Documentation/devicetree/bindings/clock/qcom,hawi-lpass-va-csr.yaml
new file mode 100644
index 000000000000..601da83add2b
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/qcom,hawi-lpass-va-csr.yaml
@@ -0,0 +1,62 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/qcom,hawi-lpass-va-csr.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm LPASS VA CSR heartbeat pulse clock provider
+
+maintainers:
+  - Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
+  - Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
+
+description:
+  The Hawi LPASS (Low Power Audio Subsystem) VA CSR block contains a
+  rate generator that produces a periodic HeartBeat Pulse, also known
+  as the RateGen Pulse. This pulse synchronizes the start of DMAs and
+  Codec Interfaces for audio usecases and can serve as a periodic wakeup
+  source for the DSP.
+
+properties:
+  compatible:
+    enum:
+      - qcom,hawi-lpass-va-csr
+
+  reg:
+    maxItems: 1
+    description: Address and size of the VA CSR register block.
+
+  clocks:
+    items:
+      - description: LPASS LPR (Low Power Resource) voting clock
+      - description: LPASS Audio voting clock
+
+  clock-names:
+    items:
+      - const: lpr
+      - const: audio
+
+  "#clock-cells":
+    const: 0
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - "#clock-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/sound/qcom,q6dsp-lpass-ports.h>
+
+    clock-controller@7ee0000 {
+      compatible = "qcom,hawi-lpass-va-csr";
+      reg = <0x07ee0000 0xe000>;
+      clocks = <&q6prmcc LPASS_HW_LPR_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+               <&q6prmcc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
+      clock-names = "lpr", "audio";
+      #clock-cells = <0>;
+    };

-- 
2.34.1


