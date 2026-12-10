import DkLaw.Basic

namespace DkLaw.D.B20230010605
open DkLaw

def law : Law :=
  ⟨"B20230010605", "/eli/lta/2023/106", "BEKH",
   "Bekendtgørelse om krav til fremføring af S-togskøretøjer og arbejdskøretøjer på S-banen", "S-baneførerbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 6, []⟩ (.node .leaf "9" ⟨"active", 6, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "6", 0⟩, ⟨"§ 3, stk. 2", "7", 0⟩, ⟨"§ 3, stk. 2", "2", 2⟩, ⟨"§ 4, stk. 1", "8", 0⟩, ⟨"§ 4, stk. 1", "9", 1⟩, ⟨"§ 4, stk. 1", "6", 0⟩, ⟨"§ 4, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 1", "10", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 5", "8", 1⟩, ⟨"§ 8, stk. 6", "8", 1⟩, ⟨"§ 9, stk. 4", "10", 0⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 12", "10", 0⟩, ⟨"§ 16, stk. 1", "2", 1⟩, ⟨"§ 16, stk. 1", "14", 1⟩, ⟨"§ 16, stk. 1", "14", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230010605
