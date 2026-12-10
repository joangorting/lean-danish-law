import DkLaw.Basic

namespace DkLaw.D.B20250045305
open DkLaw

def law : Law :=
  ⟨"B20250045305", "/eli/lta/2025/453", "BEKH",
   "Bekendtgørelse om verifikatorers erklæringer om bæredygtighedsrapportering", "",
   (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 7, []⟩ (.node .leaf "3" ⟨"active", 7, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 1", "4", 0⟩, ⟨"§ 2, stk. 1", "2", 2⟩, ⟨"§ 2, stk. 1", "2", 3⟩, ⟨"§ 2, stk. 1", "2", 4⟩, ⟨"§ 2, stk. 1", "2", 5⟩, ⟨"§ 2, stk. 1", "2", 6⟩, ⟨"§ 2, stk. 4", "3", 3⟩, ⟨"§ 2, stk. 4", "3", 4⟩, ⟨"§ 2, stk. 4", "3", 5⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 2", "3", 7⟩, ⟨"§ 3, stk. 3", "2", 4⟩, ⟨"§ 3, stk. 4", "2", 4⟩, ⟨"§ 3, stk. 5", "2", 4⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "1", 2⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250045305
