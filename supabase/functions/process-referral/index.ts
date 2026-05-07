import { serve } from "https://deno.land/std@0.168.0/http/server.ts";
import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

const REWARD_CREDITS = 2; // 추천인/피추천인 각각 2크레딧

serve(async (req) => {
  try {
    const authHeader = req.headers.get("Authorization");
    if (!authHeader) {
      return new Response(JSON.stringify({ error: "Unauthorized" }), {
        status: 401,
      });
    }

    const supabase = createClient(
      Deno.env.get("SUPABASE_URL")!,
      Deno.env.get("SUPABASE_ANON_KEY")!,
      { global: { headers: { Authorization: authHeader } } }
    );

    const {
      data: { user },
    } = await supabase.auth.getUser();
    if (!user) {
      return new Response(JSON.stringify({ error: "Unauthorized" }), {
        status: 401,
      });
    }

    const { referral_code } = await req.json();
    if (!referral_code || typeof referral_code !== "string") {
      return new Response(
        JSON.stringify({ error: "Invalid referral code" }),
        { status: 400 }
      );
    }

    // 자기 자신의 코드인지 확인
    const { data: ownCode } = await supabase
      .from("referral_codes")
      .select("code")
      .eq("user_id", user.id)
      .single();

    if (ownCode?.code === referral_code) {
      return new Response(
        JSON.stringify({ error: "Cannot use own referral code" }),
        { status: 400 }
      );
    }

    // 이미 추천을 받은 적이 있는지 확인
    const { data: existingReferral } = await supabase
      .from("referrals")
      .select("id")
      .eq("referee_id", user.id)
      .single();

    if (existingReferral) {
      return new Response(
        JSON.stringify({ error: "Already used a referral code" }),
        { status: 409 }
      );
    }

    // 추천 코드로 추천인 찾기
    const { data: referrerCode } = await supabase
      .from("referral_codes")
      .select("user_id")
      .eq("code", referral_code.toUpperCase())
      .single();

    if (!referrerCode) {
      return new Response(
        JSON.stringify({ error: "Referral code not found" }),
        { status: 404 }
      );
    }

    const referrerId = referrerCode.user_id;

    // 추천 기록 생성
    const { error: insertError } = await supabase.from("referrals").insert({
      referrer_id: referrerId,
      referee_id: user.id,
      referral_code: referral_code.toUpperCase(),
      reward_granted: true,
    });

    if (insertError) {
      return new Response(
        JSON.stringify({ error: "Failed to process referral" }),
        { status: 500 }
      );
    }

    // 추천인에게 크레딧 지급 (upsert)
    const { data: referrerCredits } = await supabase
      .from("user_credits")
      .select("balance")
      .eq("user_id", referrerId)
      .single();

    const referrerBalance = (referrerCredits?.balance ?? 0) + REWARD_CREDITS;
    await supabase.from("user_credits").upsert({
      user_id: referrerId,
      balance: referrerBalance,
      updated_at: new Date().toISOString(),
    });

    // 피추천인에게 크레딧 지급
    const { data: refereeCredits } = await supabase
      .from("user_credits")
      .select("balance")
      .eq("user_id", user.id)
      .single();

    const refereeBalance = (refereeCredits?.balance ?? 0) + REWARD_CREDITS;
    await supabase.from("user_credits").upsert({
      user_id: user.id,
      balance: refereeBalance,
      updated_at: new Date().toISOString(),
    });

    return new Response(
      JSON.stringify({
        success: true,
        reward_credits: REWARD_CREDITS,
        new_balance: refereeBalance,
      }),
      { status: 200, headers: { "Content-Type": "application/json" } }
    );
  } catch (e) {
    return new Response(JSON.stringify({ error: e.message }), {
      status: 500,
    });
  }
});
