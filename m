Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797911568;
	b=0emGkP1w1jpRViBHAUFEhZWXkTwqjQJ9CAv5OT5tKkJ2oHR0WXkUhxcJhyodSQYpwUQe
	 Vhzv2BWcuhvYBYLVJH+gySWCn+zf6+HkVIoS/xz7RvwRm/AD3Fb006f5CHrY5TFCCZq/2
	 yph97pZjpRZ4hA7HDE1Aw/8qtnJnOZfrnhmwfH1ROtUL9wjKeSJaGIwEPq20SsxoSAdJv
	 1vC07LWlnlbq4RYkSZojZZQmNTz8vA0+FETAZjoZU5WS790sb3hdn8/jffvpUTQLMRnNW
	 qZ9DDyT8lHtpPkbTcWGRHKGl9bSMzGoMATa8l+il+qYQ4tvnlGgEo9GJUFHXKRqFL9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911568;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2wNfXf9Z0G8ugwSlH0mdIqyoXjkMs3+sP/NqPJGwzQ0=;
	b=Eebsl4mIiPlLZorhf+dGoF3ZEUQG9ZFuuUaCrrPzkrOstLqQeaff41yzMcwru0SM19oL
	 JPF5rLnxjWmAOHxyD7Tyo9ttURGJRVR5C9nQ9cQYhn6m2x4+ybRbGXvHY7wfrIqrbeI+X
	 aAfIc/7Sv67NwQTOTj01aRS+UcOmnNyn/6gcw87TU6Jls+W/ssJqvtyL+FzPwq8G45L4V
	 NCAW/4gnQvqUJfdJFU9RwxMyamsMC4UkIsNRIMA0kNtrgTZjttym93RIVUZc+XmwJWGba
	 08ZGlZUAh+lgQL/M7JWlUvNtr2vGgSWXn8A1pPltuGSsF2D6NDbh13U/0oCYttZz4Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D3OAdroO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A82FB606A31A;
	Tue, 22 Dec 2026 03:52:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D3OAdroO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DB0B1F000D9;
	Tue, 22 Dec 2026 03:52:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797911568;
	bh=2wNfXf9Z0G8ugwSlH0mdIqyoXjkMs3+sP/NqPJGwzQ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D3OAdroO2BgSVwNTG9VcE9QaGCBowKxlxcRFR6T8AShcBS1KRZlRbPjGP5DoveQe9
	 bH25Gk9xTDIBJf/6w2AirNmWxZD8aQJ99eXbwO50kRHsVDY67xqkrkuJ3qrUGut3Y+
	 HvMc7g5n0ZQ3G2QuaRNcPT91rrcegu6aP6XenKV5NVqkYLkAp7YPAsqajcOp2dRtFB
	 TkgTRwG4ICKVxJsSAiHGa6GEB+P8kPSIshPodltU+5lKLG7knLPA1DO03pZfmlOEn8
	 1ZEu5V793TFaugqbQMWE6sMz6OprUnpLw6+DWHgVvZFBjuAhUh0LkiqnE0oXK0wvRC
	 SkgETtTg10cHQ==
Message-ID: <sashiko-outbox-283729@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/5] dt-bindings: clock: qcom: document the Camano
 TCSR Clock Controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aditya Choudhury" <mail@inferno0230.in>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-camano-clk-v3-5-da92da0af85d@inferno0230.in>
References: <20261222-camano-clk-v3-0-da92da0af85d@inferno0230.in>
 <20261222-camano-clk-v3-5-da92da0af85d@inferno0230.in>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 03:52:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: clock: qcom,camano-tcsrcc mismatches combined -tcsr
  fallback
--

commit 2237d57c1095200a6a6119c6ba5e221016d8b15b
Author: Aditya Choudhury <mail@inferno0230.in>

dt-bindings: clock: qcom: document the Camano TCSR Clock Controller

This commit adds the qcom,camano-tcsrcc compatible string with a
qcom,sm8550-tcsr fallback to the Qualcomm SM8550 TCSR clock controller
Devicetree binding.

> diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8550-tcsr.yam=
l b/Documentation/devicetree/bindings/clock/qcom,sm8550-tcsr.yaml
> index f199655790daf..56f663379fa8c 100644
> --- a/Documentation/devicetree/bindings/clock/qcom,sm8550-tcsr.yaml
> +++ b/Documentation/devicetree/bindings/clock/qcom,sm8550-tcsr.yaml
> @@ -42,6 +42,11 @@ properties:
>                - qcom,maili-tcsrcc
>            - const: qcom,hawi-tcsrcc
>            - const: syscon
> +      - items:
> +          - enum:
> +              - qcom,camano-tcsrcc
> +          - const: qcom,sm8550-tcsr
> +          - const: syscon

[Severity: Low]
Should qcom,camano-tcsrcc be named qcom,camano-tcsr instead?

In this binding and Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml,
the -tcsrcc suffix is used for SoCs like Hawi and Nord that split TCSR
into a separate qcom,<soc>-tcsr syscon node and a tcsrcc clock-controller
node.  Combined blocks like qcom,sm8550-tcsr use the -tcsr suffix.

Since Camano falls back to qcom,sm8550-tcsr and has no qcom,camano-tcsr
entry in mfd/qcom,tcsr.yaml, using -tcsrcc mixes the split-node suffix
with a combined-node fallback and would lock in an inconsistent DT ABI.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-camano-clk=
-v3-0-da92da0af85d@inferno0230.in?part=3D5
