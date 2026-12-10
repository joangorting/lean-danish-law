import DkLaw.Basic

namespace DkLaw.D.A20260072230
open DkLaw

def law : Law :=
  ⟨"A20260072230", "/eli/lta/2026/722", "LOVH",
   "Lov om godtgørelsesordning for kvinder omfattet af antikonceptionssagen (spiralsagen) i Grønland i perioden 1960-1991", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "12", 0⟩, ⟨"§ 2, stk. 2", "1", 1⟩, ⟨"§ 4, stk. 1", "2", 2⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 7, stk. 1", "1", 0⟩, ⟨"§ 7, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 9, stk. 1", "1", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 1", "1", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 1", "1", 0⟩, ⟨"§ 11, stk. 1", "12", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 2", "1", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "10", 0⟩, ⟨"§ 14, stk. 3", "12", 0⟩, ⟨"§ 14, stk. 3", "18", 0⟩, ⟨"§ 16, stk. 1", "1", 1⟩, ⟨"§ 16, stk. 2", "4", 0⟩, ⟨"§ 17, stk. 2", "13", 1⟩, ⟨"§ 17, stk. 2", "13", 2⟩, ⟨"§ 17, stk. 2", "18", 0⟩, ⟨"§ 19", "1", 0⟩, ⟨"§ 19", "9", 0⟩, ⟨"§ 19", "11", 0⟩, ⟨"§ 19", "12", 0⟩, ⟨"§ 19", "14", 0⟩, ⟨"§ 19", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20260072230
