import DkLaw.Basic

namespace DkLaw.D.B20210197105
open DkLaw

def law : Law :=
  ⟨"B20210197105", "/eli/lta/2021/1971", "BEKH",
   "Bekendtgørelse om nødvendige opgaver i forbindelse med driften af indkvarteringssteder", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 4, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 3, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3", "2", 1⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 6", "1", 0⟩, ⟨"§ 7", "1", 0⟩, ⟨"§ 9", "4", 0⟩, ⟨"§ 10, stk. 1", "1", 0⟩, ⟨"§ 10, stk. 1", "2", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 13", "1", 0⟩, ⟨"§ 13", "2", 1⟩, ⟨"§ 14, stk. 2", "2", 1⟩, ⟨"§ 15, stk. 1", "10", 0⟩, ⟨"§ 15, stk. 1", "14", 0⟩, ⟨"§ 15, stk. 2", "1", 0⟩, ⟨"§ 16, stk. 1", "4", 0⟩, ⟨"§ 16, stk. 2", "9", 0⟩, ⟨"§ 16, stk. 3", "7", 0⟩, ⟨"§ 16, stk. 3", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210197105
