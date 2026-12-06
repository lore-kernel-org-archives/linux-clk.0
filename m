Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534165;
	b=pCcmCPYtCtRrHLlfzZsi8HMWd7bRKzVus05L1tfX+UZ7JxQRAfQCf8NYQv9OyrqEol3O
	 kwS5MK0MxzQnpqHHnEFYCPcGzX/HBCfZlM2+ju/FlzbugHwHHbPihwVQ5JsWCWFFsaYu7
	 tD9JwfNzRQDq1/ovP0/EVybZluFRSB8+bz9Ba864CCk7z2q4Fyi7g9xoKLcFIT5rEuBNQ
	 TKHfWfSmjp6S5z54THeQwpGJTiljh97w0N02KOf2sLcPbqwzlwD0DC0VZ+ex/RkFX+uEL
	 xGDjmPKG3m0O7iHaEr+UPvsF5hO9kvkB3OJTxlZXfVOL5v5EwrzClqO65lg1elSpt8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=EeO2WF63/yKUFUpXEAprnCeWHU7VbmFocz9il1S82FA=;
	b=HlxFXP7tURr7LsFDuLtJRIskNzXaVAfLThH/DJlSTtQG5AEoaC9EI1YFL8noVHFseMRg
	 L3i0fjZ+Wx7X8LXoyzKQtCwSZj8PV1gJYB//YTilg7s2yKI1Klssl9CxSDlBuA3HgQy7g
	 mrb2S63LHPCb9UpSIvHhmDiaLHCxvaPVgTqJ0KnS6WZ32DjSi+dAijJbQeDdKN0bCyVBo
	 IhUTAnu4/9LEDzbqQQKM+PTM6yMhUWS45QroyVYxdUT9JqrfU36QRMeuhqM81TnEIxev6
	 kYBJprA7087w44T8XmIjby08x0vhx8sIak0xa0LOea7dDHHXIWz31mt61kmVJUi7CTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tgnKmBe;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 076EC606A333
	for <linux-clk@vger.kernel.org>; Sun,  6 Dec 2026 05:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 076EC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tgnKmBe
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386c71feeeaso2926845eec.0
        for <linux-clk@vger.kernel.org>; Sat, 05 Dec 2026 21:16:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796534164; x=1797138964; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EeO2WF63/yKUFUpXEAprnCeWHU7VbmFocz9il1S82FA=;
        b=0tgnKmBeOC+UcB/by+DbRmijqKTirWbTfj+/DPMNLO2TK8fz16T57Wk8+pCl0/0JuZ
         gZGoT9dFjs75mvcV2UrMyr0F9Tot9EmQCyft7q96G4BuC4OFnuFhb9DroWiU6xmlvMBH
         4E2cLFQAkUDMpETvzFDWFsy3+jYB7OUPfZdwyi1xwv+A22dM30Yeun74KZdrhRAInA4N
         +P8tM8K0k3GS9XyJgKeeVkgOhATnOe0wvnFYtNi1I482qhvyEZibV2nTnMfdu+X35I0f
         +4QDv5VK9lOxYzBuCaLTogkesjWYpjUnD/QlH1nA1Yg+0W9G9uLDvjBU0/MUbpkV47SN
         NXHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796534164; x=1797138964;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EeO2WF63/yKUFUpXEAprnCeWHU7VbmFocz9il1S82FA=;
        b=yY7Q11cXK4p0r/5LZClf9OpcwjAjgJXkgxIESO9bBibVurDnShT7Wsp9+Kbn3WSt9N
         DqqsyjsMOseYHcmOUJ9TAZNFTBnqQQxaLdaraSFVim8FFsxHtBm5slLA9M2oWyM+ZnP5
         wW9YJIuI9CFL/QSTBSdy3hOVFgZVvJ8yAhHWg7KKRWgvYlt2T9oToYzA/PN/4BCdC2ff
         Sv4plRKaxWzCDPOksbD777hmLRhtEHMxs0vEr1D5fiFV0lUyuL8s29vd2sCdm2wcwbbZ
         u4RdJ7J9iNSr/nnf8klD1lFjUvwlted44HliymyMGhUUgKgbOSNgXhuz120cd6Z24j5S
         BjHw==
X-Forwarded-Encrypted: i=1; AL+hErGor4epoJ5RhP1hhcZNfeUb5MbH5IKmWwga2oCnEcuiaxAl/XhAEtUPOmwVpZK3QeY37V0fIiR5FmU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGexmtBRXncC7jUtvA/w9pkhrGIojI2Nmy7Rb2EZo2p49rYBlbW
	RoWUZ7KRtNy3PCTEnhkwOuu55tAPbJRzFCXbUb205pPsLYHhp65gls/U
X-Gm-Gg: AZFdTZeZDesn6k02r3/u+3UMR+5xEyKNzn2N0XTjgwODIVPeti41S6mDwfTXXMOjDNn
	4ggj7/GDjapzPmPCpvpeOwksbEsPEi9pyk1El4b0BkF3hUs/x9cm0EDzbFHF1uPjT7nvjudbEcW
	hUwsaWCx3ang51+7J3HbYCbnpQrO28os2ykHUBdGXjJ25gVDsHJXp74CXnqp8L5P5eBvT8TU5Gu
	dNkLztWtqhub1wOgyTpGh5uykCG9xnjYXT8DJntIvO4+lgt9bgj+hHuqCPRplRMnwktmfNpYGWq
	4zHjiSLjYBAU8LMISkE4rvERQzH4nuhFQphENpHJrr6ADssWadIGI9eIipZOKTb8zlLkea26O+1
	a5WyRJ0tFzC45A/t3mDx2nR08redOCyQtMRPNXsQmO3FiEo26VH3AZScVE4AHRWKKUmu8C/oYBi
	nyc3AYMcaVDX7FRWJ9HBuxqT1tmVQuofsVX+9Egh8fd09GiSoE2n6t7ISbVil6AAhkI/lCTjpC+
	JrHhQiwOTcVutyHMuoMTK8pgrPzedRhPDRHkwmuXlibjxLSJdnbhUy9fOIYltGKK8gdCUVXRCS9
	MzklIcICE7b8p6BSLKiCdnKx9aVzftHk0FW+1KqwAz6XbVqQoyTTYodteD068zRrn0F9XMLtlMV
	sGlORG9Ec9wedZd8Bc8W33osNczGt
X-Received: by 2002:a05:7300:72ce:b0:36f:202c:48 with SMTP id 5a478bee46e88-38752155739mr9582747eec.14.1796534164092;
        Sat, 05 Dec 2026 21:16:04 -0800 (PST)
Received: from Sobhana.localdomain ([152.59.222.253])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm42643132eec.18.2026.12.05.21.15.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:16:03 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Sun, 06 Dec 2026 05:15:15 +0000
Subject: [PATCH v18 4/8] dt-bindings: thermal: lmh: Document SM7250 LMh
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
Message-Id: <20261206-sm7250-v18-4-954befb935bb@gmail.com>
References: <20261206-sm7250-v18-0-954befb935bb@gmail.com>
In-Reply-To: <20261206-sm7250-v18-0-954befb935bb@gmail.com>
To: Taniya Das <taniya.das@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>, 
 Petr Vorel <pvorel@suse.cz>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796534114; l=833;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=OtKuoR3ySOVkH/ZCrsLxwkdKTJY/dBdjl4ns7Mty/xA=;
 b=st8qVEjnyzLyBzacSQ0YXVgNjLZ0dpLl587ASM4i6DQ/UtPPx2PkX3LTiWw1DM9d3atj5xEpI
 L0/8ZplgQGjBM6Q49f7oWUxNiBKgyx69xemQ/1wRzWGvHZbmATtZgjN
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the LMh compatible for Qualcomm SM7250 SoC.

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Petr Vorel <pvorel@suse.cz>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 Documentation/devicetree/bindings/thermal/qcom-lmh.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml b/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml
index ce72347e2..e1d5cb871 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml
@@ -21,6 +21,7 @@ properties:
       - enum:
           - qcom,sc8180x-lmh
           - qcom,sdm845-lmh
+          - qcom,sm7250-lmh
           - qcom,sm8150-lmh
       - items:
           - const: qcom,sdm670-lmh

-- 
2.43.0

