import DkLaw.Basic

namespace DkLaw.D.B20220093205
open DkLaw

def law : Law :=
  ⟨"B20220093205", "/eli/lta/2022/932", "BEKH",
   "Bekendtgørelse om overførsel til forvaringsafdeling eller åben afdeling under Kriminalforsorgen i Grønland af personer, der efter kriminalloven er dømt eller overført til anbringelse i forvaring i Dan", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 3, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 2", "2", 3⟩, ⟨"§ 2, stk. 3", "5", 0⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 2", "2", 0⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 4", "5", 5⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 3", "6", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 8", "1", 0⟩, ⟨"§ 12, stk. 1", "8", 0⟩, ⟨"§ 12, stk. 2", "8", 0⟩, ⟨"§ 12, stk. 3", "8", 0⟩, ⟨"§ 12, stk. 4", "8", 0⟩, ⟨"§ 13, stk. 1", "8", 0⟩, ⟨"§ 14, stk. 1", "13", 0⟩, ⟨"§ 14, stk. 2", "13", 0⟩, ⟨"§ 15, stk. 1", "13", 0⟩, ⟨"§ 16", "2", 0⟩, ⟨"§ 16", "8", 0⟩, ⟨"§ 16", "13", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220093205
