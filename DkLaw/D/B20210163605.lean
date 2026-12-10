import DkLaw.Basic

namespace DkLaw.D.B20210163605
open DkLaw

def law : Law :=
  ⟨"B20210163605", "/eli/lta/2021/1636", "BEKH",
   "Bekendtgørelse om regler og krav til indhold og omfang af kursus i at forebygge, erkende og håndtere skader på lungerne efter nåleakupunktur på brystkassen samt opkrævning af gebyr for registrering af", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "4", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210163605
