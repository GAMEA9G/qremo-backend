import prisma from "@/app/lib/prisma";

interface Card {
    id: string,
    title: string,
    Type: "Learn" | "Revice" | "Practice",
    Chapter: string,
    Subject: string,
    tags?: string[]
}
interface SectionHeader {
    id: string,
    title: string,
    purpose: string,
    Cardstype: "Learn" | "Revice" | "Practice"
    Card: Card[]
}

export async function ContinueLearning(): Promise<SectionHeader> {
    const Chapters = await prisma.userChapterProgress.findMany({
        where: { progressPercent: { lt: 100 }, }, orderBy: { lastStudiedAt: "desc" }, include: { chapter: { include: { Subjects: true } } }
    })
    return {
        id: "Continue-learning",
        title: "Continue Learning",
        purpose: "To continue where you left off",
        Cardstype: "Learn",
        Card: Chapters.map((item) => ({
            id: String(item.chapterId),

            Chapter: item.chapter.name,
            Subject: item.chapter.Subjects.name,
            title: item.chapter.name,
            Type: "Learn"


        }))
    }


}
export async function DueForRevision(): Promise<SectionHeader> {
    const now = new Date();

    const previousMonth = new Date(
        now.getFullYear(),
        now.getMonth() - 1,
        1
    );
    const Chapters = await prisma.userChapterProgress.findMany({
        take: 10,
        where: { progressPercent: { lt: 100, }, lastStudiedAt: { lt: previousMonth } }, orderBy: { lastStudiedAt: "desc" }, include: { chapter: { include: { Subjects: true } } },
    })

    return {
        id: "Due-For-Revision",
        title: "Due For Revision",
        purpose: "For Revicing",
        Cardstype: "Revice",
        Card: Chapters.map((item) => ({
            id: String(item.chapterId),

            Chapter: item.chapter.name,
            Subject: item.chapter.Subjects.name,
            title: item.chapter.name,
            Type: "Revice"


        }))
    }


}
export async function Practice(): Promise<SectionHeader> {
    const now = new Date();

    const previousMonth = new Date(
        now.getFullYear(),
        now.getMonth() - 1,
        1
    );
    const Chapters = await prisma.userChapterProgress.findMany({
        where: { progressPercent: { lt: 100, gt: 5 }, lastStudiedAt: { lt: previousMonth } }, orderBy: { lastStudiedAt: "asc" }, include: { chapter: { include: { Subjects: true } } },
    })
    return {
        id: "Practice",
        title: "Practice",
        purpose: "For practicing learned chapters",
        Cardstype: "Practice",
        Card: Chapters.map((item) => ({
            id: String(item.chapterId),

            Chapter: item.chapter.name,
            Subject: item.chapter.Subjects.name,
            title: item.chapter.name,
            Type: "Practice"


        }))
    }


}