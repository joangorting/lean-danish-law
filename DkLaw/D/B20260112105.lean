import DkLaw.Basic

namespace DkLaw.D.B20260112105
open DkLaw

def law : Law :=
  ⟨"B20260112105", "/eli/lta/2026/1121", "BEKH",
   "Bekendtgørelse om forholdsmæssige kommunetal for 2027 til fordeling af personer omfattet af lov om midlertidig opholdstilladelse til personer, der er fordrevet fra Ukraine", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 9, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "2", 0⟩, ⟨"§ 3, stk. 3", "2", 0⟩, ⟨"§ 3, stk. 3", "3", 4⟩, ⟨"§ 3, stk. 6", "3", 5⟩, ⟨"§ 3, stk. 7", "2", 0⟩, ⟨"§ 3, stk. 8", "3", 2⟩, ⟨"§ 3, stk. 8", "3", 3⟩, ⟨"§ 3, stk. 9", "3", 7⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260112105
