import DkLaw.Basic

namespace DkLaw.D.B20260032805
open DkLaw

def law : Law :=
  ⟨"B20260032805", "/eli/lta/2026/328", "BEKH",
   "Bekendtgørelse om udskydelse af virksomheders pligt til rapportering om bæredygtighed og afregistrering af revisorer eller uafhængige erklæringsudbydere vedrørende bæredygtighedsrapportering", "",
   (.node (.node .leaf "1" ⟨"active", 7, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "99 a", 0⟩, ⟨"§ 1, stk. 2", "99 a", 9⟩, ⟨"§ 1, stk. 2", "99 a", 10⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 5", "1", 1⟩, ⟨"§ 1, stk. 6", "1", 5⟩, ⟨"§ 1, stk. 7", "1", 5⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 2", "§ 99 a", "missing_para"⟩, ⟨"§ 1, stk. 2", "§ 99 a", "missing_para"⟩, ⟨"§ 1, stk. 2", "§ 99 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260032805
