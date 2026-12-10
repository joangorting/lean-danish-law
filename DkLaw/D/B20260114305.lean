import DkLaw.Basic

namespace DkLaw.D.B20260114305
open DkLaw

def law : Law :=
  ⟨"B20260114305", "/eli/lta/2026/1143", "BEKH",
   "Bekendtgørelse om opkrævning af gebyr for Sundhedsstyrelsens tilsyns-, rådgivnings- og bistandsopgaver", "",
   (.node (.node (.node .leaf "1" ⟨"active", 7, []⟩ .leaf) "2" ⟨"active", 7, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 2⟩, ⟨"§ 1, stk. 1", "1", 3⟩, ⟨"§ 1, stk. 1", "1", 4⟩, ⟨"§ 1, stk. 1", "1", 5⟩, ⟨"§ 1, stk. 1", "1", 6⟩, ⟨"§ 1, stk. 1", "1", 7⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 4", "1", 2⟩, ⟨"§ 2, stk. 4", "1", 3⟩, ⟨"§ 2, stk. 4", "1", 4⟩, ⟨"§ 2, stk. 4", "1", 5⟩, ⟨"§ 2, stk. 4", "1", 6⟩, ⟨"§ 2, stk. 4", "1", 7⟩, ⟨"§ 4, stk. 1", "1", 2⟩, ⟨"§ 4, stk. 1", "1", 3⟩, ⟨"§ 4, stk. 1", "1", 4⟩, ⟨"§ 4, stk. 1", "1", 5⟩, ⟨"§ 4, stk. 1", "1", 6⟩, ⟨"§ 4, stk. 1", "1", 7⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 1", "1", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6", "1", 0⟩, ⟨"§ 6", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260114305
