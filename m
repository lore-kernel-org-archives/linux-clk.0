Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730438;
	b=YtQIsSLjRved2BxnotksDbZBbzX0B9egBZR2qc9AUkLBpksNXb/lGXGEmJNMOXfuwEJK
	 MBG5irQQqC3dnTd0xkPjIzIjNs4hN5NLU7rLF+IhF7apSEF+uz49o/ktQ6f/Pze7Anxxu
	 7JJmqPn+nXC4XPiCKTPnib9YctkdgvBSVKJDlOm1q9Y1GTSCOOdzlncwYakToJndR7D6T
	 edDZscDKmYPA/v2rBe12ml0cBccL+dnaf3KRYFgKY3gVXBNEU5AfWb0kpZLmHS6J8b3FA
	 TkC8UQ+ujn1R4H64xE/uP78oV6cr5d8UEH7kBcLZqHzPVPg28C8XWc/dN7Qc3rokEDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730438;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=p8KilTJ0+cT948Kf6Y6LtXC+bh+BeNlsv6m+nuD8bD0=;
	b=IIqc81z+nK3NLFNIHF2IIfjRxi72SUA4sPvkGBnlSGmJy1exHyrIvp6a0Z7Ix8m4iGtD
	 +CQVazdJQwqAVmAiD/Auk++HibmtKkllxEbYUaes4yM+7W5nksGo2I9tiK4eoqmJMKUk7
	 Pv+Xek831QXeE8Q++kjLdwley3ni7W8CGcA/oMdxs3/tlEmNLzAY1WQ8ogSqlzZwKuMcT
	 A3aY/sW9t0UpxrNuIKi9/7ruIjGceyVDBd4JiwAVJRih5jTpVt+7p9EIwYcoiiFnPHTnY
	 maL+8IrGnEHE1zQd7SkZBQtjhn4KJBdAsgn1bnqnPyC/4LNtaIbG9vOiG65nbdDKu/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NTUzSIK9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XdXzdSGs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8127606A68A
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 15:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8127606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NTUzSIK9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XdXzdSGs
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCfrq33021332
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 15:20:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p8KilTJ0+cT948Kf6Y6LtXC+bh+BeNlsv6m+nuD8bD0=; b=NTUzSIK9MfRz813x
	NnO/UDz6dZN+YdFeziXH3ClicrJvvqReEZLuGb8u/FqF7Vao17EWXFe76ful0bB1
	1vACCThpp1b36Uzt5BtvBWOBx4D3hdiQutISME51ngrfEmQrHZzBIN0FGgHEC0x7
	exgyLXIeft5rnUwnjFRkUjbs1NEBkiZfR3azqRxfu1HksFboLTGGWphDgAkcNP6r
	sJeVMgNj/Ly1qg8uiqhRMQNx/mtCjmk+7f8pvmtxsckH6/wabG5pIGrECDDHZtKi
	r1TDwy21iZiRXwU1US7JRdYHKXlQICkpv3xbEYMFvUZsjpVqaDB22ZgC3fGwuhQk
	GD+taA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcjqstfr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 15:20:37 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b075c37d7so1707127485a.2
        for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 07:20:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798730436; x=1799335236; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p8KilTJ0+cT948Kf6Y6LtXC+bh+BeNlsv6m+nuD8bD0=;
        b=XdXzdSGs9c8vqR3iLPSSYa6hFXtlwFoDcblz09ddQ9W9JDwcdxH6fAR1xj9QpsBpeP
         kqRoR3gYHCn/XSpxr+HfRF98QFxco290ZvpXPOBpIeD9uUH8bndRsdeGoAhta4zYi739
         ZfJKNoSBKPyZx7ItxEBhvMk/rHy/Z1+4DSr8DTYh6vVa350SCq73XHRBhRwzDW0L68OU
         5jRmzPAWWSyoFmCr5aO7KHsUQYCymyMJHaNqGQ+5sHyFXwfnz7PSw/pd0eMlvpSrQNVv
         A6mUGZq1N0qYHyqZQDCJHFEEDj90Eo66PQyL3WgW+MP/spKHpswwMUZ7r+D11y3eyp+B
         2kgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730436; x=1799335236;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p8KilTJ0+cT948Kf6Y6LtXC+bh+BeNlsv6m+nuD8bD0=;
        b=xXNt3/0ohJpmybQSOjHPe4yZ0hz59jzHKQ8kfpv0aLXwS6GLUtnFFWWZ79eviD8wMd
         zQYsP6ms6hlCe6+LMrX5c83duPd1eq33777vsmTIf+allqG/ocSXMkucOPo/0+qaO0iL
         trGdqJrZS9OOdetAB3jPJSVM3nX1BYh0/p/9JLounnT9oCUzAwPd2SiXTtAZvXUC23mc
         v5MQnPfl72z2Ns3HoAM1A218iYfqN54PbdC0bfX0gi9iFRBXKb7mpwtr7599eUzyRgkb
         74aOGx2YlcCNptAqVqg3vew7+ww74pVinuIPsmqzE67+HMoC6XN+aTOXxtj4YfKPKD2U
         i8mQ==
X-Forwarded-Encrypted: i=1; AL+hErHnMST0aIqoD7M8uUr+zv49zr+MUTnNTI0fB82e/K1GKyljGiiP8N7ZEZowqxtxex0vR2jNJrDkKJI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIQA4tF3lDDTL8JoRYdYtJB6JWGpbAALHfxnQA28yKZQk5spFV
	Qp/RHJ3BM3jrlO7GQ27qcogr1tZilOT/G3/cUATcFX1nwi72podXBMyI5NPdjm9Fcwz6f1rAQvT
	7+crkZ4JsWtX5mYwguyi6ST21Cf2p/WDmcSmdWohaEEeBiw5C/v710zdLGSnhiKg=
X-Gm-Gg: AZFdTZdyPOldPZPf8e5Wbo47GJRwgKC+AFr8doAXB2HD6xRb6691pc+jyVdT3xplHuF
	G4/IF6a7hbHulUUQJZCVrSqgrrRExziGa547SE8OFgYVx/n+4S++FPlSq1heKqbddt811VwhENb
	u1AXmdY9noK38r6aJhT9xFqprtNXmGrMoqXWhYCn/Y0kiWQiv65jVJlaWplruLifjB4D1c1BnjZ
	PsXaAF6AH57fGDvDv8+qz3yGEmVDZxVMbgYGERBsDrkUWY9gOLy8Sto28NR0kj0P6nD4Htbjod2
	qa3yd9Ubb8LUVH6MKCWuocpOYq9BqhianZL3TgIuFXTnKHbCnPYISgfR3jkRzwR8JzMmjNn5Dn6
	m6PgYNZc2VeSBkhGFeUbKoMpdd9ADVnvobI4PppQyFPT4k9/pWIc0aopaky34ZR81c9xnseZDbA
	9RnqRaKtCRfxoPurEwL7gy9xcSII3u0t+bRPwL81JR3ivkebz4WrOxkGITZGFixS95IWIKn9HE
X-Received: by 2002:a05:620a:8085:b0:94a:7cd6:a0cf with SMTP id af79cd13be357-9562d74bfecmr5221256885a.81.1798730435773;
        Thu, 31 Dec 2026 07:20:35 -0800 (PST)
X-Received: by 2002:a05:620a:8085:b0:94a:7cd6:a0cf with SMTP id af79cd13be357-9562d74bfecmr5221251485a.81.1798730435298;
        Thu, 31 Dec 2026 07:20:35 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3cb86e62c4fsm22841631fa.36.2026.12.31.07.20.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:20:33 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 17:20:14 +0200
Subject: [PATCH v3 1/7] dt-bindings: pinctrl: qcom,tlmm-common: allow
 functions on the HSIC pins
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
Message-Id: <20261231-msm8974-usb-hsic-v3-1-d48dbdedb45d@oss.qualcomm.com>
References: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
In-Reply-To: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2102;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=IYOdbg4J5H7BKpMVjr3PGrqi2fv/YItvv1x4YVNBeos=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNnK4d1cwifO/rl82lYr7z84ncBbBNmtLDbOwB
 1WaiFkJeACJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZyuAAKCRCLPIo+Aiko
 1XA0B/44fAq+W4csvVEILwUS46CgxajBOIPwp6zS4BrpxsjoGAylb03Y6xZ72G4t81Qqvpzkom6
 DFohz2+Z2c0QhkAYXqsENF93u6xpe9CO5bejQ+VqnjygbvAKzCg6xSf2NvNuY0lyxfX5SBviNmn
 MNVXPrj9DlFZaL066HcGfFQdzBWzz9nEqjxEaW5YNakpEFeQJNlTL9LaGOiI1ChVSwjM+Vah7gN
 bP3PbLXaIuUb5GjWJWR2R4TqVFbOX19mkD//8F08eLhq0AQYcEKmY8j4tOs5cHATKyBrF6mQL/y
 oZovK5f8lzpCo7hBotVh6iz0/U1jEha0cuOLlXb+Zryzzc0n
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: OGEaYp1FpmIvxTzbLNE3Suyt-ESCIDBn
X-Proofpoint-ORIG-GUID: OGEaYp1FpmIvxTzbLNE3Suyt-ESCIDBn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MCBTYWx0ZWRfXzRSUw0mnfJW4
 kttz8FBwxiKg8ggKhj0V94FOOF1Pkpftx18NXd0x6rnSruGegGT5wXPB0QBtxNItc3E2i8LyORl
 eeffXywBXaj1uTm5IfryYt3faMhyrQY=
X-Authority-Analysis: v=2.4 cv=QanzLcbv c=1 sm=1 tr=0 ts=6b3672c5 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=lXUui4PtgMoNHtkLDXMA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MCBTYWx0ZWRfXykJ9mwXCHNsk
 dB9QOIQxI2djzNxy0Sdt5ycshyzANsTv92qdsQw28DK0RxmM5xBcusILT+yjNiZEzPoewfNNmof
 7pf2etdh7XWXmwrKK2cwWbmK5ZXsJ/IWibuifiY3vj28I9sS4yRka5KFpfILdF5PpvWLVwn58ak
 0pj2Ww+AY/W0nCWsbS9ntov7xRz/9QLLlAUZJa7/K2u/gsGfO+bFyB/zKEIrPmQW7JY08zakz8K
 g4Z+O185w6E/Slv5FAtzcIFQqRJ/qAAywvnBC/9sSPDDp56kKOoKb4mqVxRvf2idAfQopnsmtuY
 eQsZiu38BWnkfcXvIbGeOd9TzmG+bbndPHNXPZ3S648uxl+LLOwwFBn4qjHNvAzrxP2W0NpC/Ce
 wtiGD3jdDf40dfnTTa//+xh0oVKYQrQL8fHH8Yyetu5OMgGqnIcyr68f9O/oG15pUabGOjgkZfZ
 mAdAQfxxkL1C1ss1/sA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 bulkscore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310060

The common TLMM state schema requires the function property for GPIO
pins and forbids it for all special pins. That rule is wrong for the
MSM8974 HSIC pads: unlike the SDC pads, hsic_data and hsic_strobe are
muxable pin groups (between the gpio and hsic_ctl functions, see
HSIC_PINGROUP in pinctrl-msm8x74.c), and the msm8974 schema already
lists hsic_ctl in its function enum. As a result any valid HSIC
pinctrl state fails validation.

Extend the function-required conditional to cover the HSIC pins and add
the now-required function to the msm8974 example.

Fixes: 1b88672e7fd9 ("dt-bindings: pinctrl: qcom,tlmm-common: add common check for function")
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pinctrl/qcom,msm8974-pinctrl.yaml | 1 +
 Documentation/devicetree/bindings/pinctrl/qcom,tlmm-common.yaml     | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,msm8974-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,msm8974-pinctrl.yaml
index a9aff442824c..d9178b265268 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,msm8974-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,msm8974-pinctrl.yaml
@@ -161,5 +161,6 @@ examples:
 
         hsic-state {
             pins = "hsic_data", "hsic_strobe";
+            function = "hsic_ctl";
         };
     };
diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,tlmm-common.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,tlmm-common.yaml
index aec72e8c0621..e10aff02be89 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,tlmm-common.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,tlmm-common.yaml
@@ -95,7 +95,7 @@ $defs:
           properties:
             pins:
               items:
-                pattern: "^gpio"
+                pattern: "^(gpio|hsic)"
         then:
           required:
             - function

-- 
2.47.3

