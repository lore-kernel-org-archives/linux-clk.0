Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.47.186.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436815;
	b=TbnZVREJ0NXl/ZtdAeJZo4fGKWS6VvAYCtRaB/MiRVD7Ry1w4W+yyo2OC5BRRjlUKtJ5
	 Zxe7UP0BTGuQu4G3f+YTzcB3UT/Pdc8iRM5ltdwWzVolYkgL2E7lyam0MZODpQfEd0lk6
	 KdWXkcfrNIrIgN4H5MoJzEhia8djsoskaHxw2TLcudqKcdsYcvZdkfkl2TyKan3uKtl34
	 e3yZMHFcACAlwJwhhIet/sw3DhuRJ/Katvp2ebvZdHhKjuAas0EQlZnlWkvqaLc8Nfz0a
	 vl0L14+a9t8Pkfdp7rzWlEErPq5BBBGEXTYKw9maqsFKottmVpTqsVPh+Z/PlfaOrqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436815;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=iJagcfzb6jGSZpLaTFSExXaHjq4DPbwKuk6Q+W4RKq0=;
	b=S9qp0LTaVbotlGzWdEq0yHg/PF3yDy34VPfu9eA1tVq8+ZA/sqoQXjNQpn4ZOPilV6ky
	 43oK/G/WWs2j+Xv8SS65GK2Gm3uzuJ0Zc/8b4YHNoAq40Dk9LartyomhLkvhRtIu6jL3T
	 M4+FpM0eVOqIegqb/7kfiUWz/GLc9xJ3QnFm7lKeuL4bkkjfGbSLq3cZ1EJQda5tNplfZ
	 iDv/78cTx4BBs4X+fIBA7NS7LO6WCJ+55W5FVeQbxkLq5QNnQPoVfpiPRStv0+s7jlK10
	 CabSuT4IlBbZvVbnWHb8HUAA7Dx943EwiXa16ASD3h8VKpZ6le4ZQhxQ79VaVM6qDjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=krgm.moe;
	spf=pass smtp.mailfrom=krgm.moe;
	arc=none smtp.remote-ip=103.47.186.116
Received: from krgm.moe (krgm.moe [103.47.186.116])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C8CDD606A698;
	Mon, 28 Dec 2026 05:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8CDD606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=krgm.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=krgm.moe
Received: from [10.42.0.96] (unknown [114.242.206.180])
	by krgm.moe (Postfix) with ESMTPSA id 4D4E4818;
	Mon, 28 Dec 2026 11:16:51 +0530 (IST)
From: SignKirigami <prcups@krgm.moe>
Date: Mon, 28 Dec 2026 13:44:57 +0800
Subject: [PATCH 3/4] dt-bindings: clock: Add Netrani RPMh clocks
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
Message-Id: <20261228-netrani-clock-v1-3-72194960bb04@krgm.moe>
References: <20261228-netrani-clock-v1-0-72194960bb04@krgm.moe>
In-Reply-To: <20261228-netrani-clock-v1-0-72194960bb04@krgm.moe>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Dra <oss@bydra.dev>, linux-arm-msm@vger.kernel.org, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, SignKirigami <prcups@krgm.moe>
X-Mailer: b4 0.15.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=787; i=prcups@krgm.moe;
 h=from:subject:message-id; bh=ERhLcZrPlRwKUEj4GbEjXsSPxN0kCZOoWA59qsl7SgE=;
 b=owEBCQL2/ZANAwAIAV0dOJt2umJjAcsmYgBrMfduIL4yLkp80gOKRDuEOONt/6punEcAM/b3e
 K3dREomkviJAc8EAAEIADkWIQRSClJ2zjncUdNU0FFdHTibdrpiYwUCazH3bhsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwwLDIACgkQXR04m3a6YmNLMgv/WdL3eCO8hzqF9R0xo6HmEjuvFs3ttG4
 mZ45GkFMrRGEeHkJDMDfx5y6M1eXX8dlMHIjUiztR6moNaqqXPS8/bzNyTpEslPyYt8Ffe9zaW1
 /A4JuES00UdDM9YDQn9MbqWiANNefiYgfAcI+Vd7GDSojckkogNlbdilEt3BZMsV/xyPEuVhs4q
 Mzqu0jnqIjzfqC9ptIBOXz1hYsZQBQnt2E3rl8HVnNuriXauFsghYjfuYiTkAMeQquKEJo71Wwk
 taZkBLE5T8AMiITLtWs7vyH+bMtFp091PKa/Izk1TZghshgFx0UKeIoTCHopqLZIRU5phHgki2f
 4g6MJZZ4SEJ734YufNdPA90A2bJqRyzkIC7vWdNTyxLayu5dpQ/3Os2K9YA/0s3Phc4Li9MS79g
 cg7kTtLT5a2P/jB13T7x2gr4Nj3e66f4rDyqrNMWwqWyDLgPNWcxFeUOjpEz48+QZ1yve8cVaKx
 pVdQJkVcAsiPC533s2EepHXbFD5WQZ7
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

