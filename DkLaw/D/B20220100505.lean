import DkLaw.Basic

namespace DkLaw.D.B20220100505
open DkLaw

def law : Law :=
  ⟨"B20220100505", "/eli/lta/2022/1005", "BEKH",
   "Bekendtgørelse om specialpædagogisk støtte ved videregående uddannelse (SPS-bekendtgørelsen)", "SPS-bekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 4, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 6, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 1", "4", 2⟩, ⟨"§ 6, stk. 1", "4", 3⟩, ⟨"§ 6, stk. 4", "6", 1⟩, ⟨"§ 7, stk. 2", "6", 2⟩, ⟨"§ 7, stk. 2", "7", 3⟩, ⟨"§ 9, stk. 2", "4", 2⟩, ⟨"§ 9, stk. 2", "4", 3⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 1", "4", 2⟩, ⟨"§ 10, stk. 1", "4", 3⟩, ⟨"§ 10, stk. 2", "5", 1⟩, ⟨"§ 12, stk. 1", "10", 0⟩, ⟨"§ 12, stk. 2", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220100505
