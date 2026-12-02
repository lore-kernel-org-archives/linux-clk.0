Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248586;
	b=RJWQKQCA7fHjk5HC+mdGYv5QCGAbryPu4/UTeODxgB9uP1RlRSsUETWH6xcx/jThUnXY
	 CvHigKEHqTQLTdtuzlLnBKBceBsC+lCNcrh6egF3GgVOxfmRf/wOH0yJ/pwUKSA5tGQzU
	 MUp6Cl1R07yTt4Lp+Xp6HG0uoIEBNEGgehAhVJuWZdx3hSGAoLviqS65nETBB8pdQJt+X
	 /ol0TQz0XPv3+JvTWpG+p7upmKfybMETThB5cGJySSqaN5u8jhF5BpnWX5Drl+6d+jms3
	 40bVBFdXaMOQ1y7PPWadJZP83hM1gKrjooiNPJH8El7n6pZdoPXcx+IhLSaRNWWGgAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=sw6KKTAcyb12U7tOig3ybOsepTtfDMS4wTfSqLwElkM=;
	b=u119D8SGhAGzTwEuJH7WgK5gB1LnwIFo9S/LZg6T4InkZfNrQkqfEYZIybL2dhwENo3C
	 2SZzeIXHDCSEqZteOjrb8w5frD+gM+0ClPhg/LeSr3QRS89TwklbeQJf+G0fLRSU7bELn
	 H08gEqJhJzZkLw4YZi6vkipfCmkBK8UV7aTD0eZqTxBME12AlzY0v0BOjw6PIwmL43cxV
	 ZnJ8scgwmbdbqgecxpdqbiAONLE4+uy5TKD+RjO9ZNa/yYGPn5sHsmwrv8EOn8luCxrDe
	 5mq6/dvbg74wNvzRCPbPnd/dnfsyM2FH7jRaGG6zTIRuJb1EqMWq/aGCIciGyrZXEvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lAUFHHXZ;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 702E5606A32C
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 21:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 702E5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lAUFHHXZ
Received: by mail-oo2-f10.google.com with SMTP id 006d021491bc7-6f9b24c99b6so4162221eaf.1
        for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 13:56:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796248585; x=1796853385; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sw6KKTAcyb12U7tOig3ybOsepTtfDMS4wTfSqLwElkM=;
        b=lAUFHHXZulwopmbuFciuVYFpc6Y8Feq8ezqb07du2By1d7jWL2EFEq90T9QV67kjCO
         gwRQECersW+rmcJ6o5yNjvJOYMCnj0f1UuWv1aQHOciYjJ0oLtuJNiA1sWDmSU/0h1Rb
         og0tq/SBQ6ssI/qcp7xhPSpMrsgOB73wt+vysbhTruEk0PQayHE/5quLgy/MfgAcuPYJ
         E4ZxzPPbckkhqtBe5R8irEBI0VABE4DeFhwi+eeyHG9Vb02mhcIicJvyPOoxdPGk0JIy
         JRMfi6sxmfa06CfPb2reliddbMNMGcxx2oEBWZ92+c0J4FVwfxpGUZZ5QIKCyqJj1KOK
         qzyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248585; x=1796853385;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sw6KKTAcyb12U7tOig3ybOsepTtfDMS4wTfSqLwElkM=;
        b=1owXyLSLtlF31+ZFp2MZ9ReJJteLE+bI/uCxHCpzskAIyecq0jhhGNSoDqhKflNfVL
         7zIyRzAchjI1CakljIrW89m6r8fHRaWEnWH2i4PBVIhjGBRG5Qth5WiGITVltqB1AZ5J
         se3pvPmGTXqubleE7EQeSn8XJparalYmR53qh4vnQMkpP+QmplSS4mUa4DroNaRvqQQz
         Mc/EgAI2M1QjEuOnihxsGgSkHfJnSJqca5W8aaOSoVBSgknS/fpLRblv2Kp3b4iqrpQ3
         ixw3A6lMWTwEFYlkYxTsbFlUFw/AdCd/OUGi1H1XhOAwFnAjG3DKUHo8zR8D3PMh5jP3
         Xc1A==
X-Forwarded-Encrypted: i=1; AL+hErHpK0KfIvwvARRRk4sl/pVm/Hcz+UCJIDx1q5QAwJ/KZ/CKkbuEgtRzLqeMaLhvZIDyX4xiDhwRHxs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8UvZ0h0HHIvvAZ7HREuAxaj12xA6oyD8RNHZ/bGtjdBCXlFlx
	Yr8wUdaGqK5nWVhpwjkt1QIACQE6uUbxLa1JumumXd8zrbLKdTMIk/h8
X-Gm-Gg: AZFdTZeMgn99eKkWfGFJMPPPKPXt0pERgYgKpFEK1RT828qBvv8B10Ne4sWAhdylAzW
	LcASY8XF1qETVzNnFT/v3ONaswUMbPYgmAFc2Ga2A4f5x5QrbGzNbGpE0u0kk8u1ON6jpTWFk4K
	TAftJ8+Qcbu5/Xqm5VmhnP336Sbq5Zr70hmzMK9lgZRCmFC1IyndQ9UIWT6Q8tsHSCFkj35MFtL
	ao86PqqUhKFkRPsGUTFl/MOtDU54EpaM4T05q2OGsCcBfZ1NFP1s9aP1XCL6WjHYFHB+XZMpMEB
	SUpxAPLkyS+1BMS89BFkgUeuL/7b7/ZdhRF/qztXJt01gjsAhvxBNFDGb92P3Gw4+Dxc63hfLHK
	KZtpC5pEsWAyx9qjUqlJ3zAU8SGGufD+w3GrpRJlN8EVbNBFI4h573Hv5wRDzFPYA8sQIQDVsN8
	sCxOZ+GsZz412PbkBEeYi0bQiB0U43T/f8zkTplkpBqOdTFmJYxATAX/fp8TlTu2i3IGlGseDPX
	VxRM6iA1PbBq1+545CWVL5F6nK/4zbwHYqciDHsMQcVirofRDmbYDN3bBampUWEKTLwa9UUFdnY
	xU3doW7GaT6flMjEawPmGQI2jsG68TxJMzQFbV9sbuEngdMfSFbavY4qwLR0rHSPlBi67Fvx1WQ
	xbAMKH9I0y0LqPPFiFQ==
X-Received: by 2002:a05:6820:1c93:b0:71b:d05d:6a43 with SMTP id 006d021491bc7-71bd05d7e58mr4195659eaf.7.1796248585352;
        Wed, 02 Dec 2026 13:56:25 -0800 (PST)
Received: from [10.10.18.223] (wsip-64-207-253-118.tu.ok.cox.net. [64.207.253.118])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5b07d57csm35672249fac.1.2026.12.02.13.56.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 13:56:23 -0800 (PST)
Message-ID: <f94da2e2-6be3-4f14-8e3a-9bae5d215570@gmail.com>
Date: Wed, 2 Dec 2026 15:56:21 -0600
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: akkun11.open@gmail.com
Cc: angelogioacchino.delregno@collabora.com, bmasney+clk@redhat.com,
 conor+dt@kernel.org, devicetree@vger.kernel.org, jbrunet+clk@baylibre.com,
 krzk+dt@kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-mediatek@lists.infradead.org, matthias.bgg@gmail.com,
 miles.chen@mediatek.com, robh@kernel.org, sboyd@kernel.org,
 wenst@chromium.org
References: <20261129014745.3375923-15-akkun11.open@gmail.com>
Subject: Re: [PATCH linux-next 14/33] clk: mediatek: Fix MT8173 onecell IDs
 after common probe migration
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <20261129014745.3375923-15-akkun11.open@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Sun, Nov 29, 2026 at 10:47:26AM +0900, Akari Tsuyukusa wrote:
 > Migrating the MT8173 infracfg clock driver to the common probe/remove
 > helpers stopped using CLK_*_NR for onecell data allocation, causing
 > a out-of-bounds registration due to an missing dummy slot for ID 0.

Tested on MT8173 (Amazon Fire HD 10 2017): v7.4-rc5 with board patches 
and the mtk-clk-for-v7.5 tag merged in, KASAN on, two boots each way.

Without this patch, KASAN reports an 8-byte out-of-bounds read and write 
in mtk_clk_register_cpumuxes() at boot, just past the 120-byte clk_data. 
The A72 clock can't be looked up ("of_clk_hw_onecell_get: invalid index 
14"), so mtk-cpufreq fails to probe and there is no cpufreq on any CPU. 
The A72 cores stay at 851.5 MHz.

With the patch there are no KASAN reports, both cpufreq policies come 
up, and the A72 cluster goes up to 1.807 GHz under load, the same as on 
7.4-rc5 without the tag.

8c9dacbf42f1 is in the mtk-clk-for-v7.5 pull, so without this fix MT8173 
boards will lose cpufreq in 7.5.

Tested-by: Ryan Brue <ryanbrue.dev@gmail.com> # MT8173, amazon-suez
