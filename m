Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000003;
	b=YCHasrZpZ0nN8T9eMG2ohepUvRY4HVgLf0kSG74btpDfv37xOhpzE63N0u3XOk0djAJI
	 GgE2kLwqm5gV7oJmWgiVfWCCVCXgVzMIzoXKga5f82FMPPEPdUfrvSwFj1tnzsNp1Bigw
	 7dcE3r9sivDmwFD71AMRcPWCU77fRhKsCeiaMrkOMvKpyKD9G7xV/aVu5IRivgv9fOmlv
	 JB5Flr4n0U0QbBOWkQYID2VwjDhgi6ogtFfGW58YW6W0YBWFnmIP7Ogstiz2YdOVJK7xK
	 f4lkWgkZRBVe+X7yE7bxTvKxWjsk71utETeObcR7Y+OmyaO67kNaNQL1+WixzAagaOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000003;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=SM99CBgfMvjmOmY1rBJ4wW8F42RuhGF0h6YljwiAA2g=;
	b=Ejdo4M9iRd+OQ6hAAXyQcuDDvUV/w8nK2/UyE/mBrdKDIXsg+9HS3qAaDFEWabR4Um2/
	 uuXNW8oppUWfrZxhGOTu6Yr6b8ybY/zhM6wWZlov+GAs/8dl3tp80TCeMH/t/Med6FhjF
	 FizBIPgU0Q6iLUYamyeDxpAZgM1ofmPn/VpvAuYdzAq+vi+gY4GDJ4N9cvSPjq8WPJmoo
	 aNneXKiUjqfQnDwDA0DlQ0TKkNh0g0OHBJaCzygKh51zf8c65kEtVlkgoq75ogsFhvTl2
	 t+SkYcEFL0A2n8eMrZif1U6/M596BuBKRpUIL56zItlFG4cvEE8JQ9qc6u+86qNDISg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phrozen.org;
	spf=pass smtp.mailfrom=phrozen.org;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A272D606A31D;
	Fri, 11 Dec 2026 14:40:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A272D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phrozen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phrozen.org
Received: from [2a04:4540:1402:71fc:cde6:631c:ea80:5413]
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.96)
	(envelope-from <john@phrozen.org>)
	id 1xc1my-00112F-31;
	Fri, 11 Dec 2026 15:40:00 +0100
Message-ID: <f473dd5f-5ab9-4381-8c3c-b0d6ffb178b6@phrozen.org>
Date: Fri, 11 Dec 2026 15:40:00 +0100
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
Subject: Re: [PATCH v3 1/6] dt-bindings: arm: airoha: add AN7589 chip SCU
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261211074444.1685895-1-john@phrozen.org>
 <20261211074444.1685895-2-john@phrozen.org>
 <sashiko-outbox-262815@kernel.org>
Content-Language: en-GB
From: John Crispin <john@phrozen.org>
In-Reply-To: <sashiko-outbox-262815@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 11.12.26 08:51, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: arm: airoha: an7589-chip-scu implicitly allows
>   thermal cells
> --
> 
> commit 151a3dffa8d81798e8ef00ce3ff8480d9fe62006
> Author: John Crispin <john@phrozen.org>
> 
> dt-bindings: arm: airoha: add AN7589 chip SCU
> 
> This commit adds the airoha,an7589-chip-scu compatible string to the Airoha
> chip SCU binding.
> 
>> diff --git a/Documentation/devicetree/bindings/arm/airoha,en7581-chip-scu.yaml b/Documentation/devicetree/bindings/arm/airoha,en7581-chip-scu.yaml
>> index 4a10d024f5fa5..a0b9c426a5956 100644
>> --- a/Documentation/devicetree/bindings/arm/airoha,en7581-chip-scu.yaml
>> +++ b/Documentation/devicetree/bindings/arm/airoha,en7581-chip-scu.yaml
>> @@ -20,6 +20,7 @@ properties:
>>        - enum:
>>            - airoha,en7581-chip-scu
>>            - airoha,an7583-chip-scu
>> +          - airoha,an7589-chip-scu
>>        - const: syscon
>>  
>>    reg:
> 
> [Severity: Low]
> Should airoha,an7589-chip-scu allow #thermal-sensor-cells?
> 
> The schema defines #thermal-sensor-cells with AN7583's sensor mapping (0
> bandgap, 1 GbE, 2 CPU), and its if/then block only disallows it for
> airoha,en7581-chip-scu.  Adding airoha,an7589-chip-scu without updating that
> conditional silently allows #thermal-sensor-cells on AN7589.
> 
> If AN7589 does not expose those same sensors, should the conditional also
> exclude airoha,an7589-chip-scu (or invert the check to allow the property
> only on airoha,an7583-chip-scu)?
> 


Yes, it should. The AN7589 chip SCU has thermal sensors, so the
property stays allowed.

I will send thermal support for the AN7589 as its own series. That
series adds the sensor map of this SoC to the description.

          John
