import { NextResponse } from "next/server";
import pool from "@/app/lib/db";

export async function GET() {
  const result = await pool.query("SELECT NOW()");
  return NextResponse.json({ time: result.rows[0] });
}