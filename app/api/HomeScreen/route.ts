

import { NextResponse } from "next/server";

import { ContinueLearning, Practice } from "./sectionMaker";



export async function GET() {
    
    const continueLearning = await ContinueLearning()
    const practice = await Practice()

    return NextResponse.json({ContinueLearning:continueLearning,Practice:practice});
}