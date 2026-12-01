Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133183;
	b=A0i5a7GVum6G/CTdpo3PzW1sv2389IXLC37M8kzdBJv42Q5AonCtgnzcVZ7rvuXfbqVH
	 pUyDknp8n91KBen5p6vcl85gWz00NwCLSPrtqB9F822g3LNrzcl++c8PG88B8t4UkBGkk
	 psjWqhDy/lB9X7pmynUcC8syRT+F2v8swHbL3mTdgpVUcv48iXHNq9PPjkkpwaSU1zZZx
	 J6Os3tsSVBuJ/zwkL2/NmigpnY3eUiuyIFTWgexfwB5nsD6ivkOLVzwa/eJ/8Qr6bPyNz
	 kkyTEStyBF90aK61SFaMAuCD33B0oCt/JtOX3+Vs6qAizAMcjCbI7Dm9nKcyf5ml7EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=S0rPbDJDlkerZ4MNM0EC/3GcwzUG+YsiEl+gjmvqeKs=;
	b=ROeY/IrP9tYz70HVbtnqRK/oAraXHcqFFPTETdO0TseD8w0kDIEBZ/n93YK4l8m023bf
	 uIvjphP9itRUATUQiiP5XMEeDdOnmPa0oeBs07q8TFXffEuXjBX2sVyQ01+T0VVtoovEq
	 My6ydwngA2Clfwcj9MkPXi+kfrhCrriWLKyToWLmPihIIqZ+ndqnWVef8x+Ei4x8/69I6
	 b70Vv7hV8Yg8LI+U1X9KERhw78QenfFFcnKQNpxN5bCbJk9jSh/S0BQwfRs5bXid7skbm
	 I7qp13pVXFdgrs9PWyX9kmGGVC4L8j71w8XhCPbQ2Cv8PaM1CXFI0JLc0S/3Xo/82cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C3chDMFV;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D52606A32A
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 13:53:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60D52606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C3chDMFV
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so5488345c88.1
        for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 05:53:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796133181; x=1796737981; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S0rPbDJDlkerZ4MNM0EC/3GcwzUG+YsiEl+gjmvqeKs=;
        b=C3chDMFV/P6jlSXyTabypuBi/bZZKuQsUYsEUOGmThmZ/cIPtI/G2Pz2F3dJTlhf9g
         YQx3qYGA6+Cprgv0ScrZFwKvvNPRAKLlJusSYWxOIqs0nzRydQXyMDKcASOTN3rBSy3t
         O4g7XEPV1gS7B8INx5hS6ZKtyrqlfhwfayykwJaiQibJROJJtwqB7/pCBYCpqW2kZBQn
         Sql3gWbdLKgMlut/MMfDuXSXdimoyL36atU9G5Zuua9jmlKui4d5gxWT9ovZg9lBHX8C
         PpB0chyQludkopU78bt7JccT/MZ9boemMwa2sNKXjpT/pvKnp1X5R73UDdiW+Fhnx2n+
         yOOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133181; x=1796737981;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S0rPbDJDlkerZ4MNM0EC/3GcwzUG+YsiEl+gjmvqeKs=;
        b=wg2yY66jfTtwmQCQFy+K6UGWCn2TxxWr6FpukV5lozZ4wcQz0QWuv0fo3fO9eafD0b
         qEB1yQFkylIQW/ctwyNPr4yARsYIft6ZAQWLzHUnAyPH09fTi6N93IGnswMT6NhsAgaa
         gxNvcgKYRwfbpoBA9+H5yMw2odrnzUhqwJTxRs40YaN6QCcQA8/JOXlgcvEJ7M76a/IU
         BWEt5ukjTkt4M2aNcUAoDnHHzg2rogzKwIOqfbmTJVY9ew8HFBUAuHHxJkNj3jlEnJS1
         2zjJ/axmH6RDjEAewNHVH1JHhxBBDW+ZwKp2Amfcf6TZGp657QNjWuo5Bw0j68wipmlx
         Loiw==
X-Forwarded-Encrypted: i=1; AL+hErEbeim7Xa0cC7R2y/izVok8wDudDOA4leqK9pT5nVIOBKH6POqxzJVzR890fbYp3JNelkRMkPxB5WA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Qade8d64rRUWy1xM0dpCIivgrB/yvk7iG8YJMp//zzDjyJB3m
	Uu0beMh8Yf6h2qCrSQjD9Tbey/grJHlnn0UK5s2YrAiNXU179ZmyjpGk
X-Gm-Gg: AZFdTZf2GrSKX7symVKPGTYFJoBoO+x778SGA5wFbkAPfNfHoBYQAF0YWIsco0Wb24d
	8eq6DNH1Nz1ejoOzej660zG7CgQ+yRnV1AX4caz7COw3gntEMRzAqqHaN4HdfxCv6A+KEmwMjoa
	P3Q8x0nHZ4+zka3e+YPsVHVitB6Ue5Dg1/hcMPnBethHLURkvreVRq0KJpLYseh3gaa5DcHfZnV
	X8++GW8AzggM3v341n0EnDp9VUU8C3IFumEho0RZetfkTWpxf30+cgRLU5IBDxFbbHXpawKAOqY
	EeT7xElyTUomf5phydloJkFg0zxRD8jKtMiBZTevjMkLNH6ghx4dBGZEJkktnwpRiol8I/6bia7
	7Fr7yZfS0WNbmYEiTKQaUuENSZn54jZ/6B9eMcL9BUZIcb7V2ILIUZ7WFU660M9MuHkMomqCtZf
	kLQzcS2j5xm2holJIuf/y8W+3+c9NMc3xCA3adFVHHwqxBFYi+WSNZMrNzcpmo9luBNsfGFp6nG
	G6fzjvpD+57107K9klA3nyMGSfiPLnlj709iWGB+Pie4iHj+D1oHpv+6iNc1rtnI/3F6LD5qnZv
	+bPj6JMeX/3su0S+t9ds/0ArslHKxZITtp0+kMFT6FiuxBxrbu38bS0S5xBNGZJ0PuQHNbEDdXn
	2XJBw6rM=
X-Received: by 2002:a05:7301:6486:b0:378:1191:43ca with SMTP id 5a478bee46e88-3863f1355b2mr30511742eec.18.1796133181302;
        Tue, 01 Dec 2026 05:53:01 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm187307359eec.3.2026.12.01.05.52.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:53:00 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 13:51:43 +0000
Subject: [PATCH v17 7/8] dt-bindings: cpufreq: qcom-hw: Document SM7250
 cpufreq hardware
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
Message-Id: <20261201-sm7250-v17-7-1477c54422e1@gmail.com>
References: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
In-Reply-To: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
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
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796133099; l=1157;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=tYOW7ZwAVWXKL25nNQ4vkjon/atY4Dhfdawj8MhM0Nc=;
 b=HKVKfpT/FLB37AazMyR79NVkTIIsf8DO2Vx0OVhRNExc0HVnCb3Yt5xi0iBXf0cEq0rrqIS8z
 weL83F6JitNDIimRM5huLPR4Ffq0NueSsDUdfPqWCsYUz5sOG4SWw+y
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the cpufreq hardware on the SM7250 SoC.

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml b/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml
index 98eb36bff..f8cdb652f 100644
--- a/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml
+++ b/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml
@@ -29,6 +29,7 @@ properties:
               - qcom,sdm845-cpufreq-hw
               - qcom,sm6115-cpufreq-hw
               - qcom,sm6350-cpufreq-hw
+              - qcom,sm7250-cpufreq-hw
               - qcom,sm8150-cpufreq-hw
           - const: qcom,cpufreq-hw
 
@@ -201,6 +202,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,sm7250-cpufreq-hw
               - qcom,sm8150-cpufreq-hw
     then:
       properties:

-- 
2.43.0

