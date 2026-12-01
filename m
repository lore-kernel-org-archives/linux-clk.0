Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133172;
	b=gYPJxv3GEgylx7IZihhoxHFYmtuxMTxhdabroj6ztAV2+Oqy5JB3GTZyVEDxmWsaImbj
	 0BuHyCt3glGj6nR2MPrUgxIfZm3qOipsVt5bfbHRY5YEZp58HYPAJDXz+i2zGQ/rJ86lQ
	 oGVEqX6jU9TrwW+aDb90YjR7QYOvIqUyn3BR3RjBHTHsiukC7/stkj32NOR+34PovKsCv
	 suhRe5lSYOlyCAf6GwxfXAhpbbcUeHa0Zg+H2Eq2Hjf8O4BY2g2OqrUv8jP4NERmr1raz
	 2egWeqCFGtm34e5VuCCufQrzw6GNEYLbiUhjQxq1sl0jhDRTDQWRKArC68GM1+bGlpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=qOERypWJhWIh0EMLri6y7PTlFgXfpVg7COFVnAl5d1M=;
	b=e87gcm+q56d3+67a4F3Ic0L1ofbLdJxjcX1ISlWub5nopC3j+ggzPbIn5XVh8e8ZhFIv
	 wUM3z/7FMOj0WZESRBsEe6W6NK9secFdAXNitMmPe51N/jCHlHudW84bGlRvAwbphsnCl
	 8ejKAr+myyVCyAj1gWjzrwhXYT4OUXC/6tw53rq5Rm0ZP2YDm2CiI/ZbdNLMpxAMOd2Xy
	 O09zlJpOobfHEHS025fi80L5j6i8B1VdoFAG+z3mK0j4Qc1ETUVdLXU8CgO+I1AVBL82G
	 6j9MnCuUSi74R/npnRoB64fUjh9qNk+ur1J9Mh14edDeQ5OlcnUp9q74VE2VeNoATog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yclKopP7;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71EB4606A31A
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 13:52:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71EB4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yclKopP7
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3863db981d4so16272924eec.0
        for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 05:52:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796133172; x=1796737972; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qOERypWJhWIh0EMLri6y7PTlFgXfpVg7COFVnAl5d1M=;
        b=yclKopP7HAGSvGLUENIVjIZYFhpuE8xH4giUM3Qf6/kcq0jqBENokhPIHu5dXJUOoO
         b7ZSQH6wTTgiPAnkm+SoX2XmnENjTDZdEvVvfIIU1HEGKQHD1M7TlrQvifje/345zNeM
         FXmev2UNOHlG8UZ18JYHe48z8aem6rj+Uio+9qvUk9WhT9f1u2ux7J/wpGHuYOOeUNOh
         UXzAj002XXkIpyEVayRaUZkV2sr1vAXo99S/1lSLNc3I4dWbQe8LkutvGYJpFSTC0kL0
         4nWkxac0W64isDhqBa+ClN6U57plgS/2inhMUv6aWb2AKNUBqsev7EJxSYWvGwBKMsre
         UBhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133172; x=1796737972;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qOERypWJhWIh0EMLri6y7PTlFgXfpVg7COFVnAl5d1M=;
        b=tEcRhOeiC7NaEOzWXv+oo+u0DUN2UEuxkBwTrQBNDZwY1r3SF3d4Zaiuw6DofnA+Ij
         pZeYXIfTsn6E3tG55aK6ugi6VP1fnMW5hwDB/pp0Db74CfA/dbXCZMGbKhQLVePvEKd5
         xhV7BO5IzuTSWxS/2sLnzUbgwi6OmmKbkd2V3jXYdovt7DatGd7q2uVTCKwITGqUOapu
         dFrrvvhoXgxsWdm0nt13s4szFGO6+FZRPCsAlEpzaUps+18MjX+PxEOTXb3i4F9sjJ5o
         1lCHWTJvUGWWsga4ELsedf4r2Hgqa3lcwTf36hqa8M/havRVcW+UKT0tsEPqKk4dLwvZ
         WNiA==
X-Forwarded-Encrypted: i=1; AL+hErHJZXMOJxohaAqxhoV1l3J30XN1jPw7pQO6hg/IKP/qFyfZuGqOoT7LkrTdTrDPmTeG4W8VUf+1+sY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qcfJLkCwkgBK8bte79ilKZvGADFPjUtM43uiEBzxW4D7WVk1B
	ADvnXTFjBnDhCo3yN77VogIiy5FPrdJNciorwvOINwOsLMo53z4q/7Qd
X-Gm-Gg: AZFdTZdzrnC3Ls27oP6rJuE6huE1+8dE5HB+2MGGGWk3Ff+SAW4V5YbX4Km0iUcJ6Ir
	kfQVDoReXpBCdnQZbO6hXH43LMxQDPyee1owQRveO2kLfAPqpTYGFP3DzFbxtizN7QK289l4wqz
	CAEXT66ZbDccRRveXjk+1e4Rqid2ubq2Oj5x9YELmq8HbpgIytJXmPytNwiwQICwlkBVrzBNrmG
	iqSESGNX2MjmYTouzGqDnGxPqkzLXsOaI2qvowVJ/PdDxqh5BfMtxtSsp+EsIggsNo6Cx1+SOm4
	8C08U5/kwV4KKbzMz+mTal8tMbL7GVaccPsT/TNc7tkQlm5oleXVmEBa2l8avuDZYLIdI9//Zsr
	VBWT/wGb9A1JPAE6BQyAFn/hbk+HnfImddbMaz0Ou6dQKX8ZQFIiz3aJgggRQcqqi++1RCZaUCe
	qLf9Ls/eMEKSUISDbBcXMjTFECJTMMrgsqs96RWvk0K9YMcnF+IPq7ntN61PAhEfrDvgfd3PdCA
	AqCYj7CUr5DmHt6kAu4KbH9f/ldTdEHlmi+90qTH+ZOvBK48iQVKaCFMe8EA0sSmRVPLyQHIifz
	ZlfPVvF8Z2gMedKl18VwRoOCW10kF9eMrtt46AQbMnk03VxUQ7STDvFGojR13LF6ponD6gWe4pK
	doKBHDnc=
X-Received: by 2002:a05:7300:ff48:b0:385:3595:5e87 with SMTP id 5a478bee46e88-3856fd5b5damr35292671eec.16.1796133171304;
        Tue, 01 Dec 2026 05:52:51 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm187307359eec.3.2026.12.01.05.52.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:52:50 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 13:51:42 +0000
Subject: [PATCH v17 6/8] dt-bindings: firmware: qcom,scm: Document SM7250
 SCM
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
Message-Id: <20261201-sm7250-v17-6-1477c54422e1@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796133099; l=838;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=rejlxjgmjiSGoOQieemcJFRPRnZEl4/NvRv6It0RMUo=;
 b=2KIlC3jiBagKT7OnNRO1qXmud4KqVk6inp8fIRYWnVGMzyZEi0h18vw7BwKZozctn8k4cMWtz
 u1f7EFs5ih1C/baePRIxuj71xJHIKawec3YIM1Djtqr4V+bww0oxlv8
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the SCM compatible for Qualcomm SM7250 SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 Documentation/devicetree/bindings/firmware/qcom,scm.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
index 40a267c54..ee02a9c20 100644
--- a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
+++ b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
@@ -76,6 +76,7 @@ properties:
           - qcom,scm-sm6350
           - qcom,scm-sm6375
           - qcom,scm-sm7150
+          - qcom,scm-sm7250
           - qcom,scm-sm8150
           - qcom,scm-sm8250
           - qcom,scm-sm8350

-- 
2.43.0

