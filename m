Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133152;
	b=SayIA5ib4WRjpMFVpERYTAzUHz98paTAwunjVInss4ZiDNWqgvSYs2B+UecauQwBmGn2
	 Ru2is1KfCN9Kii+H8OXSbaHoHrqhuAXdSVnzZiE+3CGjnoim1T2vDP/wQ/st7gfbgNti7
	 Mg4La33dhX8qV+jyjNjs2qo7RD9lAQ6BtLWs3+8Olew3U3XA3mtFA1dCoNjvvwXWuOMX0
	 h+KoRcvqguR2PkGyeKFeDBMNx0ST6Jd2lGcmC+jqpX+QPK1mQncrKpOsx2nQeiIAHoaGD
	 yfVSO5yrEx75gXvCjgfiShC9TKaosIyG6fcDXCYFtckJCp6UrJgUYXSVoL1aQ1DFGUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=AZbalvr0RZKV2CHqgY8md5UEm/BcGTfETxormN4SzfQ=;
	b=qMK42a/dTCffgUWWoj95dgJ+4bMYvTI52fbuWe0G1pzd4fdjkpG7wUdqazWca+dzu5Ne
	 5oi3DOlpple513jtgSDccyrQMy8IeNri4vt7FBUEmlMteQiO2lgCnSa828pkSRALhs5Sz
	 3cpD3WYOoBadAtg3NghbBQH5A6l+TUbYtcQzIIXZHRramPqOBF3REHiqQ5+dHd7De//SK
	 SK+vdfjcXOKy7TsaECrFWDiEY2TwYeTLJBT+thDIvQLuYp9l/2K3ELhhztJhxFPAttv5b
	 iAtdhjglAiiuHN2BgjW6tw4ORMxYiNrrzvKw9UYLVIZWRh/1VTWOicovy6diVqZF5CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vnvbp2AE;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5800C606A320
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 13:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5800C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vnvbp2AE
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386c71feeeaso9142293eec.0
        for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 05:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796133151; x=1796737951; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AZbalvr0RZKV2CHqgY8md5UEm/BcGTfETxormN4SzfQ=;
        b=Vnvbp2AEj6orw25hUTmJkb/STrs0UGFDiXQciSmVu/JoiDfPCtEoOtrXkJk1tanL5M
         HNRT0nUxv/7VhCV4in2zbMiXEXDiLzx6f6sFOhJAlHMQ1PLvEMkGi2v1fXqOi6oRLFRw
         HBkqx/EZ2U3dncbkpyuhzWyZ3eaUdOKTNk55PLq1Mkiio2nOtmRrZcGFC2nrVRnS9vFh
         okgjnNPdH/eYDKewLt7OjjW1OE1ibViE2Y9RnNBIjrY5m5y4RZf0tmvEW6LcxrwdXJ0T
         AxKvOJDQC7vAIoT9+r0L5RDmD7Cq7J0JP0l34RzTf2Iao1z6E7me98hdYlYoAgBzsbqf
         ke5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133151; x=1796737951;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AZbalvr0RZKV2CHqgY8md5UEm/BcGTfETxormN4SzfQ=;
        b=1Dt1LmfuF5qwzk0lwfzzwq13l3NrYok5AvNgq2pOA4ikEfq4GHVyzdm3scx5nLV6bR
         DZJmuNpngIN9s2DRVLO7VtZ6gL6Z0/kYe1Zvvp42tFFDlXUwuhQUeqdp+TYOScIJeuvi
         qHSiapJn0fjLttWr7hiIbZHbjTo+MywfbBYSXAXMJsi5mx321MCBN7Z12L+yJT8SYF+P
         EQDr8anzVjh8l9JI8S56+OxdhBlfSC9ZXyZkiSpCAO1cWZYB7JfEnt5lODnfB/zeMFfk
         OAmoTWDvrk3r5etfmFbUJz1MI3RjsJ8Z7SMcqcPsKLEGEqSr7ayu2qcPxcmEL8JSGdQk
         3Exg==
X-Forwarded-Encrypted: i=1; AL+hErGC9cYAl4b+C24OWKtPJXhpg0VjeG1HcJuRgYTZ3j0unLcvM6CV0UAVjwcymJ07V6nLL4pXxZnEITU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/7o4VmGZaJqQEeYEXMqst3gRKnq/BpQI0sJMQ2axOS4hWeMcVS
	O7GCM6dew/NHEnrhDxT9A9okC2m2prCjqh7J0N+qJkEIGBP04YDm7/mz
X-Gm-Gg: AZFdTZeEVsng39mvI9L0SYl3KMnFtk739McrncXh4iiip/cpcEeJ0T6G0OIzUaflTEt
	ZXDqmo1JbiqBZRc6nD4jwJKReVcQ5zs0QIdydxf2rwgZWZ+/TaJbpoJNaVH3FLhCqCCDOtUvjEf
	7TMJ1bCADi2yXh1LFR92isteWoUR9qljCZjHa/AhEgJE41LYtOpSTZAYP8eQ9Dv0WNOK6hJOFgo
	I6tktoHycMTFvePnJTsdOFWdiFJ489l59Y8hFJf994dQXcZiPfprGoWhFJ1X5d3bjDhw1qqSHNk
	D7h/EAv1v1Vvsg3q+kUoXuoKZsyLy2erf46zMhpoX4popbsU08CFeOyJ220LHu9264hI+G/0Cys
	rya0otjp8ota68XtT5j+tv583Js5UUyHoKfMYU5CLdkIZtTanb3hulasJl2op9808EMYMHD34vR
	A3Sl46TaiV1ln6jGtwFYqz911Anv3n1K614XWc4j0TGoP73lqRATBb45nVbquqqfYtGtFlWcioZ
	EorTS3U62039klmSHJxr6u9FYb9ZKbUg0R/S6UcZAV+a/+UvahOGnNg98IUze4TvoU/RBkauH1n
	gv6lTi7Htx+sgWEfPoGgabsuIGs5frdVeB6TcMVaMQo5k0401HUp3QwQ8i4FG1v5KKRzKWUN2qT
	0g8Jx2kg=
X-Received: by 2002:a05:7300:dd08:b0:386:ce6a:b256 with SMTP id 5a478bee46e88-386ce6ab415mr20902168eec.7.1796133151283;
        Tue, 01 Dec 2026 05:52:31 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm187307359eec.3.2026.12.01.05.52.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:52:30 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 13:51:40 +0000
Subject: [PATCH v17 4/8] dt-bindings: thermal: lmh: Document SM7250 LMh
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
Message-Id: <20261201-sm7250-v17-4-1477c54422e1@gmail.com>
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
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796133099; l=791;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=VBYR2sSJ7gPSfZ1zDIlxykyMXb9GohC2X09rRKZ3wIw=;
 b=0Q7Q646gETKT01ILzcWM2Uge+HHw6MVA0SEzOzwwljFKhLXzUl99Vk/56gXtBk36f5/5Cz5VX
 TCGx6/wHJBbD/DmNfxzIPdUmWtygMAc8GHQeNOqKC/3e1gtF83oHvkY
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the LMh compatible for Qualcomm SM7250 SoC.

Acked-by: Rob Herring (Arm) <robh@kernel.org>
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

