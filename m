Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.47.186.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798609827;
	b=rHdefu0Vd/KXNZGfN68GDHYWTzAvVZ7muub3m9MDXs8T14rrPI2SkWkPMGzsAvcvDq18
	 eDR7bLuFcMdS23aT1YAP3pyRtpu5C1IqvPxFU8qvQpf+A8lAUH8jkmH7UFjEZYze9EFut
	 cd/h3w7q4tNwW9IpW3sYcrjxdvs/x9UdPK0gTyx0fTx6VxQG+TuiLl1Gi9/u0vTdPglHk
	 lu5HeAkDonmgjEwwF7euhPLISaQInvk2uUyUZJhiATXU70XLFchHeQa358VdpVHivkwP/
	 F1ESbpnEOv4xNLMsvZPWFWEkdejUjTtCl4VP6qvb6WUTH5kWf+QAuEVQjNBRIPEykbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798609827;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=iJagcfzb6jGSZpLaTFSExXaHjq4DPbwKuk6Q+W4RKq0=;
	b=G1XXVsEag1B3ZX842hDWuhtaGi+wHPDufQT6mm80adOlzg4EllrPXxRv8aPbrKbUILeE
	 gznno+1CY8h8nljEmhQzHLQTI4rOFMNQ1s66U8G9BW+h2+2Fdlx2ZKheG6lzp8h9GXNKS
	 1xEiyBwxRC/sbPfHUs2rk2fezibsvVyDt6US2QaUzk2nOAT/uWlivdhrNkub6dF4NPhnj
	 A+DIrArKFC9oP0v48UAMrsmQXdkq/Yf+XC8dVXugL/HH+u0xnPVA5igj/m+ujchFyu9Jx
	 cswNvQbqeGKTS2aEl3vv45d8VsKlVNc9aI1ic1sXvdB0McfavFTM963DQgHc41Nt6kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=krgm.moe;
	spf=pass smtp.mailfrom=krgm.moe;
	arc=none smtp.remote-ip=103.47.186.116
Received: from krgm.moe (krgm.moe [103.47.186.116])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EE8E3606A697;
	Wed, 30 Dec 2026 05:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE8E3606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=krgm.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=krgm.moe
Received: from [10.42.0.96] (unknown [114.242.206.180])
	by krgm.moe (Postfix) with ESMTPSA id 2A88C818;
	Wed, 30 Dec 2026 11:20:22 +0530 (IST)
From: SignKirigami <prcups@krgm.moe>
Date: Wed, 30 Dec 2026 13:48:23 +0800
Subject: [PATCH v4 3/4] dt-bindings: clock: Add Netrani RPMh clocks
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
Message-Id: <20261230-netrani-clock-v3-v4-3-d9c833c70099@krgm.moe>
References: <20261230-netrani-clock-v3-v4-0-d9c833c70099@krgm.moe>
In-Reply-To: <20261230-netrani-clock-v3-v4-0-d9c833c70099@krgm.moe>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, SignKirigami <prcups@krgm.moe>, 
 Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Dra <oss@bydra.dev>
X-Mailer: b4 0.15.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=787; i=prcups@krgm.moe;
 h=from:subject:message-id; bh=ERhLcZrPlRwKUEj4GbEjXsSPxN0kCZOoWA59qsl7SgE=;
 b=owEBCQL2/ZANAwAIAV0dOJt2umJjAcsmYgBrNJtC3wbHRj3GMfoVWf4Ctjreb2OYBE7bhiJel
 jIZqWiuqS6JAc8EAAEIADkWIQRSClJ2zjncUdNU0FFdHTibdrpiYwUCazSbQhsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwwLDIACgkQXR04m3a6YmNmAwwAsfinZlvW+Ou2Lp3iblT5DkZ95wFx4SX
 5WqmZ1Hr8ALDxZBEsLX89DiJLvBwmJwMYWkb//H5bKn8njIgVram3yVhTHoGVmpP/EzztiflxsD
 fhAjUTejpmfEkLF7bpJCB8Po5Ed9n9eGwAvo1XlXDZetYmPYYO1reJWyR8uy5yXqfCecn2QTxWr
 bxefx7qUlp19LXiQwXGIwgiZjtZyUJnwIY7NYS2aDNQR7p2xA9dhXhhk5Am81hYz8DTRGPaNfLl
 w2Foo2nDJ4J4g5DuIxrMnisHRJlNKDAxHviX5WWuyWmgrEuhBQy8pm49r6tI12k5UJeQycOqJxm
 kMZR16xSsoG57H+QMDksz8Cqzj9QOw5mttMj2sdqlp8JkMXBk+5dfCSWe5D9KJasfeRXqgl4AUv
 JA/aFzUPV3pjmoFkD9bAn2VWBOkw1shNOy3kHdSCRJtOiHFdP7lmGNrTy3DxUD0QeKmS5l9o6zT
 k3bFbxHEhoeuBbzBTLGmC/xSyQ0JVYf
X-Developer-Key: i=prcups@krgm.moe; a=openpgp;
 fpr=520A5276CE39DC51D354D0515D1D389B76BA6263

Document the Netrani RPMh clock controller.

Signed-off-by: SignKirigami <prcups@krgm.moe>
---
 Documentation/devicetree/bindings/clock/qcom,rpmhcc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,rpmhcc.yaml b/Documentation/devicetree/bindings/clock/qcom,rpmhcc.yaml
index 43e6aa56ca4..2536e4b2f8c 100644
--- a/Documentation/devicetree/bindings/clock/qcom,rpmhcc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,rpmhcc.yaml
@@ -25,6 +25,7 @@ properties:
           - qcom,kaanapali-rpmh-clk
           - qcom,kuno-rpmh-clk
           - qcom,milos-rpmh-clk
+          - qcom,netrani-rpmh-clk
           - qcom,nord-rpmh-clk
           - qcom,qcs615-rpmh-clk
           - qcom,qdu1000-rpmh-clk

-- 
2.56.1

