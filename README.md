# 榮耀號｜18禁不禁 Battle OS

這是可部署到 Vercel 的 Next.js + Supabase 專案。

## 建立 Supabase
1. 到 https://supabase.com 建立免費專案。
2. 開啟 SQL Editor，貼上 `supabase/schema.sql` 並執行。
3. 到 Project Settings → API 複製 Project URL 與 anon public key。
4. 複製 `.env.example` 為 `.env.local`，填入兩個值。

## 部署 Vercel
1. 將整個專案上傳到 GitHub。
2. 到 https://vercel.com/new 匯入專案。
3. 在 Vercel 的 Environment Variables 加入：
   - NEXT_PUBLIC_SUPABASE_URL
   - NEXT_PUBLIC_SUPABASE_ANON_KEY
4. 按 Deploy，即會產生公開網址。

## 本機測試
npm install
npm run dev

未設定 Supabase 時，仍可用瀏覽器示範模式測試畫面。
