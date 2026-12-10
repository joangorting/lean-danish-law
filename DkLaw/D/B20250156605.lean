import DkLaw.Basic

namespace DkLaw.D.B20250156605
open DkLaw

def law : Law :=
  ⟨"B20250156605", "/eli/lta/2025/1566", "BEKH",
   "Bekendtgørelse om infrastrukturafgifter m.v. for statens jernbanenet", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 8, []⟩ .leaf))) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 10, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 8, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 7", "2", 8⟩, ⟨"§ 4, stk. 3", "4", 4⟩, ⟨"§ 4, stk. 3", "4", 5⟩, ⟨"§ 4, stk. 3", "4", 6⟩, ⟨"§ 4, stk. 3", "4", 7⟩, ⟨"§ 4, stk. 3", "4", 8⟩, ⟨"§ 4, stk. 3", "4", 9⟩, ⟨"§ 4, stk. 5", "4", 4⟩, ⟨"§ 4, stk. 7", "4", 5⟩, ⟨"§ 4, stk. 8", "4", 3⟩, ⟨"§ 4, stk. 9", "4", 8⟩, ⟨"§ 5, stk. 1", "5", 2⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 2", "6", 0⟩, ⟨"§ 8", "6", 0⟩, ⟨"§ 12, stk. 4", "12", 1⟩, ⟨"§ 12, stk. 4", "12", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250156605
