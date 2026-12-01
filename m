Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128769;
	b=p9SPqtgYqtQ4zDimP9tzj6mjvtoS9hXPCvRWTj4PYG/TlRfgL1EdUDstp4IvYOKUmp3u
	 C748MB+A2qib0XvO4EBjlDYM8driwAcwpHX/tE99KKRm2q32YAp3tZMcM5tqFWRc0wWX8
	 Ps1hLkP3a8VCnfLNnsVDB39zr/j0ucwhWlYUvP7ioRsX+ZCJrg0UJEDDNrveHvqlibsmy
	 vh2OMic8zhk6mvkG56CAo+KZw2lCGmgc+w8Ecbzvgl7RnMK46fthD4JBMJtNvoPWI3IuX
	 X8l1+VYYG5KaF3+kdpy+t0X0ARRdHX9Ljc6qPCRFnrG5lhstH09yoyXSUkp7cLgA3xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=S0rPbDJDlkerZ4MNM0EC/3GcwzUG+YsiEl+gjmvqeKs=;
	b=2+j1JC4illgmRMJ5/uIHSjrsjQRLx7nIq51lHM8zqcuKnC5QY9/0kE2fpot01Zc1ahXZ
	 5efOKVLL6Knh3peLZ0C+H/NpXgqzFqLFVmBrG2Sf/E/nCNLFwYCvJtOzC+C57TdGAYZa6
	 VxKX/2m9yqTKUwdul6Hpbs2McRY9amlz5Dlf6WL8o8ilvytEgcI6oE7h8W04IMys/6Idw
	 icsgXSWz3a8ic5DRP2TYI3TYOIIqBYdUEw7DRX7/3gmVqoOvN9+J2HJ9+SCR/7+TY/ich
	 vNuCWCasNJDq6T3/avibRcvDea7T8Zz0Y3QM0yCgbhRquq02SXhpXpuRZIaNxuNWbqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfHHy1Qh;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5259606A327
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 12:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5259606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfHHy1Qh
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386bd881d39so5515984eec.1
        for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 04:39:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128768; x=1796733568; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S0rPbDJDlkerZ4MNM0EC/3GcwzUG+YsiEl+gjmvqeKs=;
        b=zfHHy1Qhuw72uVD1WqEXG1qIu2rMPhetll/BYcOiQm4AgNfd+emUmFuj46ZWL/3v1k
         CimO8NSA0k1dyHmGy/F8flY0L3u/+aNq/Ye29ggNSynFJa6AoWYV7SZllyoDwddzjHCl
         3PQmrRr6cloSt/MUtQ4iDYCF2LjST3nDOVjoUCsjFPcR/ox3okhzhW+FLbbANu2LEaX/
         weTWGMujFoi37vTBgtBzARj7TwbQ/aCIYo3GImU0ZN8+SvnzO1QO8ZURbSOpyelqff6F
         54sLMDAoDjG4QUvwnUIC/NexsbI073oIx5TobK2Az3Z426fYlNr/yQiRZg1j1c4+K6QW
         oldQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128768; x=1796733568;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S0rPbDJDlkerZ4MNM0EC/3GcwzUG+YsiEl+gjmvqeKs=;
        b=dEWXVjq7Ss7T5hPSj652eUOfKsQeaFUkGJyRcR0KQn7tAzJ8V0eylx0IxaaXok6YJc
         pVUCu6dIurqz+QiSgDS/ji2xbLF1p54QgCoaQm5+WcM2xF1Pyl70jkyZwtjrycOclrRM
         7a/1lBnoP9OxGA8CbWMpBaVyXayUCv0kxAFsJClMdrsOggqQkIutgWb6FUIVS/PbDN9l
         gH2/tt4be9EerYqgOb4z2eSSNgxSD5nGZheOCX8IQwcvF9q0/zhzwUrg28KQwtbLJpfa
         HQ00hfRbcRtdC3hWR2u29hDskCLIQEc1Ec9z5cELX3drdRXooKAh0fXXhIGvNqur0/8S
         sOXg==
X-Forwarded-Encrypted: i=1; AL+hErFNpZhxI8grM93PTiSFNmlTAEsWJnXYtUty9lo7PFMusVVNkOgpU7Bai2291Q4YbKIF7qCO5aw7wh8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8rEwMcBPmw9ImYzkUlk8uc/meaK4A4MKwmLfusBwelG22PuJlc
	T8sh7Xr0d4ifAz28zspyvZ3PImypAGMX86crD9gArV8gBFJFcqzQyVLO
X-Gm-Gg: AZFdTZcba9sP1SN7ugh5F21DqU5gYXZy0knBPRIiwcdOWABhrmgQuP5sKdzhblqyBAX
	m3LlMcVEATTxaIEWouL0acN2fTQgojfHUlf7uevaV7/kNvRltuwQYMI7RDpfxDSpLewarbtspQI
	41rAAWLHqyoOYLr68OQ6j9hNzbozpt86EWgvnb2maVyOB3DxBoNwduhikgE4kBJLsg7G106dhu1
	DJDNihXzUeY5cHNoxrZNCP9BK6/MItaEJg/4s8lDiFTYoBUL41Q0qrgQ2iAF4HGIdj73oePUPi6
	JeSrNvlQsC71NrF8CeWiwPRXkHxmR5WzZwLQlTxRaN0Qiby/SdoYuBDvzNbPNzU6vPiLmdbCU0l
	u3mMZecLrqOXqHx1TxKH/9OR4HBiOY6K3CP8jky30+pohxklws9ExMeXaRcC1O49VL3azI3+EPh
	g8eKIpVSGvlbwC3ApqWiYS2Y7kEc6IgCn9IycOlyNdjh1vyAviuIq3N7ZKPck0hcFJeRqUkCAal
	WBrX0jEaGStDTtN/+SwD3y/jEXkpVQeiYZFMGHVC7ZoXRjB+k4F6BYX1IOkT9BodnVvuZrIA+eo
	ihNmcLDWea7R6ZJ0kPyJ32BTU7YncrgtKtD7VZBv7SQ9Foq8/nEKRrFLKfjXBhm9R/fmxAxRtdw
	1VRdYiqQ=
X-Received: by 2002:a05:693c:41cf:20b0:386:dfea:4434 with SMTP id 5a478bee46e88-386dfea468bmr17542953eec.2.1796128767783;
        Tue, 01 Dec 2026 04:39:27 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567abb870sm91419865eec.25.2026.12.01.04.39.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:39:27 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 12:37:59 +0000
Subject: [PATCH v16 7/8] dt-bindings: cpufreq: qcom-hw: Document SM7250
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
Message-Id: <20261201-sm7250-v16-7-ff2a373e16d3@gmail.com>
References: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
In-Reply-To: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Taniya Das <taniya.das@oss.qualcomm.com>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Konrad Dybcio <konradybcio@kernel.org>, 
 Robert Marko <robimarko@gmail.com>, Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796128685; l=1157;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=tYOW7ZwAVWXKL25nNQ4vkjon/atY4Dhfdawj8MhM0Nc=;
 b=iWFxWIsaA3EM9fXJQOb3uX8EcLq9YH6UD9usl3OiPJgGljFOF3vWhbyo5+q9+qtl8h2MdWrKc
 OI9M3jLLj3LAT+s+LxELs69OvwKoFJ++c/+pMi9aYVtJ5PfxNdSYR3r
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

